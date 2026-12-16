package wr3d.match
{
   import flare.core.Texture3D;
   import flare.materials.Shader3D;
   import flare.materials.filters.TextureMapFilter;
   import flash.display.MovieClip;
   import flash.events.Event;
   import wr3d.combat.DualHandHud;
   import wr3d.combat.DualHandItemService;
   import wr3d.ui.BodyDamageHud;

   /**
    * Concrete match rules, referee, card/segment, ratings, cast, and meter subsystem for WR3D.
    *
    * Delegates host state access through an injected host reference so
    * MainTimeline remains thin while preserving exact gameplay behavior.
    */
   public class MatchService implements IMatchService
   {
      private var _host:Object;
      private var _bodyHuds:Array;
      private var _dualHuds:Array;

      public function MatchService(host:Object)
      {
         this._host = host;
         this._bodyHuds = [];
         this._dualHuds = [];
      }

      public function TagViable(cyc:int):int
      {
         var viable:int = 0;
         viable = 0;
         if (this._host.matchState > 0 && this._host.matchTeams == 2)
         {
            if (this._host.pActive[cyc] > 0 && this._host.pRole[cyc] == 1 && this._host.pEliminated[cyc] == 0 && cyc != this._host.teamLegal[this._host.pTeam[cyc]])
            {
               if (this._host.pPlatform[cyc] >= 1 && this._host.pPlatform[cyc] <= 8 && this._host.pY[cyc] == this._host.ringGround)
               {
                  viable = this._host.TagPosition(this._host.pTeam[cyc], this._host.pX[cyc], this._host.pZ[cyc]);
               }
            }
         }
         return viable;
      }

      public function TagCorner(team:int):int
      {
         if (team == 1)
         {
            if (this._host.ringShape == 1)
            {
               this._host.corner = 3;
            }
            if (this._host.ringShape == 2)
            {
               this._host.corner = 4;
            }
            if (this._host.ringShape == 3)
            {
               this._host.corner = 5;
            }
            if (this._host.ringShape == 4)
            {
               this._host.corner = 3;
            }
         }
         if (team == 2)
         {
            if (this._host.ringShape == 4)
            {
               this._host.corner = 5;
            }
            else
            {
               this._host.corner = 1;
            }
         }
         return this._host.corner;
      }

      public function TagPosition(team:int, checkX:Number, checkZ:Number):int
      {
         var viable:int = 0;
         viable = 0;
         if (this._host.ringShape == 4)
         {
            viable = team;
         }
         else
         {
            this._host.corner = this._host.TagCorner(team);
            this._host.range = 50 * this._host.ringSize;
            if (Math.abs(checkX - this._host.cornerX[this._host.corner]) <= this._host.range && Math.abs(checkZ - this._host.cornerZ[this._host.corner]) <= this._host.range)
            {
               viable = team;
            }
         }
         return viable;
      }

      public function FindTags(cyc:int):int
      {
         var tag:int = 0;
         var hi:Number = NaN;
         var v:int = 0;
         tag = 0;
         hi = 20 * this._host.ringSize;
         if (this._host.matchState > 0 && this._host.matchTeams == 2)
         {
            if (this._host.LegalMan(cyc))
            {
               for (v = 1; v <= this._host.no_wrestlers; v++)
               {
                  if (this._host.TagViable(v) == this._host.pTeam[cyc])
                  {
                     if (this._host.pAnim[v] == 0 || this._host.pAnim[v] == 10 || this._host.pAnim[v] == 96)
                     {
                        this._host.distance = this._host.GetDistance(this._host.pX[v], this._host.pZ[v], this._host.pX[cyc], this._host.pZ[cyc]);
                        if (this._host.distance < hi)
                        {
                           tag = v;
                           hi = this._host.distance;
                        }
                     }
                  }
               }
            }
         }
         if (tag > 0)
         {
            this._host.pFoc[cyc] = tag;
            this._host.ChangeAnim(cyc, 505);
            this._host.pFoc[tag] = cyc;
            this._host.ChangeAnim(tag, 506);
         }
         if (tag == 0)
         {
            if (this._host.pControl[cyc] == 0 && this._host.pAgenda[cyc] == 2)
            {
               tag = -1;
               this._host.pAgenda[cyc] = 0;
            }
         }
         return tag;
      }

      public function ResetMatch():void
      {
         this._host.ResetLimbDamage();
         this._host.ResetImmuneAI();
         this._host.ResetSmartAI();
         this._host.ResetDualHand();
         this._host.ResetLadderAI();
         this._host.ResetSignatureFinisher();
         if (this._host.gamMode == 1 && this._host.gamSchedule[this._host.gamDate] >= 4 && this._host.gamSchedule[this._host.gamDate] <= 6)
         {
            this._host.fed = 0;
         }
         if (this._host.gamMode == 2 && this._host.gamSchedule[this._host.gamDate] == 4)
         {
            this._host.fed = 0;
         }
         this._host.ConsistentRules();
         if (this._host.gamCard > 0 && this._host.optPromos == 0)
         {
            this._host.matchStartPromo = 0;
            this._host.gamTutorial = 0;
         }
         this._host.optOldLength = this._host.optLength;
         if (this._host.matchFists > 0 || this._host.matchPreset == 1)
         {
            this._host.optLength = 1;
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_feds; ++this._host.cyc)
         {
            for (this._host.count = 1; this._host.count <= 4; this._host.fedOldChamp[this._host.cyc][this._host.count] = this._host.fedChamp[this._host.cyc][this._host.count], ++this._host.count)
            {
            }
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; this._host.charOldHeel[this._host.pChar[this._host.cyc]] = this._host.charHeel[this._host.pChar[this._host.cyc]], ++this._host.cyc)
         {
         }
         if (this._host.matchTeams < 0)
         {
            if (this._host.matchPlayer > 2 && this._host.pControl[1] == 0 && this._host.pControl[2] == 0)
            {
               trace("Forcing player into beginning of rumble");
               this._host.char = this._host.pChar[this._host.matchPlayer];
               this._host.pChar[this._host.matchPlayer] = this._host.pChar[1];
               this._host.pChar[1] = this._host.char;
               this._host.pControl[1] = this._host.pControl[this._host.matchPlayer];
               this._host.pControl[this._host.matchPlayer] = 0;
               this._host.pGamepad[1] = this._host.pGamepad[this._host.matchPlayer];
               this._host.pGamepad[this._host.matchPlayer] = 0;
               this._host.matchPlayer = 1;
            }
         }
         this._host.matchState = 0;
         this._host.matchEnter = 0;
         if (this._host.optEntrances > 0)
         {
            this._host.matchEnterTim = 80 + 50;
         }
         else
         {
            this._host.matchEnterTim = 25;
         }
         this._host.matchControlTim = 100;
         this._host.matchPaused = 0;
         this._host.matchClock = 0;
         this._host.matchSecs = 0;
         this._host.matchMins = 0;
         this._host.matchShowSecs = 0;
         this._host.matchShowMins = 0;
         this._host.matchRemaining = 0;
         this._host.matchActive = 0;
         this._host.matchSurvivor = 0;
         this._host.matchLeader = 0;
         this._host.matchHi = 0;
         this._host.matchCounter = 0;
         this._host.matchWinner = 0;
         this._host.matchScorer = 0;
         this._host.matchLoser = 0;
         this._host.matchWinStyle = 0;
         this._host.matchBellTim = 0;
         this._host.matchDeclareTim = 0;
         this._host.matchBannedMove = 0;
         this._host.matchDamages = 0;
         this._host.matchPromo = 0;
         this._host.promoNonsense = 0;
         this._host.promoScrewUp = 0;
         this._host.promoShoot = 0;
         this._host.promoConsequence = 0;
         if (this._host.gamMode == 2)
         {
            this._host.char = this._host.pChar[1];
            this._host.chance = this._host.charStat[this._host.char][7] - 30 + (this._host.charStat[this._host.char][8] - 30);
            if (this._host.matchStartPromo == 0)
            {
               this._host.chance *= 2;
            }
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy == 0)
            {
               this._host.matchStartPromo = 243;
            }
         }
         this._host.gamNextDate = 0;
         if (this._host.gamMode == 1)
         {
            this._host.gamNextDate = this._host.NextFreeDate(this._host.gamDate + 1);
         }
      }

      public function GetMatchRules(match:int):void
      {
         this._host.matchPreset = match;
         this._host.matchLegit = 1;
         this._host.gamTutorial = 0;
         this._host.matchSmashes = 0;
         this._host.matchFists = 0;
         this._host.no_weaps = 7;
         this._host.no_items = 5;
         this._host.arenaRopes = 1;
         this._host.itemSelection = 0;
         if (match == 0)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 0;
            this._host.matchType = 0;
            this._host.matchRules = 0;
            this._host.matchTeams = 0;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 0;
            this._host.matchTimeLim = 0;
         }
         if (match == 1)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 0;
            this._host.matchType = 5;
            this._host.matchRules = 0;
            this._host.matchTeams = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 0;
            this._host.matchKOs = 1;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 0;
            this._host.matchTimeLim = 0;
         }
         if (match == 2)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 1;
            this._host.matchType = 1;
            this._host.matchRules = 2;
            this._host.matchTeams = 0;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 2;
            this._host.matchTimeLim = 0;
         }
         if (match == 3)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 1;
            this._host.matchType = 2;
            this._host.matchRules = 2;
            this._host.matchTeams = 0;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 2;
            this._host.matchTimeLim = 0;
         }
         if (match == 4)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 1;
            this._host.matchType = 3;
            this._host.matchRules = 2;
            this._host.matchTeams = 0;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 2;
            this._host.matchTimeLim = 10;
         }
         if (match == 5)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 1;
            this._host.matchType = 4;
            this._host.matchRules = 2;
            this._host.matchTeams = 0;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 2;
            this._host.matchTimeLim = 10;
         }
         if (match == 6)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 1;
            this._host.matchType = 1;
            this._host.matchRules = 2;
            this._host.matchTeams = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 1;
            this._host.matchTimeLim = 10;
         }
         if (match == 7)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 1;
            this._host.matchType = 5;
            this._host.matchRules = 0;
            this._host.matchTeams = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 0;
            this._host.matchKOs = 2;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 0;
            this._host.matchTimeLim = 0;
         }
         if (match == 8)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 1;
            this._host.matchType = 5;
            this._host.matchRules = 0;
            this._host.matchTeams = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 0;
            this._host.matchKOs = 1;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 0;
            this._host.matchTimeLim = 0;
         }
         if (match == 9)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 1;
            this._host.matchType = 5;
            this._host.matchRules = 0;
            this._host.matchTeams = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 0;
            this._host.matchKOs = 0;
            this._host.matchBlood = 1;
            this._host.matchCountOuts = 0;
            this._host.matchTimeLim = 0;
         }
         if (match == 10)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 1;
            this._host.matchType = 5;
            this._host.matchRules = 2;
            this._host.matchTeams = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 0;
            this._host.matchKOs = 1;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 1;
            this._host.matchTimeLim = 10;
            this._host.matchFists = 1;
         }
         if (match == 11)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 1;
            this._host.matchType = 5;
            this._host.matchRules = 2;
            this._host.matchTeams = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 1;
            this._host.matchKOs = 1;
            this._host.matchBlood = 1;
            this._host.matchCountOuts = 1;
            this._host.matchTimeLim = 10;
         }
         if (match == 12)
         {
            this._host.no_wrestlers = 3;
            this._host.no_refs = 1;
            this._host.matchType = 1;
            this._host.matchRules = 2;
            this._host.matchTeams = 0;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 2;
            this._host.matchTimeLim = 0;
         }
         if (match == 13)
         {
            this._host.no_wrestlers = 3;
            this._host.no_refs = 1;
            this._host.matchType = 1;
            this._host.matchRules = 2;
            this._host.matchTeams = 1;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 2;
            this._host.matchTimeLim = 0;
         }
         if (match == 14)
         {
            this._host.no_wrestlers = 4;
            this._host.no_refs = 1;
            this._host.matchType = 1;
            this._host.matchRules = 2;
            this._host.matchTeams = 2;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 2;
            this._host.matchTimeLim = 0;
         }
         if (match == 15)
         {
            this._host.no_wrestlers = 4;
            this._host.no_refs = 1;
            this._host.matchType = 5;
            this._host.matchRules = 2;
            this._host.matchTeams = 2;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 2;
            this._host.matchTimeLim = 0;
         }
         if (match == 16)
         {
            this._host.no_wrestlers = 4;
            this._host.no_refs = 1;
            this._host.matchType = 1;
            this._host.matchRules = 2;
            this._host.matchTeams = 1;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 2;
            this._host.matchTimeLim = 0;
         }
         if (match == 17)
         {
            this._host.no_wrestlers = 4;
            this._host.no_refs = 1;
            this._host.matchType = 5;
            this._host.matchRules = 0;
            this._host.matchTeams = 1;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 0;
            this._host.matchTimeLim = 0;
         }
         if (match == 18)
         {
            this._host.no_wrestlers = 4;
            this._host.no_refs = 1;
            this._host.matchType = 5;
            this._host.matchRules = 2;
            this._host.matchTeams = 0;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 2;
            this._host.matchTimeLim = 0;
         }
         if (match == 19)
         {
            this._host.no_wrestlers = 30;
            this._host.no_refs = 0;
            this._host.matchType = 5;
            this._host.matchRules = 0;
            this._host.matchTeams = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 0;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 3;
            this._host.matchTimeLim = 0;
         }
         if (match == 20)
         {
            this._host.no_wrestlers = 30;
            this._host.no_refs = 0;
            this._host.matchType = 5;
            this._host.matchRules = 0;
            this._host.matchTeams = -1;
            this._host.matchPins = 0;
            this._host.matchSubs = 0;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 3;
            this._host.matchTimeLim = 1;
         }
         if (match == 21)
         {
            this._host.no_wrestlers = 6;
            this._host.no_refs = 0;
            this._host.matchType = 5;
            this._host.matchRules = 2;
            this._host.matchTeams = -1;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 0;
            this._host.matchTimeLim = 2;
         }
         if (match == 22)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 0;
            this._host.matchType = 5;
            this._host.matchRules = 0;
            this._host.matchTeams = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 0;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 4;
            this._host.matchTimeLim = 0;
         }
         if (match == 23)
         {
            this._host.no_wrestlers = 4;
            this._host.no_refs = 0;
            this._host.matchType = 5;
            this._host.matchRules = 0;
            this._host.matchTeams = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 0;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 0;
            this._host.matchTimeLim = 0;
            this._host.matchSmashes = 1;
         }
         if (match == 24)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 1;
            this._host.matchType = 5;
            this._host.matchRules = 2;
            this._host.matchTeams = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 1;
            this._host.matchKOs = 1;
            this._host.matchBlood = 1;
            this._host.matchCountOuts = 3;
            this._host.matchTimeLim = 5;
         }
         if (match == 25)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 1;
            this._host.matchType = 1;
            this._host.matchRules = 0;
            this._host.matchTeams = 0;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 0;
            this._host.matchTimeLim = 0;
         }
         if (match == 26)
         {
            this._host.no_wrestlers = 6;
            this._host.no_refs = 0;
            this._host.no_weaps = 1;
            this._host.no_items = 0;
            this._host.ringSize = 0.8;
            this._host.ringShape = 1;
            this._host.matchType = 1;
            this._host.matchRules = 1;
            this._host.matchTeams = -1;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 0;
            this._host.matchTimeLim = 2;
         }
         if (match == 27)
         {
            this._host.no_wrestlers = 6;
            this._host.itemSelection = 2;
            this._host.no_weaps = 9;
            this._host.no_items = 9;
            this._host.no_refs = 0;
            this._host.ringShape = 1;
            this._host.arenaCage = 0;
            this._host.matchType = 0;
            this._host.matchRules = 0;
            this._host.matchTeams = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 0;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 0;
            this._host.matchTimeLim = 0;
         }
         if (match == 28)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 1;
            this._host.matchType = 1;
            this._host.matchRules = 1;
            this._host.matchTeams = 0;
            this._host.matchPins = 1;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 0;
            this._host.ringShape = 1;
            this._host.matchTimeLim = 0;
         }
         if (match == 29)
         {
            this._host.no_wrestlers = 2;
            this._host.no_refs = 1;
            this._host.ringSize = 0.9;
            this._host.arenaRopes = 0;
            this._host.matchType = 1;
            this._host.matchRules = 1;
            this._host.matchTeams = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 1;
            this._host.matchKOs = 1;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 0;
            this._host.ringShape = 1;
            this._host.matchTimeLim = 0;
         }
         if (this._host.matchTimeLim > 0 && this._host.matchTeams >= 0 && this._host.optLength >= 3)
         {
            this._host.matchTimeLim += 5;
         }
         this._host.CheckCast();
      }

      public function CheckCast():void
      {
         if (this._host.optReferees == 0)
         {
            this._host.no_refs = 0;
         }
         if (this._host.no_wrestlers > 4 && this._host.matchTeams <= 1)
         {
            this._host.no_refs = 0;
         }
         if (this._host.matchTeams >= 0 && this._host.no_wrestlers > this._host.optCastLimit)
         {
            this._host.no_wrestlers = this._host.optCastLimit;
         }
         if (this._host.matchTeams < 0 && this._host.no_wrestlers > this._host.optCastLimit * 2)
         {
            this._host.no_wrestlers = this._host.optCastLimit * 2;
         }
         if (this._host.no_wrestlers >= this._host.optCastLimit)
         {
            this._host.no_refs = 0;
         }
         this._host.no_plays = this._host.no_wrestlers + this._host.no_refs;
      }

      public function GenerateMatchSize(fed:int, match:int):int
      {
         var size:int = 0;
         size = 0;
         this._host.chance = 3;
         if (match == 2 || match == 3 || fed == 10)
         {
            this._host.chance = 12;
         }
         if (this._host.gamMode > 0 && this._host.charRelationship[this._host.gamChar][2] > 0 && match == 14)
         {
            this._host.chance = 10;
         }
         if (match == 15 || match >= 17 && match <= 21 || match == 23)
         {
            this._host.chance = 1;
         }
         if (this._host.gamMode > 0 && this._host.gamSchedule[this._host.gamDate] == 4 && match >= 14 && match <= 17)
         {
            this._host.chance = 0;
         }
         this._host.randy = this._host.Rnd(0, this._host.chance);
         if (this._host.randy == 0 && match != 12 && match != 13)
         {
            size = this._host.Rnd(2, 6);
            if (match >= 14 && match <= 17)
            {
               size = this._host.Rnd(2, 5) * 2;
            }
            if (match >= 18 && match <= 21 || match == 23)
            {
               size = this._host.Rnd(3, 10);
            }
         }
         if (this._host.gamMode == 1 && match == 15 && this._host.GetMonth(this._host.gamDate) == 11)
         {
            size = 8;
         }
         if (match == 20 || match == 21)
         {
            if (size > this._host.optCastLimit * 2)
            {
               size = 0;
            }
         }
         else if (size > this._host.optCastLimit)
         {
            size = 0;
         }
         return size;
      }

      public function ChangeMatchSize(size:int):void
      {
         this._host.no_wrestlers = size;
         if (this._host.optReferees == 0)
         {
            this._host.no_refs = 0;
         }
         if (this._host.no_wrestlers > 4 && this._host.matchTeams <= 1)
         {
            this._host.no_refs = 0;
         }
         if (this._host.gamCard == 0)
         {
            if (this._host.matchTeams >= 0 && this._host.no_wrestlers > this._host.optCastLimit)
            {
               this._host.no_wrestlers = this._host.optCastLimit;
            }
            if (this._host.matchTeams < 0 && this._host.no_wrestlers > this._host.optCastLimit * 2)
            {
               this._host.no_wrestlers = this._host.optCastLimit * 2;
            }
            if (this._host.no_wrestlers >= this._host.optCastLimit)
            {
               this._host.no_refs = 0;
            }
         }
         this._host.no_plays = this._host.no_wrestlers + this._host.no_refs;
      }

      public function AddGimmick(gimmick:int):void
      {
         this._host.matchGimmick = gimmick;
         this._host.matchReward = -1;
         if (this._host.gamMode > 0 && this._host.matchPreset >= 2 && (this._host.matchLegit > 0 || this._host.gamMode == 2))
         {
            this._host.matchReward = 0;
         }
         this._host.matchStartPromo = 0;
         if (this._host.gamMode > 0)
         {
            this._host.arenaShape = this._host.gamArena[1];
         }
         this._host.arenaCage = 0;
         this._host.matchInferno = 0;
         this._host.arenaLighting = 0;
         this._host.no_items = Math.round(this._host.optItemLimit / 2);
         this._host.itemSelection = 0;
         this._host.itemLayout = 1;
         this._host.no_weaps = this._host.optItemLimit;
         this._host.weapSelection = 0;
         this._host.weapLayout = 1;
         if (this._host.optItemLimit > 0 && this._host.matchPreset != 26)
         {
            if (this._host.no_items < 1)
            {
               this._host.no_items = 1;
            }
            if (this._host.no_weaps < 1)
            {
               this._host.no_weaps = 1;
            }
         }
         if (this._host.matchPreset != 27)
         {
            if (this._host.no_items > 6)
            {
               this._host.no_items = 6;
            }
            if (this._host.no_weaps > 6)
            {
               this._host.no_weaps = 6;
            }
         }
         if (gimmick == 1)
         {
            if (this._host.matchTeams == 2)
            {
               this._host.matchRules = 1;
            }
            else
            {
               this._host.matchRules = 0;
            }
            if (this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2)
            {
               this._host.matchCountOuts = 0;
            }
            this._host.no_items *= 2;
            this._host.itemLayout = 0;
            this._host.no_weaps *= 3;
            this._host.weapLayout = 0;
         }
         if (this._host.matchPreset == 23)
         {
            this._host.itemSelection = 3;
            this._host.itemLayout = 1;
            if (this._host.no_items < this._host.no_wrestlers)
            {
               this._host.no_items = this._host.no_wrestlers;
            }
         }
         if (this._host.matchPreset == 26)
         {
            this._host.no_weaps = 1;
            this._host.no_items = 0;
            this._host.itemLayout = 0;
         }
         if (this._host.matchPreset == 27)
         {
            this._host.itemSelection = 2;
            this._host.no_weaps = 9;
            this._host.no_items = 9;
            this._host.itemLayout = 0;
         }
         if (gimmick == 2)
         {
            this._host.matchPins = 0;
            this._host.matchSubs = 0;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 0;
            this._host.matchSmashes = 1;
            this._host.matchRules = 0;
            this._host.itemSelection = 1;
            this._host.itemLayout = 1;
            if (this._host.no_items < this._host.no_wrestlers)
            {
               this._host.no_items = this._host.no_wrestlers;
            }
         }
         if (gimmick == 3)
         {
            this._host.arenaCage = 1;
            if (this._host.matchRules > 1 && this._host.matchPreset != 11)
            {
               this._host.matchRules = 1;
            }
         }
         if (gimmick == 4)
         {
            this._host.arenaCrowd = 0;
         }
         if (gimmick == 5)
         {
            this._host.arenaCage = 2;
            this._host.matchRules = 0;
            if (this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2)
            {
               this._host.matchCountOuts = 0;
            }
         }
         if (gimmick == 6)
         {
            this._host.matchReward = 5;
         }
         if (gimmick == 7)
         {
            this._host.matchReward = 6;
         }
         if (gimmick == 8)
         {
            this._host.matchTimeLim = this._host.optLength;
         }
         if (gimmick == 9)
         {
            this._host.no_refs = 2;
            this._host.no_plays = this._host.no_wrestlers + this._host.no_refs;
         }
         if (gimmick == 10 && this._host.no_refs < 1)
         {
            this._host.no_refs = 1;
            this._host.no_plays = this._host.no_wrestlers + this._host.no_refs;
         }
         if (gimmick == 11)
         {
            this._host.arenaShape = -1;
            this._host.arenaCrowd = 0;
            this._host.ringShape = 0;
         }
         if (gimmick == 12 && this._host.no_plays < this._host.optCastLimit)
         {
            this._host.no_wrestlers += 1;
            this._host.no_plays = this._host.no_wrestlers + this._host.no_refs;
            if (this._host.matchTeams < 1)
            {
               this._host.matchTeams = 1;
            }
         }
         if (gimmick == 13)
         {
            this._host.arenaShape = 0;
            this._host.arenaCrowd = 0;
            this._host.ringShape = 0;
            if (this._host.arenaShape != -1)
            {
               this._host.no_items *= 2;
               this._host.no_weaps *= 2;
            }
         }
         if (gimmick == 14)
         {
            this._host.ringShape = 0;
         }
         if (gimmick == 15)
         {
            this._host.no_items = 10;
            this._host.itemSelection = -1;
            this._host.itemLayout = 0;
            this._host.no_weaps = 10;
            this._host.weapSelection = 6;
            this._host.weapLayout = 0;
            this._host.matchRules = 0;
            if (this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2)
            {
               this._host.matchCountOuts = 0;
            }
         }
         if (gimmick == 16 || gimmick == 17)
         {
            if (this._host.no_wrestlers < 4)
            {
               this._host.no_wrestlers = 4;
               this._host.no_plays = this._host.no_wrestlers + this._host.no_refs;
            }
            if (this._host.matchTimeLim > 0 && this._host.matchTimeLim < 15)
            {
               this._host.matchTimeLim = 15;
            }
            if (gimmick == 17)
            {
               this._host.matchTeams = 1;
            }
            else
            {
               this._host.matchTeams = 2;
            }
         }
         if (gimmick == 18)
         {
            this._host.matchFists = 1;
            if (this._host.matchPins > 0 || this._host.matchSubs > 0)
            {
               this._host.matchPins = 0;
               this._host.matchSubs = 0;
               this._host.matchKOs = 1;
               this._host.matchType = 5;
            }
         }
         if (gimmick == 19)
         {
            this._host.matchPins = 0;
            this._host.matchSubs = 1;
            this._host.matchKOs = 0;
            this._host.matchBlood = 0;
            if (this._host.matchCountOuts > 2)
            {
               this._host.matchCountOuts = 0;
            }
         }
         if (gimmick == 20)
         {
            this._host.matchType = 5;
            this._host.matchRules = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 0;
            this._host.matchKOs = 1;
            this._host.matchBlood = 0;
            this._host.matchCountOuts = 0;
         }
         if (gimmick == 21)
         {
            this._host.matchType = 5;
            this._host.matchRules = 0;
            this._host.matchPins = 0;
            this._host.matchSubs = 0;
            this._host.matchKOs = 0;
            this._host.matchBlood = 1;
            this._host.matchCountOuts = 0;
         }
         if (gimmick == 22)
         {
            this._host.arenaCage = 1;
            this._host.arenaRopes = -1;
            this._host.matchRules = 0;
            if (this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2)
            {
               this._host.matchCountOuts = 0;
            }
            this._host.no_weaps = 20;
            this._host.weapSelection = 0;
            this._host.weapLayout = 2;
         }
         if (gimmick == 23)
         {
            this._host.matchReward = -1;
         }
         if (gimmick == 25)
         {
            this._host.arenaRopes = 0;
         }
         if (gimmick == 26)
         {
            this._host.matchType = 5;
            this._host.matchRules = 2;
            this._host.matchPins = 0;
            this._host.matchSubs = 1;
            this._host.matchKOs = 1;
            this._host.matchBlood = 1;
            this._host.matchCountOuts = 1;
            this._host.ringShape = 3;
            this._host.arenaCage = 3;
         }
         if (gimmick == 33)
         {
            this._host.no_wrestlers = 2;
         }
         if (gimmick == 34)
         {
            this._host.no_wrestlers = 3;
         }
         if (gimmick == 35)
         {
            this._host.no_wrestlers = 4;
         }
         if (gimmick == 36)
         {
            this._host.no_wrestlers = 5;
         }
         if (gimmick == 37)
         {
            this._host.no_wrestlers = 6;
         }
         if (gimmick == 38)
         {
            this._host.arenaShape = -3;
            this._host.arenaCrowd = 0;
            this._host.ringShape = 0;
            this._host.matchRules = 0;
         }
         if (gimmick >= 41 && gimmick <= 44)
         {
            this._host.ringShape = gimmick - 40;
         }
         if (gimmick >= 51 && gimmick <= 54)
         {
            this._host.ringShape = gimmick - 50;
            this._host.arenaRopes = 0;
         }
         if (gimmick >= 61 && gimmick <= 64)
         {
            this._host.ringShape = gimmick - 60;
            this._host.arenaCage = this._host.Rnd(1, 2);
            if (this._host.ringShape == 2)
            {
               this._host.arenaCage = 4;
            }
            if (this._host.ringShape == 3)
            {
               this._host.arenaCage = 3;
            }
         }
         if (gimmick >= 71 && gimmick <= 74)
         {
            this._host.ringShape = gimmick - 70;
            this._host.arenaRopes = 0;
            this._host.arenaCage = this._host.Rnd(1, 2);
            if (this._host.ringShape == 2)
            {
               this._host.arenaCage = 4;
            }
            if (this._host.ringShape == 3)
            {
               this._host.arenaCage = 3;
            }
         }
         if (gimmick == 101 || gimmick == 103)
         {
            this._host.matchRules = 0;
            if (this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2)
            {
               this._host.matchCountOuts = 0;
            }
            if (this._host.no_items < 10)
            {
               this._host.no_items = 10;
            }
            this._host.itemSelection = this._host.Rnd(1, this._host.no_itemtypes);
            this._host.itemLayout = 2;
            if (this._host.matchSmashes > 0)
            {
               this._host.itemLayout = 0;
            }
         }
         if (gimmick == 102 || gimmick == 103)
         {
            this._host.matchRules = 0;
            if (this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2)
            {
               this._host.matchCountOuts = 0;
            }
            if (this._host.no_weaps < 10)
            {
               this._host.no_weaps = 102;
            }
            this._host.weapSelection = this._host.Rnd(4, this._host.no_weaptypes);
            this._host.weapLayout = 2;
         }
         if (this._host.gamMode > 0 && this._host.matchTeams >= 0 && this._host.charRelationship[this._host.gamChar][2] > 0 && this._host.gamOpponent[this._host.gamDate] != this._host.charRelationship[this._host.gamChar][2])
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               trace("Ensuring team match through AddGimmick()");
               if (this._host.no_wrestlers < 4 && this._host.matchPreset != 13)
               {
                  this._host.no_wrestlers = 4;
               }
               if (this._host.matchTeams < 1)
               {
                  if (this._host.matchRules > 0)
                  {
                     this._host.matchTeams = 2;
                  }
                  else
                  {
                     this._host.matchTeams = 1;
                  }
               }
            }
         }
         if (this._host.gamCard == 0)
         {
            if (this._host.no_wrestlers > this._host.optCastLimit)
            {
               this._host.no_wrestlers = this._host.optCastLimit;
            }
            if (this._host.no_wrestlers >= this._host.optCastLimit)
            {
               this._host.no_refs = 0;
            }
         }
         this._host.no_plays = this._host.no_wrestlers + this._host.no_refs;
         if (this._host.no_items > this._host.optItemLimit)
         {
            this._host.no_items = this._host.optItemLimit;
         }
         if (this._host.no_weaps > this._host.optItemLimit)
         {
            this._host.no_weaps = this._host.optItemLimit;
         }
         if (this._host.arenaCage > 0 || this._host.matchCountOuts == 3)
         {
            if (this._host.itemLayout == 1 && this._host.no_items > int(this._host.optItemLimit / 4))
            {
               this._host.no_items = int(this._host.optItemLimit / 4);
            }
            if (this._host.weapLayout == 1 && this._host.no_weaps > int(this._host.optItemLimit / 4))
            {
               this._host.no_weaps = int(this._host.optItemLimit / 4);
            }
         }
      }

      public function ConsistentRules():void
      {
         if (this._host.no_wrestlers >= this._host.no_plays)
         {
            this._host.no_refs = 0;
         }
         if (this._host.arenaShape == 2 && this._host.arenaDecor > this._host.no_decors - 2)
         {
            this._host.arenaDecor = 0;
         }
         if (this._host.arenaShape == -1 && this._host.ringShape == 4)
         {
            this._host.ringShape = 1;
         }
         if (this._host.ringShape == 0)
         {
            if (this._host.matchTeams > 1)
            {
               this._host.matchTeams = 1;
            }
            if (this._host.matchCountOuts == 3 || this._host.matchCountOuts == 4)
            {
               this._host.matchKOs = 1;
            }
            this._host.matchRules = 0;
            this._host.matchCountOuts = 0;
            this._host.arenaCage = 0;
         }
         if (this._host.arenaRopes == 0 && this._host.matchTeams > 1)
         {
            this._host.matchTeams = 1;
         }
         if (this._host.matchTeams < 0)
         {
            if (this._host.matchTimeLim < 1)
            {
               this._host.matchTimeLim = 1;
            }
            this._host.matchType = 5;
         }
         if (this._host.matchRules == 0 && this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2 && this._host.matchPreset != 25)
         {
            this._host.matchCountOuts = 0;
         }
         if (this._host.matchCountOuts >= 3 && this._host.matchType >= 2 && this._host.matchType <= 4)
         {
            this._host.matchType = 5;
         }
         if (this._host.matchCountOuts == 3 && this._host.arenaCage > 0)
         {
            this._host.matchCountOuts = 4;
         }
         if (this._host.matchCountOuts == 4 && this._host.arenaCage == 0)
         {
            this._host.matchCountOuts = 3;
         }
         if (this._host.matchSmashes > 0)
         {
            if (this._host.no_items < this._host.no_wrestlers)
            {
               this._host.no_items = this._host.no_wrestlers;
            }
            if (this._host.arenaCage > 0)
            {
               this._host.itemLayout = 2;
            }
         }
         if (this._host.matchStartPromo == 263 && this._host.arenaCage < 1)
         {
            this._host.arenaCage = 1;
         }
         if (this._host.matchStartPromo == 264 && this._host.arenaCrowd > 0)
         {
            this._host.arenaCrowd = 0;
         }
         if (this._host.matchReward >= 1 && this._host.matchReward <= 2 && this._host.matchTeams > 0)
         {
            this._host.matchReward = -1;
         }
         if (this._host.matchReward == 3 && (this._host.matchTeams < 1 || this._host.no_wrestlers != 4))
         {
            this._host.matchReward = -1;
         }
         if (this._host.matchPreset == 1 && this._host.matchReward == 0)
         {
            this._host.matchReward = -1;
         }
         if (this._host.matchPreset == 27 && this._host.matchReward == 0 && this._host.FindInCast(this._host.fedChamp[this._host.fed][1]) > 0)
         {
            if (this._host.matchReward != 1)
            {
               this._host.matchReward = 1;
            }
         }
         if (this._host.matchPreset == 27 && this._host.matchReward == 0 && this._host.FindInCast(this._host.fedChamp[this._host.fed][2]) > 0)
         {
            if (this._host.matchReward != 2)
            {
               this._host.matchReward = 2;
            }
         }
      }

      public function GenerateExhibition(fed:int):void
      {
         var startChar:int = 0;
         this._host.ResetCast();
         if (fed == 0)
         {
            fed = this._host.Rnd(1, this._host.no_feds);
         }
         if (this._host.gamMode == 0)
         {
            this._host.GenerateArena(fed);
         }
         if (this._host.gamMode == 2)
         {
            this._host.RestoreArena();
         }
         startChar = int(this._host.fedRoster[fed][this._host.Rnd(1, this._host.fedSize[fed])]);
         if (this._host.gamMode == 2)
         {
            while (this._host.charVacant[startChar] > 0 || this._host.charInjured[startChar] > 0 || this._host.charRole[startChar] != 1)
            {
               startChar = int(this._host.fedRoster[fed][this._host.Rnd(1, this._host.fedSize[fed])]);
            }
         }
         this._host.matchPreset = this._host.AssignMatch(0);
         this._host.matchSize = this._host.GenerateMatchSize(fed, this._host.matchPreset);
         this._host.matchGimmick = this._host.AssignGimmick(0, this._host.matchPreset);
         if (this._host.screen == 0)
         {
            this._host.matchPreset = 2;
            this._host.matchSize = 0;
            this._host.matchGimmick = 0;
         }
         this._host.GetMatchRules(this._host.matchPreset);
         if (this._host.matchSize > 0)
         {
            this._host.ChangeMatchSize(this._host.matchSize);
         }
         this._host.AddGimmick(this._host.matchGimmick);
         this._host.CastMatch(startChar, this._host.AssignOpponent(startChar, 0, 0));
      }

      public function DescribeMatch():String
      {
         this._host.prefix = "";
         if (this._host.matchPreset >= 2 && this._host.matchPreset != 12)
         {
            if (this._host.no_wrestlers > 2 && this._host.matchTeams <= 0 || this._host.no_wrestlers > 5)
            {
               this._host.prefix = this._host.no_wrestlers + " Man ";
            }
         }
         if (this._host.matchType < 5 && this._host.no_wrestlers > 2 && this._host.matchTeams == 0 && this._host.matchPreset != 12)
         {
            this._host.prefix = this._host.no_wrestlers + " Way ";
         }
         this._host.stringer = this._host.prefix + this._host.textMatch[this._host.matchPreset];
         if (this._host.matchPreset == 2 && this._host.prefix != "")
         {
            this._host.stringer = this._host.prefix.slice(0, -1);
         }
         if (this._host.matchPreset == 2 && this._host.matchTeams > 0)
         {
            if (this._host.matchTeams == 1)
            {
               this._host.stringer = this._host.prefix + "Simulteameous";
            }
            if (this._host.matchTeams == 2)
            {
               this._host.stringer = this._host.prefix + "Tag Team";
            }
         }
         if (this._host.gamMode != 1)
         {
            if (this._host.no_wrestlers == 2)
            {
               this._host.stringer = "One On One";
            }
            if (this._host.no_wrestlers == 3 && this._host.matchTeams == 0)
            {
               this._host.stringer = "Triple Threat";
            }
            if (this._host.no_wrestlers == 4 && this._host.matchTeams == 0)
            {
               this._host.stringer = "Fatal Fourway";
            }
            if (this._host.matchTeams == 2)
            {
               this._host.stringer = this._host.prefix + "Tag Team";
            }
            if (this._host.matchTeams == 1 && this._host.matchType == 1)
            {
               this._host.stringer = this._host.prefix + "Simulteameous";
            }
            if (this._host.matchTeams > 0 && (this._host.no_wrestlers == 3 || this._host.no_wrestlers == 5 || this._host.no_wrestlers == 7 || this._host.no_wrestlers == 9))
            {
               this._host.stringer = "Handicap";
            }
            if (this._host.matchType == 0)
            {
               this._host.stringer = this._host.prefix + "Confrontation";
            }
            if (this._host.matchType == 2)
            {
               this._host.stringer = this._host.prefix + "Best Of Three";
            }
            if (this._host.matchType == 3)
            {
               this._host.stringer = this._host.prefix + "Ironman";
            }
            if (this._host.matchType == 4)
            {
               this._host.stringer = this._host.prefix + "Last Laugh";
            }
            if (this._host.matchKOs == 1 && (this._host.matchPreset == 1 || this._host.arenaShape <= 0))
            {
               this._host.stringer = this._host.prefix + "Confrontation";
            }
            else
            {
               if (this._host.matchType == 5 && this._host.no_wrestlers > 2)
               {
                  this._host.stringer = this._host.prefix + "Elimination";
               }
               if (this._host.matchTeams == 2 && this._host.matchType == 5)
               {
                  this._host.stringer = this._host.prefix + "Tag Elimination";
               }
               if (this._host.matchTeams == 1 && this._host.matchType == 5)
               {
                  this._host.stringer = this._host.prefix + "War";
               }
               if (this._host.matchKOs == 1)
               {
                  this._host.stringer = this._host.prefix + "To The Death";
               }
            }
            if (this._host.matchPins == 0 && this._host.matchSubs > 0 && this._host.matchKOs == 0)
            {
               this._host.stringer = this._host.prefix + "Submission";
            }
            if (this._host.matchKOs == 2)
            {
               this._host.stringer = this._host.prefix + "Last Man Standing";
            }
            if (this._host.matchBlood > 0)
            {
               this._host.stringer = "First Blood";
            }
            if (this._host.matchPins == 0 && this._host.matchSubs > 0 && this._host.matchKOs > 0 && this._host.matchBlood > 0)
            {
               this._host.stringer = this._host.prefix + "Shoot Fight";
            }
            if (this._host.matchFists > 0)
            {
               this._host.stringer = this._host.prefix + "Fist Fight";
            }
            if (this._host.matchCountOuts == 4)
            {
               this._host.stringer = this._host.prefix + "Escape To Victory";
            }
            if (this._host.matchCountOuts == 3)
            {
               if (this._host.no_wrestlers == 2)
               {
                  this._host.stringer = this._host.prefix + "Sumo Contest";
               }
               else
               {
                  this._host.stringer = this._host.prefix + "Battle Royal";
               }
            }
            if (this._host.matchSmashes > 0)
            {
               this._host.stringer = this._host.prefix + "Furniture Smash";
            }
         }
         if (this._host.matchPreset == 26)
         {
            this._host.stringer = this._host.prefix + "Elimination";
         }
         if (this._host.matchPreset == 27)
         {
            this._host.stringer = this._host.prefix + "Ladder Match";
         }
         if (this._host.matchPreset == 28)
         {
            this._host.stringer = this._host.prefix + "Hell In A Cell";
         }
         if (this._host.matchPreset == 29)
         {
            this._host.stringer = this._host.prefix + "Fight Pit";
         }
         if (this._host.gamTutorial > 0)
         {
            this._host.stringer = "Training";
         }
         return this._host.stringer;
      }

      public function DescribeGimmick():String
      {
         var champ:int = 0;
         var ref:int = 0;
         this._host.stringer = "";
         if (this._host.screen != 20 && this._host.no_refs > 0)
         {
            ref = int(this._host.pChar[this._host.no_wrestlers + 1]);
            if (this._host.charRole[ref] == 1 && ref != this._host.fedBooker[this._host.charFed[ref]])
            {
               this._host.stringer = "Guest Referee";
            }
         }
         if (this._host.itemSelection > 0 && this._host.weapSelection <= 0)
         {
            this._host.stringer = this._host.Pluralize(this._host.iName[this._host.itemSelection]);
         }
         if (this._host.weapSelection > 0 && this._host.itemSelection <= 0)
         {
            this._host.stringer = this._host.Pluralize(this._host.weapName[this._host.weapSelection]);
         }
         if (this._host.itemSelection > 0 && this._host.weapSelection > 0)
         {
            this._host.stringer = this._host.Pluralize(this._host.iName[this._host.itemSelection]) + " and " + this._host.Pluralize(this._host.weapName[this._host.weapSelection]);
         }
         if (this._host.gamMode == 1 && this._host.matchGimmick > 0 && this._host.matchGimmick < 100)
         {
            this._host.stringer = this._host.textGimmick[this._host.matchGimmick];
         }
         if (this._host.gamMode != 1)
         {
            if (this._host.ringShape == 2 && this._host.gamCard != 5)
            {
               this._host.stringer = "6 Sided";
            }
            if (this._host.ringShape == 3)
            {
               this._host.stringer = "Octagon";
            }
            if (this._host.ringShape == 4)
            {
               this._host.stringer = "War Games";
            }
            if (this._host.matchTimeLim > 0 && this._host.matchTimeLim <= this._host.optLength && this._host.matchTeams >= 0 && this._host.matchLegit > 0)
            {
               this._host.stringer = "Race Against Time";
            }
            if (this._host.matchTeams > 0 && this._host.no_wrestlers > 2 && this._host.matchType != 1 && this._host.matchReward != 3)
            {
               if (this._host.matchPreset < 13 || this._host.matchPreset > 17)
               {
                  if (this._host.matchTeams == 2)
                  {
                     this._host.stringer = "Tag Team";
                  }
                  else
                  {
                     this._host.stringer = "Team";
                  }
               }
               if (this._host.no_wrestlers == 3 || this._host.no_wrestlers == 5 || this._host.no_wrestlers == 7 || this._host.no_wrestlers == 9)
               {
                  this._host.stringer = "Handicap";
               }
            }
            if (this._host.no_refs > 1)
            {
               this._host.stringer = "Multiple Referee";
            }
            if (this._host.itemSelection == -1)
            {
               this._host.stringer = "TLC";
            }
            if (this._host.matchPreset > 1)
            {
               if (this._host.matchRules == 0 && this._host.matchCountOuts == 0 && (this._host.itemLayout == 0 || this._host.weapLayout == 0))
               {
                  this._host.stringer = "Hardcore";
               }
            }
            if (this._host.arenaRopes == -1)
            {
               this._host.stringer = "Barbed Wire";
            }
            if (this._host.arenaRopes == 0)
            {
               this._host.stringer = "Ropeless";
            }
            if (this._host.ringShape == 0)
            {
               this._host.stringer = "No Ring";
            }
            if (this._host.ringSize <= 0.5)
            {
               this._host.stringer = "Claustrophobic";
            }
            if (this._host.ringSize >= 1)
            {
               this._host.stringer = "Giant Ring";
            }
            if (this._host.arenaCrowd == 0 && this._host.gamMode != 2 && this._host.matchLegit > 0)
            {
               this._host.stringer = "Empty Arena";
            }
            if (this._host.ringShape == 0 && this._host.arenaShape <= 0)
            {
               this._host.stringer = "Backstage";
            }
            if (this._host.matchInferno > 0)
            {
               this._host.stringer = "Inferno";
            }
            if (this._host.arenaCage > 0)
            {
               this._host.stringer = "Steel Cage";
               if (this._host.arenaRopes == 0)
               {
                  this._host.stringer = "Ropeless Cage";
               }
               if (this._host.ringShape == 2)
               {
                  this._host.stringer = "6 Sides of Steel";
               }
               if (this._host.ringShape == 3)
               {
                  this._host.stringer = "Octagon Cage";
               }
               if (this._host.ringShape == 4)
               {
                  this._host.stringer = "Caged War Games";
               }
            }
            if (this._host.matchTeams < 0)
            {
               this._host.stringer = "Countdown";
            }
            if (this._host.matchReward == 5)
            {
               this._host.stringer = "Hair Vs Hair";
            }
            if (this._host.matchReward == 6)
            {
               this._host.stringer = "Loser Leaves";
            }
         }
         champ = this._host.FindTitleInCast();
         if (this._host.gamMode > 0 && champ > 0 && this._host.fed > 0)
         {
            if (this._host.matchReward < 0)
            {
               this._host.stringer = "Non Title";
            }
            if (this._host.matchReward == 0)
            {
               if (champ >= 1 && champ <= 2)
               {
                  this._host.stringer = this._host.fedBeltName[this._host.fed][champ] + " Championship";
               }
               if (champ == 3)
               {
                  this._host.stringer = "Tag Championship";
               }
            }
         }
         if (this._host.matchReward >= 1 && this._host.matchReward <= 2 && this._host.fed > 0)
         {
            this._host.stringer = this._host.fedBeltName[this._host.fed][this._host.matchReward] + " Championship";
         }
         if (this._host.matchReward == 3)
         {
            this._host.stringer = "Tag Championship";
         }
         if (this._host.matchLegit == 0)
         {
            this._host.stringer = "Sparring";
         }
         if (this._host.gamTutorial > 0)
         {
            this._host.stringer = "";
         }
         return this._host.stringer;
      }

      public function FindTitleInCast():int
      {
         var champ:int = 0;
         var cyc:int = 0;
         var v:int = 0;
         var char:int = 0;
         champ = 0;
         cyc = 0;
         v = 0;
         char = 0;
         for (cyc = 1; cyc <= this._host.no_wrestlers; cyc++)
         {
            char = int(this._host.pChar[cyc]);
            if (this._host.matchTeams <= 0 && this._host.charFed[char] != 7 && this._host.charFed[char] != 8)
            {
               if (char == this._host.fedChamp[this._host.charFed[char]][2] && champ != 1)
               {
                  champ = 2;
               }
               if (char == this._host.fedChamp[this._host.charFed[char]][1])
               {
                  champ = 1;
               }
            }
            if (this._host.matchTeams > 0 && this._host.no_wrestlers == 4 && this._host.charFed[char] <= 6 && this._host.charFed[char] == 9)
            {
               if (char == this._host.fedChamp[this._host.charFed[char]][3])
               {
                  champ = 3;
               }
               if (char == this._host.fedChamp[this._host.charFed[char]][4])
               {
                  champ = 3;
               }
            }
            if (champ > 0)
            {
               for (v = 1; v <= this._host.no_wrestlers; v++)
               {
                  if (this._host.charFed[this._host.pChar[v]] != this._host.charFed[char])
                  {
                     champ = 0;
                  }
               }
            }
         }
         return champ;
      }

      public function DescribeRules(line:int):String
      {
         var context:String = null;
         context = "wrestler";
         if (this._host.matchTeams > 0)
         {
            context = "team";
         }
         if (line == 1)
         {
            if (this._host.matchType == 0)
            {
               this._host.lineA = "This match has no aim and will continue until you choose to leave.";
            }
            if (this._host.matchType == 1 || this._host.matchType == 4)
            {
               if (this._host.matchType == 1)
               {
                  this._host.lineA = "The first " + context + " to ";
               }
               if (this._host.matchType == 4)
               {
                  this._host.lineA = "The LAST " + context + " to ";
               }
               if (this._host.matchPins > 0 && this._host.matchSubs > 0)
               {
                  this._host.lineA += "score a pin or submission will win.";
               }
               if (this._host.matchPins > 0 && this._host.matchSubs == 0)
               {
                  this._host.lineA += "pin their opponent for a count of 3 will win.";
               }
               if (this._host.matchPins == 0 && this._host.matchSubs > 0)
               {
                  this._host.lineA += "score a submission will win.";
               }
               if (this._host.matchPins == 0 && this._host.matchSubs == 0)
               {
                  this._host.lineA += "score a fall will win.";
               }
            }
            if (this._host.matchType == 2)
            {
               this._host.lineA = "The first " + context + " to score 2 falls will win.";
            }
            if (this._host.matchType == 3)
            {
               this._host.lineA = "The " + context + " that scores the most falls in " + this._host.matchTimeLim + " mins will win.";
            }
            if (this._host.matchType == 5)
            {
               if (this._host.matchPins > 0 && this._host.matchSubs > 0)
               {
                  this._host.lineA = "Wrestlers can be eliminated by pin or submission.";
               }
               if (this._host.matchPins > 0 && this._host.matchSubs == 0)
               {
                  this._host.lineA = "Wrestlers can be eliminated by being pinned for a count of 3.";
               }
               if (this._host.matchPins == 0 && this._host.matchSubs > 0)
               {
                  this._host.lineA = "Wrestlers can be eliminated by submission.";
               }
            }
            if (this._host.matchKOs == 1)
            {
               this._host.lineA = "Wrestlers found to have no health will be eliminated.";
            }
            if (this._host.matchKOs == 2)
            {
               this._host.lineA = "Wrestlers who stay down for a count of 10 will be eliminated.";
            }
            if (this._host.matchBlood > 0)
            {
               this._host.lineA = "Wrestlers found to be bleeding will be eliminated.";
            }
            if (this._host.matchSubs > 0 && this._host.matchKOs == 1 && this._host.matchBlood > 0)
            {
               this._host.lineA = "Opponents can be defeated by submission, knock-out, or stoppage.";
            }
            if (this._host.matchSmashes > 0)
            {
               this._host.lineA = "Wrestlers that are smashed through furniture will be eliminated.";
            }
            if (this._host.matchCountOuts == 3)
            {
               this._host.lineA = "Wrestlers that are thrown out to the floor will be eliminated.";
            }
            if (this._host.matchCountOuts == 4)
            {
               this._host.lineA = "The first wrestler to escape to the outside will win.";
            }
            if (this._host.matchPreset == 27)
            {
               if (this._host.matchReward == -1)
               {
                  this._host.lineA = "The first wrestler to climb the ladder and pick up the briefcase wins.";
               }
            }
            if (this._host.matchPreset == 27)
            {
               if (this._host.matchReward >= 1 && this._host.matchReward <= 3)
               {
                  this._host.lineA = "The first wrestler to climb the ladder and pick up the Belt wins.";
               }
            }
            return this._host.lineA;
         }
         if (this._host.matchRules == 0)
         {
            this._host.lineB = "Falls count anywhere and there are no disqualifications.";
         }
         if (this._host.matchRules == 1)
         {
            this._host.lineB = "There are no disqualifications, but falls only count inside the ring.";
         }
         if (this._host.matchRules == 2)
         {
            this._host.lineB = "The action must stay inside the ring, where weapons are illegal.";
         }
         if (this._host.matchFists > 0)
         {
            this._host.lineB = "Grappling is forbidden and only strikes may be used.";
         }
         if (this._host.matchTeams < 0 && this._host.matchTimeLim <= 1)
         {
            this._host.lineB = "A new wrestler will enter the match every minute.";
         }
         if (this._host.matchTeams < 0 && this._host.matchTimeLim > 1)
         {
            this._host.lineB = "A new wrestler will enter the match every " + this._host.matchTimeLim + " minutes.";
         }
         return this._host.lineB;
      }

      public function ManageEntrance(cyc:*):void
      {
         this._host.char = this._host.pChar[cyc];
         var jacketCount:int = int(this._host.GetEntranceGearCount("jacket"));
         var longcoatCount:int = this._host.GetEntranceGearCount("longcoat") + jacketCount;
         var tshirtCount:int = this._host.GetEntranceGearCount("t-shirt") + longcoatCount;
         var championshipCount:int = this._host.GetEntranceGearCount("championship") + tshirtCount;
         var kiltCount:int = this._host.GetEntranceGearCount("kilt") + championshipCount;
         if (this._host.matchEnter == cyc && this._host.matchEnterTim == 0 && this._host.pActive[cyc] == 0 && this._host.matchPromo == 0)
         {
            this._host.Pop(cyc, -1, 1);
            this._host.crowdVol = 1;
            this._host.crowdTarget = 1;
            this._host.PlayCharTheme(this._host.char);
            this._host.titanSetting = this._host.charTitan[this._host.char];
            this._host.pyroSetting = this._host.charPyro[this._host.char];
            if (this._host.matchState == 0)
            {
               this._host.lightSetting = this._host.charLight[this._host.char];
               this._host.titanSetting = this._host.charTitan[this._host.char];
            }
            if (this._host.titanSetting > 0 && this._host.arenaShape > 0)
            {
               this._host.arenaTitan = this._host.titanSetting;
               if (this._host.videoTitan.indexOf(this._host.arenaTitan) !== -1)
               {
                  this._host.material = this._host.pyro.getMaterialByName("Vtitan" + this._host.Dig(this._host.arenaTitan));
                  this._host.material.build();
                  this._host.arena.getChildByName("Titantron").setMaterial(this._host.material);
                  if (this._host.ringShape > 0)
                  {
                     this._host.ring.getChildByName("TitanApron").setMaterial(this._host.material);
                     this._host.ring.getChildByName("TitanPosts").setMaterial(this._host.material);
                  }
               }
               else
               {
                  this._host.material = new Shader3D();
                  this._host.material.filters.push(new TextureMapFilter(new Texture3D("arenas/titans/titan" + this._host.Dig(this._host.arenaTitan) + ".jpg")));
                  this._host.material.enableLights = false;
                  this._host.material.build();
                  this._host.arena.getChildByName("Titantron").setMaterial(this._host.material);
                  if (this._host.ringShape > 0)
                  {
                     this._host.ring.getChildByName("TitanApron").setMaterial(this._host.material);
                     this._host.ring.getChildByName("TitanPosts").setMaterial(this._host.material);
                  }
               }
            }
            this._host.v = this._host.Dig(this._host.charGear[this._host.char]);
            if (this._host.charGear[this._host.char] > 0 && this._host.charGear[this._host.char] <= jacketCount)
            {
               this._host.ApplyTexture(this._host.pModel[cyc].getChildByName("Body_Jacket"), new Texture3D("costumes/entrance gears/jacket" + this._host.Dig(this._host.v) + ".jpg"), 2);
               this._host.ApplyTexture(this._host.pModel[cyc].getChildByName("L_JacketA"), new Texture3D("costumes/entrance gears/jacketleftarm" + this._host.Dig(this._host.v) + ".jpg"), 2);
               this._host.ApplyTexture(this._host.pModel[cyc].getChildByName("L_JacketB"), new Texture3D("costumes/entrance gears/jacketleftarm" + this._host.Dig(this._host.v) + ".jpg"), 2);
               this._host.ApplyTexture(this._host.pModel[cyc].getChildByName("R_JacketA"), new Texture3D("costumes/entrance gears/jacketrightarm" + this._host.Dig(this._host.v) + ".jpg"), 2);
               this._host.ApplyTexture(this._host.pModel[cyc].getChildByName("R_JacketB"), new Texture3D("costumes/entrance gears/jacketrightarm" + this._host.Dig(this._host.v) + ".jpg"), 2);
               this._host.pModel[cyc].getChildByName("Body_Jacket").visible = true;
               this._host.pModel[cyc].getChildByName("L_JacketA").visible = true;
               this._host.pModel[cyc].getChildByName("L_JacketB").visible = true;
               this._host.pModel[cyc].getChildByName("R_JacketA").visible = true;
               this._host.pModel[cyc].getChildByName("R_JacketB").visible = true;
            }
            if (this._host.charGear[this._host.char] > jacketCount && this._host.charGear[this._host.char] <= longcoatCount)
            {
               this._host.ApplyTexture(this._host.pModel[cyc].getChildByName("Body_Coat"), new Texture3D("costumes/entrance gears/longcoat" + this._host.Dig(this._host.v - jacketCount) + ".jpg"), 2);
               this._host.ApplyTexture(this._host.pModel[cyc].getChildByName("L_CoatA"), new Texture3D("costumes/entrance gears/longcoatleftarm" + this._host.Dig(this._host.v - jacketCount) + ".jpg"), 2);
               this._host.ApplyTexture(this._host.pModel[cyc].getChildByName("L_CoatB"), new Texture3D("costumes/entrance gears/longcoatleftarm" + this._host.Dig(this._host.v - jacketCount) + ".jpg"), 2);
               this._host.ApplyTexture(this._host.pModel[cyc].getChildByName("R_CoatA"), new Texture3D("costumes/entrance gears/longcoatrightarm" + this._host.Dig(this._host.v - jacketCount) + ".jpg"), 2);
               this._host.ApplyTexture(this._host.pModel[cyc].getChildByName("R_CoatB"), new Texture3D("costumes/entrance gears/longcoatrightarm" + this._host.Dig(this._host.v - jacketCount) + ".jpg"), 2);
               this._host.pModel[cyc].getChildByName("Body_Coat").visible = true;
               this._host.pModel[cyc].getChildByName("L_CoatA").visible = true;
               this._host.pModel[cyc].getChildByName("L_CoatB").visible = true;
               this._host.pModel[cyc].getChildByName("R_CoatA").visible = true;
               this._host.pModel[cyc].getChildByName("R_CoatB").visible = true;
            }
            if (this._host.charGear[this._host.char] > longcoatCount && this._host.charGear[this._host.char] <= tshirtCount)
            {
               this._host.ApplyTexture(this._host.pModel[cyc].getChildByName("Body_Jacket"), new Texture3D("costumes/entrance gears/t-shirt" + this._host.Dig(this._host.v - longcoatCount) + ".jpg"), 2);
               this._host.pModel[cyc].getChildByName("Body_Jacket").visible = true;
            }
            if (this._host.charGear[this._host.char] > tshirtCount && this._host.charGear[this._host.char] <= championshipCount)
            {
               this._host.ApplyTexture(this._host.pModel[cyc].getChildByName("BeltE"), new Texture3D("costumes/entrance gears/championship" + this._host.Dig(this._host.v - tshirtCount) + ".jpg"), 2);
               this._host.pModel[cyc].getChildByName("BeltE").visible = true;
            }
            if (this._host.charGear[this._host.char] > championshipCount && this._host.charGear[this._host.char] <= kiltCount)
            {
               this._host.ApplyTexture(this._host.pModel[cyc].getChildByName("KiltB"), new Texture3D("costumes/entrance gears/kilt" + this._host.Dig(this._host.v - championshipCount) + ".jpg"), 0);
               this._host.pModel[cyc].getChildByName("KiltB").visible = true;
            }
            this._host.ChangeCageDoors(2);
            this._host.v = 1;
            while (this._host.v <= this._host.no_plays)
            {
               if (this._host.pTeam[this._host.v] == this._host.pTeam[cyc] && this._host.pActive[this._host.v] == 0)
               {
                  this._host.pActive[this._host.v] = 1;
                  this._host.pFoc[this._host.v] = 0;
                  if (this._host.pControl[this._host.v] > 0)
                  {
                     this._host.matchControlTim = 100;
                  }
                  if (this._host.v != cyc)
                  {
                     this._host.pX[this._host.v] = this._host.pX[cyc] + this._host.Rnd(-20, 20);
                     this._host.pZ[this._host.v] = this._host.pZ[cyc] + this._host.Rnd(5, 25);
                  }
                  this._host.pY[this._host.v] = this._host.arenaGround;
                  this._host.pGround[this._host.v] = this._host.arenaGround;
               }
               ++this._host.v;
            }
         }
         if (this._host.matchState > 0 && this._host.matchPromo == 0 && this._host.pRole[cyc] > 1 && this._host.pActive[cyc] == 0)
         {
            this._host.ready = 0;
            if (this._host.matchMins >= this._host.optLength && this._host.char != this._host.cueChar[1] && this._host.char != this._host.cueChar[2] && this._host.char != this._host.cueChar[3])
            {
               if (this._host.Rnd(0, 100000) <= 2)
               {
                  this._host.ready = 1;
               }
            }
            this._host.count = 1;
            while (this._host.count <= 3)
            {
               if (this._host.char == this._host.cueChar[this._host.count])
               {
                  if (this._host.cueMins[this._host.count] > 0 && this._host.matchMins >= this._host.cueMins[this._host.count])
                  {
                     this._host.ready = 1;
                  }
                  if (this._host.cueMins[this._host.count] == 0 && this._host.Rnd(0, 10000) <= 1)
                  {
                     this._host.ready = 1;
                  }
               }
               ++this._host.count;
            }
            if (this._host.ready > 0)
            {
               this._host.pActive[cyc] = 1;
               this._host.PlayCharTheme(this._host.char);
               this._host.pChaosTim[cyc] = 700;
               this._host.pHeat[cyc] = 999;
               do
               {
                  this._host.pFoc[cyc] = this._host.Rnd(0, this._host.no_wrestlers);
               }
               while (this._host.pFoc[cyc] > 0 && this._host.pActive[this._host.pFoc[cyc]] <= 0);

               if (this._host.pFoc[cyc] > 0)
               {
                  this._host.pAgenda[cyc] = 1;
               }
               else
               {
                  this._host.pAgenda[cyc] = 0;
                  this._host.pGoalX[cyc] = this._host.RingCentre(this._host.pX[cyc]);
                  this._host.pGoalZ[cyc] = 0;
               }
               if (this._host.pY[cyc] < this._host.arenaGround)
               {
                  this._host.pY[cyc] = this._host.arenaGround;
                  this._host.pGround[cyc] = this._host.arenaGround;
               }
               if (this._host.pRole[cyc] != 3)
               {
                  this._host.char = this._host.pChar[cyc];
                  this._host.v = 1;
                  while (this._host.v <= this._host.no_wrestlers)
                  {
                     if (this._host.charHeel[this._host.pChar[this._host.v]] == this._host.charHeel[this._host.char])
                     {
                        this._host.pTeam[cyc] = this._host.pTeam[this._host.v];
                     }
                     if (this._host.charHeel[this._host.pChar[this._host.v]] != this._host.charHeel[this._host.char])
                     {
                        if (this._host.pTeam[this._host.v] <= 2)
                        {
                           this._host.pTeam[cyc] = 3 - this._host.pTeam[this._host.v];
                        }
                        else
                        {
                           this._host.pTeam[cyc] = this._host.pTeam[this._host.v] + 1;
                        }
                     }
                     this._host.count = 1;
                     while (this._host.count <= 3)
                     {
                        if (this._host.pChar[this._host.v] == this._host.charRelationship[this._host.char][this._host.count] || this._host.char == this._host.charRelationship[this._host.pChar[this._host.v]][this._host.count])
                        {
                           this._host.pTeam[cyc] = this._host.pTeam[this._host.v];
                        }
                        ++this._host.count;
                     }
                     if (this._host.pChar[this._host.v] == this._host.charRelationship[this._host.char][4] || this._host.char == this._host.charRelationship[this._host.pChar[this._host.v]][4])
                     {
                        if (this._host.pTeam[this._host.v] <= 2)
                        {
                           this._host.pTeam[cyc] = 3 - this._host.pTeam[this._host.v];
                        }
                        else
                        {
                           this._host.pTeam[cyc] = this._host.pTeam[this._host.v] + 1;
                        }
                     }
                     ++this._host.v;
                  }
               }
            }
         }
         if (this._host.pActive[cyc] == 1 && this._host.pZ[cyc] < 300)
         {
            this._host.rangeX = 135;
            this._host.rangeZ = this._host.rangeX;
            if (this._host.arenaShape == 4)
            {
               this._host.rangeX += 76;
            }
            if (this._host.arenaShape <= 0)
            {
               this._host.rangeX = this._host.arenaWidth;
               this._host.rangeZ = this._host.arenaDepth;
            }
            if (this._host.pX[cyc] > 0 - this._host.rangeX && this._host.pX[cyc] < this._host.rangeX && this._host.pZ[cyc] > 0 - this._host.rangeZ && (this._host.pZ[cyc] < this._host.rangeZ || this._host.arenaShape > 0))
            {
               this._host.pActive[cyc] = 2;
               if (cyc == this._host.teamLegal[this._host.pTeam[cyc]] || this._host.matchState > 0)
               {
                  this._host.PostMessage(this._host.charName[this._host.char]);
                  if (this._host.matchTeams > 0 && this._host.pRole[cyc] == 1)
                  {
                     this._host.comText = this._host.FindTeamName(cyc);
                  }
                  this._host.AddTagline(this._host.char);
                  if (this._host.pyroSetting == 1)
                  {
                     this._host.pyro.getChildByName("ramp5 small").visible = true;
                     this._host.pyro.getChildByName("smokeramp13 small").visible = true;
                     this._host.pyro.getChildByName("smokeramp11 small").visible = true;
                     this._host.pyro.getChildByName("ramp9 small").visible = true;
                     this._host.pyro.getChildByName("right1").visible = true;
                     this._host.pyro.getChildByName("left1").visible = true;
                     this._host.pyro.getChildByName("smoke1").visible = true;
                     this._host.pyro.getChildByName("smoke2").visible = true;
                     this._host.ProduceSound(this._host.sPyroA, 0, 0, 1);
                  }
                  if (this._host.pyroSetting == 2)
                  {
                     this._host.ProduceSound(this._host.sPyroA, 0, 0, 1);
                     this._host.pyro.getChildByName("ramp1").visible = true;
                     this._host.pyro.getChildByName("ramp2").visible = true;
                     this._host.pyro.getChildByName("ramp3").visible = true;
                     this._host.pyro.getChildByName("ramp4").visible = true;
                     this._host.pyro.getChildByName("ramp5").visible = true;
                     this._host.pyro.getChildByName("ramp6").visible = true;
                     this._host.pyro.getChildByName("ramp7").visible = true;
                     this._host.pyro.getChildByName("ramp8").visible = true;
                  }
                  if (this._host.pyroSetting == 3)
                  {
                     this._host.pyro.getChildByName("randy").visible = true;
                     this._host.ProduceSound(this._host.sPyroA, 0, 0, 1);
                  }
                  if (this._host.pyroSetting == 4)
                  {
                     this._host.ring.getChildByName("postfire1").visible = true;
                     this._host.ring.getChildByName("postfire2").visible = true;
                     this._host.ring.getChildByName("postfire3").visible = true;
                     this._host.ring.getChildByName("postfire4").visible = true;
                     this._host.ring.getChildByName("smokeringpost1").visible = true;
                     this._host.ring.getChildByName("smokeringpost2").visible = true;
                     this._host.ring.getChildByName("smokeringpost3").visible = true;
                     this._host.ring.getChildByName("smokeringpost4").visible = true;
                     this._host.ProduceSound(this._host.sPyroA, 0, 0, 1);
                  }
                  if (this._host.pyroSetting == 5)
                  {
                     this._host.pyro.getChildByName("fire1").visible = true;
                     this._host.pyro.getChildByName("fire2").visible = true;
                     this._host.pyro.getChildByName("fire3").visible = true;
                     this._host.pyro.getChildByName("fire4").visible = true;
                     this._host.pyro.getChildByName("fire5").visible = true;
                     this._host.pyro.getChildByName("fire6").visible = true;
                     this._host.ProduceSound(this._host.sPyroA, 0, 0, 1);
                  }
                  if (this._host.pyroSetting == 6)
                  {
                     this._host.pyro.getChildByName("smokefog").visible = true;
                  }
                  if (this._host.pyroSetting == 7)
                  {
                     this._host.pyro.getChildByName("codys").visible = true;
                     this._host.pyro.getChildByName("cody1").visible = true;
                     this._host.pyro.getChildByName("cody2").visible = true;
                     this._host.pyro.getChildByName("cody3").visible = true;
                     this._host.pyro.getChildByName("cody4").visible = true;
                     this._host.pyro.getChildByName("cody5").visible = true;
                     this._host.pyro.getChildByName("cody6").visible = true;
                     this._host.ProduceSound(this._host.sPyroA, 0, 0, 1);
                  }
                  if (this._host.pyroSetting == 8)
                  {
                     this._host.pyro.getChildByName("fire1").visible = true;
                     this._host.pyro.getChildByName("fire2").visible = true;
                     this._host.pyro.getChildByName("fire3").visible = true;
                     this._host.pyro.getChildByName("fire4").visible = true;
                     this._host.pyro.getChildByName("fire5").visible = true;
                     this._host.pyro.getChildByName("fire6").visible = true;
                     this._host.pyro.getChildByName("smokefog").visible = true;
                  }
                  if (this._host.pyroSetting == 9)
                  {
                     this._host.pyro.getChildByName("sethfire1").visible = true;
                     this._host.pyro.getChildByName("sethfire2").visible = true;
                     this._host.pyro.getChildByName("sethfire3").visible = true;
                     this._host.pyro.getChildByName("sethfire4").visible = true;
                     this._host.pyro.getChildByName("sethfire5").visible = true;
                     this._host.pyro.getChildByName("sethfire6").visible = true;
                     this._host.pyro.getChildByName("sethfire7").visible = true;
                     this._host.pyro.getChildByName("sethfire8").visible = true;
                     this._host.ProduceSound(this._host.sPyroA, 0, 0, 1);
                  }
                  if (this._host.pyroSetting == 10)
                  {
                     this._host.pyro.getChildByName("lashly1").visible = true;
                     this._host.pyro.getChildByName("lashly2").visible = true;
                     this._host.pyro.getChildByName("lashlys1").visible = true;
                     this._host.pyro.getChildByName("lashlys2").visible = true;
                     this._host.ProduceSound(this._host.sPyroA, 0, 0, 1);
                  }
                  if (this._host.pyroSetting == 11)
                  {
                     this._host.pyro.getChildByName("AJ1").visible = true;
                     this._host.pyro.getChildByName("AJ2").visible = true;
                     this._host.pyro.getChildByName("AJ3").visible = true;
                     this._host.pyro.getChildByName("AJ4").visible = true;
                     this._host.pyro.getChildByName("AJ5").visible = true;
                     this._host.pyro.getChildByName("AJ6").visible = true;
                     this._host.pyro.getChildByName("AJ7").visible = true;
                     this._host.pyro.getChildByName("AJ8").visible = true;
                     this._host.ProduceSound(this._host.sPyroA, 0, 0, 1);
                  }
                  if (this._host.pyroSetting > 11)
                  {
                     this._host.pyro.getChildByName("smokeside1").visible = true;
                     this._host.pyro.getChildByName("smokeside2").visible = true;
                     this._host.pyro.getChildByName("smokeside3").visible = true;
                     this._host.pyro.getChildByName("smokeside4").visible = true;
                     if (this._host.pyroSetting == 12)
                     {
                        this._host.pyro.getChildByName("yellow1").visible = true;
                        this._host.pyro.getChildByName("yellow2").visible = true;
                        this._host.pyro.getChildByName("yellow3").visible = true;
                        this._host.pyro.getChildByName("yellow4").visible = true;
                     }
                     if (this._host.pyroSetting == 13)
                     {
                        this._host.pyro.getChildByName("pink1").visible = true;
                        this._host.pyro.getChildByName("pink2").visible = true;
                        this._host.pyro.getChildByName("pink3").visible = true;
                        this._host.pyro.getChildByName("pink4").visible = true;
                     }
                     if (this._host.pyroSetting == 14)
                     {
                        this._host.pyro.getChildByName("green1").visible = true;
                        this._host.pyro.getChildByName("green2").visible = true;
                        this._host.pyro.getChildByName("green3").visible = true;
                        this._host.pyro.getChildByName("green4").visible = true;
                     }
                     if (this._host.pyroSetting == 15)
                     {
                        this._host.pyro.getChildByName("red1").visible = true;
                        this._host.pyro.getChildByName("red2").visible = true;
                        this._host.pyro.getChildByName("red3").visible = true;
                        this._host.pyro.getChildByName("red4").visible = true;
                     }
                     if (this._host.pyroSetting == 16)
                     {
                        this._host.pyro.getChildByName("blue1").visible = true;
                        this._host.pyro.getChildByName("blue2").visible = true;
                        this._host.pyro.getChildByName("blue3").visible = true;
                        this._host.pyro.getChildByName("blue4").visible = true;
                     }
                     this._host.ProduceSound(this._host.sPyroA, 0, 0, 1);
                  }
               }
               this._host.Pop(cyc, 0, 1);
               this._host.crowdVol = 1;
               this._host.crowdTarget = 1;
               if (this._host.matchState > 0)
               {
                  this._host.entScore += this._host.pPop[cyc] * 2;
               }
               if (this._host.matchState == 0 && this._host.pControl[cyc] == 0)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAnimTim[cyc] = 0 - this._host.Rnd(0, 20);
               }
               if (this._host.matchState == 0 && cyc != this._host.matchEnter)
               {
                  this._host.pSatisfied[cyc] = 10 - this._host.pAnimTim[cyc] + this._host.Rnd(0, 30);
               }
               this._host.TriggerTaunt(cyc, this._host.tauntStandard[this._host.charTaunt[this._host.pChar[cyc]][1]]);
               if (this._host.matchState != 0)
               {
                  this._host.TempFocus(cyc, 25);
               }
               if (cyc == this._host.matchEnter || this._host.matchState != 0)
               {
                  this._host.pFoc[cyc] == this._host.NearestOpponent(cyc);
               }
               if (this._host.pControl[cyc] == 0 && this._host.ringShape > 0)
               {
                  this._host.range = 30 * this._host.ringSize;
                  do
                  {
                     this._host.pGoalX[cyc] = this._host.Rnd(0 - this._host.range, this._host.range);
                     this._host.pGoalZ[cyc] = this._host.Rnd(0 - this._host.range, this._host.range);
                  }
                  while (this._host.InsideRing(this._host.pGoalX[cyc], this._host.pGoalZ[cyc], -23) == 0);

                  this._host.pAgenda[cyc] = 0;
               }
               if (cyc == this._host.matchPlayer && this._host.matchStartPromo == 101 && this._host.matchPromo == 0)
               {
                  this._host.TriggerPromo(this._host.matchStartPromo);
                  this._host.promoTim = -20;
                  this._host.matchStartPromo = 0;
               }
               if (this._host.matchState > 0)
               {
                  if (this._host.pRole[cyc] == 3 && this._host.Rnd(0, 1) == 0)
                  {
                     this._host.TriggerPromo(301);
                     this._host.promoActor[1] = cyc;
                     if (this._host.no_refs < 1)
                     {
                        this._host.no_refs = 1;
                     }
                  }
               }
            }
         }
         if (this._host.pActive[cyc] >= 2 && this._host.pActive[cyc] < 100)
         {
            if (this._host.pGround[cyc] == this._host.ringGround || this._host.ringShape == 0)
            {
               this._host.pActive[cyc] += 1;
            }
         }
         if (this._host.matchTeams == 2 && this._host.pRole[cyc] == 1 && this._host.pActive[cyc] >= 100)
         {
            if (cyc == this._host.teamLegal[this._host.pTeam[cyc]])
            {
               this._host.pActive[cyc] += 1;
            }
         }
         if (this._host.matchEnter == cyc)
         {
            if (this._host.matchPromo == 0 && this._host.pActive[cyc] > 1 && this._host.pActive[cyc] < 100)
            {
               if (this._host.cSkip > 0 || this._host.cExit > 0)
               {
                  this._host.ProduceSound(this._host.sSwing, 0, 0, 0.5);
                  this._host.v = 1;
                  while (this._host.v <= this._host.no_plays)
                  {
                     if (this._host.pActive[this._host.v] > 0 && this._host.pTeam[this._host.v] == this._host.pTeam[cyc] && this._host.pRole[this._host.v] == 1)
                     {
                        while (this._host.ringShape > 0 && this._host.InsideRing(this._host.pX[this._host.v], this._host.pZ[this._host.v], -23) == 0)
                        {
                           this._host.range = 60 * this._host.ringSize;
                           this._host.pX[this._host.v] = this._host.Rnd(0 - this._host.range, this._host.range);
                           this._host.pZ[this._host.v] = this._host.Rnd(0 - this._host.range, this._host.range);
                           if (this._host.ringShape == 4)
                           {
                              if (this._host.matchTeams > 0)
                              {
                                 if (this._host.pTeam[this._host.v] == 1)
                                 {
                                    this._host.pX[this._host.v] -= 77 * this._host.ringSize;
                                 }
                                 else
                                 {
                                    this._host.pX[this._host.v] += 77 * this._host.ringSize;
                                 }
                              }
                              else if (this._host.Rnd(0, 1) == 0)
                              {
                                 this._host.pX[this._host.v] -= 77 * this._host.ringSize;
                              }
                              else
                              {
                                 this._host.pX[this._host.v] += 77 * this._host.ringSize;
                              }
                           }
                           else
                           {
                              if (this._host.matchTeams > 0 && this._host.pTeam[this._host.v] == 1)
                              {
                                 this._host.pX[this._host.v] = this._host.Rnd(0 - this._host.range, 0);
                                 this._host.pZ[this._host.v] = this._host.Rnd(0 - this._host.range, 0);
                              }
                              if (this._host.matchTeams > 0 && this._host.pTeam[this._host.v] == 2)
                              {
                                 this._host.pX[this._host.v] = this._host.Rnd(0, this._host.range);
                                 this._host.pZ[this._host.v] = this._host.Rnd(0, this._host.range);
                              }
                           }
                           this._host.pGoalX[this._host.v] = this._host.pX[this._host.v];
                           this._host.pGoalZ[this._host.v] = this._host.pZ[this._host.v];
                           this._host.pTX[this._host.v] = this._host.pX[this._host.v];
                           this._host.pTZ[this._host.v] = this._host.pZ[this._host.v];
                           this._host.pOldX[this._host.v] = this._host.pX[this._host.v];
                           this._host.pOldZ[this._host.v] = this._host.pZ[this._host.v];
                           this._host.pY[this._host.v] = this._host.ringGround;
                           this._host.pGround[this._host.v] = this._host.pY[this._host.v];
                           this._host.pPlatform[this._host.v] = 0;
                           this._host.ChangeAnim(this._host.v, 0);
                        }
                        this._host.pActive[this._host.v] = 100;
                     }
                     ++this._host.v;
                  }
               }
            }
            if (this._host.pActive[cyc] < 100 && this._host.pZ[cyc] < 150)
            {
               this._host.rangeX = 135;
               this._host.rangeZ = this._host.rangeX;
               this._host.pyro.getChildByName("right1").visible = false;
               this._host.pyro.getChildByName("smoke1").visible = false;
               this._host.pyro.getChildByName("ramp1").visible = false;
               this._host.pyro.getChildByName("ramp2").visible = false;
               this._host.pyro.getChildByName("ramp3").visible = false;
               this._host.pyro.getChildByName("ramp4").visible = false;
               this._host.pyro.getChildByName("ramp5").visible = false;
               this._host.pyro.getChildByName("ramp6").visible = false;
               this._host.pyro.getChildByName("ramp7").visible = false;
               this._host.pyro.getChildByName("ramp8").visible = false;
               this._host.pyro.getChildByName("left1").visible = false;
               this._host.pyro.getChildByName("smoke2").visible = false;
               this._host.pyro.getChildByName("randy").visible = false;
               this._host.pyro.getChildByName("ramp5 small").visible = false;
               this._host.pyro.getChildByName("ramp9 small").visible = false;
               this._host.pyro.getChildByName("lashly1").visible = false;
               this._host.pyro.getChildByName("lashly2").visible = false;
               this._host.pyro.getChildByName("lashlys1").visible = false;
               this._host.pyro.getChildByName("lashlys2").visible = false;
               this._host.pyro.getChildByName("AJ1").visible = false;
               this._host.pyro.getChildByName("AJ2").visible = false;
               this._host.pyro.getChildByName("AJ3").visible = false;
               this._host.pyro.getChildByName("AJ4").visible = false;
               this._host.pyro.getChildByName("AJ5").visible = false;
               this._host.pyro.getChildByName("AJ6").visible = false;
               this._host.pyro.getChildByName("AJ7").visible = false;
               this._host.pyro.getChildByName("AJ8").visible = false;
               this._host.pyro.getChildByName("smokeside1").visible = false;
               this._host.pyro.getChildByName("smokeside2").visible = false;
               this._host.pyro.getChildByName("smokeside3").visible = false;
               this._host.pyro.getChildByName("smokeside4").visible = false;
               this._host.pyro.getChildByName("pink1").visible = false;
               this._host.pyro.getChildByName("pink2").visible = false;
               this._host.pyro.getChildByName("pink3").visible = false;
               this._host.pyro.getChildByName("pink4").visible = false;
               this._host.pyro.getChildByName("yellow1").visible = false;
               this._host.pyro.getChildByName("yellow2").visible = false;
               this._host.pyro.getChildByName("yellow3").visible = false;
               this._host.pyro.getChildByName("yellow4").visible = false;
               this._host.pyro.getChildByName("green1").visible = false;
               this._host.pyro.getChildByName("green2").visible = false;
               this._host.pyro.getChildByName("green3").visible = false;
               this._host.pyro.getChildByName("green4").visible = false;
               this._host.pyro.getChildByName("red1").visible = false;
               this._host.pyro.getChildByName("red2").visible = false;
               this._host.pyro.getChildByName("red3").visible = false;
               this._host.pyro.getChildByName("red4").visible = false;
               this._host.pyro.getChildByName("blue1").visible = false;
               this._host.pyro.getChildByName("blue2").visible = false;
               this._host.pyro.getChildByName("blue3").visible = false;
               this._host.pyro.getChildByName("blue4").visible = false;
               this._host.pyro.getChildByName("sethfire1").visible = false;
               this._host.pyro.getChildByName("sethfire2").visible = false;
               this._host.pyro.getChildByName("sethfire3").visible = false;
               this._host.pyro.getChildByName("sethfire4").visible = false;
               this._host.pyro.getChildByName("sethfire5").visible = false;
               this._host.pyro.getChildByName("sethfire6").visible = false;
               this._host.pyro.getChildByName("sethfire7").visible = false;
               this._host.pyro.getChildByName("sethfire8").visible = false;
            }
            if (this._host.pActive[cyc] > 50 && this._host.chThemePlaying != 0)
            {
               if (this._host.chThemeVol > 0)
               {
                  this._host.chThemeVol -= 0.02;
               }
               this._host.ChangeMusicVol(this._host.chThemeVol);
            }
            if (this._host.pActive[cyc] >= 100 && this._host.charGear[this._host.char] > 0 && this._host.charGear[this._host.char] <= jacketCount)
            {
               this._host.pModel[cyc].getChildByName("Body_Jacket").visible = false;
               this._host.pModel[cyc].getChildByName("L_JacketA").visible = false;
               this._host.pModel[cyc].getChildByName("L_JacketB").visible = false;
               this._host.pModel[cyc].getChildByName("R_JacketA").visible = false;
               this._host.pModel[cyc].getChildByName("R_JacketB").visible = false;
            }
            if (this._host.pActive[cyc] >= 100 && this._host.charGear[this._host.char] > jacketCount && this._host.charGear[this._host.char] <= longcoatCount)
            {
               this._host.pModel[cyc].getChildByName("Body_Coat").visible = false;
               this._host.pModel[cyc].getChildByName("L_CoatA").visible = false;
               this._host.pModel[cyc].getChildByName("L_CoatB").visible = false;
               this._host.pModel[cyc].getChildByName("R_CoatA").visible = false;
               this._host.pModel[cyc].getChildByName("R_CoatB").visible = false;
            }
            if (this._host.pActive[cyc] >= 100 && this._host.charGear[this._host.char] > longcoatCount && this._host.charGear[this._host.char] <= tshirtCount)
            {
               this._host.pModel[cyc].getChildByName("Body_Jacket").visible = false;
            }
            if (this._host.pActive[cyc] >= 100 && this._host.charGear[this._host.char] > tshirtCount && this._host.charGear[this._host.char] <= championshipCount)
            {
               this._host.pModel[cyc].getChildByName("BeltE").visible = false;
            }
            if (this._host.pActive[cyc] >= 100 && this._host.charGear[this._host.char] > championshipCount && this._host.charGear[this._host.char] <= kiltCount)
            {
               this._host.pModel[cyc].getChildByName("KiltB").visible = false;
            }
            if (this._host.pActive[cyc] >= 100)
            {
               this._host.StopTheme();
               this._host.lightSetting = this._host.arenaLighting;
               this._host.titanSetting = 0;
               this._host.pyroSetting = 0;
               this._host.pyro.getChildByName("fire1").visible = false;
               this._host.pyro.getChildByName("fire2").visible = false;
               this._host.pyro.getChildByName("fire3").visible = false;
               this._host.pyro.getChildByName("fire4").visible = false;
               this._host.pyro.getChildByName("fire5").visible = false;
               this._host.pyro.getChildByName("fire6").visible = false;
               this._host.ring.getChildByName("smokeringpost1").visible = false;
               this._host.ring.getChildByName("smokeringpost2").visible = false;
               this._host.ring.getChildByName("smokeringpost3").visible = false;
               this._host.ring.getChildByName("smokeringpost4").visible = false;
               this._host.ring.getChildByName("postfire1").visible = false;
               this._host.ring.getChildByName("postfire2").visible = false;
               this._host.ring.getChildByName("postfire3").visible = false;
               this._host.ring.getChildByName("postfire4").visible = false;
               this._host.pyro.getChildByName("smokefog").visible = false;
               this._host.pyro.getChildByName("codys").visible = false;
               this._host.pyro.getChildByName("cody1").visible = false;
               this._host.pyro.getChildByName("cody2").visible = false;
               this._host.pyro.getChildByName("cody3").visible = false;
               this._host.pyro.getChildByName("cody4").visible = false;
               this._host.pyro.getChildByName("cody5").visible = false;
               this._host.pyro.getChildByName("cody6").visible = false;
               this._host.matchEnter = 0;
               this._host.matchEnterTim = 50;
               if (this._host.comTim > 0 && this._host.comTim < 100)
               {
                  this._host.comTim = 100;
               }
               if (this._host.matchStartPromo == 15)
               {
                  if (cyc == 2 || this._host.matchTeams > 0 && this._host.pTeam[cyc] == 2)
                  {
                     this._host.TriggerPromo(this._host.matchStartPromo);
                     this._host.matchStartPromo = 0;
                  }
               }
            }
         }
      }

      public function ManageMatch():void
      {
         var ready:int = 0;
         var cyc:int = 0;
         if (this._host.matchEnterTim > 0)
         {
            --this._host.matchEnterTim;
         }
         if (this._host.matchBellTim > 0)
         {
            --this._host.matchBellTim;
         }
         if (this._host.matchDeclareTim > 0)
         {
            --this._host.matchDeclareTim;
         }
         if (this._host.matchState > 0)
         {
            this._host.GetSmartAI().sanitizeFrozenWrestlers();
            this._host.GetHeavyFurniture().tickMatch();
            if (this._host.matchPreset == 27)
            {
               this._host.GetLadderAI().updateSnapshot();
            }
            this._host.arena.getChildByName("Titantron").visible = false;
            if (this._host.ringShape > 0)
            {
               this._host.ring.getChildByName("TitanApron").visible = false;
               this._host.ring.getChildByName("TitanPosts").visible = false;
            }
         }
         if (this._host.matchEnter > 0)
         {
            this._host.arena.getChildByName("Titantron").visible = true;
            if (this._host.GetArenaType() == 1)
            {
               if (this._host.ringShape > 0)
               {
                  this._host.ring.getChildByName("TitanApron").visible = true;
                  this._host.ring.getChildByName("TitanPosts").visible = true;
               }
            }
         }
         if (this._host.matchState > 0 && this._host.matchPromo == 0)
         {
            ++this._host.matchClock;
            if (this._host.matchTeams < 0 && this._host.matchActive <= 1 && this._host.matchEnter == 0)
            {
               this._host.matchClock = 99;
            }
            if (this._host.matchClock >= 15)
            {
               ++this._host.matchSecs;
               this._host.matchClock = 0;
            }
            if (this._host.matchSecs >= 60)
            {
               ++this._host.matchMins;
               this._host.matchSecs = 0;
               if (this._host.matchTimeLim > 5 && this._host.matchMins == this._host.matchTimeLim - 5)
               {
                  this._host.PostMessage("5 minutes remaining...");
               }
               if (this._host.matchTimeLim > 1 && this._host.matchMins == this._host.matchTimeLim - 1)
               {
                  this._host.PostMessage("One minute remaining!");
               }
            }
            if (this._host.matchTimeLim > 0 && this._host.matchMins >= this._host.matchTimeLim)
            {
               this._host.matchMins = this._host.matchTimeLim;
               this._host.matchSecs = 0;
            }
         }
         this._host.cSkip = 0;
         if (this._host.gSkip != null)
         {
            if (this._host.matchEnter > 0 && this._host.matchEnterTim > 2 || this._host.matchEnter > 0 && this._host.matchPromo == 0 && this._host.pActive[this._host.matchEnter] > 1 && this._host.pActive[this._host.matchEnter] < 100 && this._host.pActive[this._host.matchPlayer] == 0)
            {
               if (this._host.gSkip.alpha < 0.25)
               {
                  this._host.gSkip.alpha += 0.01;
               }
               if (this._host.cClick > 0 && this._host.gSkip.alpha >= 0.05)
               {
                  if (this._host.GetDistance(this._host.mouseX, this._host.mouseY, this._host.gSkip.x, this._host.gSkip.y) < 30 * this._host.resX)
                  {
                     this._host.gSkip.alpha = 0;
                     this._host.cSkip = 1;
                  }
               }
            }
            else
            {
               this._host.gSkip.alpha = 0;
            }
         }
         if ((this._host.cSkip > 0 || this._host.cExit > 0) && this._host.matchEnterTim > 2)
         {
            this._host.matchEnterTim /= 2;
         }
         if (this._host.matchState == 0 && this._host.matchEnter == 0)
         {
            if (this._host.matchTeams < 0)
            {
               this._host.matchEnter = 1;
               while (this._host.matchEnter < this._host.no_wrestlers && this._host.pActive[this._host.matchEnter] > 0)
               {
                  ++this._host.matchEnter;
               }
               if (this._host.matchEnter > 2)
               {
                  this._host.matchEnter = 0;
               }
            }
            else
            {
               this._host.matchEnter = this._host.no_wrestlers;
               while (this._host.matchEnter > 0 && this._host.pActive[this._host.matchEnter] > 0)
               {
                  --this._host.matchEnter;
               }
            }
            if (this._host.matchEnter > 0 && this._host.matchTeams > 0)
            {
               this._host.matchEnter = this._host.teamLegal[this._host.pTeam[this._host.matchEnter]];
            }
            if (this._host.matchEnter > 0 && this._host.matchEnterTim < 25)
            {
               this._host.matchEnterTim = 25;
            }
         }
         if (this._host.matchState > 0 && this._host.matchTeams < 0 && this._host.matchMins >= this._host.matchTimeLim && this._host.matchPromo == 0)
         {
            this._host.matchEnter = 0;
            this._host.its = 0;
            this._host.v = 1;
            while (this._host.v <= this._host.no_wrestlers)
            {
               if (this._host.matchEnter == 0 && this._host.pActive[this._host.v] == 0)
               {
                  this._host.matchEnter = this._host.v;
               }
               ++this._host.v;
            }
            if (this._host.matchEnter > 0)
            {
               this._host.ProduceSound(this._host.sBuzzer, 0, 0, 1);
               this._host.Pop(0, -1, 1);
               this._host.crowdTarget = 1;
               this._host.v = 1;
               while (this._host.v <= this._host.no_wrestlers)
               {
                  if (this._host.pControl[this._host.matchEnter] == 0 && this._host.pControl[this._host.v] > 0 && this._host.pEliminated[this._host.v] > 0 && this._host.gamMode != 1)
                  {
                     this._host.pControl[this._host.matchEnter] = this._host.pControl[this._host.v];
                     this._host.pGamepad[this._host.matchEnter] = this._host.pGamepad[this._host.v];
                     this._host.pControl[this._host.v] = 0;
                     this._host.pGamepad[this._host.v] = 0;
                     if (this._host.v == this._host.matchPlayer)
                     {
                        this._host.matchPlayer = this._host.matchEnter;
                        this._host.meterFoc[1] = this._host.matchPlayer;
                     }
                  }
                  ++this._host.v;
               }
               if (this._host.matchEnterTim < 25)
               {
                  this._host.matchEnterTim = 25;
               }
               this._host.matchMins = 0;
               this._host.matchSecs = 0;
               this._host.matchClock = 0;
            }
            if (this._host.matchEnter == 0 || this._host.matchEnter >= this._host.no_wrestlers)
            {
               this._host.matchTeams = 0;
               this._host.matchMins = (this._host.no_wrestlers - 2) * this._host.matchTimeLim;
               this._host.matchTimeLim = 0;
            }
         }
         if (this._host.matchState > 0)
         {
            if (this._host.matchTeams == 2)
            {
               this._host.randy = this._host.Rnd(0, 150);
               if (this._host.randy <= 1)
               {
                  if (this._host.pGround[this._host.teamLegal[1]] == this._host.arenaGround && this._host.pGround[this._host.teamLegal[2]] == this._host.arenaGround)
                  {
                     if (this._host.pOutCount[this._host.teamLegal[1]] > 0 && this._host.pOutCount[this._host.teamLegal[2]] > 0 || this._host.matchCountOuts == 0)
                     {
                        this._host.CauseChaos(100);
                     }
                  }
               }
            }
            if (this._host.matchRemaining > 0)
            {
               if (this._host.matchTeams <= 0 && this._host.matchRemaining == 1)
               {
                  this._host.EndMatch(this._host.matchSurvivor);
               }
               if (this._host.matchTeams == 1 && this._host.teamSize[2] == 0)
               {
                  if (this._host.matchScorer > 0 && this._host.pTeam[this._host.matchScorer] == 1)
                  {
                     this._host.EndMatch(this._host.matchScorer);
                  }
                  else
                  {
                     this._host.EndMatch(this._host.matchSurvivor);
                  }
               }
               if (this._host.matchTeams == 1 && this._host.teamSize[1] == 0)
               {
                  if (this._host.matchScorer > 0 && this._host.pTeam[this._host.matchScorer] == 2)
                  {
                     this._host.EndMatch(this._host.matchScorer);
                  }
                  else
                  {
                     this._host.EndMatch(this._host.matchSurvivor);
                  }
               }
               if (this._host.matchTeams == 2 && this._host.teamSize[2] == 0)
               {
                  this._host.EndMatch(this._host.teamLegal[1]);
               }
               if (this._host.matchTeams == 2 && this._host.teamSize[1] == 0)
               {
                  this._host.EndMatch(this._host.teamLegal[2]);
               }
            }
            else
            {
               this._host.EndMatch(0);
            }
            if (this._host.matchType >= 2 && this._host.matchType <= 4)
            {
               if (this._host.matchTimeLim > 0 && this._host.matchMins >= this._host.matchTimeLim && this._host.matchLeader > 0)
               {
                  this._host.EndMatch(this._host.matchLeader);
               }
            }
            if (this._host.matchState > 0 && this._host.matchTeams >= 0 && this._host.matchTimeLim > 0 && this._host.matchMins >= this._host.matchTimeLim)
            {
               this._host.matchWinStyle = 0;
               this._host.EndMatch(0);
            }
            if (this._host.optDevice <= 1 && this._host.cExit > 0 && this._host.matchEnter == 0 && this._host.matchPromo == 0 && this._host.go == 0)
            {
               this._host.EndMatch(0);
               this._host.entScore /= 2;
               if (this._host.gamMode == 1)
               {
                  if (this._host.pEliminated[this._host.matchPlayer] > 0)
                  {
                     this._host.matchWinStyle = 6;
                  }
                  else
                  {
                     this._host.matchWinStyle = 0;
                  }
                  if (this._host.matchType > 0)
                  {
                     if (this._host.matchLoser == 0 || this._host.pEliminated[this._host.matchPlayer] == 0)
                     {
                        this._host.matchLoser = this._host.matchPlayer;
                     }
                     do
                     {
                        this._host.matchWinner = this._host.Rnd(1, this._host.no_wrestlers);
                     }
                     while (this._host.pEliminated[this._host.matchWinner] > 0 || this._host.pTeam[this._host.matchWinner] == this._host.pTeam[this._host.matchPlayer]);

                  }
               }
            }
         }
         if (this._host.matchState == 0 && this._host.matchEnter == 0 && this._host.matchEnterTim == 0 && this._host.matchPromo == 0)
         {
            if (this._host.matchStartPromo > 0 && this._host.matchPromo == 0)
            {
               this._host.TriggerPromo(this._host.matchStartPromo);
               this._host.matchStartPromo = 0;
            }
            if (this._host.matchPromo == 0)
            {
               ready = 1;
               if (this._host.ringShape > 0)
               {
                  this._host.v = 1;
                  while (this._host.v <= this._host.no_plays)
                  {
                     if (this._host.LegalMan(this._host.v))
                     {
                        if (this._host.pGround[this._host.v] != this._host.ringGround || this._host.pPlatform[this._host.v] >= 31 && this._host.pPlatform[this._host.v] <= 48)
                        {
                           if (this._host.matchTeams >= 0 || this._host.v <= 2)
                           {
                              if (this._host.pControl[this._host.v] == 0)
                              {
                                 this._host.pAgenda[this._host.v] = 0;
                                 this._host.pOldAgenda[this._host.v] = 0;
                                 while (this._host.ringShape > 0 && this._host.InsideRing(this._host.pGoalX[this._host.v], this._host.pGoalZ[this._host.v], -23) == 0)
                                 {
                                    this._host.range = 60 * this._host.ringSize;
                                    this._host.pGoalX[this._host.v] = this._host.Rnd(-this._host.range, this._host.range);
                                    this._host.pGoalZ[this._host.v] = this._host.Rnd(-this._host.range, this._host.range);
                                    if (this._host.ringShape == 4)
                                    {
                                       if (this._host.Rnd(0, 1) == 0)
                                       {
                                          this._host.pGoalX[this._host.v] -= 77 * this._host.ringSize;
                                       }
                                       else
                                       {
                                          this._host.pGoalX[this._host.v] += 77 * this._host.ringSize;
                                       }
                                    }
                                 }
                              }
                              ready = 0;
                           }
                        }
                     }
                     ++this._host.v;
                  }
               }
               if (ready > 0)
               {
                  if (this._host.matchPreset > 1)
                  {
                     this._host.ProduceSound(this._host.sBell, 0, 0, 1);
                     this._host.matchBellTim = 10;
                     this._host.Pop(0, -1, 1);
                     this._host.Pop(0, -2, 0);
                  }
                  this._host.CauseChaos(100);
                  this._host.matchControlTim = 100;
                  this._host.v = 1;
                  while (this._host.v <= this._host.no_plays)
                  {
                     if (this._host.pRole[this._host.v] == 1)
                     {
                        this._host.pFoc[this._host.v] = this._host.NearestOpponent(this._host.v);
                        this._host.pAgenda[this._host.v] = 1;
                        if (this._host.matchTeams == 2 && this._host.LegalMan(this._host.v))
                        {
                           this._host.pFoc[this._host.v] = this._host.teamLegal[3 - this._host.pTeam[this._host.v]];
                        }
                        if (this._host.matchRules >= 2 && this._host.pHolding[this._host.v] > 0)
                        {
                           if (this._host.weapWear[this._host.pHolding[this._host.v]] == 0)
                           {
                              this._host.DropWeapon(this._host.v, -1);
                           }
                        }
                     }
                     if (this._host.pRole[this._host.v] == 3)
                     {
                        this._host.pReaction[this._host.v] = -18;
                        this._host.pFoc[this._host.v] = this._host.Rnd(1, this._host.no_wrestlers);
                     }
                     ++this._host.v;
                  }
                  this._host.matchState = 1;
                  this._host.ChangeCageDoors(1);
                  if (this._host.matchRated > 0 && this._host.gamMode == 2 && this._host.gamSchedule[this._host.gamDate] == 4)
                  {
                     this._host.entDisplay = 0;
                  }
                  if (this._host.matchRated > 0)
                  {
                     this._host.ToggleRatingsDisplay(this._host.entDisplay);
                  }
               }
            }
         }
         if (this._host.optControl > 0 && this._host.gamMode != 1 && this._host.matchState > 0 && this._host.matchActive > 2 && this._host.matchTeams == 0 && this._host.optTagControl == 0)
         {
            cyc = 1;
            while (cyc <= this._host.no_wrestlers)
            {
               if (this._host.pControl[cyc] > 0 && this._host.pEliminated[cyc] > 0 && this._host.pEliminatedTim[cyc] > 25)
               {
                  trace("Finding new player for eliminated P" + cyc);
                  this._host.ControlNewPlayer(cyc, 0, 1);
                  this._host.matchControlTim = 100;
               }
               cyc++;
            }
         }
         if (this._host.matchState > 0)
         {
            if (this._host.matchType != 4)
            {
               this._host.matchLeader = 0;
               this._host.matchHi = 0;
            }
            this._host.matchRemaining = 0;
            this._host.matchActive = 0;
            this._host.matchSurvivor = 0;
            if (this._host.matchTeams > 0)
            {
               this._host.teamSize[1] = 0;
               this._host.teamSize[2] = 0;
            }
         }
      }

      public function PersonalScoreKeeping(cyc:int):void
      {
         if (this._host.pChaosTim[cyc] > 0)
         {
            this._host.pChaosTim[cyc] = this._host.pChaosTim[cyc] - 1;
         }
         if (this._host.pEliminated[cyc] > 0)
         {
            this._host.pEliminatedTim[cyc] += 1;
         }
         if (this._host.matchState > 0 && this._host.pRole[cyc] == 1 && this._host.pEliminated[cyc] == 0)
         {
            if (this._host.pChecked[cyc] > 0)
            {
               if (this._host.RefViable(cyc) == 0)
               {
                  this._host.pChecked[cyc] = 0;
               }
            }
            if (this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2)
            {
               if (this._host.pOutCount[cyc] > 0 && this._host.pOutCount[cyc] < 10)
               {
                  if (this._host.pGround[cyc] == this._host.ringGround)
                  {
                     if (this._host.matchKOs < 2)
                     {
                        if (this._host.pOutCount[cyc] >= 8)
                        {
                           this._host.Pop(cyc, -1, 1);
                           this._host.entScore += this._host.pPop[cyc] * (this._host.pOutCount[cyc] - 6);
                        }
                        this._host.pOutCount[cyc] = 0;
                     }
                     if (this._host.matchKOs == 2)
                     {
                        this._host.viable = this._host.RefViable(cyc);
                        if (this._host.viable != 3 && this._host.viable != 13)
                        {
                           if (this._host.pOutCount[cyc] == 8)
                           {
                              this._host.Pop(cyc, -1, 0);
                              this._host.entScore += this._host.pPop[cyc];
                           }
                           if (this._host.pOutCount[cyc] >= 9)
                           {
                              this._host.Pop(cyc, -1, 1);
                              this._host.entScore += this._host.pPop[cyc] * 4;
                           }
                           this._host.pOutCount[cyc] = 0;
                        }
                     }
                  }
               }
            }
            if (this._host.matchKOs == 2)
            {
               this._host.viable = this._host.RefViable(cyc);
               if (this._host.viable != 3 && this._host.viable != 13 && this._host.viable != 5 && this._host.viable != 15)
               {
                  this._host.pOutCount[cyc] = 0;
               }
            }
            this._host.AutoRef(cyc);
            if (this._host.matchType == 1 && this._host.pFalls[cyc] > 0)
            {
               this._host.EndMatch(cyc);
            }
            if (this._host.matchType >= 2 && this._host.matchType <= 3)
            {
               if (this._host.matchTeams > 0)
               {
                  if (this._host.teamFalls[this._host.pTeam[cyc]] > this._host.matchHi)
                  {
                     this._host.matchLeader = cyc;
                     this._host.matchHi = this._host.teamFalls[this._host.pTeam[cyc]];
                  }
                  if (this._host.pTeam[this._host.matchLeader] != this._host.pTeam[cyc] && this._host.teamFalls[this._host.pTeam[cyc]] == this._host.teamFalls[this._host.pTeam[this._host.matchLeader]])
                  {
                     this._host.matchLeader = 0;
                  }
                  if (this._host.matchType == 2 && this._host.teamFalls[this._host.pTeam[cyc]] >= 2)
                  {
                     this._host.EndMatch(cyc);
                  }
               }
               else
               {
                  if (this._host.pFalls[cyc] > this._host.matchHi)
                  {
                     this._host.matchLeader = cyc;
                     this._host.matchHi = this._host.pFalls[cyc];
                  }
                  if (this._host.matchLeader != cyc && this._host.pFalls[cyc] == this._host.pFalls[this._host.matchLeader])
                  {
                     this._host.matchLeader = 0;
                  }
                  if (this._host.matchType == 2 && this._host.pFalls[cyc] >= 2)
                  {
                     this._host.EndMatch(cyc);
                  }
               }
            }
         }
      }

      public function RefViable(cyc:int):int
      {
         var viable:int = 0;
         var v:int = 0;
         viable = 0;
         v = 0;
         if (this._host.matchState > 0 && this._host.matchPromo == 0 && cyc > 0 && this._host.pActive[cyc] > 0 && this._host.matchEnter != cyc && this._host.pRole[cyc] != 3)
         {
            if (this._host.pChaosTim[cyc] <= 0)
            {
               if (this._host.LegalMan(cyc) == 0)
               {
                  if (this._host.pGround[cyc] == this._host.ringGround && this._host.AttackViable(cyc) < 3)
                  {
                     if (this._host.pPlatform[cyc] == 0 || this._host.pRole[cyc] != 1 || this._host.pEliminated[cyc] > 0)
                     {
                        if (this._host.matchTeams == 2 && this._host.pRole[cyc] == 1 && this._host.pEliminated[cyc] == 0)
                        {
                           if (this._host.TagViable(cyc) == 0)
                           {
                              viable = 21;
                           }
                        }
                        else
                        {
                           viable = 21;
                        }
                     }
                  }
               }
            }
            if (this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2)
            {
               v = int(this._host.pGrappling[cyc]);
               if (v > 0 && this._host.pOutCount[v] > 5 && this._host.pOutCount[cyc] < this._host.pOutCount[v])
               {
                  if (Boolean(this._host.LegalMan(v)) && this._host.pGround[v] != this._host.ringGround)
                  {
                     viable = 21;
                  }
               }
            }
            if (this._host.pRole[cyc] == 1)
            {
               if (this._host.LegalMan(cyc))
               {
                  if (this._host.matchBlood > 0)
                  {
                     if (this._host.pBlood[cyc] > 0 || this._host.matchKOs < 2)
                     {
                        if (this._host.AttackViable(cyc) >= 3 && this._host.pGrappler[cyc] == 0)
                        {
                           if (this._host.pBlood[cyc] > 1)
                           {
                              viable = 14;
                           }
                           else
                           {
                              viable = 4;
                           }
                        }
                     }
                  }
                  if (this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2)
                  {
                     if (this._host.pGround[cyc] != this._host.ringGround)
                     {
                        viable = 5;
                        if (this._host.pOutCount[cyc] >= 6)
                        {
                           if (this._host.pGrappler[cyc] > 0 || this._host.pAnim[cyc] >= 50 && this._host.pAnim[cyc] <= 59 || this._host.pAnim[cyc] >= 600 && this._host.pAnim[cyc] < 800 && this._host.pAnim[cyc] != 700 && this._host.pAnim[cyc] != 701 && this._host.pAnim[cyc] != 708)
                           {
                              viable = 0;
                           }
                        }
                     }
                     if (this._host.pOutCount[cyc] >= 10)
                     {
                        viable = 15;
                     }
                  }
                  if (this._host.matchCountOuts == 3 || this._host.matchCountOuts == 4)
                  {
                     if (this._host.pGround[cyc] != this._host.ringGround && this._host.pPlatform[cyc] == 0 && this._host.pActive[cyc] > 2)
                     {
                        if (this._host.AttackViable(cyc) > 0)
                        {
                           viable = 15;
                        }
                     }
                  }
                  if (this._host.FallsCount(cyc))
                  {
                     if (this._host.matchKOs == 1)
                     {
                        if (this._host.AttackViable(cyc) >= 3 && this._host.pDT[cyc] > this._host.optCrawlTim && this._host.pHealth[cyc] < 1250 * this._host.optLength && this._host.pGrappler[cyc] == 0)
                        {
                           if (this._host.pHealth[cyc] < 100)
                           {
                              viable = 13;
                           }
                           else
                           {
                              viable = 3;
                           }
                        }
                     }
                     if (this._host.matchKOs == 2)
                     {
                        if (this._host.pDT[cyc] > this._host.optLieTim || this._host.pOutCount[cyc] > 0)
                        {
                           if (this._host.pAnim[cyc] >= 70 && this._host.pAnim[cyc] <= 98)
                           {
                              viable = 3;
                           }
                           if ((this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10) && this._host.pDizzy[cyc] > 0 && this._host.pOutCount[cyc] > 0)
                           {
                              viable = 3;
                           }
                        }
                        if (this._host.pOutCount[cyc] >= 10)
                        {
                           viable = 13;
                        }
                     }
                     v = int(this._host.pGrappler[cyc]);
                     if (this._host.matchSubs > 0 && v > 0 && this._host.pStretched[cyc] != 0 && this._host.pStretched[cyc] != 99)
                     {
                        if (Boolean(this._host.LegalMan(v)) && this._host.pTeam[cyc] != this._host.pTeam[v])
                        {
                           if (this._host.pTapping[cyc] > 0)
                           {
                              viable = 12;
                           }
                           else
                           {
                              viable = 2;
                           }
                        }
                     }
                     v = int(this._host.pPinner[cyc]);
                     if (this._host.matchPins > 0 && v > 0)
                     {
                        if (Boolean(this._host.LegalMan(v)) && this._host.pTeam[cyc] != this._host.pTeam[v])
                        {
                           viable = 1;
                        }
                     }
                     if (this._host.pPinCount[cyc] >= 3)
                     {
                        viable = 11;
                     }
                  }
               }
            }
         }
         return viable;
      }

      public function AutoRef(cyc:int):void
      {
         var leader:int = 0;
         if (this._host.pDeclare[cyc] > 0)
         {
            this._host.pDeclareDelay[cyc] += 1;
         }
         if (this._host.no_refs == 0)
         {
            this._host.v = this._host.pPinning[cyc];
            if (this._host.v > 0)
            {
               if (this._host.RefViable(this._host.v) == 1)
               {
                  this._host.pRefVictim[cyc] = this._host.v;
                  this._host.pCountTim[cyc] += 1;
                  if (this._host.pCountTim[cyc] > 25 && this._host.matchRules >= 2 && this._host.pChecked[this._host.v] == 0)
                  {
                     if (Boolean(this._host.TouchingRopes(cyc)) || Boolean(this._host.TouchingRopes(this._host.v)))
                     {
                        this._host.ProduceSound(this._host.sRopeBreak, this._host.pX[cyc], this._host.pZ[cyc], 0.75);
                        this._host.Pop(this._host.v, -1, 1);
                        this._host.entScore += this._host.pPop[this._host.v];
                        this._host.PostMessage("Rope Break!");
                        this._host.comTim = 50;
                        this._host.pAnimTim[cyc] = 9990;
                        this._host.pChecked[this._host.v] = 1;
                     }
                  }
                  if (this._host.pCountTim[cyc] > 25 && this._host.pChecked[this._host.v] == 0)
                  {
                     this._host.pPinCount[this._host.v] += 1;
                     this._host.pCountTim[cyc] = 0;
                     this._host.StepSound(cyc, 0.75);
                     this._host.entScore += this._host.pPop[cyc];
                     this._host.ProduceSound(this._host.sLowImpact[1 + Math.round(Math.random())], this._host.pX[cyc], this._host.pZ[cyc], 0.25);
                     this._host.ProduceSound(this._host.sCount[this._host.pPinCount[this._host.v]], this._host.pX[cyc], this._host.pZ[cyc], 1);
                     this._host.CauseChaos(100);
                  }
               }
            }
            this._host.v = this._host.pRefVictim[cyc];
            if (this._host.pPinCount[this._host.v] >= 3 && this._host.pDeclare[cyc] == 0 && this._host.pChecked[cyc] == 0)
            {
               this._host.pDeclare[cyc] = 1;
               this._host.pDeclareDelay[cyc] = 0;
               this._host.pChecked[cyc] = 1;
            }
            if (this._host.pDeclare[cyc] == 1 && this._host.pDeclareDelay[cyc] >= 10)
            {
               this._host.matchWinStyle = this._host.pDeclare[cyc];
               this._host.pDeclare[cyc] = 0;
               this._host.DeclareFall(cyc, this._host.pRefVictim[cyc]);
            }
            this._host.viable = this._host.RefViable(cyc);
            if (this._host.viable == 2)
            {
               this._host.v = this._host.pGrappler[cyc];
               this._host.pCountTim[cyc] = 0;
               if (this._host.v > 0 && this._host.matchRules >= 2 && this._host.pStretchTim[cyc] > 10 && this._host.pChecked[cyc] == 0)
               {
                  if (Boolean(this._host.TouchingRopes(cyc)) || Boolean(this._host.TouchingRopes(this._host.v)))
                  {
                     this._host.ProduceSound(this._host.sRopeBreak, this._host.pX[cyc], this._host.pZ[cyc], 0.75);
                     this._host.Pop(cyc, -1, 1);
                     this._host.entScore += this._host.pPop[this._host.v];
                     this._host.PostMessage("Rope Break!");
                     this._host.comTim = 50;
                     this._host.pStretchTim[cyc] = 9990;
                     this._host.pChecked[cyc] = 1;
                  }
               }
            }
            if (this._host.viable == 12 && this._host.pDeclare[cyc] == 0 && this._host.pChecked[cyc] == 0)
            {
               this._host.pDeclare[cyc] = 2;
               this._host.pDeclareDelay[cyc] = 0;
               this._host.pRefAward[cyc] = this._host.pGrappler[cyc];
               this._host.pChecked[cyc] = 1;
            }
            if (this._host.pDeclare[cyc] == 2 && this._host.pDeclareDelay[cyc] >= 10)
            {
               this._host.matchWinStyle = this._host.pDeclare[cyc];
               this._host.pDeclare[cyc] = 0;
               this._host.DeclareFall(this._host.pRefAward[cyc], cyc);
            }
            if (this._host.viable == 3 && this._host.matchKOs == 2)
            {
               this._host.pCountTim[cyc] += 1;
               if (this._host.pCountTim[cyc] > 20)
               {
                  leader = 0;
                  this._host.hi = 0;
                  for (this._host.v = 1; this._host.v <= this._host.no_plays; ++this._host.v)
                  {
                     if (this._host.RefViable(this._host.v) == 3)
                     {
                        this._host.pOutCount[this._host.v] += 1;
                        this._host.pCountTim[this._host.v] = 0;
                        if (this._host.pOutCount[this._host.v] > 10)
                        {
                           this._host.pOutCount[this._host.v] = 10;
                        }
                        if (this._host.pOutCount[this._host.v] > this._host.hi)
                        {
                           this._host.hi = this._host.pOutCount[this._host.v];
                           leader = this._host.v;
                        }
                        this._host.entScore += this._host.pPop[this._host.v] / 4 * (this._host.pOutCount[this._host.v] / 2);
                        trace(this._host.charName[this._host.pChar[this._host.v]] + " is at a count of " + this._host.pOutCount[this._host.v]);
                     }
                  }
                  if (leader > 0)
                  {
                     this._host.ProduceSound(this._host.sCount[this._host.pOutCount[leader]], 0, 0, 0.5 + this._host.pOutCount[leader] / 20);
                     if (this._host.pOutCount[leader] >= 8)
                     {
                        this._host.Pop(leader, -1, 1);
                     }
                  }
                  this._host.pCountTim[cyc] = 0;
               }
            }
            if (this._host.viable == 13 && this._host.pDeclare[cyc] == 0 && this._host.pChecked[cyc] == 0)
            {
               this._host.pDeclare[cyc] = 3;
               this._host.pDeclareDelay[cyc] = 0;
               this._host.pChecked[cyc] = 1;
            }
            if (this._host.pDeclare[cyc] == 3 && this._host.pDeclareDelay[cyc] >= 10)
            {
               this._host.matchWinStyle = this._host.pDeclare[cyc];
               this._host.pDeclare[cyc] = 0;
               this._host.DeclareFall(0, cyc);
            }
            if (this._host.matchBlood > 0)
            {
               if (this._host.viable == 14 && this._host.pDeclare[cyc] == 0 && this._host.pChecked[cyc] == 0)
               {
                  this._host.pDeclare[cyc] = 4;
                  this._host.pDeclareDelay[cyc] = 0;
                  this._host.pChecked[cyc] = 1;
               }
               if (this._host.pDeclare[cyc] == 4 && this._host.pDeclareDelay[cyc] >= 10)
               {
                  this._host.matchWinStyle = this._host.pDeclare[cyc];
                  this._host.pDeclare[cyc] = 0;
                  this._host.DeclareFall(0, cyc);
               }
            }
            if (this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2)
            {
               if (this._host.viable == 5)
               {
                  this._host.pCountTim[cyc] += 1;
                  if (this._host.pCountTim[cyc] > 50 * this._host.matchCountOuts)
                  {
                     leader = 0;
                     this._host.hi = 0;
                     for (this._host.v = 1; this._host.v <= this._host.no_plays; ++this._host.v)
                     {
                        if (this._host.RefViable(this._host.v) == 5)
                        {
                           if (this._host.pGrappler[this._host.v] == 0 || this._host.pOutCount[this._host.v] <= 5)
                           {
                              this._host.pOutCount[this._host.v] += 1;
                              this._host.pCountTim[this._host.v] = 0;
                              if (this._host.pOutCount[this._host.v] > 10)
                              {
                                 this._host.pOutCount[this._host.v] = 10;
                              }
                              if (this._host.pOutCount[this._host.v] > this._host.hi)
                              {
                                 this._host.hi = this._host.pOutCount[this._host.v];
                                 leader = this._host.v;
                              }
                           }
                        }
                     }
                     if (leader > 0)
                     {
                        this._host.ProduceSound(this._host.sCount[this._host.pOutCount[leader]], 0, 0, 1);
                        this._host.entScore += this._host.pOutCount[leader] * 10;
                        if (this._host.pOutCount[leader] >= 8)
                        {
                           this._host.Pop(leader, -1, 1);
                        }
                     }
                     this._host.pCountTim[cyc] = 0;
                  }
               }
               if (this._host.viable == 15 && this._host.pDeclare[cyc] == 0)
               {
                  this._host.pDeclare[cyc] = 5;
                  this._host.pDeclareDelay[cyc] = 0;
               }
               if (this._host.pDeclare[cyc] == 5 && this._host.pDeclareDelay[cyc] >= 10)
               {
                  if (this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2)
                  {
                     this._host.matchWinStyle = 6;
                  }
                  else
                  {
                     this._host.matchWinStyle = 5;
                  }
                  this._host.pDeclare[cyc] = 0;
                  this._host.DeclareFall(0, cyc);
               }
            }
         }
         if (this._host.matchCountOuts == 3 || this._host.matchCountOuts == 4)
         {
            if (this._host.RefViable(cyc) == 15 && this._host.pDeclare[cyc] == 0)
            {
               this._host.pDeclare[cyc] = 5;
               this._host.pDeclareDelay[cyc] = 0;
            }
            if (this._host.pDeclare[cyc] == 5 && this._host.pDeclareDelay[cyc] >= 10)
            {
               this._host.matchWinStyle = this._host.pDeclare[cyc];
               this._host.pDeclare[cyc] = 0;
               if (this._host.matchCountOuts == 4)
               {
                  this._host.EndMatch(cyc);
               }
               else
               {
                  this._host.DeclareFall(0, cyc);
               }
            }
         }
         if (this._host.pDeclare[cyc] == 6)
         {
            if (this._host.pDeclareDelay[cyc] == 5)
            {
               this._host.ProduceSound(this._host.sDQ, 0, 0, 1);
            }
            if (this._host.pDeclareDelay[cyc] >= 15)
            {
               this._host.matchWinStyle = this._host.pDeclare[cyc];
               this._host.DeclareFall(0, cyc);
               this._host.pDeclare[cyc] = 0;
            }
         }
         if (this._host.pDeclare[cyc] == 7 && this._host.pDeclareDelay[cyc] >= 10)
         {
            this._host.matchWinStyle = this._host.pDeclare[cyc];
            this._host.pDeclare[cyc] = 0;
            this._host.DeclareFall(this._host.pRefAward[cyc], cyc);
         }
         if (this._host.pDeclare[cyc] == 8 && this._host.pDeclareDelay[cyc] >= 10)
         {
            this._host.matchWinStyle = this._host.pDeclare[cyc];
            this._host.pDeclare[cyc] = 0;
            this._host.EndMatch(cyc);
         }
      }

      public function RiskDQ(cyc:int, v:int):void
      {
         var witness:int = 0;
         if (this._host.matchState > 0 && this._host.matchRules >= 2 && (this._host.matchSecs > 1 || this._host.matchMins > 0))
         {
            if (this._host.LegalMan(cyc) && this._host.pGround[cyc] == this._host.ringGround && this._host.pDeclare[cyc] == 0)
            {
               if (Boolean(this._host.LegalMan(v)) || this._host.pRole[v] == 3)
               {
                  this._host.entScore += (this._host.pPop[cyc] + this._host.pPop[v]) / 2;
                  if (this._host.no_refs == 0)
                  {
                     this._host.pDeclare[cyc] = 6;
                     this._host.pDeclareDelay[cyc] = 0;
                  }
                  else
                  {
                     for (witness = this._host.no_wrestlers + 1; witness <= this._host.no_plays; witness++)
                     {
                        if (this._host.pRole[witness] == 3 && this._host.pActive[witness] > 0 && this._host.pDizzy[witness] <= 0 && this._host.pBlind[witness] <= 0)
                        {
                           if (v == witness)
                           {
                              this._host.pDeclareDelay[cyc] = 1;
                              this._host.pReaction[witness] = -8;
                           }
                           else if (Boolean(this._host.Facing(witness, this._host.pX[cyc], this._host.pZ[cyc], 80)) && this._host.AttackViable(witness) == 1)
                           {
                              if (this._host.pGround[witness] == this._host.ringGround && this._host.FindCorruption(witness, v, cyc) == 0)
                              {
                                 this._host.pDeclare[cyc] = 6;
                                 this._host.pDeclareDelay[cyc] = 0;
                                 this._host.pReaction[witness] = -8;
                                 this._host.pFoc[witness] = cyc;
                                 this._host.pAgenda[witness] = 1;
                                 this._host.pAnger[witness] = 30;
                                 if (this._host.pCarrying[witness] > 0)
                                 {
                                    this._host.pPickUp[witness] = -1;
                                 }
                                 else if (this._host.pHolding[cyc] > 0)
                                 {
                                    this._host.pAgenda[witness] = 4;
                                    this._host.pPickUp[witness] = 100 + this._host.pHolding[cyc];
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
      }

      public function LegalMan(cyc:int):int
      {
         var legal:int = 0;
         legal = 0;
         if (this._host.pRole[cyc] == 1 && this._host.pEliminated[cyc] == 0)
         {
            if (cyc == this._host.teamLegal[this._host.pTeam[cyc]] || this._host.matchTeams <= 1)
            {
               legal = 1;
            }
         }
         return legal;
      }

      public function GetNewLegal(cyc:int, newbie:int):int
      {
         var v:int = 0;
         if (this._host.matchState > 0)
         {
            if (this._host.matchTeams == 2 || this._host.matchTeams == 1 && this._host.optTagControl == 0 && this._host.pControl[cyc] > 0)
            {
               if (newbie == 0)
               {
                  for (v = 1; v <= this._host.no_wrestlers; v++)
                  {
                     if (v != cyc && this._host.pTeam[v] == this._host.pTeam[cyc] && this._host.pActive[v] > 0 && this._host.pRole[v] == 1 && this._host.pEliminated[v] == 0 && newbie == 0)
                     {
                        newbie = v;
                     }
                  }
               }
               if (newbie > 0)
               {
                  if (this._host.matchTeams == 2)
                  {
                     trace("Changing legal man to P" + newbie);
                     this._host.teamLegal[this._host.pTeam[cyc]] = newbie;
                     this._host.pChaosTim[newbie] = 50;
                     this._host.pFoc[newbie] = this._host.teamLegal[3 - this._host.pTeam[cyc]];
                     this._host.pAgenda[newbie] = 1;
                     if (this._host.camDefaultFoc == cyc)
                     {
                        this._host.camDefaultFoc = newbie;
                     }
                  }
                  if (this._host.optTagControl == 0 && this._host.pControl[cyc] > 0 && this._host.pControl[newbie] == 0)
                  {
                     this._host.pControl[newbie] = this._host.pControl[cyc];
                     this._host.pControl[cyc] = 0;
                     this._host.pGamepad[newbie] = this._host.pGamepad[cyc];
                     this._host.pGamepad[cyc] = 0;
                     if (cyc == this._host.matchPlayer)
                     {
                        this._host.matchPlayer = newbie;
                     }
                     if (this._host.matchTeams == 1)
                     {
                        this._host.matchControlTim = 50;
                     }
                  }
               }
            }
         }
         return newbie;
      }

      public function FallsCount(cyc:int):int
      {
         var legal:int = 0;
         legal = 0;
         if (this._host.matchState > 0)
         {
            if (this._host.matchRules == 0)
            {
               legal = 1;
            }
            else if (this._host.pGround[cyc] == this._host.ringGround && this._host.pPlatform[cyc] == 0)
            {
               legal = 1;
            }
         }
         return legal;
      }

      public function DeclareFall(cyc:int, v:int):void
      {
         var action:int = 0;
         if (this._host.matchBellTim <= 0)
         {
            this._host.ProduceSound(this._host.sBell, 0, 0, 1);
            this._host.matchBellTim = 10;
         }
         if (this._host.matchCountOuts < 3)
         {
            this._host.CauseChaos(100);
         }
         this._host.matchDeclareTim = 5;
         this._host.crowdVol = 1;
         this._host.crowdTarget = 1;
         if (this._host.LegalMan(cyc) == 0)
         {
            cyc = 0;
         }
         if (cyc > 0)
         {
            this._host.matchScorer = cyc;
         }
         this._host.char = this._host.pChar[cyc];
         action = 0;
         if (cyc > 0 && this._host.matchType <= 4)
         {
            action = 1;
         }
         if (cyc == 0 && this._host.matchType >= 2 && this._host.matchType <= 4)
         {
            action = 2;
            if (this._host.matchTeams <= 0 && this._host.matchRemaining > 2)
            {
               action = 0;
            }
            if (this._host.matchTeams > 0 && this._host.teamSize[this._host.pTeam[v]] > 1)
            {
               action = 0;
            }
         }
         if (action == 0)
         {
            trace("Eliminating " + this._host.charName[this._host.pChar[v]]);
            this._host.Pop(0, 3 - this._host.charHeel[this._host.pChar[v]], 1);
            this._host.entScore += this._host.pPop[v] * 2;
            this._host.viable = this._host.RefViable(v);
            if (this._host.matchWinStyle >= 3 && this._host.matchWinStyle <= 5 || this._host.matchWinStyle == 7)
            {
               if (cyc == 0 && this._host.pAttacker[v] > 0)
               {
                  cyc = int(this._host.pAttacker[v]);
               }
               this._host.pFalls[cyc] += 1;
               this._host.teamFalls[this._host.pTeam[cyc]] += 1;
               trace("Credited elimination to " + this._host.charName[this._host.char]);
            }
            if (this._host.matchWinStyle == 3 || this._host.matchWinStyle == 4)
            {
               this._host.pHP[v] = 0;
               this._host.pDT[v] += 1000;
               this._host.pDizzy[v] += 1000;
            }
            this._host.pEliminated[v] = 1;
            this._host.pEliminatedTim[v] = 0;
            this._host.GetNewLegal(v, 0);
            this._host.pChaosTim[v] = 200;
            if (this._host.matchType == 4 && this._host.matchLeader == v)
            {
               this._host.matchLeader = 0;
            }
            if (this._host.matchType == 4 && cyc > 0)
            {
               this._host.matchLeader = cyc;
            }
            if (this._host.matchLoser == 0)
            {
               this._host.matchLoser = v;
            }
            this._host.matchFinalist = v;
            this._host.TempFocus(v, 35);
            if (this._host.matchWinStyle == 6)
            {
               this._host.PostMessage(this._host.charName[this._host.pChar[v]] + " has been disqualified!");
            }
            else
            {
               this._host.PostMessage(this._host.charName[this._host.pChar[v]] + " has been eliminated!");
            }
         }
         if (action == 1)
         {
            trace("Awarding fall to " + this._host.charName[this._host.char]);
            this._host.Pop(cyc, 0, 1);
            this._host.entScore += this._host.pPop[cyc] * 2;
            this._host.pFalls[cyc] += 1;
            this._host.teamFalls[this._host.pTeam[cyc]] += 1;
            if (this._host.matchType == 4)
            {
               this._host.matchLeader = cyc;
            }
            this._host.matchLoser = v;
            this._host.TempFocus(v, 35);
            if (this._host.matchType == 4)
            {
               if (this._host.matchTeams > 0)
               {
                  this._host.PostMessage(this._host.FindTeamName(cyc) + " have taken the lead!");
               }
               else
               {
                  this._host.PostMessage(this._host.charName[this._host.char] + " has taken the lead!");
               }
            }
            else if (this._host.matchTeams > 0)
            {
               this._host.PostMessage(this._host.FindTeamName(cyc) + " have scored their " + this._host.DescribeNumber(this._host.teamFalls[this._host.pTeam[cyc]]) + " fall!");
            }
            else
            {
               this._host.PostMessage(this._host.charName[this._host.char] + " has scored " + this._host.His[this._host.charGender[this._host.char]].toLowerCase() + " " + this._host.DescribeNumber(this._host.pFalls[cyc]) + " fall!");
            }
         }
         if (action == 2)
         {
            trace("Finding way to punish " + this._host.charName[this._host.pChar[v]]);
            this._host.Pop(0, 3 - this._host.charHeel[this._host.pChar[v]], 1);
            this._host.entScore += this._host.pPop[v] * 2;
            if (this._host.pFalls[v] > 0)
            {
               this._host.pFalls[v] = this._host.pFalls[v] - 1;
               this._host.teamFalls[this._host.pTeam[v]] = this._host.teamFalls[this._host.pTeam[v]] - 1;
            }
            else if (this._host.matchTeams > 0)
            {
               if (this._host.pTeam[v] == 1)
               {
                  this._host.teamFalls[2] += 1;
                  this._host.matchLeader = this._host.teamLegal[2];
                  cyc = this._host.matchLeader;
               }
               if (this._host.pTeam[v] == 2)
               {
                  this._host.teamFalls[1] += 1;
                  this._host.matchLeader = this._host.teamLegal[1];
                  cyc = this._host.matchLeader;
               }
            }
            else
            {
               for (this._host.count = 1; this._host.count <= this._host.no_plays; ++this._host.count)
               {
                  if (this._host.count != v && Boolean(this._host.LegalMan(this._host.count)))
                  {
                     this._host.pFalls[this._host.count] += 1;
                     this._host.matchLeader = this._host.count;
                     cyc = this._host.matchLeader;
                  }
               }
            }
            if (this._host.matchType == 4 && this._host.matchLeader == v)
            {
               this._host.matchLeader = 0;
            }
            if (this._host.matchType != 5 && this._host.matchLoser == 0)
            {
               this._host.matchLoser = v;
            }
            this._host.TempFocus(v, 35);
            if (this._host.matchTeams > 0)
            {
               this._host.PostMessage(this._host.FindTeamName(v) + " have been penalized!");
            }
            else
            {
               this._host.PostMessage(this._host.charName[this._host.pChar[v]] + " has been penalized!");
            }
         }
         if (cyc > 0)
         {
            if (this._host.pPinning[cyc] > 0)
            {
               this._host.pAnimTim[cyc] = 9990;
            }
            if (this._host.pControl[cyc] == 0)
            {
               this._host.pStretchTim[v] = 9990;
            }
         }
         for (this._host.count = 1; this._host.count <= this._host.no_plays; ++this._host.count)
         {
            if (this._host.pRole[this._host.count] == 3)
            {
               if (v > 0 && this._host.TauntViable(this._host.count) && this._host.pTaunt[this._host.count] < 2 && this._host.pReaction[this._host.count] == 0)
               {
                  this._host.pReaction[this._host.count] = this._host.GetTaunt(this._host.tauntReferee);
                  this._host.pFoc[this._host.count] = v;
               }
            }
            else
            {
               if (cyc > 0 && this._host.pTeam[this._host.count] == this._host.pTeam[cyc])
               {
                  this._host.pReaction[this._host.count] = this._host.tauntStandard[this._host.charTaunt[this._host.pChar[this._host.count]][4]];
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.pReaction[this._host.count] = this._host.GetTaunt(this._host.tauntCelebrate);
                  }
               }
               if (v > 0 && this._host.pTeam[this._host.count] == this._host.pTeam[v])
               {
                  this._host.pReaction[this._host.count] = this._host.GetTaunt(this._host.tauntDisappoint);
               }
            }
         }
         this._host.pOutCount[v] = 0;
         this._host.pPinCount[v] = 0;
      }

      public function EndMatch(cyc:int):void
      {
         trace("Match winstyle=" + this._host.matchWinStyle);
         if (this._host.matchState > 0)
         {
            if (this._host.matchBellTim <= 0)
            {
               this._host.ProduceSound(this._host.sBell, 0, 0, 1);
               this._host.matchBellTim = 10;
            }
            if (this._host.Rnd(0, 10) <= 1 || cyc == 0)
            {
               this._host.Pop(cyc, -1, 0);
               this._host.Pop(0, 20, 1);
            }
            else
            {
               this._host.Pop(cyc, -1, 1);
               this._host.Pop(0, -1, 1);
            }
            this._host.crowdVol = 1;
            this._host.crowdTarget = 1;
            this._host.matchWinner = cyc;
            this._host.matchState = -1;
            this._host.gotim = 0;
            this._host.ChangeCageDoors(2);
            if (cyc > 0)
            {
               this._host.PlayCharTheme(this._host.pChar[cyc]);
               this._host.TempFocus(cyc, 45);
               if (this._host.matchWinStyle > 0 && this._host.matchWinStyle != 6)
               {
                  this._host.entScore += this._host.pPop[cyc];
                  if (this._host.matchReward > 0 && this._host.matchReward != 4)
                  {
                     this._host.entScore += this._host.pPop[cyc] * 2;
                  }
                  if (this._host.matchMins == 0)
                  {
                     if (this._host.matchWinStyle == 1 || this._host.matchWinStyle == 2 || this._host.matchWinStyle == 4)
                     {
                        this._host.entScore += this._host.pPop[cyc] * 10;
                     }
                  }
               }
            }
            if (this._host.matchWinner == 0)
            {
               this._host.matchLoser = 0;
            }
            if (this._host.matchWinner > 0 && (this._host.matchLoser == 0 || this._host.matchLoser == this._host.matchWinner))
            {
               do
               {
                  this._host.matchLoser = this._host.Rnd(1, this._host.no_wrestlers);
               }
               while (this._host.pTeam[this._host.matchLoser] == this._host.pTeam[this._host.matchWinner]);

            }
            if (cyc == 0)
            {
               this._host.matchFinalist = 0;
            }
            if (this._host.matchWinner > 0)
            {
               if (this._host.matchTeams > 0)
               {
                  this._host.PostMessage(this._host.FindTeamName(this._host.matchWinner) + " win!");
               }
               else
               {
                  this._host.PostMessage(this._host.charName[this._host.pChar[this._host.matchWinner]] + " wins!");
               }
            }
            else
            {
               this._host.PostMessage("Nobody won this contest.");
            }
            if (this._host.matchRated > 0)
            {
               this._host.ToggleRatingsDisplay(this._host.entDisplay);
            }
            trace("fed=" + this._host.fed + " matchWinner=" + this._host.charName[this._host.pChar[this._host.matchWinner]] + " matchLoser=" + this._host.charName[this._host.pChar[this._host.matchLoser]] + " matchWinStyle=" + this._host.matchWinStyle);
            if (this._host.matchWinner > 0 && this._host.matchWinStyle > 0 && (this._host.matchWinStyle != 6 || this._host.matchPreset == 25))
            {
               if (this._host.charFed[this._host.pChar[this._host.matchWinner]] == this._host.fed)
               {
                  if (this._host.matchReward >= 1 && this._host.matchReward <= 2)
                  {
                     if (this._host.fedChamp[this._host.fed][this._host.matchReward] != this._host.pChar[this._host.matchWinner])
                     {
                        this._host.comSubText = "New " + this._host.fedBeltName[this._host.fed][this._host.matchReward] + " Champion!";
                     }
                     else
                     {
                        this._host.comSubText = this._host.fedBeltName[this._host.fed][this._host.matchReward] + " Champion";
                     }
                     this._host.fedChamp[this._host.fed][this._host.matchReward] = this._host.pChar[this._host.matchWinner];
                  }
                  if (this._host.matchReward == 3)
                  {
                     if (this._host.fedChamp[this._host.fed][3] != this._host.pChar[this._host.matchWinner] && this._host.fedChamp[this._host.fed][4] != this._host.pChar[this._host.matchWinner])
                     {
                        this._host.comSubText = "New Tag Champions!";
                     }
                     else
                     {
                        this._host.comSubText = "Tag Champions";
                     }
                     this._host.fedChamp[this._host.fed][3] = this._host.pChar[this._host.matchWinner];
                     this._host.fedChamp[this._host.fed][4] = this._host.pChar[this._host.matchWinner];
                     for (this._host.v = 1; this._host.v <= this._host.no_wrestlers; ++this._host.v)
                     {
                        if (this._host.v != this._host.matchWinner && this._host.pTeam[this._host.v] == this._host.pTeam[this._host.matchWinner] && this._host.fedChamp[this._host.fed][3] == this._host.fedChamp[this._host.fed][4])
                        {
                           this._host.fedChamp[this._host.fed][4] = this._host.pChar[this._host.v];
                        }
                     }
                     if (this._host.fedChamp[this._host.fed][3] != this._host.fedChamp[this._host.fed][4])
                     {
                        this._host.charRelationship[this._host.fedChamp[this._host.fed][3]][2] = this._host.fedChamp[this._host.fed][4];
                        this._host.charRelationship[this._host.fedChamp[this._host.fed][4]][2] = this._host.fedChamp[this._host.fed][3];
                     }
                  }
                  if (this._host.matchReward == 4)
                  {
                     this._host.fedChamp[this._host.fed][5] = this._host.pChar[this._host.matchWinner];
                     this._host.comSubText = "Cup Winner!";
                  }
               }
            }
            if (this._host.matchReward == 5 && this._host.matchWinner > 0)
            {
               this._host.Pop(0, 8, 1);
               for (this._host.v = 1; this._host.v <= this._host.no_wrestlers; ++this._host.v)
               {
                  if (this._host.pTeam[this._host.v] != this._host.pTeam[this._host.matchWinner])
                  {
                     this._host.pBlind[this._host.v] += 1000;
                     if (this._host.charHairStyle[this._host.pChar[this._host.v]] > 0)
                     {
                        this._host.entScore += this._host.pPop[this._host.v];
                     }
                     this._host.model = this._host.pModel[this._host.v].getChildByName("H_" + this._host.textHairModel[this._host.charHairStyle[this._host.pChar[this._host.v]]]);
                     if (this._host.model != null)
                     {
                        this._host.model.visible = false;
                     }
                     if (this._host.pModel[this._host.v].getChildByName("H_Long") != null)
                     {
                        this._host.pModel[this._host.v].getChildByName("H_Long").visible = false;
                     }
                     if (this._host.pModel[this._host.v].getChildByName("H_Pony") != null)
                     {
                        this._host.pModel[this._host.v].getChildByName("H_Pony").visible = false;
                     }
                     if (this._host.gamMode > 0 || this._host.optRestore == 0)
                     {
                        this._host.charHairStyle[this._host.pChar[this._host.v]] = 0;
                        this._host.charHairLength[this._host.pChar[this._host.v]] = 0;
                        this._host.charEditBlock[this._host.pChar[this._host.v]] = 1;
                     }
                  }
               }
               if (this._host.Rnd(0, 1) == 0 && this._host.pTeam[this._host.matchWinner] != this._host.pTeam[this._host.matchLoser])
               {
                  this._host.TriggerPromo(325);
                  this._host.promoTim = -50;
                  this._host.promoActor[1] = this._host.matchLoser;
                  this._host.promoActor[2] = this._host.matchWinner;
               }
            }
            for (this._host.v = 1; this._host.v <= this._host.no_plays; ++this._host.v)
            {
               if (this._host.matchWinner > 0 && this._host.pRole[this._host.v] != 3)
               {
                  if (this._host.pTeam[this._host.v] == this._host.pTeam[this._host.matchWinner])
                  {
                     this._host.pReaction[this._host.v] = this._host.tauntStandard[this._host.charTaunt[this._host.pChar[this._host.v]][4]];
                  }
                  else
                  {
                     this._host.pFoc[this._host.v] = this._host.matchWinner;
                     this._host.pReaction[this._host.v] = this._host.GetTaunt(this._host.tauntDisappoint);
                  }
               }
               if (this._host.pRole[this._host.v] == 3 && this._host.pTaunt[this._host.v] == 0 && this._host.pReaction[this._host.v] == 0)
               {
                  this._host.pReaction[this._host.v] = this._host.GetTaunt(this._host.tauntReferee);
               }
               this._host.pAnger[this._host.v] = 0;
            }
            if (this._host.matchLegit > 0)
            {
               this._host.PostMatchAngles();
            }
         }
      }

      public function CauseChaos(chaos:int):void
      {
         var v:int = 0;
         for (v = 1; v <= this._host.no_plays; v++)
         {
            this._host.randy = 0;
            if (this._host.pControl[v] == 0)
            {
               if (this._host.matchTeams == 2 && this._host.pPlatform[v] >= 1 && this._host.pPlatform[v] <= 8)
               {
                  if (this._host.pRole[v] == 1 && this._host.LegalMan(v) == 0)
                  {
                     this._host.randy = this._host.Rnd(0, this._host.no_wrestlers / 2);
                  }
               }
               if (this._host.pRole[v] == 2 || this._host.pRole[v] == 1 && this._host.pEliminated[v] > 0)
               {
                  if (this._host.arenaCage > 0)
                  {
                     this._host.randy = this._host.Rnd(0, this._host.no_wrestlers * 10);
                  }
                  else
                  {
                     this._host.randy = this._host.Rnd(0, this._host.no_wrestlers / this._host.pRole[v]);
                  }
               }
            }
            if (this._host.randy == 0 && this._host.pChaosTim[v] < chaos)
            {
               this._host.pChaosTim[v] = chaos;
            }
         }
      }

      public function DisplayLabels(cyc:int):void
      {
         var multi:int = 0;
         if (this._host.pActive[cyc] > 0 && this._host.pZ[cyc] <= 305)
         {
            this._host.pLabel[cyc] = 0;
            if (this._host.matchState > 0 && this._host.matchType == 4 && this._host.matchLeader == cyc)
            {
               this._host.pLabel[cyc] = 21;
            }
            if (this._host.pSpecial[cyc] > 0)
            {
               this._host.pLabel[cyc] = 4;
            }
            if (this._host.matchState > 0 && this._host.matchTeams == 2 && this._host.pChaosTim[cyc] > 0)
            {
               if (Boolean(this._host.LegalMan(cyc)) && this._host.pPinner[cyc] == 0)
               {
                  this._host.pLabel[cyc] = 7;
               }
            }
            if (this._host.matchState > 0 && this._host.matchRules >= 2 && this._host.pHolding[cyc] > 0)
            {
               if (this._host.LegalMan(cyc) && this._host.pGround[cyc] == this._host.ringGround && this._host.weapWear[this._host.pHolding[cyc]] == 0)
               {
                  this._host.pLabel[cyc] = 9;
               }
            }
            if (this._host.matchState > 0 && this._host.pOutCount[cyc] > 0)
            {
               this._host.pLabel[cyc] = 10 + this._host.pOutCount[cyc];
            }
            this._host.v = this._host.pPinning[cyc];
            if (this._host.matchState > 0 && this._host.v > 0)
            {
               if (this._host.pPinCount[this._host.v] > 0)
               {
                  this._host.viable = this._host.RefViable(this._host.v);
                  if (this._host.viable == 1 || this._host.viable == 11)
                  {
                     this._host.pLabel[cyc] = this._host.pPinCount[this._host.v];
                  }
               }
            }
            if (this._host.matchState > 0 && this._host.pRole[cyc] == 1 && this._host.pEliminated[cyc] > 0 && this._host.pEliminatedTim[cyc] < 100 && this._host.matchDeclareTim <= 0)
            {
               this._host.pLabel[cyc] = 10;
            }
            if (this._host.matchState > 0 && this._host.pChaosTim[cyc] <= 0 && this._host.pRole[cyc] != 3)
            {
               this._host.blocked = this._host.EntryBlock(cyc);
               if (this._host.blocked > 0 && this._host.pGround[cyc] == this._host.ringGround)
               {
                  if (this._host.blocked == 1 && this._host.pPlatform[cyc] == 0 || this._host.blocked == 2)
                  {
                     this._host.pLabel[cyc] = 8;
                  }
               }
            }
            if (this._host.pSwitchTim[this._host.matchPlayer] > 0)
            {
               if (cyc == this._host.pFoc[this._host.matchPlayer] || cyc == this._host.matchPlayer && this._host.pFoc[cyc] == 0)
               {
                  this._host.pLabel[cyc] = 23;
               }
            }
            if (this._host.optMultiplayer > 0 && this._host.matchTeams <= 1 && this._host.pLabel[cyc] != 23)
            {
               multi = 0;
               for (this._host.v = 1; this._host.v <= this._host.no_plays; ++this._host.v)
               {
                  if (this._host.pControl[this._host.v] > 0 && this._host.v != this._host.matchPlayer && multi == 0)
                  {
                     multi = this._host.v;
                  }
               }
               if (multi > 0 && this._host.pSwitchTim[multi] > 0)
               {
                  if (cyc == this._host.pFoc[multi] || cyc == multi && this._host.pFoc[cyc] == 0)
                  {
                     this._host.pLabel[cyc] = 23;
                  }
               }
            }
            if (this._host.pControl[cyc] > 0 && this._host.matchControlTim > 0)
            {
               this._host.pLabel[cyc] = 5;
               if (this._host.optMultiplayer > 0)
               {
                  trace(cyc + ". Multiplayer with gamepad=" + this._host.pGamepad[cyc]);
                  if (this._host.optDevice <= 1 && this._host.pGamepad[cyc] == 0)
                  {
                     this._host.pLabel[cyc] = 24;
                  }
                  if (this._host.optDevice <= 1 && this._host.pGamepad[cyc] > 0)
                  {
                     this._host.pLabel[cyc] = 25;
                  }
                  if (this._host.matchState == 0 && this._host.optEntrances > 0 && this._host.pActive[cyc] > 50)
                  {
                     this._host.pLabel[cyc] = 0;
                  }
               }
               if (cyc == this._host.matchPlayer)
               {
                  --this._host.matchControlTim;
               }
            }
            if (this._host.pLabel[cyc] != this._host.pOldLabel[cyc])
            {
               if (this._host.pLabel[cyc] > 0)
               {
                  this._host.pLabelSprite[cyc].visible = true;
                  this._host.pLabelSprite[cyc].alpha = 1;
                  this._host.pLabelSprite[cyc].gotoAndStop(this._host.pLabel[cyc]);
               }
               else
               {
                  this._host.pLabelSprite[cyc].visible = false;
               }
               this._host.pOldLabel[cyc] = this._host.pLabel[cyc];
            }
            if (this._host.pLabel[cyc] > 0)
            {
               if (this._host.pLabel[cyc] == 23)
               {
                  this._host.pLabelSprite[cyc].x = this._host.ScreenX(this._host.pModel[cyc].getChildByName("Head"));
                  if (this._host.pLabelSprite[cyc].alpha > 0)
                  {
                     this._host.pLabelSprite[cyc].alpha -= 0.05;
                  }
               }
               else
               {
                  this._host.pLabelSprite[cyc].x = this._host.ScreenX(this._host.pModel[cyc]);
               }
               this._host.pLabelSprite[cyc].y = this._host.ScreenY(this._host.pModel[cyc].getChildByName("Head"));
               this._host.distance = this._host.GetDistance(this._host.camX, this._host.camZ, this._host.pX[cyc], this._host.pZ[cyc]);
               this._host.max = 150;
               if (this._host.camType == 5)
               {
                  if (Math.abs(this._host.camY - this._host.pY[cyc]) > this._host.distance)
                  {
                     this._host.distance = Math.abs(this._host.camY - this._host.pY[cyc]);
                     this._host.max = 250;
                  }
               }
               this._host.factor = 1 - this._host.distance / this._host.max;
               if (this._host.factor < 0.25)
               {
                  this._host.factor = 0.25;
               }
               if (this._host.factor > 1)
               {
                  this._host.factor = 1;
               }
               this._host.offsetY = 90 * this._host.factor;
               if (this._host.pLabel[cyc] >= 1 && this._host.pLabel[cyc] <= 3)
               {
                  this._host.offsetY *= 1.5;
               }
               if (this._host.pLabel[cyc] != 23)
               {
                  this._host.pLabelSprite[cyc].y -= this._host.offsetY;
               }
               this._host.pLabelSprite[cyc].scaleX = this._host.factor;
               this._host.pLabelSprite[cyc].scaleY = this._host.pLabelSprite[cyc].scaleX;
            }
         }
      }

      public function RestartMatch():void
      {
         this._host.StopTheme();
         this._host.ProduceSound(this._host.sBell, 0, 0, 1);
         this._host.matchBellTim = 10;
         this._host.matchRemaining = 2;
         this._host.matchActive = 0;
         this._host.matchSurvivor = 0;
         this._host.matchFinalist = 0;
         this._host.matchLeader = 0;
         this._host.matchHi = 0;
         this._host.matchCounter = 0;
         this._host.matchWinner = 0;
         this._host.matchScorer = 0;
         this._host.matchLoser = 0;
         this._host.matchWinStyle = 0;
         this._host.matchState = 1;
         this._host.entEndScore = -1;
         if (this._host.matchTimeLim > 0)
         {
            if (this._host.matchType >= 3 && this._host.matchType <= 4)
            {
               this._host.matchTimeLim += 5;
            }
            else
            {
               this._host.matchTimeLim = 0;
            }
         }
         this._host.ChangeCageDoors(1);
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
         {
            this._host.pPinCount[this._host.cyc] = 0;
            this._host.pOutCount[this._host.cyc] = 0;
            this._host.pCountTim[this._host.cyc] = 0;
            this._host.pRefVictim[this._host.cyc] = 0;
            this._host.pRefAward[this._host.cyc] = 0;
            this._host.pChecked[this._host.cyc] = 0;
            this._host.pDeclare[this._host.cyc] = 0;
            this._host.pDeclareDelay[this._host.cyc] = 0;
            this._host.pFalls[this._host.cyc] = 0;
            this._host.teamFalls[this._host.cyc] = 0;
            this._host.teamSize[this._host.cyc] = 1;
            if (this._host.pActive[this._host.cyc] > 0)
            {
               this._host.pEliminated[this._host.cyc] = 0;
               this._host.pEliminatedTim[this._host.cyc] = 0;
            }
            if (this._host.pChaosTim[this._host.cyc] < 100)
            {
               this._host.pChaosTim[this._host.cyc] = 100;
            }
            this._host.pDT[this._host.cyc] = 0;
            if (this._host.pBlood[this._host.cyc] > 1)
            {
               this._host.pBlood[this._host.cyc] = 1;
            }
         }
      }

      public function DisplayClock():void
      {
         this._host.matchShowMins = this._host.matchMins;
         this._host.matchShowSecs = this._host.matchSecs;
         if (this._host.matchTimeLim > 0)
         {
            this._host.matchShowMins = this._host.matchTimeLim - this._host.matchMins;
            if (this._host.matchSecs > 0)
            {
               --this._host.matchShowMins;
            }
            this._host.matchShowSecs = 60 - this._host.matchSecs;
            if (this._host.matchSecs == 0)
            {
               this._host.matchShowSecs = 0;
            }
         }
         if (this._host.matchShowMins < 0)
         {
            this._host.matchShowMins = 0;
         }
         if (this._host.matchShowSecs < 0)
         {
            this._host.matchShowSecs = 0;
         }
         if (this._host.optTV > 0)
         {
            this._host.offsetY = -9;
         }
         else
         {
            this._host.offsetY = 0;
         }
         this._host.DisplayText(1, this._host.matchShowMins + ":" + this._host.Dig(this._host.matchShowSecs), this._host.screenWidth / 2, (380 + this._host.offsetY) * this._host.resY, 1, this._host.fontComic, 20, 1, 16777215, 0, 100);
      }

      public function ReadCard(card:int, segment:int):void
      {
         var cyc:int = 0;
         var v:int = 0;
         trace("Reading segment " + segment + " of card " + card);
         cyc = 0;
         v = 0;
         if (this._host.gamMode > 0)
         {
            this._host.fed = this._host.charFed[this._host.gamChar];
         }
         else
         {
            this._host.fed = 0;
         }
         this._host.arenaDecor = 0;
         this._host.ResetCast();
         if (card == -1)
         {
            this._host.fed = 7;
            this._host.arenaCurtain = 0;
            this._host.arenaBarriers = 1;
            this._host.arenaCrowd = 0;
            this._host.arenaPosts = 1;
            this._host.arenaPads = this._host.arenaPosts;
            this._host.arenaSupports = this._host.arenaPads;
            this._host.arenaRopes = 1;
            this._host.arenaApron = 1;
            this._host.arenaTrim = this._host.arenaApron;
            this._host.arenaCanvas = 4;
            this._host.arenaMat = 2;
            this._host.ringShape = 1;
            this._host.ringSize = 0.9;
            this._host.pChar[1] = this._host.editChar;
            this._host.pChar[2] = 2;
            if (segment == 0)
            {
               this._host.GetMatchRules(0);
               this._host.AddGimmick(0);
               this._host.gamTutorial = 99;
               this._host.pChar[1] = this._host.editChar;
               this._host.pChar[2] = this._host.editChar;
            }
            if (segment == 1)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               if (this._host.editChar == 100)
               {
                  this._host.matchStartPromo = 190;
               }
            }
            if (segment >= 2 && segment <= 9)
            {
               this._host.GetMatchRules(0);
               this._host.AddGimmick(4);
               if (segment == 2)
               {
                  this._host.gamTutorial = 1;
               }
               if (segment == 3)
               {
                  this._host.gamTutorial = 5;
               }
               if (segment == 4)
               {
                  this._host.gamTutorial = 9;
               }
               if (segment == 5)
               {
                  this._host.gamTutorial = 13;
               }
               if (segment == 6)
               {
                  this._host.gamTutorial = 15;
               }
               if (segment == 7)
               {
                  this._host.gamTutorial = 18;
               }
               if (segment == 8)
               {
                  this._host.gamTutorial = 20;
               }
               if (segment == 9)
               {
                  this._host.gamTutorial = 23;
               }
               this._host.matchStartPromo = 100 + this._host.gamTutorial;
            }
            this._host.arenaShape = -2;
            this._host.arenaDecor = 0;
            if (this._host.optEntrances > 0)
            {
               if (segment == 0 || this._host.matchStartPromo == 101)
               {
                  this._host.arenaShape = 1;
                  this._host.arenaDecor = 1;
               }
            }
         }
         if (card == 1)
         {
            this._host.fed = 1;
            this._host.arenaCurtain = 0;
            this._host.arenaBarriers = 2;
            this._host.arenaCrowd = 100;
            this._host.arenaPosts = 1;
            this._host.arenaPads = this._host.arenaPosts + 3;
            if (this._host.arenaPads >= 4)
            {
               this._host.arenaSupports = this._host.arenaPads - 3;
            }
            else
            {
               this._host.arenaSupports = this._host.arenaPads;
            }
            if (this._host.optRopes > 0)
            {
               this._host.arenaRopes = this._host.no_rope_colours + 3;
            }
            else
            {
               this._host.arenaRopes = 1;
            }
            this._host.arenaApron = 1;
            this._host.arenaTrim = this._host.arenaApron;
            this._host.arenaCanvas = 1;
            this._host.arenaMat = 3;
            this._host.ringShape = 1;
            this._host.ringSize = 0.9;
            this._host.arenaShape = 1;
            this._host.GetMatchRules(2);
            this._host.AddGimmick(0);
            if (segment == 1)
            {
               if (this._host.optDevice == 3)
               {
                  this._host.GetMatchRules(20);
               }
               else
               {
                  this._host.GetMatchRules(19);
               }
               this._host.AddGimmick(44);
               this._host.ringSize = 0.8;
               this._host.no_wrestlers = this._host.optCastLimit;
               if (this._host.matchTeams < 0)
               {
                  this._host.no_wrestlers = this._host.optCastLimit * 2;
               }
               if (this._host.no_wrestlers > 20)
               {
                  this._host.no_wrestlers = 20;
               }
               this._host.pChar[1] = 2;
               this._host.pChar[2] = 100;
               this._host.pChar[3] = 1;
               this._host.pChar[4] = 27;
               this._host.pChar[5] = 28;
               this._host.pChar[6] = 9;
               this._host.pChar[7] = 10;
               this._host.pChar[8] = 12;
               this._host.pChar[9] = 13;
               this._host.pChar[10] = 15;
               this._host.pChar[11] = 16;
               this._host.pChar[12] = 20;
               this._host.pChar[13] = 21;
               this._host.pChar[14] = 22;
               this._host.pChar[15] = 23;
               this._host.pChar[16] = 7;
               this._host.pChar[17] = 8;
               this._host.pChar[18] = 30;
               this._host.pChar[19] = 32;
               this._host.pChar[20] = 4;
            }
            if (segment == 2)
            {
               this._host.GetMatchRules(22);
               this._host.AddGimmick(0);
               this._host.arenaCage = 1;
               this._host.pChar[1] = 31;
               this._host.pChar[2] = 32;
            }
            if (segment == 3)
            {
               this._host.GetMatchRules(23);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 25;
               this._host.pChar[2] = 9;
               this._host.pChar[3] = 4;
               this._host.pChar[4] = 12;
            }
            if (segment == 4)
            {
               this._host.GetMatchRules(12);
               this._host.AddGimmick(42);
               this._host.pChar[1] = 10;
               this._host.pChar[2] = 28;
               this._host.pChar[3] = 22;
            }
            if (segment == 5)
            {
               this._host.GetMatchRules(14);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 100;
               this._host.pChar[2] = 30;
               this._host.pChar[3] = 20;
               this._host.pChar[4] = 21;
            }
            if (segment == 6)
            {
               this._host.GetMatchRules(11);
               this._host.AddGimmick(73);
               this._host.pChar[1] = 8;
               this._host.pChar[2] = 7;
            }
            if (segment == 7)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(1);
               this._host.pChar[1] = 27;
               this._host.pChar[2] = 24;
            }
            if (segment == 8)
            {
               this._host.GetMatchRules(4);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 15;
               this._host.pChar[2] = 16;
            }
            if (segment == 9)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(6);
               this._host.pChar[1] = 23;
               this._host.pChar[2] = 13;
            }
            if (segment == 10)
            {
               this._host.GetMatchRules(7);
               this._host.AddGimmick(1);
               this._host.pChar[1] = 33;
               this._host.pChar[2] = 34;
            }
            this._host.randy = this._host.Rnd(0, 8);
            if (this._host.randy >= 1 && this._host.randy <= 3)
            {
               this._host.matchStartPromo = this._host.randy;
            }
         }
         if (card == 2)
         {
            this._host.fed = 5;
            this._host.arenaCurtain = 0;
            this._host.arenaBarriers = 1;
            this._host.arenaCrowd = 50;
            this._host.arenaPosts = 3;
            this._host.arenaPads = this._host.arenaPosts + 3;
            if (this._host.arenaPads >= 4)
            {
               this._host.arenaSupports = this._host.arenaPads - 3;
            }
            else
            {
               this._host.arenaSupports = this._host.arenaPads;
            }
            if (this._host.optRopes > 0)
            {
               this._host.arenaRopes = this._host.no_rope_colours + 4;
            }
            else
            {
               this._host.arenaRopes = 5;
            }
            this._host.arenaApron = 3;
            this._host.arenaTrim = this._host.arenaApron;
            this._host.arenaCanvas = 2;
            this._host.arenaMat = 1;
            this._host.ringShape = 1;
            this._host.ringSize = 0.85;
            this._host.arenaShape = 1;
            if (segment == 1)
            {
               this._host.GetMatchRules(17);
               this._host.no_wrestlers = 8;
               this._host.AddGimmick(64);
               this._host.arenaCage = 2;
               this._host.ringSize = 0.8;
               if (this._host.no_wrestlers > this._host.optCastLimit)
               {
                  this._host.no_wrestlers = this._host.optCastLimit;
               }
               this._host.pChar[1] = 1;
               this._host.pChar[2] = 10;
               this._host.pChar[3] = 27;
               this._host.pChar[4] = 2;
               v = int(this._host.no_wrestlers / 2) + 1;
               this._host.pChar[v] = 37;
               this._host.pChar[v + 1] = 43;
               this._host.pChar[v + 2] = 6;
               this._host.pChar[v + 3] = 42;
               if (this._host.Rnd(0, 1) == 0)
               {
                  this._host.matchStartPromo = 4;
               }
            }
            if (segment == 2)
            {
               this._host.GetMatchRules(3);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 50;
               this._host.pChar[2] = 53;
            }
            if (segment == 3)
            {
               this._host.GetMatchRules(9);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 47;
               this._host.pChar[2] = 48;
            }
            if (segment == 4)
            {
               this._host.GetMatchRules(12);
               this._host.AddGimmick(1);
               this._host.pChar[1] = 44;
               this._host.pChar[2] = 45;
               this._host.pChar[3] = 46;
            }
            if (segment == 5)
            {
               this._host.GetMatchRules(24);
               this._host.AddGimmick(25);
               this._host.pChar[1] = 4;
               this._host.pChar[2] = 12;
            }
            if (segment == 6)
            {
               this._host.GetMatchRules(14);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 15;
               this._host.pChar[2] = 23;
               this._host.pChar[3] = 16;
               this._host.pChar[4] = 13;
            }
            if (segment == 7)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 100;
               this._host.pChar[2] = 49;
            }
            if (segment == 8)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 55;
               this._host.pChar[2] = 54;
            }
            if (segment == 9)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 9;
               this._host.pChar[2] = 52;
            }
            if (segment == 10)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 51;
               this._host.pChar[2] = 28;
            }
            this._host.randy = this._host.Rnd(0, 8);
            if (this._host.randy >= 5 && this._host.randy <= 7 && segment != 1)
            {
               this._host.matchStartPromo = this._host.randy;
            }
         }
         if (card == 3)
         {
            this._host.fed = 4;
            this._host.arenaCurtain = 0;
            this._host.arenaBarriers = 1;
            this._host.arenaCrowd = 100;
            this._host.arenaPosts = 2;
            this._host.arenaPads = this._host.arenaPosts + 3;
            if (this._host.arenaPads >= 4)
            {
               this._host.arenaSupports = this._host.arenaPads - 3;
            }
            else
            {
               this._host.arenaSupports = this._host.arenaPads;
            }
            this._host.arenaRopes = 4;
            this._host.arenaApron = 2;
            this._host.arenaTrim = this._host.arenaApron;
            this._host.arenaCanvas = 1;
            this._host.arenaMat = 3;
            this._host.ringShape = 1;
            this._host.ringSize = 0.9;
            this._host.arenaShape = 1;
            if (segment == 1)
            {
               this._host.GetMatchRules(14);
               this._host.no_wrestlers = 6;
               this._host.AddGimmick(0);
               if (this._host.no_wrestlers > this._host.optCastLimit)
               {
                  this._host.no_wrestlers = this._host.optCastLimit;
               }
               this._host.pChar[1] = 15;
               this._host.pChar[2] = 33;
               this._host.pChar[3] = 12;
               v = int(this._host.no_wrestlers / 2) + 1;
               this._host.pChar[v] = 23;
               this._host.pChar[v + 1] = 100;
               this._host.pChar[v + 2] = 13;
            }
            if (segment == 2)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 62;
               this._host.pChar[2] = 23;
            }
            if (segment == 3)
            {
               this._host.GetMatchRules(3);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 57;
               this._host.pChar[2] = 61;
            }
            if (segment == 4)
            {
               this._host.GetMatchRules(7);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 74;
               this._host.pChar[2] = 65;
            }
            if (segment == 5)
            {
               this._host.GetMatchRules(5);
               this._host.AddGimmick(1);
               this._host.no_wrestlers = 4;
               this._host.pChar[1] = 14;
               this._host.pChar[2] = 86;
               this._host.pChar[3] = 68;
               this._host.pChar[4] = 77;
            }
            if (segment == 6)
            {
               this._host.GetMatchRules(11);
               this._host.AddGimmick(73);
               this._host.pChar[1] = 4;
               this._host.pChar[2] = 66;
            }
            if (segment == 7)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 99;
               this._host.pChar[2] = 53;
            }
            if (segment == 8)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 73;
               this._host.pChar[2] = 13;
            }
            if (segment == 9)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 87;
               this._host.pChar[2] = 64;
            }
            if (segment == 10)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 55;
               this._host.pChar[2] = 56;
            }
         }
         if (card == 4)
         {
            this._host.fed = 2;
            this._host.arenaCurtain = 0;
            this._host.arenaBarriers = 2;
            this._host.arenaCrowd = 100;
            this._host.arenaPosts = 2;
            this._host.arenaPads = 4;
            if (this._host.arenaPads >= 4)
            {
               this._host.arenaSupports = this._host.arenaPads - 3;
            }
            else
            {
               this._host.arenaSupports = this._host.arenaPads;
            }
            this._host.arenaRopes = 1;
            this._host.arenaApron = 1;
            this._host.arenaTrim = this._host.arenaApron;
            this._host.arenaCanvas = 2;
            this._host.arenaMat = 1;
            this._host.ringShape = 1;
            this._host.ringSize = 0.9;
            this._host.arenaShape = 1;
            if (segment == 1)
            {
               if (this._host.optDevice == 3)
               {
                  this._host.GetMatchRules(19);
               }
               else
               {
                  this._host.GetMatchRules(20);
               }
               this._host.AddGimmick(0);
               this._host.no_wrestlers = this._host.optCastLimit;
               if (this._host.matchTeams < 0)
               {
                  this._host.no_wrestlers = this._host.optCastLimit * 2;
               }
               if (this._host.no_wrestlers > 20)
               {
                  this._host.no_wrestlers = 20;
               }
               this._host.pChar[1] = 100;
            }
            if (segment == 2)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 38;
               this._host.pChar[2] = 36;
               this._host.matchStartPromo = 8;
            }
            if (segment == 3)
            {
               this._host.GetMatchRules(25);
               this._host.AddGimmick(5);
               this._host.pChar[1] = 40;
               this._host.pChar[2] = 17;
            }
            if (segment == 4)
            {
               this._host.GetMatchRules(1);
               this._host.AddGimmick(11);
               this._host.pChar[1] = 37;
               this._host.pChar[2] = 42;
            }
            if (segment == 5)
            {
               this._host.GetMatchRules(14);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 6;
               this._host.pChar[2] = 39;
               this._host.pChar[3] = 66;
               this._host.pChar[4] = 26;
            }
            if (segment == 6)
            {
               this._host.GetMatchRules(1);
               this._host.AddGimmick(13);
               this._host.pChar[1] = 45;
               this._host.pChar[2] = 46;
            }
            if (segment == 7)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 95;
               this._host.pChar[2] = 10;
            }
            if (segment == 8)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 35;
               this._host.pChar[2] = 44;
               this._host.matchStartPromo = 9;
            }
            if (segment == 9)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 56;
               this._host.pChar[2] = 43;
            }
            if (segment == 10)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 68;
               this._host.pChar[2] = 77;
            }
         }
         if (card == 5)
         {
            this._host.fed = 3;
            this._host.arenaCurtain = 0;
            this._host.arenaBarriers = 2;
            this._host.arenaCrowd = 20;
            this._host.arenaPosts = 1;
            this._host.arenaPads = 4;
            this._host.arenaRopes = 2;
            this._host.arenaApron = 1;
            this._host.arenaTrim = this._host.arenaApron;
            this._host.arenaCanvas = 4;
            this._host.arenaMat = 1;
            this._host.ringShape = 2;
            this._host.ringSize = 0.9;
            this._host.arenaShape = 1;
            if (segment == 1)
            {
               this._host.GetMatchRules(21);
               this._host.AddGimmick(0);
               this._host.arenaCage = 4;
            }
            if (segment == 2)
            {
               this._host.GetMatchRules(11);
               this._host.AddGimmick(0);
               this._host.arenaCage = 3;
               this._host.pChar[1] = 5;
               this._host.pChar[2] = 67;
            }
            if (segment == 3)
            {
               this._host.GetMatchRules(12);
               this._host.AddGimmick(1);
               this._host.pChar[1] = 85;
               this._host.pChar[2] = 98;
               this._host.pChar[3] = 29;
            }
            if (segment == 4)
            {
               this._host.GetMatchRules(1);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 39;
               this._host.pChar[2] = 1;
               this._host.matchStartPromo = 12;
            }
            if (segment == 5)
            {
               this._host.GetMatchRules(6);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 71;
               this._host.pChar[2] = 95;
               this._host.pChar[3] = 38;
            }
            if (segment == 6)
            {
               this._host.GetMatchRules(9);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 58;
               this._host.pChar[2] = 83;
            }
            if (segment == 7)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 81;
               this._host.pChar[2] = 76;
               this._host.matchStartPromo = 11;
            }
            if (segment == 8)
            {
               this._host.GetMatchRules(14);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 10;
               this._host.pChar[2] = 100;
               this._host.pChar[3] = 94;
               this._host.pChar[4] = 59;
               this._host.matchStartPromo = 10;
            }
            if (segment == 9)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 89;
               this._host.pChar[2] = 90;
            }
            if (segment == 10)
            {
               this._host.GetMatchRules(3);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 62;
               this._host.pChar[2] = 88;
            }
         }
         if (card == 6)
         {
            this._host.fed = 3;
            this._host.arenaCurtain = 0;
            this._host.arenaBarriers = 1;
            this._host.arenaCrowd = 50;
            this._host.arenaPosts = 1;
            this._host.arenaPads = 4;
            if (this._host.optRopes > 0)
            {
               this._host.arenaRopes = this._host.no_rope_colours + 2;
            }
            else
            {
               this._host.arenaRopes = 5;
            }
            this._host.arenaApron = 4;
            this._host.arenaTrim = 0;
            this._host.arenaCanvas = 4;
            this._host.arenaMat = 3;
            this._host.ringShape = 1;
            this._host.ringSize = 0.8;
            this._host.arenaShape = 1;
            if (segment == 1)
            {
               this._host.GetMatchRules(19);
               this._host.no_wrestlers = 10;
               this._host.matchTeams = 1;
               this._host.AddGimmick(0);
               if (this._host.no_wrestlers > this._host.optCastLimit)
               {
                  this._host.no_wrestlers = this._host.optCastLimit;
               }
               this._host.pChar[1] = 84;
               this._host.pChar[2] = 78;
               this._host.pChar[3] = 91;
               this._host.pChar[4] = 97;
               this._host.pChar[5] = 82;
               v = int(this._host.no_wrestlers / 2) + 1;
               this._host.pChar[v] = 58;
               this._host.pChar[v + 1] = 66;
               this._host.pChar[v + 2] = 15;
               this._host.pChar[v + 3] = 26;
               this._host.pChar[v + 4] = 18;
            }
            if (segment == 2)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(6);
               this._host.pChar[1] = 91;
               this._host.pChar[2] = 72;
            }
            if (segment == 3)
            {
               this._host.GetMatchRules(4);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 84;
               this._host.pChar[2] = 95;
            }
            if (segment == 4)
            {
               this._host.GetMatchRules(7);
               this._host.AddGimmick(1);
               this._host.pChar[1] = 18;
               this._host.pChar[2] = 78;
            }
            if (segment == 5)
            {
               this._host.GetMatchRules(12);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 62;
               this._host.pChar[2] = 76;
               this._host.pChar[3] = 35;
            }
            if (segment == 6)
            {
               this._host.GetMatchRules(14);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 68;
               this._host.pChar[2] = 77;
               this._host.pChar[3] = 57;
               this._host.pChar[4] = 61;
            }
            if (segment == 7)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 42;
               this._host.pChar[2] = 66;
               this._host.pChar[3] = 39;
            }
            if (segment == 8)
            {
               this._host.GetMatchRules(1);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 63;
               this._host.pChar[2] = 97;
               this._host.matchStartPromo = 14;
            }
            if (segment == 9)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 82;
               this._host.pChar[2] = 93;
            }
            if (segment == 10)
            {
               this._host.GetMatchRules(1);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 92;
               this._host.pChar[2] = 1;
               this._host.matchStartPromo = 13;
            }
         }
         if (card == 7)
         {
            this._host.fed = 2;
            this._host.arenaCurtain = 0;
            this._host.arenaBarriers = 1;
            this._host.arenaCrowd = 100;
            this._host.arenaPosts = 3;
            this._host.arenaPads = this._host.arenaPosts + 3;
            if (this._host.arenaPads >= 4)
            {
               this._host.arenaSupports = this._host.arenaPads - 3;
            }
            else
            {
               this._host.arenaSupports = this._host.arenaPads;
            }
            if (this._host.optRopes > 0)
            {
               this._host.arenaRopes = this._host.no_rope_colours + 2;
            }
            else
            {
               this._host.arenaRopes = 2;
            }
            this._host.arenaApron = 3;
            this._host.arenaTrim = this._host.arenaApron;
            this._host.arenaCanvas = 1;
            this._host.arenaMat = 3;
            this._host.ringShape = 1;
            this._host.ringSize = 0.9;
            this._host.arenaShape = 1;
            if (segment == 1)
            {
               this._host.GetMatchRules(15);
               this._host.no_wrestlers = 10;
               this._host.AddGimmick(0);
               if (this._host.no_wrestlers > this._host.optCastLimit)
               {
                  this._host.no_wrestlers = this._host.optCastLimit;
               }
               this._host.pChar[1] = 6;
               this._host.pChar[2] = 56;
               this._host.pChar[3] = 69;
               this._host.pChar[4] = 96;
               this._host.pChar[5] = 79;
               v = int(this._host.no_wrestlers / 2) + 1;
               this._host.pChar[v] = 45;
               this._host.pChar[v + 1] = 66;
               this._host.pChar[v + 2] = 196;
               this._host.pChar[v + 3] = 75;
               this._host.pChar[v + 4] = 193;
            }
            if (segment == 2)
            {
               this._host.GetMatchRules(15);
               this._host.no_wrestlers = 8;
               this._host.AddGimmick(0);
               if (this._host.no_wrestlers > this._host.optCastLimit)
               {
                  this._host.no_wrestlers = this._host.optCastLimit;
               }
               this._host.pChar[1] = 95;
               this._host.pChar[2] = 109;
               this._host.pChar[3] = 84;
               this._host.pChar[4] = 52;
               v = int(this._host.no_wrestlers / 2) + 1;
               this._host.pChar[v] = 48;
               this._host.pChar[v + 1] = 55;
               this._host.pChar[v + 2] = 53;
               this._host.pChar[v + 3] = 131;
            }
            if (segment == 3)
            {
               this._host.GetMatchRules(15);
               this._host.no_wrestlers = 8;
               this._host.AddGimmick(0);
               if (this._host.no_wrestlers > this._host.optCastLimit)
               {
                  this._host.no_wrestlers = this._host.optCastLimit;
               }
               this._host.pChar[1] = 15;
               this._host.pChar[2] = 57;
               this._host.pChar[3] = 73;
               this._host.pChar[4] = 14;
               v = int(this._host.no_wrestlers / 2) + 1;
               this._host.pChar[v] = 62;
               this._host.pChar[v + 1] = 35;
               this._host.pChar[v + 2] = 89;
               this._host.pChar[v + 3] = 76;
            }
            if (segment == 4)
            {
               this._host.GetMatchRules(11);
               this._host.no_wrestlers = 4;
               this._host.matchTeams = 2;
               this._host.AddGimmick(63);
               this._host.pChar[1] = 5;
               this._host.pChar[2] = 58;
               this._host.pChar[3] = 7;
               this._host.pChar[4] = 67;
            }
            if (segment == 5)
            {
               this._host.GetMatchRules(17);
               this._host.no_wrestlers = 6;
               this._host.AddGimmick(1);
               if (this._host.no_wrestlers > this._host.optCastLimit)
               {
                  this._host.no_wrestlers = this._host.optCastLimit;
               }
               this._host.pChar[1] = 44;
               this._host.pChar[2] = 45;
               this._host.pChar[3] = 46;
               v = int(this._host.no_wrestlers / 2) + 1;
               this._host.pChar[v] = 17;
               this._host.pChar[v + 1] = 75;
               this._host.pChar[v + 2] = 96;
            }
            if (segment == 6)
            {
               this._host.GetMatchRules(16);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 104;
               this._host.pChar[2] = 116;
               this._host.pChar[3] = 143;
               this._host.pChar[4] = 148;
            }
            if (segment == 7)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 80;
               this._host.pChar[2] = 79;
            }
            if (segment == 8)
            {
               this._host.GetMatchRules(3);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 55;
               this._host.pChar[2] = 95;
            }
            if (segment == 9)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 39;
               this._host.pChar[2] = 40;
            }
            if (segment == 10)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 0;
               this._host.pChar[2] = 100;
               this._host.matchStartPromo = 15;
            }
         }
         if (card == 8)
         {
            this._host.fed = 6;
            this._host.arenaCurtain = 0;
            this._host.arenaBarriers = 1;
            this._host.arenaCrowd = 75;
            this._host.arenaPosts = 2;
            this._host.arenaPads = 5;
            if (this._host.optRopes > 0)
            {
               this._host.arenaRopes = this._host.no_rope_colours + 6;
            }
            else
            {
               this._host.arenaRopes = 2;
            }
            this._host.arenaApron = 5;
            this._host.arenaTrim = 0;
            this._host.arenaCanvas = 3;
            this._host.arenaMat = 2;
            this._host.ringShape = 1;
            this._host.ringSize = 0.8;
            this._host.arenaShape = 1;
            if (segment == 1)
            {
               this._host.GetMatchRules(1);
               this._host.no_wrestlers = 6;
               this._host.matchTeams = 1;
               this._host.AddGimmick(11);
               this._host.matchStartPromo = 16;
               if (this._host.no_wrestlers > this._host.optCastLimit)
               {
                  this._host.no_wrestlers = this._host.optCastLimit;
               }
               this._host.pChar[1] = 36;
               this._host.pChar[2] = 159;
               this._host.pChar[3] = 72;
               v = int(this._host.no_wrestlers / 2) + 1;
               this._host.pChar[v] = 92;
               this._host.pChar[v + 1] = 37;
               this._host.pChar[v + 2] = 102;
            }
            if (segment == 2)
            {
               this._host.GetMatchRules(11);
               this._host.AddGimmick(73);
               this._host.pChar[1] = 190;
               this._host.pChar[2] = 103;
            }
            if (segment == 3)
            {
               this._host.GetMatchRules(16);
               this._host.AddGimmick(1);
               this._host.pChar[1] = 164;
               this._host.pChar[2] = 165;
               this._host.pChar[3] = 113;
               this._host.pChar[4] = 90;
            }
            if (segment == 4)
            {
               this._host.GetMatchRules(9);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 144;
               this._host.pChar[2] = 126;
            }
            if (segment == 5)
            {
               this._host.GetMatchRules(14);
               this._host.AddGimmick(3);
               this._host.pChar[1] = 104;
               this._host.pChar[2] = 116;
               this._host.pChar[3] = 143;
               this._host.pChar[4] = 148;
            }
            if (segment == 6)
            {
               this._host.GetMatchRules(12);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 171;
               this._host.pChar[2] = 72;
               this._host.pChar[3] = 91;
            }
            if (segment == 7)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(42);
               this._host.pChar[1] = 9;
               this._host.pChar[2] = 93;
            }
            if (segment == 8)
            {
               this._host.GetMatchRules(3);
               this._host.AddGimmick(0);
               this._host.pChar[1] = 153;
               this._host.pChar[2] = 68;
            }
            if (segment == 9)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(43);
               this._host.pChar[1] = 77;
               this._host.pChar[2] = 140;
            }
            if (segment == 10)
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(6);
               this._host.pChar[1] = 122;
               this._host.pChar[2] = 121;
            }
         }
         if (this._host.gamTutorial == 0 && this._host.matchStartPromo > 0 && this._host.matchStartPromo != 80 && this._host.matchStartPromo != 99)
         {
            if (this._host.promoUsed[this._host.matchStartPromo] > 0)
            {
               this._host.matchStartPromo = 0;
            }
         }
         this._host.CheckCast();
         cyc = 1;
         while (cyc <= this._host.no_wrestlers)
         {
            if (cyc <= int(this._host.no_wrestlers / 2))
            {
               this._host.pTeam[cyc] = 1;
            }
            else
            {
               this._host.pTeam[cyc] = 2;
            }
            cyc++;
         }
         cyc = 1;
         while (cyc <= this._host.no_plays)
         {
            if (this._host.pChar[cyc] == 0 || this._host.pChar[cyc] == null)
            {
               this._host.its = 0;
               do
               {
                  this._host.its += 1;
                  this._host.newbie = this._host.Rnd(1, this._host.no_chars);
               }
               while (this._host.its < 100 && (this._host.FindCharacter(this._host.newbie) > 0 || this._host.charFed[this._host.newbie] == 0));

               this._host.pChar[cyc] = this._host.newbie;
               if (this._host.no_refs > 0 && cyc == this._host.no_wrestlers + 1)
               {
                  if (this._host.FindCharacter(2) > 0)
                  {
                     this._host.pChar[cyc] = 3;
                  }
                  else
                  {
                     this._host.pChar[cyc] = this._host.Rnd(1, 3);
                  }
               }
            }
            this._host.matchCast[cyc] = this._host.pChar[cyc];
            cyc++;
         }
      }

      public function DescribeSegment(n:int, winner:int):void
      {
         var gimmickLine:String = null;
         var matchLine:String = null;
         var star:int = 0;
         var opponent:int = 0;
         if (this._host.gamCard != 0)
         {
            this._host.ReadCard(this._host.gamCard, n);
         }
         trace("Describing segment " + n + " cyc=" + this._host.cyc);
         for (this._host.count = 1; this._host.count <= 5; this._host.cardText[n][this._host.count] = "", ++this._host.count)
         {
         }
         gimmickLine = this._host.DescribeGimmick();
         matchLine = this._host.DescribeMatch();
         if (matchLine == "Tag Team" && gimmickLine == "Tag Championship")
         {
            matchLine = "";
         }
         else if (this._host.FirstWord(matchLine) == "Tag" || this._host.LastWord(matchLine) == "Team")
         {
            if (this._host.FirstWord(gimmickLine) == "Tag" || this._host.LastWord(gimmickLine) == "Team")
            {
               gimmickLine = "";
            }
         }
         if (gimmickLine == matchLine)
         {
            gimmickLine = "";
         }
         if (matchLine == "One On One")
         {
            matchLine = "";
         }
         if (this._host.LastWord(gimmickLine) == "Games" && matchLine == "War")
         {
            matchLine = "";
         }
         if (gimmickLine != "" && matchLine == "")
         {
            this._host.cardText[n][1] = gimmickLine;
         }
         if (gimmickLine == "" && matchLine != "")
         {
            this._host.cardText[n][1] = matchLine;
         }
         if (gimmickLine != "" && matchLine != "")
         {
            this._host.cardText[n][1] = gimmickLine + " " + matchLine;
         }
         this._host.cardWinlight[n] = 0;
         star = 1;
         opponent = 2;
         if (this._host.matchTeams > 0)
         {
            opponent = int(this._host.no_wrestlers / 2) + 1;
         }
         this._host.cardText[n][2] = this._host.charName[this._host.pChar[star]];
         this._host.cardText[n][3] = "Vs";
         this._host.cardText[n][4] = this._host.charName[this._host.pChar[opponent]];
         if (winner == star)
         {
            this._host.cardWinlight[n] = 2;
         }
         if (winner == opponent)
         {
            this._host.cardWinlight[n] = 4;
         }
         if (this._host.matchTeams > 0)
         {
            this._host.cardText[n][2] = this._host.FindTeamName(star);
            this._host.cardText[n][4] = this._host.FindTeamName(opponent);
            if (this._host.gamMode == 2 && this._host.gamSchedule[this._host.gamDate] == 4 && n == 1)
            {
               this._host.cardText[n][2] = this._host.fedName[this._host.charFed[this._host.pChar[star]]];
               this._host.cardText[n][4] = this._host.fedName[this._host.charFed[this._host.pChar[opponent]]];
            }
            if (this._host.pTeam[winner] == this._host.pTeam[star])
            {
               this._host.cardWinlight[n] = 2;
            }
            if (this._host.pTeam[winner] == this._host.pTeam[opponent])
            {
               this._host.cardWinlight[n] = 4;
            }
         }
         else
         {
            if (this._host.no_wrestlers == 3)
            {
               this._host.cardText[n][2] = this._host.ShortName(this._host.charName[this._host.pChar[1]], 1);
               this._host.cardText[n][4] = this._host.ShortName(this._host.charName[this._host.pChar[2]], 1) + " vs " + this._host.ShortName(this._host.charName[this._host.pChar[3]], 1);
               if (winner > 0)
               {
                  this._host.cardWinlight[n] = 2;
                  this._host.cardText[n][2] = this._host.charName[this._host.pChar[winner]];
                  if (winner == 1)
                  {
                     this._host.cardText[n][4] = this._host.ShortName(this._host.charName[this._host.pChar[2]], 1) + " vs " + this._host.ShortName(this._host.charName[this._host.pChar[3]], 1);
                  }
                  if (winner == 2)
                  {
                     this._host.cardText[n][4] = this._host.ShortName(this._host.charName[this._host.pChar[1]], 1) + " vs " + this._host.ShortName(this._host.charName[this._host.pChar[3]], 1);
                  }
                  if (winner == 3)
                  {
                     this._host.cardText[n][4] = this._host.ShortName(this._host.charName[this._host.pChar[1]], 1) + " vs " + this._host.ShortName(this._host.charName[this._host.pChar[2]], 1);
                  }
               }
            }
            if (this._host.no_wrestlers == 4)
            {
               this._host.cardText[n][2] = this._host.ShortName(this._host.charName[this._host.pChar[1]], 1) + " vs " + this._host.ShortName(this._host.charName[this._host.pChar[2]], 1);
               this._host.cardText[n][4] = this._host.ShortName(this._host.charName[this._host.pChar[3]], 1) + " vs " + this._host.ShortName(this._host.charName[this._host.pChar[4]], 1);
            }
            if (this._host.no_wrestlers > 4 || this._host.no_wrestlers >= 4 && winner > 0)
            {
               if (winner > 0)
               {
                  this._host.cardWinlight[n] = 2;
                  this._host.cardText[n][2] = this._host.charName[this._host.pChar[winner]];
                  this._host.cardText[n][4] = this._host.no_wrestlers - 1 + " opponents";
               }
               else
               {
                  for (this._host.count = 2; this._host.count <= 4; this._host.cardText[n][this._host.count] = "", ++this._host.count)
                  {
                  }
                  this._host.cardText[n][5] = this._host.no_wrestlers + " Participants";
               }
            }
         }
         if (this._host.gamCard == 2 && n == 1)
         {
            this._host.cardText[n][2] = "Wrestling Revolution";
            this._host.cardText[n][4] = "Sports Entertainment";
         }
         if (this._host.gamCard == 3 && n == 1)
         {
            this._host.cardText[n][2] = "Old Generation";
            this._host.cardText[n][4] = "New Generation";
         }
         if (this._host.gamCard == 6 && n == 1)
         {
            this._host.cardText[n][2] = "British Empire";
            this._host.cardText[n][4] = "The World";
         }
         if (this._host.gamCard == 7)
         {
            if (n == 2)
            {
               this._host.cardText[n][2] = "Maple Leaf";
               this._host.cardText[n][4] = "All American";
            }
            if (n == 3)
            {
               this._host.cardText[n][2] = "Rising Sun";
               this._host.cardText[n][4] = "West Indies";
            }
            if (n == 10)
            {
               this._host.cardText[n][1] = "Mystery Guest";
               this._host.cardText[n][2] = "???";
            }
         }
         if (this._host.gamCard < 0)
         {
            trace("Overriding with training slot names");
            for (this._host.count = 1; this._host.count <= 4; this._host.cardText[n][this._host.count] = "", ++this._host.count)
            {
            }
            if (n == 1)
            {
               this._host.cardText[n][5] = "Sparring Match";
            }
            if (n == 2)
            {
               this._host.cardText[n][5] = "Basic Training";
            }
            if (n == 3)
            {
               this._host.cardText[n][5] = "Combat Training";
            }
            if (n == 4)
            {
               this._host.cardText[n][5] = "Grappling";
            }
            if (n == 5)
            {
               this._host.cardText[n][5] = "Rear Moves";
            }
            if (n == 6)
            {
               this._host.cardText[n][5] = "Flying Moves";
            }
            if (n == 7)
            {
               this._host.cardText[n][5] = "Submissions";
            }
            if (n == 8)
            {
               this._host.cardText[n][5] = "Pinning";
            }
            if (n == 9)
            {
               this._host.cardText[n][5] = "Weapons";
            }
         }
         if (this._host.gamMode == 2)
         {
            if (this._host.segTime[n] + this._host.segScore[n] > 0)
            {
               if (this._host.gamSchedule[this._host.gamDate] == 4)
               {
                  if (n == 2)
                  {
                     this._host.cardText[n][1] = this._host.fedBeltName[this._host.charFed[this._host.gamChar]][1] + " Championship Round";
                  }
                  if (n == 3)
                  {
                     this._host.cardText[n][1] = this._host.fedBeltName[this._host.charFed[this._host.gamChar]][2] + " Championship Round";
                  }
                  if (n == 4)
                  {
                     this._host.cardText[n][1] = "Tag Championship Round";
                  }
               }
            }
            else
            {
               for (this._host.count = 1; this._host.count <= 4; this._host.cardText[n][this._host.count] = "", ++this._host.count)
               {
               }
               if (n == 1)
               {
                  this._host.cardText[n][5] = "Main Event";
               }
               if (this._host.no_segments <= 7)
               {
                  if (n == 2)
                  {
                     this._host.cardText[n][5] = "Mid Card";
                  }
                  if (n == 3)
                  {
                     this._host.cardText[n][5] = "Mid Card";
                  }
                  if (n == 4)
                  {
                     this._host.cardText[n][5] = "Under Card";
                  }
                  if (n == 5)
                  {
                     this._host.cardText[n][5] = "Under Card";
                  }
                  if (n == 6)
                  {
                     this._host.cardText[n][5] = "Under Card";
                  }
               }
               else
               {
                  if (n == 2)
                  {
                     this._host.cardText[n][5] = "Semi Main";
                  }
                  if (n == 3)
                  {
                     this._host.cardText[n][5] = "Semi Main";
                  }
                  if (n == 4)
                  {
                     this._host.cardText[n][5] = "Mid Card";
                  }
                  if (n == 5)
                  {
                     this._host.cardText[n][5] = "Mid Card";
                  }
                  if (n == 6)
                  {
                     this._host.cardText[n][5] = "Mid Card";
                  }
                  if (n == 7)
                  {
                     this._host.cardText[n][5] = "Under Card";
                  }
                  if (n == 8)
                  {
                     this._host.cardText[n][5] = "Under Card";
                  }
                  if (n == 9)
                  {
                     this._host.cardText[n][5] = "Under Card";
                  }
               }
               if (n == this._host.no_segments)
               {
                  this._host.cardText[n][5] = "Submit";
               }
               if (this._host.gamSchedule[this._host.gamDate] == 4)
               {
                  if (n == 1)
                  {
                     this._host.cardText[n][2] = this._host.fedName[this._host.charFed[this._host.gamChar]];
                     this._host.cardText[n][3] = "Vs";
                     this._host.cardText[n][4] = this._host.fedName[Math.abs(this._host.gamOpponent[this._host.gamDate])];
                     this._host.cardText[n][5] = "";
                  }
                  if (n == 2)
                  {
                     this._host.cardText[n][5] = this._host.fedBeltName[this._host.charFed[this._host.gamChar]][1] + " Championship Round";
                  }
                  if (n == 3)
                  {
                     this._host.cardText[n][5] = this._host.fedBeltName[this._host.charFed[this._host.gamChar]][2] + " Championship Round";
                  }
                  if (n == 4)
                  {
                     this._host.cardText[n][5] = "Tag Championship Round";
                  }
               }
            }
         }
         trace("Described segment " + n + " cyc=" + this._host.cyc);
      }

      public function UpdateLoadingDescription():void
      {
         this._host.gLoading.Text01.text = "";
         this._host.gLoading.Text02.text = "";
         this._host.gLoading.Text03.text = "";
         this._host.gLoading.Text04.text = "";
         if (this._host.screen == 50)
         {
            this._host.gLoading.Text01.text = this._host.DescribeGimmick();
            this._host.gLoading.Text02.text = this._host.DescribeMatch();
            this._host.gLoading.Text03.text = this._host.DescribeRules(1);
            this._host.gLoading.Text04.text = this._host.DescribeRules(2);
         }
         if (this._host.screen == 60)
         {
            this._host.gLoading.Text01.text = "Editing";
            this._host.gLoading.Text02.text = this._host.charName[this._host.editChar];
            this._host.gLoading.Text03.text = "Loading";
            this._host.gLoading.Text04.text = "Please Wait";
         }
         if (this._host.screen == 61)
         {
            this._host.gLoading.Text01.text = "Training";
            this._host.gLoading.Text02.text = this._host.charName[this._host.editChar];
            this._host.gLoading.Text03.text = "Loading";
            this._host.gLoading.Text04.text = "Please Wait";
         }
         if (this._host.screen >= 70 && this._host.screen <= 79)
         {
            this._host.gLoading.Text01.text = "Meeting";
            this._host.gLoading.Text02.text = this._host.charName[this._host.negChar];
            this._host.gLoading.Text03.text = "Loading";
            this._host.gLoading.Text04.text = "Please Wait";
         }
         this._host.ResizeTextfield(this._host.gLoading.Text01, 295, 69, 15);
         this._host.ResizeTextfield(this._host.gLoading.Text02, 295, 100, 14);
         this._host.ResizeTextfield(this._host.gLoading.Text03, 295, 133, 45);
         this._host.ResizeTextfield(this._host.gLoading.Text04, 295, 154, 45);
         this._host.gLoading.Ouya.gotoAndStop(2);
         this._host.gLoading.Diagram.gotoAndStop(2);
         this._host.gLoading.Ouya.visible = false;
         this._host.gLoading.Diagram.visible = false;
      }

      public function ResetCard():void
      {
         var cyc:int = 0;
         for (cyc = 1; cyc <= 10; this._host.ResetSegment(cyc), cyc++)
         {
         }
      }

      public function ResetSegment(cyc:int):void
      {
         this._host.segChar[cyc] = 0;
         this._host.segDescription[cyc] = "";
         this._host.segTime[cyc] = 0;
         this._host.segScore[cyc] = 0;
         this._host.segHardcore[cyc] = 0;
         this._host.segCardText[cyc] = new Array("", "", "", "", "", "");
         this._host.segCardHighlight[cyc] = 0;
      }

      public function CountSegments():int
      {
         var segments:int = 0;
         var cyc:int = 0;
         segments = 0;
         for (cyc = 1; cyc <= 10; cyc++)
         {
            if (this._host.segTime[cyc] > 0 || this._host.segScore[cyc] > 0)
            {
               segments += 1;
            }
         }
         return segments;
      }

      public function InitialRatings():void
      {
         var hyper:int = 0;
         this._host.gRatings = new RatingsClip();
         this._host.addChild(this._host.gRatings);
         this._host.gRatings.scaleX = this._host.resX;
         this._host.gRatings.scaleY = this._host.resY;
         if (this._host.optTV > 0)
         {
            this._host.offsetY = 11;
         }
         else
         {
            this._host.offsetY = 0;
         }
         this._host.gRatings.x = 300 * this._host.resX;
         this._host.gRatings.y = (22 + this._host.offsetY) * this._host.resY;
         this._host.gRatings.gotoAndStop(1);
         this._host.gRatings.visible = false;
         this._host.entWorkers = this._host.no_wrestlers;
         if (this._host.matchType == 2 && this._host.matchSmashes == 0 && this._host.matchCountOuts <= 2 || this._host.matchType >= 3 && this._host.matchType <= 4)
         {
            this._host.entWorkers += 1;
         }
         if (this._host.matchTeams == 2 && this._host.entWorkers > 4)
         {
            this._host.entWorkers = 4;
         }
         if (this._host.matchTeams < 0)
         {
            this._host.entWorkers = int(this._host.no_wrestlers / 2);
         }
         if (this._host.entWorkers < 2)
         {
            this._host.entWorkers = 2;
         }
         this._host.entHype = 1000;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_wrestlers; ++this._host.cyc)
         {
            hyper = int(this._host.pPop[this._host.cyc]);
            this._host.entHype += hyper * 10;
         }
         if (this._host.matchTeams < 0 && this._host.no_wrestlers > 2)
         {
            this._host.entHype /= 2;
         }
         if (this._host.matchTeams == 2 && this._host.no_wrestlers > 3)
         {
            this._host.factor = 25 + this._host.GetPercent(4, this._host.no_wrestlers);
            this._host.entHype = this._host.PercentOf(this._host.entHype, this._host.factor);
         }
         if (this._host.matchTeams <= 1)
         {
            if (this._host.matchType == 2 && this._host.matchSmashes == 0 && this._host.matchCountOuts <= 2 || this._host.matchType >= 3 && this._host.matchType <= 4)
            {
               this._host.entHype *= 1.25;
            }
         }
         this._host.FindChemistry();
         if (this._host.entFeud > 0)
         {
            this._host.entHype += this._host.entFeud * 2;
         }
         if (this._host.matchReward > 0 && this._host.matchReward != 4)
         {
            this._host.entHype *= 1.1;
         }
         this._host.entScore = this._host.entHype;
         this._host.entHardcore = 0;
         this._host.entTotal = 0;
         this._host.entEndScore = -1;
      }

      public function MonitorEntertainment():void
      {
         this._host.FindClose();
         this._host.FindChemistry();
         if (this._host.matchState >= 0)
         {
            this._host.entPotential = 0;
            this._host.divider = 0;
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_wrestlers; ++this._host.cyc)
            {
               if (this._host.pActive[this._host.cyc] > 0 && this._host.pEliminated[this._host.cyc] == 0)
               {
                  if (this._host.LegalMan(this._host.cyc))
                  {
                     this._host.entPotential += 35 + this._host.pPop[this._host.cyc] / 2;
                     this._host.divider += 1;
                  }
               }
            }
            if (this._host.entFeud > 0)
            {
               this._host.entPotential += this._host.entFeud / 10;
            }
            if (this._host.matchReward > 0 && this._host.matchReward != 4)
            {
               this._host.entPotential *= 1.05;
            }
            if (this._host.divider < 1)
            {
               this._host.divider = 1;
            }
            this._host.entPotential = int(this._host.entPotential / this._host.divider);
            if (this._host.entPotential > 90)
            {
               this._host.entPotential = 90;
            }
         }
         this._host.entBored = this._host.entLevel + this._host.optLength;
         if (this._host.optControl == 0 && (this._host.no_wrestlers == 2 || this._host.matchTeams == 2))
         {
            --this._host.entBored;
         }
         if (this._host.entChemistry == 0)
         {
            this._host.entBored += 1;
         }
         if (this._host.entClose == 0)
         {
            this._host.entBored += 1;
         }
         if (this._host.GetMatchRating(this._host.entTotal) >= 9)
         {
            this._host.entBored += 1;
         }
         if (this._host.entTotal > 6000)
         {
            this._host.entBored += 1;
         }
         if (this._host.entHardcore / this._host.entWorkers > 500)
         {
            this._host.entBored += 1;
         }
         if (this._host.matchTeams == 2 && this._host.matchState > 0 && this._host.teamSize[1] + this._host.teamSize[2] >= 4)
         {
            if (this._host.FindChaos() || this._host.pGround[this._host.teamLegal[1]] == this._host.arenaGround || this._host.pGround[this._host.teamLegal[2]] == this._host.arenaGround)
            {
               this._host.adder = 1;
               this._host.entBored += this._host.adder;
            }
         }
         if (this._host.matchActive >= 4 && this._host.matchTeams <= 1)
         {
            this._host.entBored += int(this._host.matchActive / 2) - 1;
         }
         this._host.entBoreTim = this._host.optLength + 1;
         if (this._host.matchTeams == 2 && this._host.no_wrestlers >= 4)
         {
            this._host.entBoreTim += 1;
         }
         if (this._host.matchType == 2 && this._host.matchSmashes == 0 && this._host.matchCountOuts <= 2 || this._host.matchType >= 3 && this._host.matchType <= 4)
         {
            this._host.entBoreTim += 1;
         }
         if (this._host.matchType == 5 && this._host.no_wrestlers >= 4 && this._host.matchCountOuts != 3 && this._host.matchSmashes == 0)
         {
            this._host.entBoreTim = this._host.optLength + int(this._host.no_wrestlers / 2);
         }
         if (this._host.matchTeams >= 0 && this._host.matchTimeLim > 1)
         {
            if (this._host.entBoreTim > this._host.matchTimeLim / 2)
            {
               this._host.entBoreTim = this._host.matchTimeLim / 2;
            }
         }
         if (this._host.matchMins != this._host.matchTimeLim - 1)
         {
            if (this._host.matchMins >= this._host.entBoreTim)
            {
               this._host.entBored += 1;
            }
            if (this._host.matchMins >= this._host.entBoreTim * 2)
            {
               this._host.entBored += 1;
            }
         }
         if (this._host.matchPromo > 0)
         {
            this._host.entBored = 0;
         }
         this._host.randy = this._host.Rnd(0, this._host.entPotential);
         if (this._host.randy <= this._host.entBored)
         {
            this._host.faller = 15 + this._host.entTotal / 250;
            if (this._host.optLength >= 3)
            {
               this._host.faller *= 0.75;
            }
            this._host.entScore -= this._host.faller;
         }
         if (this._host.randy <= 1)
         {
            this._host.entHardcore -= 1 + this._host.entHardcore / 100;
         }
         if (this._host.entHardcore < 0)
         {
            this._host.entHardcore = 0;
         }
         if (this._host.matchState == 0 && this._host.entScore < this._host.entHype)
         {
            this._host.entScore = this._host.entHype;
         }
         if (this._host.entScore < 0)
         {
            this._host.entScore = 0;
         }
         if (this._host.entScore / this._host.entWorkers > 6000)
         {
            this._host.entScore = 6000 * this._host.entWorkers;
         }
         this._host.entTotal = int(this._host.entScore / this._host.entWorkers);
         if (this._host.matchState < 0)
         {
            if (this._host.entEndScore < 0)
            {
               this._host.entEndScore = this._host.entTotal;
            }
            else
            {
               this._host.entTotal = this._host.entEndScore;
            }
         }
         if (this._host.cClick > 0 && this._host.keytim <= 0 && this._host.matchState > 0)
         {
            if (this._host.Reached(this._host.cMouseSX, 300 * this._host.resX, 70 * this._host.resX) && this._host.Reached(this._host.cMouseSY, 20 * this._host.resY, 40 * this._host.resY))
            {
               this._host.sClick.play();
               this._host.keytim = 5;
               this._host.entDisplay += 1;
               if (this._host.entDisplay > 2)
               {
                  this._host.entDisplay = 1;
               }
               this._host.ToggleRatingsDisplay(this._host.entDisplay);
            }
         }
         if (this._host.entDisplay > 0)
         {
            this._host.gRatings.gotoAndStop(this._host.GetMatchRating(this._host.entTotal));
            if (this._host.entDisplay >= 2)
            {
               this._host.gRatings.Score.text = this._host.DisplayFigure(this._host.entTotal);
               this._host.gRatings.ScoreOutline.text = this._host.gRatings.Score.text;
               this._host.gRatings.ScoreOutline2.text = this._host.gRatings.Score.text;
               if (this._host.matchState > 0)
               {
                  if (this._host.entFeud > 0)
                  {
                     this._host.gRatings.Heat.alpha = 1;
                  }
                  else
                  {
                     this._host.gRatings.Heat.alpha = 0;
                  }
                  if (this._host.entClose > 0)
                  {
                     this._host.gRatings.Close.alpha = 1;
                  }
                  else
                  {
                     this._host.gRatings.Close.alpha = 0.2;
                  }
                  if (this._host.entChemistry > 0)
                  {
                     this._host.gRatings.Chemistry.alpha = 1;
                  }
                  else
                  {
                     this._host.gRatings.Chemistry.alpha = 0.2;
                  }
                  this._host.gRatings.Time.alpha = 0.2;
                  if (this._host.matchMins != this._host.matchTimeLim - 1)
                  {
                     if (this._host.matchMins >= this._host.entBoreTim)
                     {
                        this._host.gRatings.Time.alpha = 0.6;
                     }
                     if (this._host.matchMins >= this._host.entBoreTim * 2)
                     {
                        this._host.gRatings.Time.alpha = 1;
                     }
                  }
                  if (this._host.entHardcore / this._host.entWorkers > 500)
                  {
                     this._host.gRatings.Hardcore.alpha = 1;
                  }
                  else
                  {
                     this._host.gRatings.Hardcore.alpha = 0.2;
                  }
               }
            }
         }
      }

      public function ToggleRatingsDisplay(display:int):void
      {
         if (display > 0)
         {
            this._host.gRatings.visible = true;
         }
         else
         {
            this._host.gRatings.visible = false;
         }
         if (display == 1)
         {
            this._host.gRatings.Score.visible = false;
            this._host.gRatings.ScoreOutline.visible = false;
            this._host.gRatings.ScoreOutline2.visible = false;
            this._host.gRatings.Potential.visible = false;
            this._host.gRatings.PotentialOutline.visible = false;
         }
         if (display >= 2)
         {
            this._host.gRatings.Score.visible = true;
            this._host.gRatings.ScoreOutline.visible = true;
            this._host.gRatings.ScoreOutline2.visible = true;
            this._host.gRatings.Potential.visible = false;
            this._host.gRatings.PotentialOutline.visible = false;
         }
         this._host.gRatings.Heat.alpha = 0;
         this._host.gRatings.Close.alpha = 0;
         this._host.gRatings.Chemistry.alpha = 0;
         this._host.gRatings.Time.alpha = 0;
         this._host.gRatings.Hardcore.alpha = 0;
      }

      public function FindClose():void
      {
         var healthTotal:int = 0;
         var healthAverage:int = 0;
         this._host.entClose = 1;
         healthTotal = 0;
         healthAverage = 0;
         this._host.divider = 0;
         this._host.teamHealth[1] = 0;
         this._host.teamHealth[2] = 0;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_wrestlers; ++this._host.cyc)
         {
            if (this._host.pActive[this._host.cyc] > 0 && this._host.pRole[this._host.cyc] == 1 && this._host.pEliminated[this._host.cyc] == 0)
            {
               this._host.teamHealth[this._host.pTeam[this._host.cyc]] += this._host.pHealth[this._host.cyc];
               if (this._host.LegalMan(this._host.cyc))
               {
                  healthTotal += this._host.pHealth[this._host.cyc];
                  this._host.divider += 1;
                  if (this._host.matchType >= 2 && this._host.matchType <= 4 && this._host.matchLeader > 0)
                  {
                     if (this._host.matchTeams <= 0 && this._host.pFalls[this._host.cyc] < this._host.pFalls[this._host.matchLeader])
                     {
                        this._host.entClose = 0;
                     }
                  }
               }
            }
         }
         healthAverage = healthTotal / this._host.divider;
         if (this._host.matchType >= 2 && this._host.matchType <= 4 && this._host.matchTeams > 0 && this._host.teamFalls[1] != this._host.teamFalls[2])
         {
            this._host.entClose = 0;
         }
         if (this._host.matchTeams > 0)
         {
            if (this._host.teamSize[1] == this._host.teamSize[2])
            {
               this._host.offset = 100 * this._host.optLength;
               if (this._host.teamHealth[1] + this._host.offset > (this._host.teamHealth[2] + this._host.offset) * 2 || this._host.teamHealth[2] + this._host.offset > (this._host.teamHealth[1] + this._host.offset) * 2)
               {
                  this._host.entClose = 0;
               }
            }
            else
            {
               this._host.entClose = 0;
            }
         }
         if (this._host.entClose > 0 && this._host.matchTeams != 1)
         {
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_wrestlers; ++this._host.cyc)
            {
               if (this._host.pActive[this._host.cyc] > 0 && this._host.pEliminated[this._host.cyc] == 0)
               {
                  if (this._host.LegalMan(this._host.cyc))
                  {
                     if (this._host.GetPercent(this._host.pHealth[this._host.cyc], 5000 * this._host.optLength) < this._host.GetPercent(healthAverage, 5000 * this._host.optLength) - 15)
                     {
                        this._host.entClose = 0;
                     }
                     if (this._host.GetPercent(this._host.pHealth[this._host.cyc], 5000 * this._host.optLength) > this._host.GetPercent(healthAverage, 5000 * this._host.optLength) + 15)
                     {
                        this._host.entClose = 0;
                     }
                  }
               }
            }
         }
         if (this._host.matchCountOuts == 3 || this._host.matchSmashes > 0)
         {
            this._host.entClose = 1;
         }
      }

      public function FindChemistry():void
      {
         var contact:int = 0;
         this._host.entChemistry = 0;
         this._host.entFeud = 0;
         if (this._host.no_wrestlers == 2 || this._host.matchTeams == 2)
         {
            this._host.cyc = this._host.teamLegal[1];
            this._host.v = this._host.teamLegal[2];
            if (this._host.charHeel[this._host.pChar[this._host.cyc]] != this._host.charHeel[this._host.pChar[this._host.v]])
            {
               this._host.entChemistry = 1;
            }
            if (this._host.pChar[this._host.cyc] == this._host.charRelationship[this._host.pChar[this._host.v]][5] || this._host.pChar[this._host.v] == this._host.charRelationship[this._host.pChar[this._host.cyc]][5])
            {
               this._host.entChemistry = 1;
            }
            if (this._host.pChar[this._host.cyc] == this._host.charRelationship[this._host.pChar[this._host.v]][4] || this._host.pChar[this._host.v] == this._host.charRelationship[this._host.pChar[this._host.cyc]][4])
            {
               this._host.entFeud = (this._host.charStat[this._host.pChar[this._host.cyc]][1] + this._host.charStat[this._host.pChar[this._host.v]][1]) / 2;
            }
         }
         else
         {
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_wrestlers; ++this._host.cyc)
            {
               if (this._host.pActive[this._host.cyc] > 0 && this._host.pEliminated[this._host.cyc] == 0)
               {
                  for (this._host.v = 1; this._host.v <= this._host.no_wrestlers; ++this._host.v)
                  {
                     if (this._host.pActive[this._host.v] > 0 && this._host.pEliminated[this._host.v] == 0)
                     {
                        contact = 0;
                        if (this._host.pControl[this._host.cyc] == 2 || this._host.pControl[this._host.v] == 2)
                        {
                           if (this._host.pAttacker[this._host.cyc] == this._host.v || this._host.pAttacker[this._host.v] == this._host.cyc)
                           {
                              contact = 1;
                           }
                        }
                        else if (this._host.pFoc[this._host.cyc] == this._host.v && this._host.pFoc[this._host.v] == this._host.cyc)
                        {
                           contact = 1;
                        }
                        if (contact > 0)
                        {
                           if (this._host.charHeel[this._host.pChar[this._host.cyc]] != this._host.charHeel[this._host.pChar[this._host.v]] && this._host.pTeam[this._host.cyc] != this._host.pTeam[this._host.v])
                           {
                              this._host.entChemistry = 1;
                           }
                           if (this._host.pChar[this._host.cyc] == this._host.charRelationship[this._host.pChar[this._host.v]][5] || this._host.pChar[this._host.v] == this._host.charRelationship[this._host.pChar[this._host.cyc]][5])
                           {
                              this._host.entChemistry = 1;
                           }
                           if (this._host.pChar[this._host.cyc] == this._host.charRelationship[this._host.pChar[this._host.v]][4] || this._host.pChar[this._host.v] == this._host.charRelationship[this._host.pChar[this._host.cyc]][4])
                           {
                              this._host.entFeud = (this._host.charStat[this._host.pChar[this._host.cyc]][1] + this._host.charStat[this._host.pChar[this._host.v]][1]) / 2;
                           }
                        }
                     }
                  }
               }
            }
         }
      }

      public function FindChaos():int
      {
         var chaos:int = 0;
         var rioters:int = 0;
         chaos = 0;
         rioters = 0;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
         {
            if (this._host.pChaosTim[this._host.cyc] > 0)
            {
               rioters += 1;
            }
         }
         if (rioters >= this._host.no_wrestlers)
         {
            chaos = 1;
         }
         else
         {
            chaos = 0;
         }
         return chaos;
      }

      public function GetMatchRating(score:int):int
      {
         var rating:int = 0;
         rating = 1;
         if (score >= 1000)
         {
            rating = 2;
         }
         if (score >= 1500)
         {
            rating = 3;
         }
         if (score >= 2000)
         {
            rating = 4;
         }
         if (score >= 2500)
         {
            rating = 5;
         }
         if (score >= 3000)
         {
            rating = 6;
         }
         if (score >= 3500)
         {
            rating = 7;
         }
         if (score >= 4000)
         {
            rating = 8;
         }
         if (score >= 4500)
         {
            rating = 9;
         }
         if (score >= 5000)
         {
            rating = 10;
         }
         return rating;
      }

      public function GetShowScore():int
      {
         var score:int = 0;
         var completeSegments:int = 0;
         var magSegments:Number = NaN;
         var cyc:int = 0;
         score = 0;
         completeSegments = this._host.CountSegments();
         magSegments = 0;
         if (completeSegments > 0)
         {
            for (cyc = 1; cyc <= this._host.no_segments - 1; cyc++)
            {
               this._host.mag = 1;
               if (cyc == 1)
               {
                  this._host.mag = 1.75;
               }
               if (cyc == 2 || cyc == 3)
               {
                  this._host.mag = 1.25;
               }
               if (cyc >= 4 && cyc <= 6)
               {
                  this._host.mag = 1;
               }
               if (cyc >= 7)
               {
                  this._host.mag = 0.75;
               }
               score += this._host.segScore[cyc] * this._host.mag;
               trace("Segment " + cyc + " = " + this._host.segScore[cyc] * this._host.mag);
               if (this._host.segScore[cyc] + this._host.segTime[cyc] > 0)
               {
                  magSegments += this._host.mag;
               }
            }
            if (this._host.no_segments == 7)
            {
               score /= 7.25;
            }
            if (this._host.no_segments == 10)
            {
               score /= 9.5;
            }
         }
         trace("Average show score = " + score);
         return Math.round(score);
      }

      public function GetShowRating(score:int):int
      {
         var rating:int = 0;
         rating = 1;
         if (score >= 2000)
         {
            rating = 2;
         }
         if (score >= 2250)
         {
            rating = 3;
         }
         if (score >= 2500)
         {
            rating = 4;
         }
         if (score >= 2750)
         {
            rating = 5;
         }
         if (score >= 3000)
         {
            rating = 6;
         }
         if (score >= 3250)
         {
            rating = 7;
         }
         if (score >= 3500)
         {
            rating = 8;
         }
         if (score >= 3750)
         {
            rating = 9;
         }
         if (score >= 4000)
         {
            rating = 10;
         }
         return rating;
      }

      public function ApplyShowRating(fed:int, score:int):void
      {
         var impact:int = 0;
         this._host.fedOldPop[fed] = this._host.fedPop[fed];
         this._host.fedNewPop[fed] = int(50 + score / 100);
         if (this._host.GetShowRating(score) >= 10 && this._host.fedNewPop[fed] < this._host.fedOldPop[fed])
         {
            this._host.fedNewPop[fed] = this._host.fedOldPop[fed];
         }
         if (this._host.fedNewPop[fed] > 99)
         {
            this._host.fedNewPop[fed] = 99;
         }
         impact = 1;
         if (this._host.gamSchedule[this._host.gamDate] > 1)
         {
            impact += 1;
         }
         if (this._host.fedPop[fed] < this._host.fedNewPop[fed] - 10 || this._host.fedPop[fed] > this._host.fedNewPop[fed] + 10)
         {
            impact += 1;
         }
         if (this._host.fedNewPop[fed] > this._host.fedPop[fed] + impact)
         {
            this._host.fedNewPop[fed] = int(this._host.fedPop[fed]) + impact;
         }
         if (this._host.fedNewPop[fed] < this._host.fedPop[fed] - impact)
         {
            this._host.fedNewPop[fed] = int(this._host.fedPop[fed]) - impact;
         }
         if (this._host.fedNewPop[fed] > 99)
         {
            this._host.fedNewPop[fed] = 99;
         }
         trace("fedNewPop set to " + this._host.fedNewPop[fed]);
      }

      public function SimulateResult():void
      {
         var average:int = 0;
         var stats:int = 0;
         var hi:int = 0;
         var leader:int = 0;
         average = 0;
         stats = 0;
         hi = 0;
         leader = 0;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_wrestlers; ++this._host.cyc)
         {
            stats = this._host.PercentOf(this._host.StatAverage(this._host.pChar[this._host.cyc], 1) - 25, 50 + this._host.charHealth[this._host.pChar[this._host.cyc]] / 2);
            average += stats;
            if (stats > hi)
            {
               hi = stats;
               leader = this._host.cyc;
            }
            trace(this._host.charName[this._host.pChar[this._host.cyc]] + " stats=" + stats);
         }
         average /= this._host.no_wrestlers;
         this._host.factor = average / 75;
         if (this._host.entFeud > 0)
         {
            this._host.factor *= 1.1;
         }
         if (this._host.matchReward > 0 && this._host.matchReward != 4)
         {
            this._host.factor *= 1.1;
         }
         this._host.entScore = 6000 * this._host.factor;
         trace("Average=" + average + " maxScore=" + this._host.entScore);
         this._host.entScore = this._host.Rnd(this._host.entScore / 3, this._host.entScore);
         trace("randomized sccore=" + this._host.entScore);
         this._host.entScore *= this._host.entWorkers;
         this._host.entTotal = int(this._host.entScore / this._host.entWorkers);
         this._host.matchMins = this._host.Rnd(this._host.matchMins, this._host.matchMins + 10);
         this._host.matchSecs = this._host.Rnd(0, 59);
         if (this._host.matchTeams >= 0 && this._host.matchTimeLim > 0)
         {
            if (this._host.matchMins > this._host.matchTimeLim || this._host.matchType == 3 || this._host.matchType == 4)
            {
               this._host.matchMins = this._host.matchTimeLim;
               this._host.matchSecs = 0;
            }
         }
         do
         {
            this._host.matchWinner = this._host.Rnd(1, this._host.no_wrestlers);
            this._host.satisfied = 1;
            if (Boolean(this._host.Rnd(0, 1)) && this._host.matchWinner != leader)
            {
               this._host.satisfied = 0;
            }
            if (this._host.matchReward >= 1 && this._host.matchReward <= 3)
            {
               if (Boolean(this._host.Rnd(0, 1)) && this._host.TitleHolder(this._host.pChar[this._host.cyc]) != this._host.matchReward)
               {
                  this._host.satisfied = 0;
               }
            }
            if (this._host.matchState > 0 && this._host.matchActive > 0 && this._host.pActive[this._host.matchWinner] == 0)
            {
               this._host.satisfied = 0;
            }
            if (this._host.pEliminated[this._host.matchWinner] > 0)
            {
               this._host.satisfied = 0;
            }
         }
         while (this._host.satisfied == 0);

         if (this._host.matchLoser == 0)
         {
            do
            {
               this._host.matchLoser = this._host.Rnd(1, this._host.no_wrestlers);
            }
            while (this._host.pTeam[this._host.matchWinner] != this._host.pTeam[this._host.matchLoser]);

         }
         if (this._host.pFalls[this._host.matchWinner] == 0)
         {
            this._host.pFalls[this._host.matchWinner] = this._host.pFalls[this._host.matchLoser] + 1;
         }
         if (this._host.matchType == 5)
         {
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_wrestlers; ++this._host.cyc)
            {
               if (this._host.cyc != this._host.matchWinner && this._host.pEliminated[this._host.cyc] == 0)
               {
                  this._host.pFalls[this._host.Rnd(1, this._host.no_wrestlers)] = this._host.pFalls[this._host.Rnd(1, this._host.no_wrestlers)] + 1;
                  if (this._host.pTeam[this._host.cyc] == this._host.pTeam[this._host.matchWinner])
                  {
                     this._host.pEliminated[this._host.cyc] = this._host.Rnd(0, 1);
                  }
                  else
                  {
                     this._host.pEliminated[this._host.cyc] = 1;
                  }
               }
            }
            if (this._host.no_wrestlers > 2)
            {
               do
               {
                  this._host.matchFinalist = this._host.Rnd(1, this._host.no_wrestlers);
               }
               while (this._host.matchFinalist != this._host.matchWinner && this._host.matchFinalist != this._host.matchLoser);

            }
         }
         this._host.its = 0;
         do
         {
            this._host.matchWinStyle = this._host.Rnd(1, 7);
            this._host.satisfied = 1;
            this._host.its += 1;
            if (this._host.matchWinStyle == 1 && this._host.matchPins == 0)
            {
               this._host.satisfied = 0;
            }
            if (this._host.matchWinStyle == 2 && this._host.matchSubs == 0)
            {
               this._host.satisfied = 0;
            }
            if (this._host.matchWinStyle == 3 && this._host.matchKOs == 0)
            {
               this._host.satisfied = 0;
            }
            if (this._host.matchWinStyle == 4 && this._host.matchBlood == 0)
            {
               this._host.satisfied = 0;
            }
            if (this._host.matchWinStyle == 5 && this._host.matchCountOuts <= 2)
            {
               this._host.satisfied = 0;
            }
            if (this._host.matchWinStyle == 6 && this._host.matchRules == 0)
            {
               this._host.satisfied = 0;
            }
            if (this._host.matchWinStyle == 7 && this._host.matchSmashes == 0)
            {
               this._host.satisfied = 0;
            }
         }
         while (this._host.its < 100 && this._host.satisfied == 0);

         if (this._host.Rnd(0, 5) == 0)
         {
            this._host.matchWinner = 0;
            this._host.matchLoser = 0;
            this._host.matchWinStyle = 0;
         }
         this._host.EndMatch(this._host.matchWinner);
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
         {
            if (this._host.pActive[this._host.cyc] > 0)
            {
               this._host.pActive[this._host.cyc] = this._host.Rnd(100, 25000);
               if (this._host.pRole[this._host.cyc] == 1)
               {
                  if (this._host.pTeam[this._host.cyc] == this._host.pTeam[this._host.matchWinner])
                  {
                     this._host.pHealth[this._host.cyc] = this._host.Rnd(0, this._host.pHealth[this._host.cyc]);
                  }
                  else
                  {
                     this._host.pHealth[this._host.cyc] = this._host.Rnd(0, this._host.pHealth[this._host.cyc] / 2);
                  }
                  if (this._host.matchWinner > 0 && this._host.pTeam[this._host.cyc] != this._host.pTeam[this._host.matchWinner])
                  {
                     this._host.pHP[this._host.cyc] = 0;
                  }
               }
               else
               {
                  this._host.pHealth[this._host.cyc] = this._host.Rnd(this._host.pHealth[this._host.cyc] / 2, this._host.pHealth[this._host.cyc]);
               }
               this._host.chance = this._host.charStat[this._host.pChar[this._host.cyc]][6];
               if (this._host.matchRules == 0 || this._host.arenaCage > 0 || this._host.arenaRopes == -1)
               {
                  this._host.chance /= 2;
               }
               if (this._host.pRole[this._host.cyc] != 1)
               {
                  this._host.chance *= 2;
               }
               this._host.randy = this._host.Rnd(-1, this._host.chance);
               if (this._host.randy <= 0)
               {
                  this._host.pInjured[this._host.cyc] = this._host.Rnd(1, 4);
                  this._host.pHealth[this._host.cyc] = 0;
               }
               if (this._host.randy >= 1 && this._host.randy <= 4)
               {
                  this._host.pBlood[this._host.cyc] = this._host.randy;
               }
               if (this._host.matchWinStyle == 4 && this._host.matchLoser == this._host.cyc)
               {
                  this._host.pBlood[this._host.cyc] = 5;
               }
            }
         }
         if (this._host.matchLoser > 0)
         {
            if (this._host.matchPreset == 7 || this._host.matchPreset == 8 || this._host.matchPreset == 10)
            {
               this._host.pHealth[this._host.matchLoser] = 0;
            }
            if (this._host.matchPreset == 9)
            {
               this._host.pBlood[this._host.matchLoser] = 5;
            }
         }
      }

      public function ResetCast():void
      {
         var cyc:int = 0;
         for (cyc = 1; cyc <= 100; cyc++)
         {
            this._host.pChar[cyc] = 0;
            this._host.pControl[cyc] = 0;
            this._host.pGamepad[cyc] = 0;
            this._host.pManager[cyc] = 0;
            this._host.pClient[cyc] = 0;
            this._host.teamLegal[cyc] = 0;
            this._host.teamFalls[cyc] = 0;
         }
         this._host.matchPlayer = 0;
      }

      public function FindCharacter(char:int):int
      {
         var present:int = 0;
         var v:int = 0;
         present = 0;
         for (v = 1; v <= this._host.no_plays; v++)
         {
            if (char > 0 && this._host.pChar[v] == char)
            {
               present = v;
            }
         }
         return present;
      }

      public function FindInCast(char:int):int
      {
         var present:int = 0;
         var v:int = 0;
         present = 0;
         for (v = 1; v <= this._host.no_plays; v++)
         {
            if (char > 0 && this._host.matchCast[v] == char)
            {
               present = v;
            }
         }
         return present;
      }

      public function AddExtras():void
      {
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
         {
            if (this._host.pChar[this._host.cyc] == 0 || this._host.pChar[this._host.cyc] == null)
            {
               this._host.pChar[this._host.cyc] = this._host.Rnd(1, this._host.no_chars);
            }
         }
         this._host.no_managers = 0;
         if (this._host.optManagers > 0 || this._host.matchGimmick == 24)
         {
            if (this._host.matchTeams >= 0)
            {
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_wrestlers; ++this._host.cyc)
               {
                  if (this._host.no_plays < this._host.optCastLimit)
                  {
                     this._host.char = this._host.pChar[this._host.cyc];
                     if (this._host.gamMode > 0 && this._host.gamSchedule[this._host.gamDate] == 4)
                     {
                        this._host.pManager[this._host.cyc] = this._host.fedBooker[this._host.charFed[this._host.char]];
                     }
                     if (this._host.charRelationship[this._host.char][2] > 0)
                     {
                        if (this._host.FindCharacter(this._host.charRelationship[this._host.char][2]) == 0)
                        {
                           this._host.pManager[this._host.cyc] = this._host.charRelationship[this._host.char][2];
                        }
                     }
                     if (this._host.charRelationship[this._host.char][1] > 0)
                     {
                        if (this._host.FindCharacter(this._host.charRelationship[this._host.char][1]) == 0)
                        {
                           this._host.pManager[this._host.cyc] = this._host.charRelationship[this._host.char][1];
                        }
                     }
                     if (this._host.gamMode == 1 && this._host.matchGimmick == 24)
                     {
                        if (this._host.pChar[this._host.cyc] == this._host.negChar)
                        {
                           this._host.pManager[this._host.cyc] = this._host.gamChar;
                        }
                        else if (this._host.cyc == 1 && this._host.no_plays >= this._host.optCastLimit - 1)
                        {
                           this._host.pManager[this._host.cyc] = 0;
                        }
                     }
                     if (this._host.gamMode > 0 && this._host.charVacant[this._host.pManager[this._host.cyc]] > 0)
                     {
                        this._host.pManager[this._host.cyc] = 0;
                     }
                     if (this._host.matchStartPromo == 223)
                     {
                        if (this._host.gamMode != 1 && this._host.cyc == 1 || this._host.gamMode == 1 && this._host.char == this._host.gamChar)
                        {
                           this._host.pManager[this._host.cyc] = 0;
                        }
                     }
                     if (this._host.pManager[this._host.cyc] > 0)
                     {
                        if (this._host.FindCharacter(this._host.pManager[this._host.cyc]) == 0)
                        {
                           this._host.no_managers += 1;
                           this._host.no_plays += 1;
                           this._host.pChar[this._host.no_plays] = this._host.pManager[this._host.cyc];
                           this._host.pManager[this._host.cyc] = this._host.no_plays;
                           this._host.pClient[this._host.no_plays] = this._host.cyc;
                           trace("Adding " + this._host.charName[this._host.pChar[this._host.no_plays]] + " as manager for P" + this._host.cyc);
                        }
                     }
                  }
               }
            }
         }
         if (this._host.optIntruders > 0)
         {
            if (this._host.cueChar[1] > 0 || this._host.cueMins[1] > 0)
            {
               this._host.AddIntruder(this._host.cueChar[1]);
            }
            else
            {
               this._host.AddIntruder(0);
            }
            if (this._host.cueChar[2] > 0 || this._host.cueMins[2] > 0)
            {
               this._host.AddIntruder(this._host.cueChar[2]);
            }
            else if (this._host.no_wrestlers <= 4 && this._host.no_plays <= this._host.optCastLimit / 2)
            {
               this._host.AddIntruder(0);
            }
            if (this._host.cueChar[3] > 0 || this._host.cueMins[3] > 0)
            {
               this._host.AddIntruder(this._host.cueChar[3]);
            }
         }
      }

      public function AddIntruder(specify:int):void
      {
         var newbie:int = 0;
         if (this._host.no_plays < this._host.optCastLimit)
         {
            newbie = 0;
            this._host.its = 0;
            do
            {
               newbie = this._host.Rnd(1, this._host.no_chars);
               this._host.its += 1;
               this._host.satisfied = 1;
               if (this._host.gamMode == 2)
               {
                  this._host.chance = 6;
               }
               else
               {
                  this._host.chance = 3;
               }
               if (this._host.Rnd(0, this._host.chance) > 0 && this._host.fed > 0)
               {
                  newbie = int(this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])]);
               }
               this._host.randy = this._host.Rnd(0, this._host.no_wrestlers * 2);
               if (this._host.randy >= 1 && this._host.randy <= this._host.no_wrestlers)
               {
                  if (this._host.charRelationship[this._host.pChar[this._host.randy]][3] > 0)
                  {
                     newbie = int(this._host.charRelationship[this._host.pChar[this._host.randy]][3]);
                     if (this._host.fed > 0 && this._host.charFed[newbie] != this._host.fed && this._host.Rnd(0, 1) == 0)
                     {
                        this._host.satisfied = 0;
                     }
                  }
               }
               this._host.randy = this._host.Rnd(0, this._host.no_wrestlers * 2);
               if (this._host.randy >= 1 && this._host.randy <= this._host.no_wrestlers)
               {
                  if (this._host.charRelationship[this._host.pChar[this._host.randy]][4] > 0)
                  {
                     newbie = int(this._host.charRelationship[this._host.pChar[this._host.randy]][4]);
                     if (this._host.fed > 0 && this._host.charFed[newbie] != this._host.fed && this._host.Rnd(0, 1) == 0)
                     {
                        this._host.satisfied = 0;
                     }
                  }
               }
               trace("Considering " + newbie + " as intruder fed=" + this._host.fed);
               if (specify > 0 && this._host.its <= 1)
               {
                  newbie = specify;
               }
               if (newbie == 0 || this._host.charFed[newbie] == 0)
               {
                  this._host.satisfied = 0;
                  trace("Not satisifed because fed==0");
               }
               if (this._host.FindCharacter(newbie) > 0)
               {
                  this._host.satisfied = 0;
                  trace("Not satisifed because already in cast");
               }
            }
            while (this._host.its < 100 && this._host.satisfied == 0);

            this._host.no_plays += 1;
            this._host.pChar[this._host.no_plays] = newbie;
            this._host.pManager[this._host.no_plays] = 0;
            this._host.pClient[this._host.no_plays] = 0;
            trace("Adding " + this._host.charName[newbie] + " as an intruder");
         }
      }

      public function IncludeHuman():int
      {
         var human:int = 0;
         var v:int = 0;
         human = 0;
         v = 0;
         if (this._host.optMultiplayer == 1)
         {
            human = this._host.Counterpart(this._host.matchPlayer);
         }
         if (this._host.pControl[human] > 0)
         {
            human = 0;
         }
         if (human == 0)
         {
            for (v = 1; v <= this._host.no_wrestlers + this._host.no_refs + this._host.no_managers; v++)
            {
               if (this._host.optMultiplayer == 1 && this._host.pTeam[v] != this._host.pTeam[this._host.matchPlayer] || this._host.optMultiplayer == 2 && this._host.pTeam[v] == this._host.pTeam[this._host.matchPlayer])
               {
                  if (human == 0 && this._host.pControl[v] == 0)
                  {
                     human = v;
                  }
               }
            }
         }
         if (human == 0)
         {
            for (v = 1; v <= this._host.no_wrestlers + this._host.no_refs + this._host.no_managers; v++)
            {
               if (human == 0 && this._host.pControl[v] == 0)
               {
                  human = v;
               }
            }
         }
         return human;
      }

      public function LoadHealthMeter(id:int, cyc:int, displayX:int, displayY:int):void
      {
         var meterClip:MovieClip = null;
         this._host.meterFoc[id] = cyc;
         this._host.meterOldFoc[id] = this._host.meterFoc[id];
         this._host.char = this._host.pChar[cyc];
         this._host.meter[id] = new MeterClip();
         meterClip = this._host.meter[id];
         this._host.addChild(meterClip);
         meterClip.gotoAndStop(1);
         this._host.ChangeColour(meterClip.HealthMeter, 0, 1.25, 0);
         this._host.meter[id].visible = false;
         this._host.meterOldFoc[id] = 0;
         meterClip.scaleX = this._host.resX;
         meterClip.scaleY = this._host.resY;
         meterClip.x = displayX * this._host.resX;
         meterClip.y = displayY * this._host.resY;
         meterClip.Name.text = this._host.charName[this._host.char];
         meterClip.Outline.text = this._host.charName[this._host.char];
         meterClip.Count.text = "";
         meterClip.CountOutline.text = "";
         if (id > 1)
         {
            meterClip.scaleX = -this._host.resX;
            meterClip.Name.scaleX = -1;
            meterClip.Name.x = 153;
            meterClip.Outline.scaleX = -1;
            meterClip.Outline.x = 154;
            meterClip.Count.scaleX = -1;
            meterClip.Count.x = 143;
            meterClip.CountOutline.scaleX = -1;
            meterClip.CountOutline.x = 144;
         }
      }

      public function UpdateHealthMeter(id:int, cyc:int):void
      {
         var meterClip:MovieClip = null;
         var speeder:int = 0;
         var count:int = 0;
         meterClip = this._host.meter[id];
         if (this._host.meterFoc[id] != this._host.meterOldFoc[id])
         {
            this._host.char = this._host.pChar[cyc];
            meterClip.Name.text = this._host.charName[this._host.char];
            meterClip.Outline.text = this._host.charName[this._host.char];
            if (this._host.pInjured[cyc] == 0)
            {
               this._host.ChangeColour(meterClip.HealthMeter, 0, 1.25, 0);
            }
            this._host.pShowHealth[cyc] = this._host.pHealth[cyc];
            this._host.pShowHeat[cyc] = this._host.pHeat[cyc];
            this._host.meterOldFoc[id] = this._host.meterFoc[id];
         }
         speeder = Math.abs(this._host.pShowHealth[cyc] - this._host.pHealth[cyc]) / 10;
         if (speeder < 10)
         {
            speeder = 10;
         }
         if (this._host.pShowHealth[cyc] < this._host.pHealth[cyc])
         {
            this._host.pShowHealth[cyc] += speeder;
         }
         if (this._host.pShowHealth[cyc] > this._host.pHealth[cyc])
         {
            this._host.pShowHealth[cyc] -= speeder;
         }
         if (this._host.pShowHealth[cyc] >= this._host.pHealth[cyc] - speeder && this._host.pShowHealth[cyc] <= this._host.pHealth[cyc] + speeder)
         {
            this._host.pShowHealth[cyc] = this._host.pHealth[cyc];
         }
         meterClip.HealthMeter.scaleX = this._host.pShowHealth[cyc] / (this._host.optLength * 5000);
         var hpRatio:Number = this._host.pShowHealth[cyc] / (this._host.optLength * 5000);
         if (hpRatio >= 0.60)
         {
            this._host.ChangeColour(meterClip.HealthMeter, 0, 1.25, 0);
         }
         else if (hpRatio >= 0.35)
         {
            this._host.ChangeColour(meterClip.HealthMeter, 1.2, 1.1, 0);
         }
         else if (hpRatio >= 0.15)
         {
            this._host.ChangeColour(meterClip.HealthMeter, 1.3, 0.6, 0);
         }
         else
         {
            this._host.ChangeColour(meterClip.HealthMeter, 1.25, 0.15, 0.1);
         }
         var hud:BodyDamageHud = this._bodyHuds[id] as BodyDamageHud;
         if (hud == null || hud.parent != meterClip)
         {
            hud = new BodyDamageHud();
            hud.x = (id == 1) ? 2 : 126;
            hud.y = 26;
            meterClip.addChild(hud);
            this._bodyHuds[id] = hud;
         }
         hud.update(this._host.GetLimbDamageService(), cyc);
         var dHud:DualHandHud = this._dualHuds[id] as DualHandHud;
         if (dHud == null || dHud.parent != meterClip)
         {
            dHud = new DualHandHud();
            dHud.x = (id == 1) ? 38 : -10;
            dHud.y = 26;
            meterClip.addChild(dHud);
            this._dualHuds[id] = dHud;
         }
         dHud.update(this._host, this._host.GetDualHand() as DualHandItemService, cyc);
         if (this._host.pShowHeat[cyc] < this._host.pHeat[cyc])
         {
            this._host.pShowHeat[cyc] += 10;
         }
         if (this._host.pShowHeat[cyc] > this._host.pHeat[cyc])
         {
            this._host.pShowHeat[cyc] -= 10;
         }
         if (this._host.pShowHeat[cyc] >= this._host.pHeat[cyc] - 5 && this._host.pShowHeat[cyc] <= this._host.pHeat[cyc] + 5)
         {
            this._host.pShowHeat[cyc] = this._host.pHeat[cyc];
         }
         meterClip.HeatMeter.scaleX = this._host.pShowHeat[cyc] / 1000;
         this._host.GetSignatureFinisher().tickWrestler(cyc);
         if (this._host.pSpecial[cyc] <= 0 && this._host.GetSignatureFinisher().isSignatureReady(cyc))
         {
            // Pulsing gold momentum bar signals Signature Milestone is ready!
            this._host.ChangeColour(meterClip.HeatMeter, 1.35, 1.05 + Math.random() * 0.3, 0.1);
         }
         if (this._host.pSpecial[cyc] > 1)
         {
            this._host.randy = 0.9 + Math.random() / 2;
            this._host.ChangeColour(meterClip.HeatMeter, this._host.randy, this._host.randy, this._host.randy);
         }
         if (this._host.pSpecial[cyc] == 1)
         {
            this._host.ChangeColour(meterClip.HeatMeter, 1, 1, 1);
         }
         count = -1;
         if (this._host.matchType >= 2 && this._host.matchType <= 3)
         {
            if (this._host.LegalMan(cyc))
            {
               if (this._host.matchTeams > 0)
               {
                  count = int(this._host.teamFalls[this._host.pTeam[cyc]]);
               }
               else
               {
                  count = int(this._host.pFalls[cyc]);
               }
            }
            if (count >= 0)
            {
               meterClip.Count.text = count;
               meterClip.CountOutline.text = count;
            }
            else
            {
               meterClip.Count.text = "";
               meterClip.CountOutline.text = "";
            }
         }
      }

      public function DisplayMeters():void
      {
         var multi:int = 0;
         multi = 0;
         if (this._host.optMultiplayer > 0 && this._host.matchTeams <= 1)
         {
            for (this._host.v = 1; this._host.v <= this._host.no_plays; ++this._host.v)
            {
               if (this._host.pControl[this._host.v] > 0 && this._host.v != this._host.matchPlayer && multi == 0)
               {
                  multi = this._host.v;
               }
            }
         }
         if (this._host.matchTeams <= 1)
         {
            if (this._host.matchPlayer > 0)
            {
               this._host.meterFoc[1] = this._host.matchPlayer;
            }
            else if (this._host.camDefaultFoc > 0)
            {
               this._host.meterFoc[1] = this._host.camDefaultFoc;
            }
            if (multi > 0)
            {
               this._host.meterFoc[2] = multi;
            }
         }
         for (this._host.cyc = 1; this._host.cyc <= 2; ++this._host.cyc)
         {
            if (this._host.matchTeams == 2)
            {
               this._host.meterFoc[this._host.cyc] = this._host.teamLegal[this._host.cyc];
            }
            if (this._host.matchState > 0 && this._host.meterFoc[this._host.cyc] > 0)
            {
               if (this._host.meterOldFoc[this._host.cyc] == 0)
               {
                  this._host.meter[this._host.cyc].visible = true;
               }
               this._host.UpdateHealthMeter(this._host.cyc, this._host.meterFoc[this._host.cyc]);
            }
            else
            {
               if (this._host.meterOldFoc[this._host.cyc] > 0)
               {
                  this._host.meter[this._host.cyc].visible = false;
               }
               this._host.meterOldFoc[this._host.cyc] = 0;
            }
            if (this._host.gotim > 10 && this._host.keytim <= 0 && this._host.optMeters > 0 && this._host.matchPlayer > 0 && this._host.pActive[this._host.matchPlayer] > 0)
            {
               if (this._host.gamMode != 1 || this._host.optMultiplayer > 0)
               {
                  if (this._host.cClick > 0)
                  {
                     if (this._host.Reached(this._host.cMouseSY, 22 * this._host.resY, 25 * this._host.resY))
                     {
                        if (this._host.cyc == 1 && this._host.Reached(this._host.cMouseSX, 65 * this._host.resX, 90 * this._host.resX))
                        {
                           this._host.ControlNewPlayer(this._host.matchPlayer, 0, 0);
                           this._host.keytim = 10;
                        }
                        if (this._host.cyc == 2 && this._host.Reached(this._host.cMouseSX, 435 * this._host.resX, 90 * this._host.resX))
                        {
                           if (multi > 0)
                           {
                              this._host.ControlNewPlayer(multi, 0, 0);
                           }
                           else
                           {
                              this._host.ControlNewPlayer(this._host.matchPlayer, 0, 0);
                           }
                           this._host.keytim = 10;
                        }
                     }
                  }
               }
            }
         }
      }
   }
}
