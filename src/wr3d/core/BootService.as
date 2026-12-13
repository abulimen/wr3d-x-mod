package wr3d.core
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

   /**
    * Extracted timeline frame scripts (frame1..frame27) and boot/loading
    * lifecycle routines (MaskLoading, LoadingProgress, ResourcesLoaded,
    * LoadXMLData, onXMLLoadComplete).
    *
    * Bridges to MainTimeline state via host:Object during Option A migration
    * to preserve 100% behavioral parity.
    */
   public class BootService implements IBootService
   {
      private var _host:Object;

      public function BootService(host:Object)
      {
         this._host = host;
      }

      public function frame1():*
      {
         this._host.optDevice = 0;
         this._host.optRestore = 1;
         this._host.optLoad = 2;
         if (this._host.optDevice >= 2)
         {
            this._host.optLoad = 2;
            this._host.optRestore = 1;
         }
         this._host.optTV = 0;
         this._host.LoadXMLData();
         this._host.optRecord = 0;
         this._host.optControl = 1;
         this._host.optGamepad = -1;
         this._host.optMultiplayer = 0;
         this._host.optTextInput = 1;
         if (this._host.optDevice == 5)
         {
            this._host.optTV = 1;
            this._host.optGamepad = 1;
            this._host.optMultiplayer = 0;
            this._host.optTextInput = 2;
         }
         this._host.loadedDefaultChars = 0;
         this._host.loadedDefaultRosters = 0;
         this._host.loadedDeviceChars = 0;
         this._host.loadedDeviceRosters = 0;
         this._host.optFlare3D = 0;
         this._host.gamVersion = 1.62;
         this._host.gamOldVersion = 0;
         this._host.gamBootCount = 0;
         this._host.gamMode = 0;
         this._host.gamCard = 0;
         this._host.gamSegment = 1;
         this._host.gamTutorial = 0;
         this._host.gamTutorialProgress = 0;
         this._host.gamWrestler = 0;
         this._host.gamBooker = 0;
         this._host.gamCrossoverOffered = 0;
         this._host.gamPaid = new Array();
         this._host.gamPaid[1] = 0;
         this._host.gamPaid[2] = 0;
         this._host.gamPaid[1] = 1;
         this._host.gamPaid[2] = 1;
         this._host.screen = 0;
         this._host.oldScreen = 0;
         this._host.nextScreen = 0;
         this._host.screenPage = 0;
         this._host.screenAgenda = 0;
         this._host.screenLoaded = 0;
         this._host.screenPaused = 0;
         this._host.optFullscreen = 0;
         if (this._host.optDevice != 1)
         {
            this._host.optFullscreen = 1;
         }
         this._host.stage.scaleMode = StageScaleMode.EXACT_FIT;
         this._host.screenWidth = this._host.stage.stageWidth;
         this._host.screenHeight = this._host.stage.stageHeight;
         this._host.resX = this._host.screenWidth / 600;
         this._host.resY = this._host.screenHeight / 400;
         trace("optDevice=" + this._host.optDevice + " optFullscreen=" + this._host.optFullscreen);
         if (this._host.optDevice == 0 && this._host.optFullscreen > 0)
         {
            this._host.stage.displayState = StageDisplayState.FULL_SCREEN_INTERACTIVE;
         }
         this._host.screenDeviceWidth = Capabilities.screenResolutionX;
         this._host.screenDeviceHeight = Capabilities.screenResolutionY;
         if (this._host.FindHighest(Capabilities.screenResolutionX, Capabilities.screenResolutionY) == Capabilities.screenResolutionY)
         {
            this._host.screenDeviceWidth = Capabilities.screenResolutionY;
            this._host.screenDeviceHeight = Capabilities.screenResolutionX;
         }
         if (this._host.optDevice <= 1 && this._host.optFullscreen == 0)
         {
            this._host.screenDeviceWidth = this._host.screenWidth;
            this._host.screenDeviceHeight = this._host.screenHeight;
         }
         this._host.screenSize = this._host.FindHighest(Capabilities.screenResolutionX, Capabilities.screenResolutionY) / Capabilities.screenDPI;
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 0;
         this._host.leaveTim = 0;
         this._host.flashTim = 0;
         this._host.foc = 0;
         this._host.oldFoc = 0;
         this._host.cyc = 0;
         this._host.v = 0;
         this._host.a = 0;
         this._host.count = 0;
         this._host.n = 0;
         this._host.newbie = 0;
         this._host.temp = 0;
         this._host.randy = 0;
         this._host.chance = 0;
         this._host.tX = 0;
         this._host.tY = 0;
         this._host.tZ = 0;
         this._host.tA = 0;
         this._host.centreX = 0;
         this._host.centreY = 0;
         this._host.centreZ = 0;
         this._host.projectX = 0;
         this._host.projectY = 0;
         this._host.projectZ = 0;
         this._host.edgeX = 0;
         this._host.edgeY = 0;
         this._host.edgeZ = 0;
         this._host.northSide = 0;
         this._host.southSide = 0;
         this._host.eastSide = 0;
         this._host.westSide = 0;
         this._host.outer = 0;
         this._host.inner = 0;
         this._host.inside = 0;
         this._host.side = 0;
         this._host.offset = 0;
         this._host.offsetX = 0;
         this._host.offsetY = 0;
         this._host.offsetZ = 0;
         this._host.range = 0;
         this._host.rangeX = 0;
         this._host.rangeY = 0;
         this._host.rangeZ = 0;
         this._host.angle = 0;
         this._host.distance = 0;
         this._host.hi = 999999;
         this._host.nearest = 0;
         this._host.farthest = 0;
         this._host.anim = 0;
         this._host.animTim = 0;
         this._host.transition = 0;
         this._host.animA = 0;
         this._host.animB = 0;
         this._host.animC = 0;
         this._host.s = 0;
         this._host.startFrame = 0;
         this._host.intensity = 0;
         this._host.viable = 0;
         this._host.abort = 0;
         this._host.conflict = 0;
         this._host.accel = 0;
         this._host.factor = 0;
         this._host.scaler = 0;
         this._host.speeder = 0;
         this._host.speedX = 0;
         this._host.speedY = 0;
         this._host.speedZ = 0;
         this._host.r = 0;
         this._host.g = 0;
         this._host.b = 0;
         this._host.pain = 0;
         this._host.contact = 0;
         this._host.impactX = 0;
         this._host.impactY = 0;
         this._host.impactZ = 0;
         this._host.moving = 0;
         this._host.plat = 0;
         this._host.dir = 0;
         this._host.satisfied = 0;
         this._host.its = 0;
         this._host.w = 0;
         this._host.blocked = 0;
         this._host.ready = 0;
         this._host.level = 0;
         this._host.faller = 0;
         this._host.differ = 0;
         this._host.divider = 0;
         this._host.adder = 0;
         this._host.listX = 0;
         this._host.listY = 0;
         this._host.spacing = 0;
         this._host.min = 0;
         this._host.max = 0;
         this._host.runBlock = 0;
         this._host.excused = 0;
         this._host.tim = 0;
         this._host.delay = 0;
         this._host.confirmer = 0;
         this._host.stringer = "";
         this._host.namer = "";
         this._host.prefix = "";
         this._host.affix = "";
         this._host.lineA = "";
         this._host.lineB = "";
         this._host.optLieTim = 150;
         this._host.optCrawlTim = 50;
         this._host.optHealthTim = 250;
         this._host.optLevel = 2;
         this._host.optLength = 2;
         this._host.optOldLength = 2;
         this._host.optMusicVol = 70;
         this._host.optPromos = 1;
         this._host.optEntrances = 1;
         this._host.optTagControl = 0;
         this._host.optReferees = 1;
         this._host.optManagers = 1;
         this._host.optIntruders = 1;
         this._host.optFrameRate = 17;
         this._host.optTraining = 1;
         this._host.optLanguage = 0;
         this._host.optLabels = 1;
         this._host.optMeters = 1;
         this._host.optShadows = 2;
         this._host.optGore = 1;
         this._host.optFX = 3;
         this._host.optLight = 1;
         this._host.optFog = 1;
         this._host.optSmooth = 1;
         this._host.optSigns = 0;
         this._host.optCrowd = 2;
         this._host.optOutline = 1;
         this._host.optText = 0;
         this._host.optButtonSize = 0;
         this._host.optCastLimit = 45;
         this._host.optItemLimit = 10;
         this._host.optRopes = 1;
         this._host.optModels = 1;
         this._host.optExpressions = 1;
         this._host.optQuality = 0;
         this._host.optKeyPrompts = 1;
         this._host.optMenuDiagram = 1;
         this._host.optGameDiagram = 0;
         if (this._host.optDevice == 2 || this._host.optDevice == 4 || this._host.optDevice == 5)
         {
            this._host.optShadows = 1;
            this._host.optCrowd = 1;
            this._host.optLight = 0;
         }
         if (this._host.optDevice == 3)
         {
            this._host.optModels = 0;
            this._host.optShadows = 0;
            this._host.optRopes = 0;
            this._host.optCrowd = 1;
            this._host.optReferees = 0;
            this._host.optManagers = 0;
            this._host.optIntruders = 0;
            if (this._host.screenSize < 5)
            {
               this._host.optQuality = 1;
            }
         }
         this._host.SetQuality(this._host.optQuality);
         this._host.gPurchase = new Array();
         this._host.fileString = "";
         this._host.fileContents = new Array();
         this._host.no_saved = 0;
         if (this._host.optRestore > 0)
         {
            this._host.LoadSystem();
         }
         this._host.optPurchases = 0;
         if (this._host.optDevice != 2)
         {
            this._host.optPurchases = -1;
         }
         this._host.productUpgrade = "wr3d_booking";
         this._host.productBackstage = "wr3d_backstage";
         this._host.productKey = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA56la9LXrGMo0SEemEfy21VupT0Sx6rNoQaOxNaN1na4G/WpjYLwiEopsXwAki9420pf66nq7c6pu2QMAC2i4rIKNPXjwDoZ374Zrdj+bpLMgfAw854SSQCq1yadXYw4k0Kw69A6SFG37m2F51XoiNYT8gIZuAwyq/XWJSPRVZ5fnipSTy1NrTYB/8QAhCWpYR6ToPQUXooz1u48k5nimIFqMdHrMyODyxeILQXBPtXOw4iRS19e6EbJJ9BuOpM81TQMUaL9pjbozMwYldF9ev7Gk865LXCrRhKMeWYB4/UGeXhPTp93a1gveMwMQK2DJWj1ep68/vdynRVebpfh8UwIDAQAB";
         if (AndroidIAB.isSupported())
         {
            AndroidIAB.create();
         }
         else
         {
            this._host.optPurchases = -1;
            trace("Purchases not supported");
         }
         if (this._host.optPurchases >= 0)
         {
            AndroidIAB.androidIAB.startBillingService(this._host.productKey);
            AndroidIAB.androidIAB.addEventListener(AndroidBillingEvent.SERVICE_READY, this._host.onServiceReady);
            AndroidIAB.androidIAB.addEventListener(AndroidBillingEvent.SERVICE_NOT_SUPPORTED, this._host.onServiceUnsupported);
            AndroidIAB.androidIAB.addEventListener(AndroidBillingEvent.INVENTORY_LOADED, this._host.onInventoryLoaded);
            AndroidIAB.androidIAB.addEventListener(AndroidBillingErrorEvent.LOAD_INVENTORY_FAILED, this._host.onInventoryFailed);
            AndroidIAB.androidIAB.addEventListener(AndroidBillingEvent.ITEM_DETAILS_LOADED, this._host.onItemDetails);
            AndroidIAB.androidIAB.addEventListener(AndroidBillingErrorEvent.ITEM_DETAILS_FAILED, this._host.onDetailsFailed);
            AndroidIAB.androidIAB.addEventListener(AndroidBillingEvent.PURCHASE_SUCCEEDED, this._host.onPurchaseSuccess);
            AndroidIAB.androidIAB.addEventListener(AndroidBillingErrorEvent.PURCHASE_FAILED, this._host.onPurchaseFailed);
         }
         this._host.fontComicClass = new ComicFont();
         this._host.fontComic = new TextFormat();
         this._host.fontComic.font = this._host.fontComicClass.fontName;
         this._host.fontRevolutionClass = new RevolutionFont();
         this._host.fontRevolution = new TextFormat();
         this._host.fontRevolution.font = this._host.fontRevolutionClass.fontName;
         this._host.no_textfields = 0;
         this._host.textMessage = new Array();
         this._host.textOutline = new Array();
         this._host.fontResize = new TextFormat();
         this._host.textInput = "";
         this._host.comTim = 0;
         this._host.comText = "";
         this._host.comSubText = "";
         this._host.comColour = 16777215;
         this._host.comSubColour = 16755993;
         this._host.comTextX = 0;
         this._host.comTextY = 0;
         this._host.comIconX = 0;
         this._host.comIconY = 0;
         this._host.textFirstName = new Array("Vic", "Eddie", "Matt", "Liam", "Stuart", "Scott", "Mike", "Gez", "Adam", "Joe", "Lee", "Alan", "Dennis", "Peter", "Leon", "Andy", "Theo", "Dan", "Henry", "Grant", "Anton", "Desmond", "Arnie", "Tom", "Paul", "Tony", "Nick", "Steve", "Vince", "John", "Gordon", "Chris", "Rob", "Ray", "Mick", "Rick", "Abe", "Nate", "Dave", "David", "Ian", "Trent", "Fred", "Kanye", "Sean", "Shawn", "Nasir", "George", "Obie", "Robin", "Keith", "Tyler", "Theo", "Tim", "Jerry", "Larry", "Ted", "Lance", "Gareth", "Kevin", "Frank", "Bruce", "Gavin", "Cody", "Noel", "Simon", "Raul", "Patrick", "Martin", "Michael", "Eric", "James", "Pedro", "Jordan", "Kristoff", "Kendrick", "Jose", "Luvy", "Jay", "Ollie", "Marshall", "Nicholas", "Christopher", "Jesus", "Muhammad", "Will", "William", "Bill", "Todd", "Toby", "Thomas", "Arthur", "Howard", "Rupert", "Harold", "Phil", "Philip", "Jonathan", "Wyatt", "Jeremiah", "Jim", "Jimmy", "Vincent", "Ross", "Raymond", "Pete", "Tommy", "Billy", "Danny", "Matty", "Matthew", "Perry", "Douglas", "Leondre", "Leon", "Victor", "Andrew", "Silvio", "Edward", "Wayne", "Dwayne", "Randy", "Brian", "Barney", "Alfonso");
         this._host.textFemaleName = new Array("Vivian", "Elizabeth", "Deborah", "Rachel", "Ruth", "Mary", "Miriam", "Esther", "Sarah", "Jessica", "Leah", "Delilah", "Judith", "Veronica", "Catherine", "Emma", "Rebecca", "Vannessa", "Clara", "Naomi", "Nicola", "Monica", "Jezebel", "Victoria", "Jane", "Louisa", "Louise", "Emily", "Dawn", "Sharon", "Wendy", "Helen", "Samantha", "Heather", "Sheila", "Beth", "Rose", "Cassandra", "Laura", "Angelina", "Caroline", "Helen", "Karen", "Pamela", "Penelope", "Lisa", "Eliza", "Beatrice", "Fanny", "Jennifer", "Lucy", "Fay", "Amy", "Margaret", "Nancy", "Sally", "Sandra", "Claire", "Clare", "Lauren", "Tamara", "Jenny", "Trish", "Patricia", "Matilda", "Tawny", "Carmela", "Susan", "Kay", "Janet", "Deborah", "Debbie", "Stacey", "Linda", "Imogen", "Ruth");
         this._host.textSurname = new Array("Aceveda", "Sanders", "Grimm", "Clark", "Evans", "Bryant", "Madison", "Jackson", "Mackey", "Rooney", "Gaunt", "Collins", "Dickin", "Loveday", "Atkins", "Luther", "Walsch", "Vessey", "Osborne", "Diaz", "Sipowicz", "Taylor", "Jones", "Smith", "McCall", "Neeson", "Samson", "Simpson", "McMahon", "Hardass", "Compton", "Clapson", "Walker", "Kiljoy", "Cameron", "Blair", "Hawksbee", "Galloway", "Madden", "Austin", "Simmons", "Medavoy", "Lister", "Rimmer", "Bishop", "Hogan", "Duggan", "Lawler", "Brown", "Keaton", "Steiner", "Combs", "Carter", "Bush", "Nixon", "Mathers", "Schwarz", "Foster", "Robson", "Manson", "Pearce", "Epton", "Dearden", "Mitchell", "Mendoza", "Sayers", "Silva", "Calhoun", "Claudio", "Malinov", "Swanson", "Meekin", "Dickie", "James", "Zhmayev", "Beattie", "Milan", "MacDonald", "Wishnowski", "Santos", "Zimmermann", "Lindley", "Dones", "Martins", "Pedroso", "Law", "Corrigan", "Wright", "Kadir", "Perry", "Lopez", "Horn", "Hinkles", "Johnson", "Soprano", "Drebin", "Dufresne", "Dante", "Cena", "Orton", "Brooks", "Michaels", "Nash", "Honda", "Heyman", "Delgado", "Midwinter", "Chan", "Ambrose", "White", "Lamar", "McIntyre", "Bryan", "Stinson", "Stanson", "McCarthy", "Clinton", "Thatcher", "Hitchens", "Kaufman", "Lawler", "McQueen", "Bronson", "Manson", "Tookey", "Lector");
         this._host.textNickName = new Array("Lemonhead", "Wide Boy", "Hat Trick", "Tom Buckle", "Big Hit", "Super Lucha", "Machoman", "Heavyweight", "Thug Angel", "God\'s Son", "Escobar", "Young Boy", "K-Fab", "Super Tramp", "The Scientist", "Dirty Den", "Golden Balls", "Apex Predator", "Amazon", "Mr Tickle", "Handyman", "Lyracist", "Maitreya", "Piston Peter", "Fast Eddie", "Slick Rick", "Toadfish", "Octagon", "Cerebral Assassin", "Riverside", "Wussy Lee", "Scotbird", "Thunder Lips", "Agony Aunt", "Downtown", "Voodoo Child", "Little Voice", "Brother Bear", "Maverick", "Sure Shank", "iPac", "Iceman", "Kray-Z", "Wise Len", "Sunshine", "Terminator", "Safe Hands", "Fairy Tail", "Orthodox", "Deep Impact", "Road Pig", "X-Factor", "Spacker", "Fabulous M", "Menace", "Nasty Nas", "King Carter", "Messiah", "Paradox", "Syntax Error", "Zansibar", "Bent Rat", "Third Eye", "Tin Ear", "Iron Mic", "Apocolypto", "Warrior", "Cookie Dough", "King Sin", "Farrenheit", "Duke Nukem", "Body Bag", "Robin Banks", "Steroid Roy", "Bulletproof", "Assassin", "Nightmare");
         this._host.textMonth = new Array("", "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December");
         this._host.textEvent = new Array("None", "TV Taping", "Pay-Per-View", "Tournament", "Inter-Promotional", "Charity", "Memorial");
         this._host.textEvent[10] = "Injured";
         this._host.textInjury = new Array("Body", "Head", "Neck", "Neck", "Shoulder", "Rib", "Back", "Rib", "Groin", "Leg", "Leg");
         this._host.textOnOff = new Array("Off", "On", "On");
         this._host.textYesNo = new Array("No", "Yes");
         this._host.textControl = new Array("CPU", "Virtual Buttons", "Gamepad", "Versus Multiplayer", "Co-Op Multiplayer");
         if (this._host.optDevice <= 1)
         {
            this._host.textControl[1] = "Keyboard";
         }
         this._host.textLevel = new Array("Very Easy", "Easy", "Average", "Hard", "Very Hard", "Extremely Hard", "Legendary");
         this._host.textLength = new Array("", "Short", "Normal", "Long");
         this._host.textPresence = new Array("Never", "Only Small Matches", "Always");
         this._host.textTagControl = new Array("Whole Team", "Specific Wrestler");
         this._host.textTraining = new Array("Automated", "Interactive");
         this._host.textResolution = new Array("Stretched", "Proportionate", "Cropped", "Contained");
         this._host.textModelQuality = new Array("Basic", "Detailed");
         this._host.textShadows = new Array("Off", "Basic", "Real");
         this._host.textRopeQuality = new Array("Static", "Animated");
         this._host.textButtonSize = new Array("Small", "Large");
         this._host.textCageLogic = new Array("None", "Rise Above", "Trap Inside");
         this._host.textMatch = new Array("Training Session", "Confrontation", "One On One", "Best Of Three", "Iron Man", "Last Laugh", "Submission", "Last Man Standing", "To The Death", "First Blood", "Fist Fight", "Shoot Fight", "Triple Threat", "Handicap", "Tag Team", "Tag Elimination", "Simulteameous", "War", "Elimination", "Battle Royal", "Countdown Battle Royal", "Countdown Elimination", "Escape To Victory", "Furniture Smash", "Sumo Contest", "No Disqualification", "Elimination Chamber", "Ladder Match", "Hell In A Cell", "Fight Pit");
         this._host.textGimmick = new Array("", "Hardcore", "Furniture Smash", "Steel Cage", "Empty Arena", "Hell In A Cell", "Hair Vs Hair", "Loser Leaves", "Race Against Time", "Multiple Referee", "Guest Referee", "Office", "Handicap", "Backstage", "No Ring", "TLC", "Tag Team", "Team", "Fisticuffs", "Submission", "To The Death", "First Blood", "Torture Chamber", "Non Title", "Guest Manager", "Ropeless Ring", "Shoot Fight", "Barbed Wire", "Exploding", "Exploding Barbed Wire", "Inferno", "Blackout", "Disco", "One on One", "Triple Threat", "Fatal Fourway", "Five way", "Six Way", "Bar");
         this._host.textGimmick[41] = "Square";
         this._host.textGimmick[42] = "6 Sided";
         this._host.textGimmick[43] = "Octagon";
         this._host.textGimmick[44] = "War Games";
         this._host.textGimmick[51] = "Ropeless Square";
         this._host.textGimmick[52] = "Ropeless 6 Sided";
         this._host.textGimmick[53] = "Ropeless Octagon";
         this._host.textGimmick[54] = "Ropeless War Games";
         this._host.textGimmick[61] = "Square Cage";
         this._host.textGimmick[62] = "6 Sides Of Steel";
         this._host.textGimmick[63] = "Octagon Cage";
         this._host.textGimmick[64] = "Caged War Games";
         this._host.textGimmick[71] = "Ropeless Square Cage";
         this._host.textGimmick[72] = "Ropeless Hexagon";
         this._host.textGimmick[73] = "Ropeless Octagon Cage";
         this._host.textGimmick[74] = "Ropeless Cage War Games";
         this._host.textAim = new Array("Aimless", "First Fall Wins", "Best Of Three", "Most Falls Wins", "Last Fall Wins", "Elimination");
         this._host.textRules = new Array("Hardcore", "Inside Ring", "Strict");
         this._host.textFormat = new Array("Individuals", "Teams", "Tag Teams");
         this._host.textIgnore = new Array("Ignore", "Count");
         this._host.textKOs = new Array("Ignore", "No Health", "10 Count");
         this._host.textCountOuts = new Array("Ignore", "Fast 10 Count", "Slow 10 Count", "Elimination", "Victory");
         this._host.textReward = new Array("Acknowledge Titles", "Crown New World", "Crown New Inter", "Crown New Tags", "Trophy", "Hair Vs Hair", "Loser Leaves", "MITB");
         this._host.textDecor = new Array("Default", "White", "Grey", "Blue", "Brick", "Concrete", "Wallpaper", "Outdoor", "Beach");
         this._host.textRingShape = new Array("None", "Square", "Hexagon", "Octagon", "Double");
         this._host.textRopes = new Array("None", "White", "Red", "Blue", "Black", "Yellow", "Green", "Orange", "Purple", "Light blue", "Random", "American", "Revolution", "Blue / Black / Yellow", "Federation Online", "Mexican");
         this._host.textPyro = new Array("None", "Edge Style", "Roman Style", "Randy Style", "Kane Fire", "Entrance Fire", "Smoke", "Cody Style", "Smoke and fire", "Seth Style", "Lashley sprite", "AJ spread across", "Yellow shoot", "Pink shoot", "Green shoot", "Red shoot", "Blue shoot");
         this._host.textCage = new Array("None", "Steel Bars", "Wire Mesh", "Black Mesh", "Black Bars", "Blue Steel", "Random");
         this._host.textCorner = new Array("None", "Black", "NJPW", "TNA", "AEW", "WWE", "ROH");
         this._host.textApronColour = new Array("None", "Black", "White", "Blue", "Purple", "Red", "Green", "Yellow");
         this._host.textCanvas = new Array("None", "White", "Gray", "Red", "NJPW", "Black", "TNA", "Wooden", "Prime");
         this._host.textMat = new Array("None", "Black", "Brown", "Blue");
         this._host.textBarriers = new Array("None", "Metal", "Black");
         this._host.textLayout = new Array("Anywhere", "Outside", "Inside");
         this._host.textStat = new Array("", "Popularity", "Strength", "Skill", "Agility", "Stamina", "Toughness", "Attitude", "Happiness");
         this._host.textGender = new Array("Male", "Female");
         this._host.He = new Array("He", "She");
         this._host.His = new Array("His", "Her");
         this._host.Him = new Array("Him", "Her");
         this._host.textRole = new Array("None", "Wrestler", "Manager", "Referee");
         this._host.textAllegiance = new Array("Face", "Heel");
         this._host.textDemeanour = new Array("None", "Angry", "Neutral", "Docile");
         this._host.textLight = new Array("None", "Pitch Black", "Dark", "Fast Disco", "Smooth Disco", "Fast Murkiness", "Smooth Murkiness", "Red", "Green", "Blue", "Pink", "Yellow", "Bright");
         this._host.textHairModel = new Array();
         this._host.textHairModel[1] = "Bald";
         this._host.textHairModel[2] = "Oaf";
         this._host.textHairModel[3] = "Recede";
         this._host.textHairModel[4] = "Slick";
         this._host.textHairModel[5] = "Short";
         this._host.textHairModel[6] = "Raised";
         this._host.textHairModel[7] = "Quiff";
         this._host.textHairModel[8] = "Side";
         this._host.textHairModel[9] = "Mop";
         this._host.textHairModel[10] = "Part";
         this._host.textHairModel[11] = "Full";
         this._host.textHairModel[12] = "Thick";
         this._host.textHairModel[13] = "Curly";
         this._host.textHairModel[14] = "Afro";
         this._host.textHairModel[15] = "Spikey";
         this._host.textHairModel[16] = "Buzz";
         this._host.textHairModel[17] = "Wedge";
         this._host.textHairModel[18] = "Punk";
         this._host.textHairModel[19] = "Rows";
         this._host.textHairModel[20] = "Half";
         this._host.textHairModel[21] = "Jungle";
         this._host.textHairModel[22] = "Mohawk";
         this._host.textHairModel[23] = "Kofi";
         this._host.textHairModel[24] = "Nakamura";
         this._host.textHairModel[25] = "Xavier";
         this._host.textHairModel[26] = "Aleister";
         this._host.textHairModel[27] = "Fiend";
         this._host.textHairModel[28] = "New1";
         this._host.textHairModel[29] = "New2";
         this._host.textHairModel[30] = "New3";
         this._host.textHairModel[31] = "New4";
         this._host.textHairModel[32] = "New5";
         this._host.textHairModel[33] = "New6";
         this._host.textHairModel[34] = "New7";
         this._host.textHairModel[35] = "New8";
         this._host.textHairModel[36] = "New9";
         this._host.textHairModel[37] = "New10";
         this._host.textHairModel[38] = "New11";
         this._host.textBuild = new Array();
         this._host.textBuild[1] = "Slim Female";
         this._host.textBuild[2] = "Busty Female";
         this._host.textBuild[3] = "Gaunt";
         this._host.textBuild[4] = "Slim";
         this._host.textBuild[5] = "Normal";
         this._host.textBuild[6] = "Muscular";
         this._host.textBuild[7] = "Chubby";
         this._host.textBuild[8] = "Fat";
         this._host.textBuild[9] = "Obese";
         this._host.textBaggy = new Array();
         this._host.textBaggy[0] = "None";
         this._host.textBaggy[1] = "Top Only";
         this._host.textBaggy[2] = "Bottoms Only";
         this._host.textBaggy[3] = "Top & Bottoms";
         this._host.textBaggy[4] = "Cuffs Only";
         this._host.textBaggy[5] = "Top & Cuffs";
         this._host.textBaggy[6] = "Cuffs & Bottoms";
         this._host.textBaggy[7] = "All";
         this._host.no_boxes = 0;
         this._host.menuTextCount = 0;
         this._host.menuBox = new Array();
         this._host.menuType = new Array();
         this._host.menuX = new Array();
         this._host.menuY = new Array();
         this._host.menuTitle = new Array();
         this._host.menuOldTitle = new Array();
         this._host.menuTitleID = new Array();
         this._host.menuVariable = new Array();
         this._host.menuOldVariable = new Array();
         this._host.menuEntry = new Array();
         this._host.menuActive = new Array();
         this._host.menuColoured = new Array();
         this._host.menuClicked = new Array();
         this._host.menuPortrait = new Array();
         this._host.menuIcon = new Array();
         this._host.menuSlider = new Array();
         this._host.menuSliderClicked = new Array();
         this._host.menuArrow = new Array();
         this._host.menuArrowTim = new Array();
         this._host.menuActiveColourA = 16777215;
         this._host.menuInactiveColourA = 11184810;
         this._host.menuActiveColourB = 16777215;
         this._host.menuInactiveColourB = 11184810;
         this._host.scrollX = 0;
         this._host.scrollY = 0;
         this._host.scrollTX = 0;
         this._host.scrollTY = 0;
         this._host.scrollSpeedX = 0;
         this._host.scrollSpeedY = 0;
         this._host.scrollLimit = 600;
         this._host.scrollTim = 0;
         this._host.libAlphabet = new Array();
         this._host.libAlphabetSource = new Array();
         this._host.libAlphabetStrings = new Array();
         this._host.listRank = new Array();
         this._host.listRanked = new Array();
         this._host.listReturnPage = 0;
         this._host.listReturnFoc = 0;
         this._host.no_options = 0;
         this._host.chThemePlaying = 0;
         this._host.chThemePause = 0;
         this._host.chThemeVol = 1;
         this._host.chThemeTarget = 1;
         for (this._host.sTheme = new Array(0), this._host.count = 1; this._host.count <= 300; ++this._host.count)
         {
            if (this._host.FileExists("music/theme" + this._host.Dig(this._host.count) + ".mp3"))
            {
               this._host.req = new URLRequest("music/theme" + this._host.Dig(this._host.count) + ".mp3");
               this._host.sTheme[this._host.count] = new Sound(this._host.req);
            }
         }
         this._host.no_themes = this._host.sTheme.length - 1;
         this._host.sClick = new ClickSound();
         this._host.sBrowse = new BrowseSound();
         this._host.sProceed = new ProceedSound();
         this._host.sBack = new BackSound();
         this._host.sBlock = new BlockSound();
         this._host.sTrash = new TrashSound();
         this._host.sWhistle = new WhistleSound();
         this._host.sCash = new CashSound();
         this._host.sPage = new PageSound();
         this._host.sScribble = new ScribbleSound();
         this._host.sTick = new TickSound();
         this._host.sPaperThud = new PaperImpact();
         this._host.sSignature = new SignatureSound();
         this._host.sThud = new ThudSound();
         this._host.sFall = new FallSound();
         this._host.sHardFall = new HardFall();
         this._host.sSwing = new SwingSound();
         this._host.sRope = new RopeSwing();
         this._host.sStep = new Array(0, new Step01(), new Step02(), new Step03(), new Step04(), new Step05(), new Step06());
         this._host.sHighImpact = new Array(0, new HighImpact01(), new HighImpact02(), new HighImpact03(), new HighImpact04(), new HighImpact05());
         this._host.sLowImpact = new Array(0, new LowImpact01(), new LowImpact02(), new LowImpact03(), new LowImpact04(), new LowImpact05());
         this._host.sPain = new Array(0, new Pain01(), new Pain02(), new Pain03(), new Pain04(), new Pain05());
         this._host.sAgony = new Array(0, new Agony01(), new Agony02(), new Agony03());
         this._host.sChoke = new ChokeSound();
         this._host.sFemPain = new Array(0, new FemPain01(), new FemPain02(), new FemPain03(), new FemPain04(), new FemPain05());
         this._host.sFemAgony = new Array(0, new FemAgony01(), new FemAgony02(), new FemAgony03());
         this._host.sFemChoke = new FemChoke();
         this._host.sBleed = new BleedSound();
         this._host.sBend = new BendSound();
         this._host.sCageSmash = new SmashCage();
         this._host.sCageStep = new Array(0, new MetalImpact(), new MetalImpact02());
         this._host.sItem = new ItemSound();
         this._host.sGlass = new SmashGlass();
         this._host.sBell = new BellSound();
         this._host.sBuzzer = new BuzzerSound();
         this._host.sDQ = new DQ();
         this._host.sRopeBreak = new RopeBreak();
         this._host.sPyroA = new PyroA();
         this._host.sCount = new Array(0, new Count01(), new Count02(), new Count03(), new Count04(), new Count05(), new Count06(), new Count07(), new Count08(), new Count09(), new Count10());
         this._host.chCrowd = new SoundChannel();
         this._host.crowdTransform = new SoundTransform();
         this._host.crowdVol = 0.1;
         this._host.crowdTarget = 0.5;
         this._host.crowdSize = 0.5;
         this._host.crowdMood = 0;
         this._host.crowdMoodTim = 0;
         this._host.sCrowdLoop = new CrowdLoop();
         this._host.sCrowd = new Array();
         this._host.sCrowd[0] = new EmptySpecial();
         this._host.sCrowd[1] = new YesSound();
         this._host.sCrowd[2] = new CheerSound();
         this._host.sCrowd[3] = new BooSound();
         this._host.sCrowd[4] = new YaySound();
         this._host.sCrowd[5] = new GroanSound();
         this._host.sCrowd[6] = new ExciteSound();
         this._host.sCrowd[7] = new MurmurSound();
         this._host.sCrowd[8] = new LaughSound();
         this._host.sCrowd[9] = new ApplauseSound();
         this._host.sCrowd[10] = new SpecialChant();
         this._host.sCrowd[11] = new BoredChant();
         this._host.sCrowd[12] = new YesChant();
         this._host.sCrowd[13] = new CenaChant();
         this._host.sCrowd[14] = new AwesomeChant();
         this._host.sCrowd[15] = new VeteranChant();
         this._host.sCrowd[16] = new ECWChant();
         this._host.sCrowd[17] = new HolyShitChant();
         this._host.sCrowd[18] = new FuckedUpChant();
         this._host.sCrowd[19] = new WrestleChant();
         this._host.sCrowd[20] = new BullshitChant();
         this._host.arenaAtmos = 0;
         this._host.chAtmos = new SoundChannel();
         this._host.atmosTransform = new SoundTransform();
         this._host.atmosVol = 0.1;
         this._host.atmosTarget = 0.5;
         this._host.sAtmos = new Array(0, new EmptyAtmos(), new BusyAtmos(), new CityAtmos(), new BeachAtmos());
         this._host.chTransform = new SoundChannel();
         this._host.sTransform = new SoundTransform();
         this._host.optDeviceMusic = 0;
         this._host.songID = "None Selected";
         this._host.songTitle = "None Selected";
         this._host.songArtist = "None Selected";
         this._host.songLength = 0;
         this._host.gamOnline = 0;
         this._host.onlineData = new Array();
         this._host.productPrice = 4.99;
         this._host.adLeadboltTest = 0;
         this._host.CheckOnline();
         this._host.adDay = this._host.GetWeekDay();
         this._host.adHour = this._host.GetRealHour();
         trace("Day = " + this._host.adDay + " Hour = " + this._host.adHour);
         trace("Loading ad status");
         this._host.optAds = 1;
         if (this._host.gamPaid[1] > 0 || this._host.optDevice <= 1 || this._host.optDevice == 5)
         {
            this._host.optAds = 0;
         }
         this._host.adType = 1;
         this._host.adInters = 0;
         this._host.adAlternate = 0;
         if (this._host.optDevice <= 1)
         {
            this._host.adType = 0;
         }
         this._host.adShowing = 0;
         this._host.adShown = 0;
         this._host.adLoaded = 0;
         this._host.adTim = 0;
         this._host.adClicked = 0;
         this._host.adLinked = 0;
         this._host.adIntro = 0;
         this._host.adRequest = 0;
         this._host.adBreak = 0;
         this._host.adURL = "";
         this._host.adPassback = "";
         this._host.adWidth = 320;
         this._host.adHeight = 50;
         if (this._host.optDevice <= 1)
         {
            this._host.adWidth = 468;
            this._host.adHeight = 60;
         }
         if (this._host.optDevice >= 2)
         {
            if (this._host.screenHeight < 400)
            {
               if (this._host.screenSize >= 5)
               {
                  this._host.adHeight *= 0.8;
               }
               if (this._host.screenSize >= 7)
               {
                  this._host.adHeight *= 0.6;
               }
            }
            else
            {
               if (this._host.screenSize >= 5)
               {
                  this._host.adHeight *= 0.9;
               }
               if (this._host.screenSize >= 7)
               {
                  this._host.adHeight *= 0.8;
               }
            }
         }
         this._host.adCompatible = new Array();
         for (this._host.cyc = 0; this._host.cyc <= 1; this._host.adCompatible[this._host.cyc] = 1, ++this._host.cyc)
         {
         }
         for (this._host.cyc = 2; this._host.cyc <= 9; this._host.adCompatible[this._host.cyc] = 0, ++this._host.cyc)
         {
         }
         if (this._host.optAds > 0 && this._host.adInters > 0)
         {
            this._host.PrepareInterstitial();
         }
         this._host.optVideoAds = 0;
         this._host.optVideosOK = 1;
         if (this._host.optDevice == 3)
         {
            this._host.optVideosOK = 1;
         }
         if (this._host.adType == 4)
         {
            this._host.optVideoAds = 4;
            this._host.optVideosOK = 1;
         }
         this._host.optNewVungle = 1;
         this._host.gamSaved = 1;
         this._host.gamChar = 100;
         this._host.gamDate = 1;
         this._host.gamNextDate = 0;
         this._host.gamYear = 2014;
         this._host.gamStartYear = 2014;
         this._host.date = 0;
         this._host.focDate = 0;
         this._host.day = 0;
         this._host.week = 0;
         this._host.month = 0;
         this._host.year = 0;
         this._host.gamSchedule = new Array();
         this._host.gamMatch = new Array();
         this._host.gamMatchSize = new Array();
         this._host.gamGimmick = new Array();
         this._host.gamPromo = new Array();
         this._host.gamPromoPerspective = new Array();
         this._host.gamPromoVariable = new Array();
         this._host.gamOpponent = new Array();
         this._host.gamResult = new Array();
         this._host.gamMission = 0;
         this._host.gamTarget = 0;
         this._host.gamDeadline = 0;
         this._host.arenaParts = 12;
         this._host.gamAttendance = 0;
         this._host.gamTicket = 13;
         this._host.gamOldArena = new Array();
         this._host.gamArena = new Array();
         this._host.gamBlackOut = 0;
         this._host.gamDraw = new Array();
         this._host.gamCity = new Array();
         this._host.gamBestMatchScore = new Array();
         this._host.gamBestMatchChar = new Array();
         this._host.gamBestMatchDescribe = new Array();
         this._host.gamBank = 10000;
         this._host.gamBankMilestone = 0;
         this._host.gamFinances = new Array();
         this._host.gamManagerCut = 10;
         this._host.gamCostumeChanges = 0;
         this._host.gamProduction = 0;
         this._host.gamNegotiated = new Array();
         this._host.gamRights = new Array();
         this._host.no_rights = 7;
         this._host.textRights = new Array("", "movie", "videogame", "book", "music", "toy", "clothing", "fragrance");
         if (Capabilities.cpuArchitecture == "ARM")
         {
            NativeApplication.nativeApplication.systemIdleMode = SystemIdleMode.KEEP_AWAKE;
         }
         if (this._host.optDevice >= 2)
         {
            NativeApplication.nativeApplication.addEventListener(Event.DEACTIVATE, this._host.DeactivateDevice);
            NativeApplication.nativeApplication.addEventListener(Event.ACTIVATE, this._host.ReactivateDevice);
         }
         this._host.cTouchCount = 0;
         this._host.cTouch = new Array();
         this._host.cTouchTim = new Array();
         this._host.cTouchX = new Array();
         this._host.cTouchY = new Array();
         this._host.cTouchSX = new Array();
         this._host.cTouchSY = new Array();
         this._host.t = 0;
         for (this._host.t = 1; this._host.t <= 3; ++this._host.t)
         {
            this._host.cTouch[this._host.t] = 0;
            this._host.cTouchTim[this._host.t] = 0;
            this._host.cTouchX[this._host.t] = 0;
            this._host.cTouchY[this._host.t] = 0;
            this._host.cTouchSX[this._host.t] = 0;
            this._host.cTouchSY[this._host.t] = 0;
         }
         Multitouch.inputMode = MultitouchInputMode.TOUCH_POINT;
         this._host.stage.addEventListener(TouchEvent.TOUCH_BEGIN, this._host.TouchBegin);
         this._host.stage.addEventListener(TouchEvent.TOUCH_MOVE, this._host.TouchMove);
         this._host.stage.addEventListener(TouchEvent.TOUCH_END, this._host.TouchRelease);
         this._host.nearestPoint = 0;
         this._host.cPinch = 0;
         this._host.cZigZag = 0;
         this._host.cClick = 0;
         this._host.cDoubleClick = 0;
         this._host.cDoubleClickTim = 0;
         this._host.cMouseX = 0;
         this._host.cMouseY = 0;
         this._host.cMouseSX = 0;
         this._host.cMouseSY = 0;
         this._host.cMouseOldX = 0;
         this._host.cMouseOldY = 0;
         this._host.stage.addEventListener(MouseEvent.MOUSE_DOWN, this._host.MousePress);
         this._host.stage.addEventListener(MouseEvent.MOUSE_UP, this._host.MouseRelease);
         this._host.cExit = 0;
         this._host.cAccess = 0;
         this._host.cPause = 0;
         this._host.cSkip = 0;
         this._host.cUp = 0;
         this._host.cDown = 0;
         this._host.cLeft = 0;
         this._host.cRight = 0;
         this._host.keyEnter = 0;
         this._host.keySpace = 0;
         this._host.keyCtrl = 0;
         this._host.keyShift = 0;
         this._host.keyA = 0;
         this._host.keyS = 0;
         this._host.keyD = 0;
         this._host.keyF = 0;
         this._host.keyL = 0;
         this._host.keyZ = 0;
         this._host.keyX = 0;
         this._host.keyC = 0;
         this._host.keyP = 0;
         this._host.keyB = 0;
         this._host.keyW = 0;
         this._host.keyI = 0;
         this._host.keyT = 0;
         this._host.keyY = 0;
         this._host.keyAngleLeft = 0;
         this._host.keyAngleRight = 0;
         this._host.keyMinus = 0;
         this._host.keyPlus = 0;
         this._host.keyDelete = 0;
         this._host.keyTab = 0;
         this._host.keyNum = new Array();
         for (this._host.count = 0; this._host.count <= 9; this._host.keyNum[this._host.count] = 0, ++this._host.count)
         {
         }
         if (this._host.optDevice != 3)
         {
            this._host.stage.addEventListener(KeyboardEvent.KEY_DOWN, this._host.KeyPress);
            this._host.stage.addEventListener(KeyboardEvent.KEY_UP, this._host.KeyRelease);
         }
         this._host.testDevice = "";
         this._host.testInput = "";
         this._host.port = 0;
         this._host.padConnected = new Array();
         this._host.padType = new Array();
         this._host.padLeft = new Array();
         this._host.padRight = new Array();
         this._host.padUp = new Array();
         this._host.padDown = new Array();
         this._host.padLeftStickX = new Array();
         this._host.padLeftStickY = new Array();
         this._host.padRightStickX = new Array();
         this._host.padRightStickY = new Array();
         this._host.padButtonA = new Array();
         this._host.padButtonS = new Array();
         this._host.padButtonZ = new Array();
         this._host.padButtonX = new Array();
         this._host.padLeftShoulder = new Array();
         this._host.padRightShoulder = new Array();
         this._host.padLeftTrigger = new Array();
         this._host.padRightTrigger = new Array();
         this._host.padLeftStickPress = new Array();
         this._host.padRightStickPress = new Array();
         this._host.padTaunt = new Array();
         this._host.padSwitch = new Array();
         this._host.padSelect = new Array();
         this._host.padStart = new Array();
         this._host.padHome = new Array();
         for (this._host.cyc = 0; this._host.cyc <= 4; ++this._host.cyc)
         {
            this._host.padConnected[this._host.cyc] = 0;
            this._host.padType[this._host.cyc] = 0;
            this._host.padLeft[this._host.cyc] = 0;
            this._host.padRight[this._host.cyc] = 0;
            this._host.padUp[this._host.cyc] = 0;
            this._host.padDown[this._host.cyc] = 0;
            this._host.padButtonA[this._host.cyc] = 0;
            this._host.padButtonS[this._host.cyc] = 0;
            this._host.padButtonZ[this._host.cyc] = 0;
            this._host.padButtonX[this._host.cyc] = 0;
            this._host.padLeftShoulder[this._host.cyc] = 0;
            this._host.padRightShoulder[this._host.cyc] = 0;
            this._host.padLeftTrigger[this._host.cyc] = 0;
            this._host.padRightTrigger[this._host.cyc] = 0;
            this._host.padLeftStickX[this._host.cyc] = 0;
            this._host.padLeftStickY[this._host.cyc] = 0;
            this._host.padLeftStickPress[this._host.cyc] = 0;
            this._host.padRightStickX[this._host.cyc] = 0;
            this._host.padRightStickY[this._host.cyc] = 0;
            this._host.padRightStickPress[this._host.cyc] = 0;
            this._host.padSelect[this._host.cyc] = 0;
            this._host.padStart[this._host.cyc] = 0;
            this._host.padHome[this._host.cyc] = 0;
            this._host.padTaunt[this._host.cyc] = 0;
            this._host.padSwitch[this._host.cyc] = 0;
         }
         this._host.controlHub = new GameInput();
         if (GameInput.isSupported)
         {
            this._host.controlHub.addEventListener(GameInputEvent.DEVICE_ADDED, this._host.ControllerActivated);
            this._host.controlHub.addEventListener(GameInputEvent.DEVICE_REMOVED, this._host.ControllerRemoved);
         }
         trace("Gamepads supported: " + GameInput.isSupported);
         this._host.padMap = new Array();
         this._host.n = 0;
         this._host.padMap[this._host.n] = new Array();
         this._host.padMap[this._host.n][1] = "BUTTON_19";
         this._host.padMap[this._host.n][2] = "BUTTON_20";
         this._host.padMap[this._host.n][3] = "BUTTON_21";
         this._host.padMap[this._host.n][4] = "BUTTON_22";
         this._host.padMap[this._host.n][5] = "BUTTON_96";
         this._host.padMap[this._host.n][6] = "BUTTON_97";
         this._host.padMap[this._host.n][7] = "BUTTON_99";
         this._host.padMap[this._host.n][8] = "BUTTON_100";
         this._host.padMap[this._host.n][9] = "BUTTON_102";
         this._host.padMap[this._host.n][10] = "BUTTON_103";
         this._host.padMap[this._host.n][11] = "AXIS_17";
         this._host.padMap[this._host.n][12] = "AXIS_18";
         this._host.padMap[this._host.n][13] = "AXIS_0";
         this._host.padMap[this._host.n][14] = "AXIS_1";
         this._host.padMap[this._host.n][15] = "BUTTON_106";
         this._host.padMap[this._host.n][16] = "AXIS_11";
         this._host.padMap[this._host.n][17] = "AXIS_14";
         this._host.padMap[this._host.n][18] = "BUTTON_107";
         this._host.padMap[this._host.n][19] = "???";
         this._host.padMap[this._host.n][20] = "BUTTON_108";
         this._host.padMap[this._host.n][21] = "???";
         this._host.n = 1;
         this._host.padMap[this._host.n] = new Array();
         this._host.padMap[this._host.n][1] = "BUTTON_16";
         this._host.padMap[this._host.n][2] = "BUTTON_17";
         this._host.padMap[this._host.n][3] = "BUTTON_18";
         this._host.padMap[this._host.n][4] = "BUTTON_19";
         this._host.padMap[this._host.n][5] = "BUTTON_4";
         this._host.padMap[this._host.n][6] = "BUTTON_5";
         this._host.padMap[this._host.n][7] = "BUTTON_6";
         this._host.padMap[this._host.n][8] = "BUTTON_7";
         this._host.padMap[this._host.n][9] = "BUTTON_8";
         this._host.padMap[this._host.n][10] = "BUTTON_9";
         this._host.padMap[this._host.n][11] = "BUTTON_10";
         this._host.padMap[this._host.n][12] = "BUTTON_11";
         this._host.padMap[this._host.n][13] = "AXIS_0";
         this._host.padMap[this._host.n][14] = "AXIS_1";
         this._host.padMap[this._host.n][15] = "BUTTON_14";
         this._host.padMap[this._host.n][16] = "AXIS_2";
         this._host.padMap[this._host.n][17] = "AXIS_3";
         this._host.padMap[this._host.n][18] = "BUTTON_15";
         this._host.padMap[this._host.n][19] = "BUTTON_12";
         this._host.padMap[this._host.n][20] = "BUTTON_13";
         this._host.padMap[this._host.n][21] = "???";
         this._host.n = 2;
         this._host.padMap[this._host.n] = new Array();
         this._host.padMap[this._host.n][1] = "BUTTON_6";
         this._host.padMap[this._host.n][2] = "BUTTON_7";
         this._host.padMap[this._host.n][3] = "BUTTON_8";
         this._host.padMap[this._host.n][4] = "BUTTON_9";
         this._host.padMap[this._host.n][5] = "BUTTON_12";
         this._host.padMap[this._host.n][6] = "BUTTON_11";
         this._host.padMap[this._host.n][7] = "BUTTON_13";
         this._host.padMap[this._host.n][8] = "BUTTON_10";
         this._host.padMap[this._host.n][9] = "BUTTON_14";
         this._host.padMap[this._host.n][10] = "BUTTON_15";
         this._host.padMap[this._host.n][11] = "BUTTON_16";
         this._host.padMap[this._host.n][12] = "BUTTON_17";
         this._host.padMap[this._host.n][13] = "AXIS_0";
         this._host.padMap[this._host.n][14] = "AXIS_1";
         this._host.padMap[this._host.n][15] = "BUTTON_19";
         this._host.padMap[this._host.n][16] = "AXIS_2";
         this._host.padMap[this._host.n][17] = "AXIS_3";
         this._host.padMap[this._host.n][18] = "BUTTON_20";
         this._host.padMap[this._host.n][19] = "BUTTON_18";
         this._host.padMap[this._host.n][20] = "BUTTON_21";
         this._host.padMap[this._host.n][21] = "BUTTON_22";
         this._host.n = 3;
         this._host.padMap[this._host.n] = new Array();
         this._host.padMap[this._host.n][1] = "BUTTON_19";
         this._host.padMap[this._host.n][2] = "BUTTON_20";
         this._host.padMap[this._host.n][3] = "BUTTON_21";
         this._host.padMap[this._host.n][4] = "BUTTON_22";
         this._host.padMap[this._host.n][5] = "BUTTON_96";
         this._host.padMap[this._host.n][6] = "BUTTON_97";
         this._host.padMap[this._host.n][7] = "BUTTON_99";
         this._host.padMap[this._host.n][8] = "BUTTON_100";
         this._host.padMap[this._host.n][9] = "BUTTON_102";
         this._host.padMap[this._host.n][10] = "BUTTON_103";
         this._host.padMap[this._host.n][11] = "AXIS_23";
         this._host.padMap[this._host.n][12] = "AXIS_22";
         this._host.padMap[this._host.n][13] = "AXIS_0";
         this._host.padMap[this._host.n][14] = "AXIS_1";
         this._host.padMap[this._host.n][15] = "BUTTON_106";
         this._host.padMap[this._host.n][16] = "AXIS_11";
         this._host.padMap[this._host.n][17] = "AXIS_14";
         this._host.padMap[this._host.n][18] = "BUTTON_107";
         this._host.padMap[this._host.n][19] = "???";
         this._host.padMap[this._host.n][20] = "BUTTON_108";
         this._host.padMap[this._host.n][21] = "???";
         this._host.n = 4;
         this._host.padMap[this._host.n] = new Array();
         this._host.padMap[this._host.n][1] = "AXIS_16";
         this._host.padMap[this._host.n][2] = "AXIS_16";
         this._host.padMap[this._host.n][3] = "AXIS_15";
         this._host.padMap[this._host.n][4] = "AXIS_15";
         this._host.padMap[this._host.n][5] = "BUTTON_96";
         this._host.padMap[this._host.n][6] = "BUTTON_97";
         this._host.padMap[this._host.n][7] = "BUTTON_99";
         this._host.padMap[this._host.n][8] = "BUTTON_100";
         this._host.padMap[this._host.n][9] = "BUTTON_102";
         this._host.padMap[this._host.n][10] = "BUTTON_103";
         this._host.padMap[this._host.n][11] = "AXIS_17";
         this._host.padMap[this._host.n][12] = "AXIS_18";
         this._host.padMap[this._host.n][13] = "AXIS_0";
         this._host.padMap[this._host.n][14] = "AXIS_1";
         this._host.padMap[this._host.n][15] = "BUTTON_106";
         this._host.padMap[this._host.n][16] = "AXIS_11";
         this._host.padMap[this._host.n][17] = "AXIS_14";
         this._host.padMap[this._host.n][18] = "BUTTON_107";
         this._host.padMap[this._host.n][19] = "???";
         this._host.padMap[this._host.n][20] = "BUTTON_108";
         this._host.padMap[this._host.n][21] = "???";
         this._host.controlTim = 0;
         this._host.gDirection = new Array();
         this._host.gButton = new Array();
         this._host.gNameplate = new Array();
         this._host.buttonResX = 0;
         this._host.buttonResY = 0;
         this._host.no_keys = 15;
         this._host.gKey = new Array();
         this._host.keyMessage = "";
         this._host.keyMessageTim = 0;
         this._host.scene = new Scene3D(this._host as DisplayObjectContainer);
         this._host.scene.frameRate = this._host.optFrameRate;
         this._host.scene.autoResize = true;
         this._host.scene.showLogo = false;
         this._host.scene.backgroundColor = 0;
         if (this._host.optDevice == 3)
         {
            this._host.scene.antialias = 0;
         }
         trace("Set up scene.");
         this._host.camDefaultType = 1;
         this._host.camDefaultFoc = -1;
         this._host.camType = 1;
         this._host.camFoc = 0;
         this._host.camLevel = 2;
         this._host.camMagnify = 2;
         this._host.camA = 0;
         this._host.camZoom = 50;
         this._host.camX = 100;
         this._host.camY = 100;
         this._host.camZ = 100;
         this._host.camOldX = 0;
         this._host.camOldY = 0;
         this._host.camOldZ = 0;
         this._host.camTX = 100;
         this._host.camTY = 100;
         this._host.camTZ = 100;
         this._host.camOldTX = 0;
         this._host.camOldTY = 0;
         this._host.camOldTZ = 0;
         this._host.camFocX = 0;
         this._host.camFocY = 20;
         this._host.camFocZ = 0;
         this._host.camFocTX = 0;
         this._host.camFocTY = 0;
         this._host.camFocTZ = 0;
         this._host.camOldFocTX = 0;
         this._host.camOldFocTY = 0;
         this._host.camOldFocTZ = 0;
         this._host.camSpeed = 50;
         this._host.camFocSpeed = 10;
         this._host.camTempTim = 0;
         this._host.camTempFoc = 0;
         this._host.camOldFoc = 0;
         this._host.camShaky = 1;
         this._host.camInstantFrame = 0;
         this._host.camCageLogic = 0;
         this._host.no_cameras = 16;
         this._host.textCamType = new Array();
         this._host.textCamType[0] = "Manual";
         this._host.textCamType[1] = "Side Follow";
         this._host.textCamType[2] = "Hard Camera";
         this._host.textCamType[3] = "No Mercy";
         this._host.textCamType[4] = "Fire Pro";
         this._host.textCamType[5] = "Bird\'s Eye";
         this._host.textCamType[6] = "Spectator";
         this._host.textCamType[7] = "Gorilla Position";
         this._host.textCamType[8] = "First Person";
         this._host.textCamType[9] = "Third Person";
         this._host.textCamType[10] = "Portrait";
         this._host.textCamType[11] = "WWE 2k Angle";
         this._host.textCamType[12] = "Bleachers View";
         this._host.textCamType[13] = "Post Commercial Break";
         this._host.textCamType[14] = "Diagonal View";
         this._host.textCamType[15] = "Panoramic";
         this._host.textCamType[16] = "Random";
         this._host.textCamZoom = new Array("Very Close", "Close", "Normal", "Far", "Very Far", "Extremely Far");
         this._host.textCamLevel = new Array("Very Low", "Low", "Normal", "High", "Very High", "Extremely High");
         this._host.textCamShaky = new Array("Steady", "Shaky");
         this._host.scene.addEventListener(Scene3D.PROGRESS_EVENT, this._host.LoadingProgress);
         this._host.optArenaLoad = 1;
         this._host.arenaShape = 1;
         this._host.arenaWidth = 10000;
         this._host.arenaDepth = 10000;
         this._host.arenaGround = 2;
         this._host.arenaCeiling = 98;
         this._host.arenaCurtain = 0;
         this._host.no_barriers = 2;
         this._host.arenaBarriers = this._host.Rnd(1, this._host.no_barriers);
         this._host.titanSetting = 2;
         this._host.arenaTitan = this._host.Rnd(1, this._host.no_Titan);
         this._host.arenaDecor = 0;
         this._host.no_decors = 8;
         this._host.decorWalls = 0;
         this._host.decorCeiling = 0;
         this._host.decorGround = 0;
         this._host.ringShape = 1;
         this._host.no_rings = 1;
         this._host.ringX = 0;
         this._host.ringZ = 0;
         this._host.ringSize = 1;
         this._host.ringGround = 25.5;
         this._host.ringMiddleRope = 41;
         this._host.ringTopRope = 49;
         this._host.ringAnim = 0;
         this._host.ringAnimTim = 0;
         this._host.ringTransition = 0;
         this._host.ringFrame = 0;
         this._host.ringOldFrame = 0;
         this._host.no_posts = 3;
         this._host.arenaPosts = this._host.Rnd(1, this._host.no_posts);
         this._host.arenaSupports = this._host.arenaPosts;
         this._host.no_pads = 6;
         this._host.arenaPads = this._host.Rnd(1, this._host.no_pads);
         this._host.no_canvases = 8;
         this._host.arenaCanvas = this._host.Rnd(1, this._host.no_canvases);
         this._host.no_aprons = 7;
         this._host.arenaApron = this._host.Rnd(1, this._host.no_aprons);
         this._host.wrestlemaniaLogo = 0;
         this._host.arenaTrim = 1;
         this._host.no_mats = 3;
         this._host.arenaMat = this._host.Rnd(0, this._host.no_mats);
         this._host.arenaCrowd = 100;
         this._host.crowdTransition = 100;
         this._host.crowdSpeed = 10;
         this._host.crowdAnimTim = 0;
         this._host.crowdFrame = 0;
         this._host.crowdOldFrame = 0;
         this._host.no_lights = 12;
         this._host.no_pyro = 16;
         this._host.arenaLighting = 2;
         this._host.lightSetting = 2;
         this._host.lightR = 0.2;
         this._host.lightG = 0.25;
         this._host.lightB = 0.3;
         this._host.lightTR = 0;
         this._host.lightTG = 0;
         this._host.lightTB = 0;
         this._host.lightSpeed = 0.0025;
         this._host.arenaFilter = 0;
         this._host.no_blocks = 0;
         this._host.blockSquare = new Array();
         this._host.blockX = new Array();
         this._host.blockZ = new Array();
         this._host.blockY = new Array();
         this._host.blockClimb = new Array();
         this._host.corner = 0;
         this._host.no_corners = this._host.no_ropes;
         this._host.cornerX = new Array();
         this._host.cornerZ = new Array();
         this._host.cornerA = new Array();
         this._host.arenaRopes = 1;
         this._host.no_rope_colours = 9;
         this._host.no_rope_combos = 6;
         this._host.no_ropes = 4;
         this._host.no_sides = 4;
         this._host.ropes = new Array();
         this._host.ropeX = new Array();
         this._host.ropeZ = new Array();
         this._host.ropeA = new Array();
         this._host.ropeAnim = new Array();
         this._host.ropeAnimTim = new Array();
         this._host.ropeFrame = new Array();
         this._host.ropeOldFrame = new Array();
         this._host.ropeTransition = new Array();
         this._host.no_cages = 4;
         this._host.arenaCage = 0;
         this._host.cageScale = 1;
         this._host.cageTop = 86;
         this._host.cage = new Array();
         this._host.cageAnim = new Array();
         this._host.cageAnimTim = new Array();
         this._host.cageTransition = new Array();
         this._host.cageFrame = new Array();
         this._host.cageOldFrame = new Array();
         this._host.cageDoor = new Array();
         this._host.cageOrder = 0;
         this._host.optEmbed = 0;
         this._host.no_builds = 9;
         this._host.no_hairstyles = 38;
         this._host.modelBuild = new Array();
         this._host.modelAnims = new Array();
         this._host.modelExecute = new Array();
         this._host.modelReceive = new Array();
         if (this._host.optEmbed == 0)
         {
            this._host.LoadModelPaths();
         }
         this._host.matArray = new Array();
         this._host.tWhite = this._host.scene.addTextureFromFile("costumes/white.png");
         this._host.tBlack = this._host.scene.addTextureFromFile("costumes/black.png");
         this._host.tSkinColour = new Array(this._host.tWhite);
         this._host.tSkinColour[1] = this._host.scene.addTextureFromFile("costumes/tanned.png");
         this._host.tSkinColour[2] = this._host.scene.addTextureFromFile("costumes/dark.png");
         this._host.flesh = 0;
         this._host.shade = 0;
         this._host.no_hats = 25;
         this._host.tHat = new Array();
         this._host.no_alpha_hairs = 6;
         this._host.tHair = new Array();
         this._host.no_shaves = 30;
         this._host.tShave = new Array(this._host.tWhite);
         this._host.tFace = new Array();
         this._host.tBrows = new Array();
         this._host.no_eyes = 20;
         this._host.tEyes = new Array(this._host.tWhite);
         this._host.tEyes[100] = this._host.tBlack;
         this._host.tMouth = new Array(this._host.tWhite);
         this._host.tMouth[10] = this._host.tBlack;
         this._host.no_beards = 40;
         this._host.tBeard = new Array(this._host.tWhite);
         this._host.no_alpha_beards = 30;
         this._host.tAlphaBeard = new Array(this._host.tBlack);
         this._host.tNeck = new Array();
         this._host.no_necks_flesh = 10;
         this._host.tNeckBase = new Array(this._host.tBlack);
         this._host.tNeckFlesh = new Array(this._host.tWhite);
         this._host.tNeckShade = new Array(this._host.tWhite);
         this._host.tBody = new Array();
         this._host.no_bodies_flesh = 25;
         this._host.tBodyBase = new Array(this._host.tBlack);
         this._host.tBodyFlesh = new Array(this._host.tWhite);
         this._host.tBodyShade = new Array(this._host.tWhite);
         this._host.tArm = new Array();
         this._host.no_arms_flesh = 13;
         this._host.tArmBase = new Array(this._host.tBlack);
         this._host.tArmFlesh = new Array(this._host.tWhite);
         this._host.tArmShade = new Array(this._host.tWhite);
         this._host.no_elbowpads = 10;
         this._host.tPadBase = new Array(this._host.tBlack);
         this._host.tElbowPad = new Array(this._host.tWhite);
         this._host.tHand = new Array();
         this._host.no_hands_flesh = 3;
         this._host.tHandBase = new Array(this._host.tBlack);
         this._host.tHandFlesh = new Array(this._host.tWhite);
         this._host.tHandShade = new Array(this._host.tWhite);
         this._host.tLegs = new Array();
         this._host.no_legs_flesh = 5;
         this._host.tLegBase = new Array(this._host.tBlack);
         this._host.tLegFlesh = new Array(this._host.tWhite);
         this._host.tLegShade = new Array(this._host.tWhite);
         this._host.no_kneepads = 4;
         this._host.tKneePads = new Array(this._host.tWhite);
         this._host.no_feet = 3;
         this._host.tFoot = new Array();
         this._host.tFaceScar = new Array(this._host.tWhite);
         this._host.no_crowders = 10;
         this._host.tCrowd = new Array();
         this._host.tCrowdTier = new Array();
         this._host.tRope = new Array();
         this._host.tBelt = new Array();
         this._host.LoadTextures();
         this._host.no_items = 5;
         this._host.itemSelection = 0;
         this._host.itemLayout = 1;
         this._host.iType = new Array();
         this._host.iModel = new Array();
         this._host.iX = new Array();
         this._host.iY = new Array();
         this._host.iZ = new Array();
         this._host.iOldX = new Array();
         this._host.iOldY = new Array();
         this._host.iOldZ = new Array();
         this._host.iGround = new Array();
         this._host.iAnim = new Array();
         this._host.iAnimTim = new Array();
         this._host.iFrame = new Array();
         this._host.iOldFrame = new Array();
         this._host.iTransition = new Array();
         this._host.iSell = new Array();
         this._host.iBroken = new Array();
         this._host.iStacked = new Array();
         this._host.iCarrier = new Array();
         this._host.iRider = new Array();
         this._host.iFire = new Array();
         this._host.iPointX = new Array();
         this._host.iPointZ = new Array();
         this._host.iNE = new Array();
         this._host.iSE = new Array();
         this._host.iSW = new Array();
         this._host.iNW = new Array();
         this._host.iCornerTaken = new Array();
         this._host.iA = new Array();
         this._host.iOldA = new Array();
         this._host.iTravel = new Array();
         this._host.iTravelA = new Array();
         this._host.iRockX = new Array();
         this._host.iRockTX = new Array();
         this._host.iRockSpeedX = new Array();
         this._host.iRockZ = new Array();
         this._host.iRockTZ = new Array();
         this._host.iRockSpeedZ = new Array();
         this._host.iName = new Array();
         this._host.iFile = new Array();
         this._host.iSound = new Array();
         this._host.iDamage = new Array();
         this._host.iMeasureA = new Array();
         this._host.iMeasure = new Array();
         this._host.iHeight = new Array();
         this._host.iCarryA = new Array();
         this._host.iCarryDepth = new Array();
         this._host.iCarryHeight = new Array();
         this._host.iBrokenDepth = new Array();
         this._host.iBrokenHeight = new Array();
         this._host.iFlammable = new Array();
         this._host.iSeat = new Array();
         this._host.iMould = new Array();
         this._host.n = 1;
         this._host.iName[this._host.n] = "Desk";
         this._host.iFile[this._host.n] = "desk";
         this._host.iSound[this._host.n] = new SmashWood();
         this._host.iDamage[this._host.n] = 100;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 60;
         this._host.iMeasure[this._host.n] = 30;
         this._host.iHeight[this._host.n] = 17.5;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 15;
         this._host.iCarryHeight[this._host.n] = 3.5;
         this._host.iBrokenDepth[this._host.n] = 16;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 2;
         this._host.iName[this._host.n] = "Ladder";
         this._host.iFile[this._host.n] = "ladder";
         this._host.iSound[this._host.n] = new SmashMetal();
         this._host.iDamage[this._host.n] = 200;
         this._host.iFlammable[this._host.n] = 0;
         this._host.iMeasureA[this._host.n] = 50;
         this._host.iMeasure[this._host.n] = 20;
         this._host.iHeight[this._host.n] = 49;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 13;
         this._host.iCarryHeight[this._host.n] = 2;
         this._host.iBrokenDepth[this._host.n] = 14;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 3;
         this._host.iName[this._host.n] = "Table";
         this._host.iFile[this._host.n] = "table";
         this._host.iSound[this._host.n] = new SmashWood();
         this._host.iDamage[this._host.n] = 100;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 60;
         this._host.iMeasure[this._host.n] = 30;
         this._host.iHeight[this._host.n] = 17;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 16;
         this._host.iCarryHeight[this._host.n] = 4;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 4;
         this._host.iName[this._host.n] = "Chair";
         this._host.iFile[this._host.n] = "chair";
         this._host.iSound[this._host.n] = new SmashPlastic();
         this._host.iDamage[this._host.n] = 50;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 45;
         this._host.iMeasure[this._host.n] = 20;
         this._host.iHeight[this._host.n] = 11;
         this._host.iSeat[this._host.n] = 1;
         this._host.iCarryA[this._host.n] = 90;
         this._host.iCarryDepth[this._host.n] = 14;
         this._host.iCarryHeight[this._host.n] = 8;
         this._host.iBrokenDepth[this._host.n] = 14;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 5;
         this._host.iName[this._host.n] = "Steps";
         this._host.iFile[this._host.n] = "steps";
         this._host.iSound[this._host.n] = new SmashMetal();
         this._host.iDamage[this._host.n] = 200;
         this._host.iFlammable[this._host.n] = 0;
         this._host.iMeasureA[this._host.n] = 60;
         this._host.iMeasure[this._host.n] = 24;
         this._host.iHeight[this._host.n] = 15;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 90;
         this._host.iCarryDepth[this._host.n] = 17;
         this._host.iCarryHeight[this._host.n] = 12;
         this._host.iBrokenDepth[this._host.n] = 17;
         this._host.iBrokenHeight[this._host.n] = 20;
         this._host.n = 6;
         this._host.iName[this._host.n] = "Trashcan";
         this._host.iFile[this._host.n] = "trashcan";
         this._host.iSound[this._host.n] = new SmashPlastic();
         this._host.iDamage[this._host.n] = 100;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 45;
         this._host.iMeasure[this._host.n] = 24;
         this._host.iHeight[this._host.n] = 20;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 15;
         this._host.iCarryHeight[this._host.n] = 4;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 7;
         this._host.iName[this._host.n] = "Steel Chair";
         this._host.iFile[this._host.n] = "steel chair";
         this._host.iSound[this._host.n] = new SmashPlastic();
         this._host.iDamage[this._host.n] = 50;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 45;
         this._host.iMeasure[this._host.n] = 24;
         this._host.iHeight[this._host.n] = 20;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 15;
         this._host.iCarryHeight[this._host.n] = 4;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 8;
         this._host.iName[this._host.n] = "Big Ladder";
         this._host.iFile[this._host.n] = "big ladder";
         this._host.iSound[this._host.n] = new SmashMetal();
         this._host.iDamage[this._host.n] = 100;
         this._host.iFlammable[this._host.n] = 0;
         this._host.iMeasureA[this._host.n] = 60;
         this._host.iMeasure[this._host.n] = 30;
         this._host.iHeight[this._host.n] = 100;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 13;
         this._host.iCarryHeight[this._host.n] = 2;
         this._host.iBrokenDepth[this._host.n] = 14;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 9;
         this._host.iName[this._host.n] = "Table tower";
         this._host.iFile[this._host.n] = "table tower";
         this._host.iSound[this._host.n] = new SmashWood();
         this._host.iDamage[this._host.n] = 100;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 60;
         this._host.iMeasure[this._host.n] = 30;
         this._host.iHeight[this._host.n] = 34;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 16;
         this._host.iCarryHeight[this._host.n] = 4;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 10;
         this._host.iName[this._host.n] = "2 Chairs";
         this._host.iFile[this._host.n] = "2 chairs";
         this._host.iSound[this._host.n] = new SmashPlastic();
         this._host.iDamage[this._host.n] = 100;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 45;
         this._host.iMeasure[this._host.n] = 24;
         this._host.iHeight[this._host.n] = 20;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 15;
         this._host.iCarryHeight[this._host.n] = 4;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 20;
         this._host.n = 11;
         this._host.iName[this._host.n] = "TNT";
         this._host.iFile[this._host.n] = "TNT";
         this._host.iSound[this._host.n] = new SmashCard();
         this._host.iDamage[this._host.n] = 250;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 35;
         this._host.iMeasure[this._host.n] = 20;
         this._host.iHeight[this._host.n] = 5;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 15;
         this._host.iCarryHeight[this._host.n] = 13;
         this._host.iBrokenDepth[this._host.n] = 5;
         this._host.iBrokenHeight[this._host.n] = 5;
         this._host.n = 12;
         this._host.iName[this._host.n] = "Barricades";
         this._host.iFile[this._host.n] = "barricades";
         this._host.iSound[this._host.n] = new SmashCard();
         this._host.iDamage[this._host.n] = 200;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 60;
         this._host.iMeasure[this._host.n] = 25;
         this._host.iHeight[this._host.n] = 17;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 15;
         this._host.iCarryHeight[this._host.n] = 4;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 20;
         this._host.n = 13;
         this._host.iName[this._host.n] = "Flaming table";
         this._host.iFile[this._host.n] = "flaming table";
         this._host.iSound[this._host.n] = new SmashCard();
         this._host.iDamage[this._host.n] = 200;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 60;
         this._host.iMeasure[this._host.n] = 30;
         this._host.iHeight[this._host.n] = 17;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 16;
         this._host.iCarryHeight[this._host.n] = 4;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 14;
         this._host.iName[this._host.n] = "Ambulance";
         this._host.iFile[this._host.n] = "ambulance";
         this._host.iSound[this._host.n] = new SmashWood();
         this._host.iDamage[this._host.n] = 500;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 35;
         this._host.iMeasure[this._host.n] = 50;
         this._host.iHeight[this._host.n] = 7;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 4;
         this._host.iCarryHeight[this._host.n] = 0;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 15;
         this._host.iName[this._host.n] = "Stretcher";
         this._host.iFile[this._host.n] = "stretcher";
         this._host.iSound[this._host.n] = new SmashWood();
         this._host.iDamage[this._host.n] = 200;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 60;
         this._host.iMeasure[this._host.n] = 30;
         this._host.iHeight[this._host.n] = 19;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 16;
         this._host.iCarryHeight[this._host.n] = 4;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 16;
         this._host.iName[this._host.n] = "Casket";
         this._host.iFile[this._host.n] = "Casket";
         this._host.iSound[this._host.n] = new SmashWood();
         this._host.iDamage[this._host.n] = 150;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 60;
         this._host.iMeasure[this._host.n] = 30;
         this._host.iHeight[this._host.n] = 17;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 16;
         this._host.iCarryHeight[this._host.n] = 4;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 17;
         this._host.iName[this._host.n] = "Wheelchair";
         this._host.iFile[this._host.n] = "wheelchair";
         this._host.iSound[this._host.n] = new SmashWood();
         this._host.iDamage[this._host.n] = 150;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 45;
         this._host.iMeasure[this._host.n] = 25;
         this._host.iHeight[this._host.n] = 12;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 16;
         this._host.iCarryHeight[this._host.n] = 4;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 18;
         this._host.iName[this._host.n] = "Contract table";
         this._host.iFile[this._host.n] = "contract";
         this._host.iSound[this._host.n] = new SmashWood();
         this._host.iDamage[this._host.n] = 150;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 60;
         this._host.iMeasure[this._host.n] = 30;
         this._host.iHeight[this._host.n] = 17.5;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 15;
         this._host.iCarryHeight[this._host.n] = 3.5;
         this._host.iBrokenDepth[this._host.n] = 16;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 19;
         this._host.iName[this._host.n] = "Glass table";
         this._host.iFile[this._host.n] = "glass table";
         this._host.iSound[this._host.n] = new SmashWood();
         this._host.iDamage[this._host.n] = 200;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 70;
         this._host.iMeasure[this._host.n] = 25;
         this._host.iHeight[this._host.n] = 12;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 15;
         this._host.iCarryHeight[this._host.n] = 13.5;
         this._host.iBrokenDepth[this._host.n] = 16;
         this._host.iBrokenHeight[this._host.n] = 10;
         this._host.n = 20;
         this._host.iName[this._host.n] = "ladder table";
         this._host.iFile[this._host.n] = "ladder table";
         this._host.iSound[this._host.n] = new SmashWood();
         this._host.iDamage[this._host.n] = 200;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 60;
         this._host.iMeasure[this._host.n] = 30;
         this._host.iHeight[this._host.n] = 17;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 16;
         this._host.iCarryHeight[this._host.n] = 4;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 21;
         this._host.iName[this._host.n] = "ladder table with glass";
         this._host.iFile[this._host.n] = "ladder glass";
         this._host.iSound[this._host.n] = new SmashWood();
         this._host.iDamage[this._host.n] = 200;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 60;
         this._host.iMeasure[this._host.n] = 30;
         this._host.iHeight[this._host.n] = 17;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 16;
         this._host.iCarryHeight[this._host.n] = 4;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 22;
         this._host.iName[this._host.n] = "Pool table";
         this._host.iFile[this._host.n] = "pool table";
         this._host.iSound[this._host.n] = new SmashWood();
         this._host.iDamage[this._host.n] = 150;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 50;
         this._host.iMeasure[this._host.n] = 25;
         this._host.iHeight[this._host.n] = 16;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 16;
         this._host.iCarryHeight[this._host.n] = 4;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.n = 23;
         this._host.iName[this._host.n] = "Bed";
         this._host.iFile[this._host.n] = "bed";
         this._host.iSound[this._host.n] = new SmashWood();
         this._host.iDamage[this._host.n] = 150;
         this._host.iFlammable[this._host.n] = 1;
         this._host.iMeasureA[this._host.n] = 57;
         this._host.iMeasure[this._host.n] = 32;
         this._host.iHeight[this._host.n] = 17;
         this._host.iSeat[this._host.n] = 0;
         this._host.iCarryA[this._host.n] = 0;
         this._host.iCarryDepth[this._host.n] = 16;
         this._host.iCarryHeight[this._host.n] = 4;
         this._host.iBrokenDepth[this._host.n] = 15;
         this._host.iBrokenHeight[this._host.n] = 18;
         this._host.no_itemtypes = this._host.n;
         this._host.no_weaps = 60;
         this._host.weapSelection = 0;
         this._host.weapLayout = 1;
         this._host.weapType = new Array();
         this._host.weapModel = new Array();
         this._host.weapX = new Array();
         this._host.weapY = new Array();
         this._host.weapZ = new Array();
         this._host.weapOldX = new Array();
         this._host.weapOldY = new Array();
         this._host.weapOldZ = new Array();
         this._host.weapGround = new Array();
         this._host.weapAnim = new Array();
         this._host.weapAnimTim = new Array();
         this._host.weapFrame = new Array();
         this._host.weapOldFrame = new Array();
         this._host.weapStacked = new Array();
         this._host.weapHolder = new Array();
         this._host.weapWear = new Array();
         this._host.weapWear[0] = 0;
         this._host.weapFire = new Array();
         this._host.weapA = new Array();
         this._host.weapOldA = new Array();
         this._host.weapGravity = new Array();
         this._host.weapTravel = new Array();
         this._host.weapTravelA = new Array();
         this._host.weapTurn = new Array();
         this._host.weapRockX = new Array();
         this._host.weapRockTX = new Array();
         this._host.weapRockSpeedX = new Array();
         this._host.weapRockZ = new Array();
         this._host.weapRockTZ = new Array();
         this._host.weapRockSpeedZ = new Array();
         this._host.weapMould = new Array();
         this._host.weapName = new Array();
         this._host.weapFile = new Array();
         this._host.weapSound = new Array();
         this._host.weapTexture = new Array();
         this._host.weapDamage = new Array();
         this._host.weapSize = new Array();
         this._host.weapWeight = new Array();
         this._host.weapHold = new Array();
         this._host.weapExplode = new Array();
         this._host.weapFlammable = new Array();
         this._host.weapCost = new Array();
         this._host.weapTaunt = new Array();
         this._host.weapName[0] = "None";
         this._host.weapCost[0] = 0;
         this._host.n = 1;
         this._host.weapName[this._host.n] = "WWE Universal belt";
         this._host.weapFile[this._host.n] = "sdbelt01";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 2;
         this._host.weapName[this._host.n] = "WWE United States Belt";
         this._host.weapFile[this._host.n] = "sdbelt02";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 3;
         this._host.weapName[this._host.n] = "WWE SmackDown Tag Belt";
         this._host.weapFile[this._host.n] = "sdbelt03";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 4;
         this._host.weapName[this._host.n] = "Microphone";
         this._host.weapFile[this._host.n] = "mic";
         this._host.weapSound[this._host.n] = new MicImpact();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 5;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 4;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 1;
         this._host.weapCost[this._host.n] = 100;
         this._host.n = 5;
         this._host.weapName[this._host.n] = "Baseball Bat";
         this._host.weapFile[this._host.n] = "baseball_bat";
         this._host.weapSound[this._host.n] = new WoodImpact();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 8;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 1;
         this._host.weapCost[this._host.n] = 50;
         this._host.n = 6;
         this._host.weapName[this._host.n] = "Chair";
         this._host.weapFile[this._host.n] = "chair";
         this._host.weapSound[this._host.n] = new ChairImpact();
         this._host.weapTexture[this._host.n] = this._host.tChair;
         this._host.weapDamage[this._host.n] = 150;
         this._host.weapSize[this._host.n] = 10;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 2;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 100;
         this._host.n = 7;
         this._host.weapName[this._host.n] = "Bell";
         this._host.weapFile[this._host.n] = "bell";
         this._host.weapSound[this._host.n] = new BellImpact();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 5;
         this._host.weapWeight[this._host.n] = 1.25;
         this._host.weapHold[this._host.n] = 0;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 100;
         this._host.n = 8;
         this._host.weapName[this._host.n] = "Cane";
         this._host.weapFile[this._host.n] = "cane";
         this._host.weapSound[this._host.n] = new CaneImpact();
         this._host.weapDamage[this._host.n] = 75;
         this._host.weapSize[this._host.n] = 10;
         this._host.weapWeight[this._host.n] = 0.75;
         this._host.weapHold[this._host.n] = 1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 1;
         this._host.weapCost[this._host.n] = 50;
         this._host.n = 9;
         this._host.weapName[this._host.n] = "Pipe";
         this._host.weapFile[this._host.n] = "pipe";
         this._host.weapSound[this._host.n] = new MetalImpact();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 50;
         this._host.n = 10;
         this._host.weapName[this._host.n] = "Plank";
         this._host.weapFile[this._host.n] = "plank";
         this._host.weapSound[this._host.n] = new WoodImpact();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 8;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 50;
         this._host.n = 11;
         this._host.weapName[this._host.n] = "Nightstick";
         this._host.weapFile[this._host.n] = "baton";
         this._host.weapSound[this._host.n] = new WoodImpact();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 6;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 50;
         this._host.n = 12;
         this._host.weapName[this._host.n] = "Trophy";
         this._host.weapFile[this._host.n] = "trophy";
         this._host.weapSound[this._host.n] = new MetalImpact();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1.25;
         this._host.weapHold[this._host.n] = 0;
         this._host.weapTaunt[this._host.n] = -35;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 500;
         this._host.n = 13;
         this._host.weapName[this._host.n] = "Snowball";
         this._host.weapFile[this._host.n] = "snowball";
         this._host.weapSound[this._host.n] = new BladeImpact();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 5;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 4;
         this._host.weapTaunt[this._host.n] = -34;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 100;
         this._host.n = 14;
         this._host.weapName[this._host.n] = "MITB Briefcase";
         this._host.weapFile[this._host.n] = "case";
         this._host.weapSound[this._host.n] = new LowImpact03();
         this._host.weapDamage[this._host.n] = 75;
         this._host.weapSize[this._host.n] = 8;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 4;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 1;
         this._host.weapCost[this._host.n] = 100;
         this._host.n = 15;
         this._host.weapName[this._host.n] = "Broom";
         this._host.weapFile[this._host.n] = "broom";
         this._host.weapSound[this._host.n] = new CaneImpact();
         this._host.weapDamage[this._host.n] = 75;
         this._host.weapSize[this._host.n] = 10;
         this._host.weapWeight[this._host.n] = 0.75;
         this._host.weapHold[this._host.n] = 1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 1;
         this._host.weapCost[this._host.n] = 50;
         this._host.n = 16;
         this._host.weapName[this._host.n] = "Dumbbell";
         this._host.weapFile[this._host.n] = "dumbbell";
         this._host.weapSound[this._host.n] = new HammerImpact();
         this._host.weapDamage[this._host.n] = 150;
         this._host.weapSize[this._host.n] = 6;
         this._host.weapWeight[this._host.n] = 2;
         this._host.weapHold[this._host.n] = 4;
         this._host.weapTaunt[this._host.n] = -6;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 100;
         this._host.n = 17;
         this._host.weapName[this._host.n] = "Hammer";
         this._host.weapFile[this._host.n] = "hammer";
         this._host.weapSound[this._host.n] = new HammerImpact();
         this._host.weapDamage[this._host.n] = 500;
         this._host.weapSize[this._host.n] = 8;
         this._host.weapWeight[this._host.n] = 1.5;
         this._host.weapHold[this._host.n] = 1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 100;
         this._host.n = 18;
         this._host.weapName[this._host.n] = "Wooden Board";
         this._host.weapFile[this._host.n] = "board";
         this._host.weapSound[this._host.n] = new WoodImpact();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 10;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 2;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 100;
         this._host.n = 19;
         this._host.weapName[this._host.n] = "Cage Piece";
         this._host.weapFile[this._host.n] = "board";
         this._host.weapSound[this._host.n] = new SmashCage();
         this._host.weapDamage[this._host.n] = 150;
         this._host.weapSize[this._host.n] = 10;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 2;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 100;
         this._host.n = 20;
         this._host.weapName[this._host.n] = "Camera";
         this._host.weapFile[this._host.n] = "camera";
         this._host.weapSound[this._host.n] = new GunImpact();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 6;
         this._host.weapWeight[this._host.n] = 2;
         this._host.weapHold[this._host.n] = 4;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 200;
         this._host.n = 21;
         this._host.weapName[this._host.n] = "Ladder";
         this._host.weapFile[this._host.n] = "ladder";
         this._host.weapSound[this._host.n] = new ChairImpact();
         this._host.weapDamage[this._host.n] = 150;
         this._host.weapSize[this._host.n] = 10;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 2;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 200;
         this._host.n = 22;
         this._host.weapName[this._host.n] = "Claymore Sword";
         this._host.weapFile[this._host.n] = "sword";
         this._host.weapSound[this._host.n] = new BladeImpact();
         this._host.weapDamage[this._host.n] = 700;
         this._host.weapSize[this._host.n] = 5;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 4;
         this._host.weapTaunt[this._host.n] = -34;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 600;
         this._host.n = 23;
         this._host.weapName[this._host.n] = "Kendo Stick";
         this._host.weapFile[this._host.n] = "kendo stick";
         this._host.weapSound[this._host.n] = new CaneImpact();
         this._host.weapDamage[this._host.n] = 75;
         this._host.weapSize[this._host.n] = 11;
         this._host.weapWeight[this._host.n] = 0.75;
         this._host.weapHold[this._host.n] = 1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 1;
         this._host.weapCost[this._host.n] = 80;
         this._host.n = 24;
         this._host.weapName[this._host.n] = "Cena\'s towel";
         this._host.weapFile[this._host.n] = "towel";
         this._host.weapSound[this._host.n] = new WoodImpact();
         this._host.weapDamage[this._host.n] = 10;
         this._host.weapSize[this._host.n] = 5;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 4;
         this._host.weapTaunt[this._host.n] = -34;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 50;
         this._host.n = 25;
         this._host.weapName[this._host.n] = "Fiend\'s Lamp";
         this._host.weapFile[this._host.n] = "lamp";
         this._host.weapSound[this._host.n] = new WoodImpact();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 8;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 4;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 250;
         this._host.n = 26;
         this._host.weapName[this._host.n] = "Guitar";
         this._host.weapFile[this._host.n] = "guitar";
         this._host.weapSound[this._host.n] = new WoodImpact();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 8;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = 1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 100;
         this._host.n = 27;
         this._host.weapName[this._host.n] = "WWE World Heavyweight Belt";
         this._host.weapFile[this._host.n] = "rawbelt01";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 28;
         this._host.weapName[this._host.n] = "WWE Intercontinental Belt";
         this._host.weapFile[this._host.n] = "rawbelt02";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 29;
         this._host.weapName[this._host.n] = "RAW Tag Team Belt";
         this._host.weapFile[this._host.n] = "rawbelt03";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 30;
         this._host.weapName[this._host.n] = "TNA World Belt";
         this._host.weapFile[this._host.n] = "tnabelt01";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 31;
         this._host.weapName[this._host.n] = "TNA X-Division Belt";
         this._host.weapFile[this._host.n] = "tnabelt02";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 32;
         this._host.weapName[this._host.n] = "TNA Tag Team Belt";
         this._host.weapFile[this._host.n] = "tnabelt03";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 33;
         this._host.weapName[this._host.n] = "NJPW World Heavyweight Belt";
         this._host.weapFile[this._host.n] = "njpwbelt01";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 34;
         this._host.weapName[this._host.n] = "NJPW United States Belt";
         this._host.weapFile[this._host.n] = "njpwbelt02";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 35;
         this._host.weapName[this._host.n] = "NJPW Tag Team Belt";
         this._host.weapFile[this._host.n] = "njpwbelt03";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 36;
         this._host.weapName[this._host.n] = "AEW World Belt";
         this._host.weapFile[this._host.n] = "aewbelt01";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 37;
         this._host.weapName[this._host.n] = "AEW International Belt";
         this._host.weapFile[this._host.n] = "aewbelt02";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 38;
         this._host.weapName[this._host.n] = "AEW Tag Team Belt";
         this._host.weapFile[this._host.n] = "aewbelt03";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 39;
         this._host.weapName[this._host.n] = "NXT Belt";
         this._host.weapFile[this._host.n] = "nxtbelt01";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 40;
         this._host.weapName[this._host.n] = "NXT North American Belt";
         this._host.weapFile[this._host.n] = "nxtbelt02";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 41;
         this._host.weapName[this._host.n] = "NXT Tag Team Belt";
         this._host.weapFile[this._host.n] = "nxtbelt03";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 42;
         this._host.weapName[this._host.n] = "AEW Continental Belt";
         this._host.weapFile[this._host.n] = "aewbelt04";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 43;
         this._host.weapName[this._host.n] = "AEW TNT Belt";
         this._host.weapFile[this._host.n] = "aewbelt05";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 44;
         this._host.weapName[this._host.n] = "AEW Trios Belt";
         this._host.weapFile[this._host.n] = "aewbelt06";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 45;
         this._host.weapName[this._host.n] = "MDickie World Championship";
         this._host.weapFile[this._host.n] = "wrbelt01";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 46;
         this._host.weapName[this._host.n] = "MDIckie Inter Championship";
         this._host.weapFile[this._host.n] = "wrbelt02";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 47;
         this._host.weapName[this._host.n] = "WWE RAW Womens Belt";
         this._host.weapFile[this._host.n] = "wombelt01";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 48;
         this._host.weapName[this._host.n] = "WWE SmackDown Womens Belt";
         this._host.weapFile[this._host.n] = "wombelt02";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 49;
         this._host.weapName[this._host.n] = "WWE Tag Team Womens Belt";
         this._host.weapFile[this._host.n] = "wombelt03";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 50;
         this._host.weapName[this._host.n] = "WWE World Heavyweight Belt";
         this._host.weapFile[this._host.n] = "wwebelt01";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 51;
         this._host.weapName[this._host.n] = "WWE United States Belt";
         this._host.weapFile[this._host.n] = "wwebelt02";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 52;
         this._host.weapName[this._host.n] = "WWE Tag Team Belt";
         this._host.weapFile[this._host.n] = "wwebelt03";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.n = 53;
         this._host.weapName[this._host.n] = "FTW Championship";
         this._host.weapFile[this._host.n] = "ftw belt";
         this._host.weapSound[this._host.n] = new LowImpact04();
         this._host.weapDamage[this._host.n] = 100;
         this._host.weapSize[this._host.n] = 7;
         this._host.weapWeight[this._host.n] = 1;
         this._host.weapHold[this._host.n] = -1;
         this._host.weapTaunt[this._host.n] = 0;
         this._host.weapExplode[this._host.n] = 0;
         this._host.weapFlammable[this._host.n] = 0;
         this._host.weapCost[this._host.n] = 1000;
         this._host.no_weaptypes = this._host.n;
         this._host.matchPromo = 0;
         this._host.matchStartPromo = 0;
         this._host.promoPage = 0;
         this._host.promoTim = 0;
         this._host.promoReact = 0;
         this._host.promoFoc = 0;
         this._host.promoGesture = 0;
         this._host.promoTopic = 0;
         this._host.promoNonsense = 0;
         this._host.promoScrewUp = 0;
         this._host.promoShoot = 0;
         this._host.promoConsequence = 0;
         this._host.promoTX = 0;
         this._host.promoX = 0;
         this._host.promoY = 0;
         this._host.promoLineA = "";
         this._host.promoLineB = "";
         this._host.promoActor = new Array();
         this._host.promoChar = new Array();
         this._host.promoTitle = new Array();
         this._host.promoExplain = new Array();
         this._host.promoRole = new Array();
         this._host.promoUsed = new Array();
         for (this._host.n = 0; this._host.n <= 400; ++this._host.n)
         {
            this._host.promoTitle[this._host.n] = "Script #" + this._host.n;
            this._host.promoExplain[this._host.n] = "";
            this._host.promoRole[this._host.n] = new Array();
            this._host.promoRole[this._host.n][1] = 1;
            this._host.promoRole[this._host.n][2] = 2;
            this._host.promoRole[this._host.n][3] = 0;
            this._host.promoRole[this._host.n][4] = 0;
            this._host.promoUsed[this._host.n] = 0;
         }
         this._host.n = 0;
         this._host.promoTitle[this._host.n] = "None";
         this._host.promoExplain[this._host.n] = "No script selected.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 0;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 201;
         this._host.promoTitle[this._host.n] = "Explain Rules";
         this._host.promoExplain[this._host.n] = "Referee describes the rules.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = -1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 202;
         this._host.promoTitle[this._host.n] = "World #1 Contender";
         this._host.promoExplain[this._host.n] = "Referee offers World title shot to winner.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = -1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 203;
         this._host.promoTitle[this._host.n] = "Inter #1 Contender";
         this._host.promoExplain[this._host.n] = "Referee offers Inter title shot to winner.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = -1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 204;
         this._host.promoTitle[this._host.n] = "Tag #1 Contender";
         this._host.promoExplain[this._host.n] = "Referee offers Tag title shot to winner.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = -1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 205;
         this._host.promoTitle[this._host.n] = "Guest Referee";
         this._host.promoExplain[this._host.n] = "Special referee vows to restore order.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = -1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 206;
         this._host.promoTitle[this._host.n] = "Corrupt Referee";
         this._host.promoExplain[this._host.n] = "P1 takes exception to the referee.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = -1;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 207;
         this._host.promoTitle[this._host.n] = "Inter-Promotional";
         this._host.promoExplain[this._host.n] = "Referee introduces inter-promotional contest.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 2;
         this._host.promoRole[this._host.n][3] = -1;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 208;
         this._host.promoTitle[this._host.n] = "Charity Appeal";
         this._host.promoExplain[this._host.n] = "P1 and P2 appeal for charity donations.";
         this._host.n = 209;
         this._host.promoTitle[this._host.n] = "Memorial Tribute";
         this._host.promoExplain[this._host.n] = "P1 and P2 remember a deceased wrestler.";
         this._host.n = 210;
         this._host.promoTitle[this._host.n] = "Return From Injury";
         this._host.promoExplain[this._host.n] = "P1 is glad to have recovered from an injury.";
         this._host.n = 211;
         this._host.promoTitle[this._host.n] = "Drug Scandal";
         this._host.promoExplain[this._host.n] = "P2 exposes P1 as a drug user.";
         this._host.n = 212;
         this._host.promoTitle[this._host.n] = "Farewell";
         this._host.promoExplain[this._host.n] = "P1 says farewell ahead of his contract expiring.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 213;
         this._host.promoTitle[this._host.n] = "Good Riddence";
         this._host.promoExplain[this._host.n] = "P1 relishes the prospect of leaving.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 214;
         this._host.promoTitle[this._host.n] = "Newcomer\'s Goals";
         this._host.promoExplain[this._host.n] = "P1 discusses his goals upon joining a new company.";
         this._host.n = 215;
         this._host.promoTitle[this._host.n] = "Bringing The Revolution";
         this._host.promoExplain[this._host.n] = "P1 vows to bring change to his new company.";
         this._host.n = 216;
         this._host.promoTitle[this._host.n] = "Not Welcome Here";
         this._host.promoExplain[this._host.n] = "P1 receives a hostile welcome from P2.";
         this._host.n = 217;
         this._host.promoTitle[this._host.n] = "Under New Management";
         this._host.promoExplain[this._host.n] = "P1 introduces his new manager.";
         this._host.n = 218;
         this._host.promoTitle[this._host.n] = "Team Formation";
         this._host.promoExplain[this._host.n] = "P1 and P2 form a new team.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 1;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 219;
         this._host.promoTitle[this._host.n] = "Stable Formation";
         this._host.promoExplain[this._host.n] = "P1 and P2 form a new stable.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 1;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 220;
         this._host.promoTitle[this._host.n] = "Guest Partner";
         this._host.promoExplain[this._host.n] = "P1 and P2 team together for one night.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 1;
         this._host.promoRole[this._host.n][3] = 2;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 221;
         this._host.promoTitle[this._host.n] = "Odd Couple";
         this._host.promoExplain[this._host.n] = "P1 and P2 resent being teamed up.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 1;
         this._host.promoRole[this._host.n][3] = 2;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 222;
         this._host.promoTitle[this._host.n] = "Outnumbered";
         this._host.promoExplain[this._host.n] = "P2 and P3 relish ganging up on P1.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 2;
         this._host.promoRole[this._host.n][3] = 2;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 223;
         this._host.promoTitle[this._host.n] = "Going Solo";
         this._host.promoExplain[this._host.n] = "P1 relishes being on his own again.";
         this._host.n = 224;
         this._host.promoTitle[this._host.n] = "Won Last Time";
         this._host.promoExplain[this._host.n] = "P2 recalls defeating P1 in their previous meeting.";
         this._host.n = 225;
         this._host.promoTitle[this._host.n] = "Lost Last Time";
         this._host.promoExplain[this._host.n] = "P2 concedes losing to P1 in their previous meeting.";
         this._host.n = 226;
         this._host.promoTitle[this._host.n] = "Friendly Rivalry";
         this._host.promoExplain[this._host.n] = "P1 and P2 feel awkward about competing as friends.";
         this._host.n = 227;
         this._host.promoTitle[this._host.n] = "Tale Of The Tape";
         this._host.promoExplain[this._host.n] = "P1 and P2 compare their strengths and weaknesses.";
         this._host.n = 228;
         this._host.promoTitle[this._host.n] = "Weak Champion";
         this._host.promoExplain[this._host.n] = "P2 questions P1\'s credentials as champion.";
         this._host.n = 229;
         this._host.promoTitle[this._host.n] = "Face Turn";
         this._host.promoExplain[this._host.n] = "P1 appeals for the support of the fans.";
         this._host.n = 230;
         this._host.promoTitle[this._host.n] = "Heel Turn";
         this._host.promoExplain[this._host.n] = "P1 turns their back on the fans.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 231;
         this._host.promoTitle[this._host.n] = "Undefeated Streak";
         this._host.promoExplain[this._host.n] = "P1 claims that there is no competition left.";
         this._host.n = 232;
         this._host.promoTitle[this._host.n] = "Unfair Title Defence";
         this._host.promoExplain[this._host.n] = "P1 resents having to face multiple opponents.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 233;
         this._host.promoTitle[this._host.n] = "Non-Title Match";
         this._host.promoExplain[this._host.n] = "P2 taunts P1 for not having a chance to win the title.";
         this._host.n = 234;
         this._host.promoTitle[this._host.n] = "Friend Theft Auto";
         this._host.promoExplain[this._host.n] = "P2 resents P1 getting close to his friends.";
         this._host.n = 235;
         this._host.promoTitle[this._host.n] = "Three\'s A Crowd";
         this._host.promoExplain[this._host.n] = "P2 becomes jealous of P1\'s new relationship.";
         this._host.n = 236;
         this._host.promoTitle[this._host.n] = "Enemy By Association";
         this._host.promoExplain[this._host.n] = "P2 confronts P1 for being friends with a rival.";
         this._host.n = 237;
         this._host.promoTitle[this._host.n] = "The Avenger";
         this._host.promoExplain[this._host.n] = "P2 avenges an attack on his friend by P1.";
         this._host.n = 238;
         this._host.promoTitle[this._host.n] = "Product Placement";
         this._host.promoExplain[this._host.n] = "P1 encourages fans to buy a product.";
         this._host.n = 239;
         this._host.promoTitle[this._host.n] = "Bribe Opponent";
         this._host.promoExplain[this._host.n] = "P2 offers to throw the match for money.";
         this._host.n = 240;
         this._host.promoTitle[this._host.n] = "Bribed By Opponent";
         this._host.promoExplain[this._host.n] = "P2 offers money to P1 to throw the match.";
         this._host.n = 241;
         this._host.promoTitle[this._host.n] = "The Wager";
         this._host.promoExplain[this._host.n] = "P2 bets money that he can beat P1.";
         this._host.n = 242;
         this._host.promoTitle[this._host.n] = "Bribe Referee";
         this._host.promoExplain[this._host.n] = "The referee offers to throw the match for money.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = -1;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 243;
         this._host.promoTitle[this._host.n] = "Shoot On Company";
         this._host.promoExplain[this._host.n] = "P1 gives a candid appraisal of the company.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 244;
         this._host.promoTitle[this._host.n] = "Centre Of Attention";
         this._host.promoExplain[this._host.n] = "P1 gloats about becoming the centre of attention after a controversial act.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 245;
         this._host.promoTitle[this._host.n] = "Setup All Along";
         this._host.promoExplain[this._host.n] = "P1 gloats about deceiving everybody.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 246;
         this._host.promoTitle[this._host.n] = "Interference Boast";
         this._host.promoExplain[this._host.n] = "P2 gloats about interfering in P1\'s last match.";
         this._host.n = 247;
         this._host.promoTitle[this._host.n] = "Insult City";
         this._host.promoExplain[this._host.n] = "P1 praises the host city whereas P2 insults it.";
         this._host.n = 248;
         this._host.promoTitle[this._host.n] = "Insult Costume";
         this._host.promoExplain[this._host.n] = "P2 makes fun of P1\'s appearance.";
         this._host.n = 249;
         this._host.promoTitle[this._host.n] = "Insult Name";
         this._host.promoExplain[this._host.n] = "P2 makes fun of P1\'s name.";
         this._host.n = 250;
         this._host.promoTitle[this._host.n] = "Insult Moves";
         this._host.promoExplain[this._host.n] = "P2 belittles P1\'s finishing move.";
         this._host.n = 251;
         this._host.promoTitle[this._host.n] = "Multiple Falls";
         this._host.promoExplain[this._host.n] = "P2 suggests that P1 cannot rely on luck to win a match with multiple falls.";
         this._host.n = 252;
         this._host.promoTitle[this._host.n] = "Price Comparison";
         this._host.promoExplain[this._host.n] = "P2 and P1 compare their deals.";
         this._host.n = 253;
         this._host.promoTitle[this._host.n] = "Criticize Manager";
         this._host.promoExplain[this._host.n] = "P2 criticizes P1\'s manager.";
         this._host.n = 254;
         this._host.promoTitle[this._host.n] = "Criticize Partner";
         this._host.promoExplain[this._host.n] = "P2 accuses P1 of hiding behind a partner.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 2;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 255;
         this._host.promoTitle[this._host.n] = "Relish Handicap";
         this._host.promoExplain[this._host.n] = "P1 relishes being pitted against multiple opponents.";
         this._host.n = 256;
         this._host.promoTitle[this._host.n] = "Audience Participation";
         this._host.promoExplain[this._host.n] = "The referee introduces a match that was voted for by the audience.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 2;
         this._host.promoRole[this._host.n][3] = -1;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 257;
         this._host.promoTitle[this._host.n] = "Misogyny";
         this._host.promoExplain[this._host.n] = "P2 patronizes a female opponent.";
         this._host.n = 258;
         this._host.promoTitle[this._host.n] = "Femme Fatale";
         this._host.promoExplain[this._host.n] = "P2 intimidates a male opponent.";
         this._host.n = 259;
         this._host.promoTitle[this._host.n] = "Queen Of The Ring";
         this._host.promoExplain[this._host.n] = "P2 and P1 bicker about who is the best female wrestler.";
         this._host.n = 260;
         this._host.promoTitle[this._host.n] = "Shoot Fight";
         this._host.promoExplain[this._host.n] = "P2 challenges P1 to a fight with no pinfalls.";
         this._host.n = 261;
         this._host.promoTitle[this._host.n] = "Play By The Rules";
         this._host.promoExplain[this._host.n] = "P2 accuses P1 of being too hardcore.";
         this._host.n = 262;
         this._host.promoTitle[this._host.n] = "Hardcore Heaven";
         this._host.promoExplain[this._host.n] = "P2 relishes the hardcore rules.";
         this._host.n = 263;
         this._host.promoTitle[this._host.n] = "Steel Cage";
         this._host.promoExplain[this._host.n] = "P2 relishes having P1 trapped inside a cage.";
         this._host.n = 264;
         this._host.promoTitle[this._host.n] = "Empty Arena";
         this._host.promoExplain[this._host.n] = "P2 relishes facing P1 behind closed doors.";
         this._host.n = 265;
         this._host.promoTitle[this._host.n] = "Out Of The Shadows";
         this._host.promoExplain[this._host.n] = "P2 vows to step out of the shadow of P1.";
         this._host.n = 266;
         this._host.promoTitle[this._host.n] = "Deadweight";
         this._host.promoExplain[this._host.n] = "P2 accuses P1 of being the weakest member of their team.";
         this._host.n = 267;
         this._host.promoTitle[this._host.n] = "Blame For Loss";
         this._host.promoExplain[this._host.n] = "P2 blames P1 for costing their team a win.";
         this._host.n = 268;
         this._host.promoTitle[this._host.n] = "Anti-Bullying Campaign";
         this._host.promoExplain[this._host.n] = "P1 explains why wrestling fans shouldn\'t be bullies.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 269;
         this._host.promoTitle[this._host.n] = "Don\'t Try This At Home";
         this._host.promoExplain[this._host.n] = "P1 and P2 explain why fans shouldn\'t copy their actions.";
         this._host.n = 270;
         this._host.promoTitle[this._host.n] = "Kiss It Goodbye";
         this._host.promoExplain[this._host.n] = "P2 tells P1 to kiss their title goodbye.";
         this._host.n = 271;
         this._host.promoTitle[this._host.n] = "Celebrity Guest";
         this._host.promoExplain[this._host.n] = "P2 resents P1 coming in temporarily as a celebrity.";
         this._host.n = 272;
         this._host.promoTitle[this._host.n] = "Hollywood Bigshot";
         this._host.promoExplain[this._host.n] = "P2 is jealous of P1\'s success outside of the ring.";
         this._host.n = 273;
         this._host.promoTitle[this._host.n] = "Internet Darling";
         this._host.promoExplain[this._host.n] = "P2 belittles P1\'s following on the Internet.";
         this._host.n = 274;
         this._host.promoTitle[this._host.n] = "Face Celebration";
         this._host.promoExplain[this._host.n] = "P1 thanks the fans after winning a title.";
         this._host.n = 275;
         this._host.promoTitle[this._host.n] = "Heel Celebration";
         this._host.promoExplain[this._host.n] = "P1 boasts about winning a title.";
         this._host.n = 276;
         this._host.promoTitle[this._host.n] = "Team Celebration";
         this._host.promoExplain[this._host.n] = "P1 and P2 celebrate winning the Tag titles.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 1;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 277;
         this._host.promoTitle[this._host.n] = "Introduce Champion";
         this._host.promoExplain[this._host.n] = "The referee introduces P1 as the champion, which P2 resents.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 2;
         this._host.promoRole[this._host.n][3] = -1;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 278;
         this._host.promoTitle[this._host.n] = "No Respect";
         this._host.promoExplain[this._host.n] = "P1 laments that he is not shown enough respect.";
         this._host.n = 279;
         this._host.promoTitle[this._host.n] = "Call Out Enemy";
         this._host.promoExplain[this._host.n] = "P1 sends a message to an enemy watching at home.";
         this._host.n = 280;
         this._host.promoTitle[this._host.n] = "Biggest Threat Yet";
         this._host.promoExplain[this._host.n] = "P2 claims to be the biggest threat yet to P1\'s title.";
         this._host.n = 281;
         this._host.promoTitle[this._host.n] = "Call Out World Champion";
         this._host.promoExplain[this._host.n] = "P1 sends a message to the World Champion backstage.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 282;
         this._host.promoTitle[this._host.n] = "Call Out Inter Champion";
         this._host.promoExplain[this._host.n] = "P1 sends a message to the Inter Champion backstage.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 283;
         this._host.promoTitle[this._host.n] = "Call Out Tag Champions";
         this._host.promoExplain[this._host.n] = "P1 sends a message to the Tag Champions backstage.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 284;
         this._host.promoTitle[this._host.n] = "Making Up The Numbers";
         this._host.promoExplain[this._host.n] = "P1 resents making up the numbers in a large match.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 285;
         this._host.promoTitle[this._host.n] = "Booker Wrestles";
         this._host.promoExplain[this._host.n] = "P2 competes despite being the booker.";
         this._host.n = 286;
         this._host.promoTitle[this._host.n] = "Booker Vendetta";
         this._host.promoExplain[this._host.n] = "The booker, P2, chastises an employee, P1.";
         this._host.n = 287;
         this._host.promoTitle[this._host.n] = "Defeated Last Opponent";
         this._host.promoExplain[this._host.n] = "P2 is not intimidated that P1 defeated a previous opponent.";
         this._host.n = 288;
         this._host.promoTitle[this._host.n] = "Lost To Last Opponent";
         this._host.promoExplain[this._host.n] = "P2 mocks P1 for losing to a previous opponent.";
         this._host.n = 289;
         this._host.promoTitle[this._host.n] = "First Day At School";
         this._host.promoExplain[this._host.n] = "The referee warns P1 about the realities of training to wrestle.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = -1;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 290;
         this._host.promoTitle[this._host.n] = "The New Kid";
         this._host.promoExplain[this._host.n] = "P2 resents having to be P1\'s first opponent.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 2;
         this._host.promoRole[this._host.n][3] = -1;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 291;
         this._host.promoTitle[this._host.n] = "Out Of The Closet";
         this._host.promoExplain[this._host.n] = "P1 comes out as gay and P2 resents the attention it receives.";
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 2;
         this._host.promoRole[this._host.n][3] = -1;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.promoLib = new Array();
         this._host.promoCategoryName = new Array();
         this._host.promoCategory = 0;
         this._host.promoScript = 0;
         this._host.promoUpdated = 0;
         this._host.gPromoActor = new Array();
         this._host.n = 0;
         this._host.promoCategoryName[this._host.n] = "None";
         this._host.promoLib[this._host.n] = new Array();
         this._host.promoLib[this._host.n][0] = 0;
         this._host.n = 1;
         this._host.promoCategoryName[this._host.n] = "Announcements";
         this._host.promoLib[this._host.n] = new Array();
         this._host.promoLib[this._host.n][0] = 0;
         this._host.promoLib[this._host.n][1] = 201;
         this._host.promoLib[this._host.n][2] = 205;
         this._host.promoLib[this._host.n][3] = 210;
         this._host.promoLib[this._host.n][4] = 212;
         this._host.promoLib[this._host.n][5] = 213;
         this._host.promoLib[this._host.n][6] = 214;
         this._host.promoLib[this._host.n][7] = 215;
         this._host.promoLib[this._host.n][8] = 229;
         this._host.promoLib[this._host.n][9] = 230;
         this._host.promoLib[this._host.n][10] = 231;
         this._host.promoLib[this._host.n][11] = 238;
         this._host.promoLib[this._host.n][12] = 208;
         this._host.promoLib[this._host.n][13] = 209;
         this._host.promoLib[this._host.n][14] = 243;
         this._host.promoLib[this._host.n][15] = 244;
         this._host.promoLib[this._host.n][16] = 245;
         this._host.promoLib[this._host.n][17] = 256;
         this._host.promoLib[this._host.n][18] = 268;
         this._host.promoLib[this._host.n][19] = 269;
         this._host.promoLib[this._host.n][20] = 278;
         this._host.promoLib[this._host.n][21] = 279;
         this._host.promoLib[this._host.n][22] = 284;
         this._host.promoLib[this._host.n][23] = 289;
         this._host.promoLib[this._host.n][24] = 291;
         this._host.n = 2;
         this._host.promoCategoryName[this._host.n] = "Championships";
         this._host.promoLib[this._host.n] = new Array();
         this._host.promoLib[this._host.n][0] = 0;
         this._host.promoLib[this._host.n][1] = 233;
         this._host.promoLib[this._host.n][2] = 228;
         this._host.promoLib[this._host.n][3] = 232;
         this._host.promoLib[this._host.n][4] = 202;
         this._host.promoLib[this._host.n][5] = 203;
         this._host.promoLib[this._host.n][6] = 204;
         this._host.promoLib[this._host.n][7] = 270;
         this._host.promoLib[this._host.n][8] = 274;
         this._host.promoLib[this._host.n][9] = 275;
         this._host.promoLib[this._host.n][10] = 276;
         this._host.promoLib[this._host.n][11] = 277;
         this._host.promoLib[this._host.n][12] = 280;
         this._host.promoLib[this._host.n][13] = 281;
         this._host.promoLib[this._host.n][14] = 282;
         this._host.promoLib[this._host.n][15] = 283;
         this._host.n = 3;
         this._host.promoCategoryName[this._host.n] = "Relationships";
         this._host.promoLib[this._host.n] = new Array();
         this._host.promoLib[this._host.n][0] = 0;
         this._host.promoLib[this._host.n][1] = 226;
         this._host.promoLib[this._host.n][2] = 217;
         this._host.promoLib[this._host.n][3] = 218;
         this._host.promoLib[this._host.n][4] = 219;
         this._host.promoLib[this._host.n][5] = 220;
         this._host.promoLib[this._host.n][6] = 221;
         this._host.promoLib[this._host.n][7] = 222;
         this._host.promoLib[this._host.n][8] = 223;
         this._host.promoLib[this._host.n][9] = 206;
         this._host.promoLib[this._host.n][10] = 234;
         this._host.promoLib[this._host.n][11] = 235;
         this._host.promoLib[this._host.n][12] = 236;
         this._host.promoLib[this._host.n][13] = 237;
         this._host.promoLib[this._host.n][14] = 253;
         this._host.promoLib[this._host.n][15] = 254;
         this._host.promoLib[this._host.n][16] = 255;
         this._host.promoLib[this._host.n][17] = 265;
         this._host.promoLib[this._host.n][18] = 266;
         this._host.promoLib[this._host.n][19] = 267;
         this._host.n = 4;
         this._host.promoCategoryName[this._host.n] = "Arguments";
         this._host.promoLib[this._host.n] = new Array();
         this._host.promoLib[this._host.n][0] = 0;
         this._host.promoLib[this._host.n][1] = 216;
         this._host.promoLib[this._host.n][2] = 211;
         this._host.promoLib[this._host.n][3] = 224;
         this._host.promoLib[this._host.n][4] = 225;
         this._host.promoLib[this._host.n][5] = 227;
         this._host.promoLib[this._host.n][6] = 246;
         this._host.promoLib[this._host.n][7] = 247;
         this._host.promoLib[this._host.n][8] = 248;
         this._host.promoLib[this._host.n][9] = 249;
         this._host.promoLib[this._host.n][10] = 250;
         this._host.promoLib[this._host.n][11] = 251;
         this._host.promoLib[this._host.n][12] = 252;
         this._host.promoLib[this._host.n][13] = 257;
         this._host.promoLib[this._host.n][14] = 258;
         this._host.promoLib[this._host.n][15] = 259;
         this._host.promoLib[this._host.n][16] = 260;
         this._host.promoLib[this._host.n][17] = 261;
         this._host.promoLib[this._host.n][18] = 262;
         this._host.promoLib[this._host.n][19] = 263;
         this._host.promoLib[this._host.n][20] = 264;
         this._host.promoLib[this._host.n][21] = 271;
         this._host.promoLib[this._host.n][22] = 272;
         this._host.promoLib[this._host.n][23] = 273;
         this._host.promoLib[this._host.n][24] = 285;
         this._host.promoLib[this._host.n][25] = 286;
         this._host.promoLib[this._host.n][26] = 287;
         this._host.promoLib[this._host.n][27] = 288;
         this._host.promoLib[this._host.n][28] = 290;
         for (this._host.n = 101; this._host.n <= 199; ++this._host.n)
         {
            this._host.promoTitle[this._host.n] = "Tutorial #" + this._host.n;
            this._host.promoRole[this._host.n] = new Array();
            this._host.promoRole[this._host.n][1] = 1;
            this._host.promoRole[this._host.n][2] = -1;
            this._host.promoRole[this._host.n][3] = 0;
            this._host.promoRole[this._host.n][4] = 0;
            if (this._host.n >= 190)
            {
               this._host.promoRole[this._host.n][2] = 2;
            }
         }
         this._host.trainState = 0;
         this._host.trainProgress = 0;
         this._host.trainExpect = 0;
         this._host.trainInput = 0;
         this._host.trainOldInput = 0;
         this._host.trainOldStat = 0;
         this._host.trainChance = 1;
         this._host.no_plays = 2;
         this._host.no_wrestlers = 2;
         this._host.matchSize = 0;
         this._host.no_refs = 0;
         this._host.no_managers = 0;
         this._host.matchPlayer = 0;
         this._host.matchOpponent = 0;
         this._host.matchRemaining = 0;
         this._host.matchActive = 0;
         this._host.matchSurvivor = 0;
         this._host.matchFinalist = 0;
         this._host.matchWinner = 0;
         this._host.matchLoser = 0;
         this._host.matchLeader = 0;
         this._host.matchHi = 0;
         this._host.matchCast = new Array();
         for (this._host.cyc = 1; this._host.cyc <= 50; this._host.matchCast[this._host.cyc] = 0, ++this._host.cyc)
         {
         }
         this._host.matchCastSlot = 0;
         this._host.matchControlTim = 0;
         this._host.matchPreset = 2;
         this._host.no_matches = 29;
         this._host.matchRules = 2;
         this._host.matchType = 5;
         this._host.matchPins = 1;
         this._host.matchSubs = 1;
         this._host.matchBlood = 0;
         this._host.matchKOs = 0;
         this._host.matchCounter = 0;
         this._host.matchCountOuts = 2;
         this._host.matchTeams = 0;
         this._host.matchTimeLim = 0;
         this._host.matchGimmick = 0;
         this._host.no_gimmicks = 38;
         this._host.matchSmashes = 0;
         this._host.matchFists = 0;
         this._host.matchReward = 0;
         this._host.matchTrophy = 0;
         this._host.matchTeamTrophy = 0;
         this._host.matchInferno = 0;
         this._host.matchLegit = 0;
         this._host.matchState = 0;
         this._host.matchEnter = 0;
         this._host.matchEnterTim = 75;
         this._host.matchClock = 0;
         this._host.matchSecs = 0;
         this._host.matchMins = 0;
         this._host.matchShowSecs = 0;
         this._host.matchShowMins = 0;
         this._host.matchBellTim = 0;
         this._host.matchDeclareTim = 0;
         this._host.matchWinStyle = 0;
         this._host.matchPaused = 0;
         this._host.matchSkip = 0;
         this._host.matchBannedMove = 0;
         this._host.matchDamages = 0;
         this._host.matchRated = 0;
         this._host.cueChar = new Array();
         this._host.cueMins = new Array();
         this._host.count = 0;
         while (this._host.count <= 3)
         {
            this._host.cueChar[this._host.count] = 0;
            this._host.cueMins[this._host.count] = 0;
            ++this._host.count;
         }
         this._host.no_segments = 10;
         this._host.cardBox = new Array();
         this._host.cardShape = new Array();
         this._host.cardX = new Array();
         this._host.cardY = new Array();
         this._host.cardWidth = new Array();
         this._host.cardHeight = new Array();
         this._host.cardText = new Array();
         this._host.cardColour = new Array();
         this._host.cardR = new Array();
         this._host.cardG = new Array();
         this._host.cardB = new Array();
         this._host.cardActive = new Array();
         this._host.cardRatingScaleX = new Array();
         this._host.cardRatingScaleY = new Array();
         this._host.cardWinlight = new Array();
         this._host.n = 10;
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 1;
         this._host.promoRole[this._host.n][2] = 1;
         this._host.promoRole[this._host.n][3] = 2;
         this._host.promoRole[this._host.n][4] = 0;
         this._host.n = 15;
         this._host.promoRole[this._host.n] = new Array();
         this._host.promoRole[this._host.n][1] = 2;
         this._host.promoRole[this._host.n][2] = 0;
         this._host.promoRole[this._host.n][3] = 0;
         this._host.promoRole[this._host.n][4] = 0;
         for (this._host.n = 80; this._host.n <= 99; this._host.promoRole[this._host.n][2] = 0, ++this._host.n)
         {
         }
         this._host.entDisplay = 2;
         this._host.entLevel = 3;
         this._host.entHype = 0;
         this._host.entWorkers = 0;
         this._host.entPotential = 0;
         this._host.entPotentialFilter = 0;
         this._host.entBored = 0;
         this._host.entBoreTim = 0;
         this._host.entClose = 0;
         this._host.entChemistry = 0;
         this._host.entFeud = 0;
         this._host.entScore = 0;
         this._host.entTotal = 0;
         this._host.entEndScore = 0;
         this._host.entHardcore = 0;
         this._host.entAdjective = new Array();
         this._host.entAdjective[0] = new Array("", "disastrous", "pathetic", "feeble", "boring", "disappointing", "decent", "good", "great", "superb", "classic");
         this._host.entAdjective[1] = new Array("", "worthless", "laughable", "weak", "dull", "frustrating", "solid", "nice", "cool", "fantastic", "perfect");
         this._host.entAdjective[2] = new Array("", "farcical", "ridiculous", "terrible", "forgettable", "lacklustre", "mediocre", "fine", "gripping", "magnificent", "mesmerizing");
         this._host.segChar = new Array();
         this._host.segTime = new Array();
         this._host.segDescription = new Array();
         this._host.segScore = new Array();
         this._host.segHardcore = new Array();
         this._host.segCardText = new Array();
         this._host.segCardHighlight = new Array();
         this._host.ResetCard();
         this._host.no_shows = 9;
         this._host.showName = new Array();
         this._host.showPop = new Array();
         this._host.showRanked = new Array();
         this._host.showOldRank = new Array();
         this._host.chartShow = new Array();
         this._host.gChart = new Array();
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "Monday Night Football";
         this._host.showPop[this._host.no_shows] = 90;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "Major League Baseball";
         this._host.showPop[this._host.no_shows] = 90;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "NBA Basketball";
         this._host.showPop[this._host.no_shows] = 90;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "Reach Boxing";
         this._host.showPop[this._host.no_shows] = 80;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "Grass Roots Soccer";
         this._host.showPop[this._host.no_shows] = 85;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "Popscene Music Videos";
         this._host.showPop[this._host.no_shows] = 80;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "Popcorn Movie Reviews";
         this._host.showPop[this._host.no_shows] = 75;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "The You Testament";
         this._host.showPop[this._host.no_shows] = 75;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "Kayfabe Commentaries";
         this._host.showPop[this._host.no_shows] = 80;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "Off The Record";
         this._host.showPop[this._host.no_shows] = 75;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "Hard Time";
         this._host.showPop[this._host.no_shows] = 80;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "Sure Shot";
         this._host.showPop[this._host.no_shows] = 70;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "How I Beat Your Brother";
         this._host.showPop[this._host.no_shows] = 80;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "The Bang Bang Theory";
         this._host.showPop[this._host.no_shows] = 90;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "The Limping Dead";
         this._host.showPop[this._host.no_shows] = 85;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "Game Of Bones";
         this._host.showPop[this._host.no_shows] = 75;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "World War Alpha";
         this._host.showPop[this._host.no_shows] = 70;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "The Same Sons";
         this._host.showPop[this._host.no_shows] = 85;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "Familiar Guy";
         this._host.showPop[this._host.no_shows] = 80;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "The MDickie Show";
         this._host.showPop[this._host.no_shows] = 75;
         this._host.no_shows += 1;
         this._host.showName[this._host.no_shows] = "Wrecked";
         this._host.showPop[this._host.no_shows] = 75;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_shows; ++this._host.cyc)
         {
            this._host.showRanked[this._host.cyc] = this._host.cyc;
            this._host.showOldRank[this._host.cyc] = this._host.cyc;
            this._host.chartShow[this._host.cyc] = this._host.cyc;
         }
         this._host.no_chars = 350;
         this._host.char = 0;
         this._host.focChar = 0;
         this._host.editChar = 10;
         this._host.editMould = 0;
         this._host.editReload = 0;
         this._host.editPoints = 0;
         this._host.clipChar = 0;
         this._host.idol = 0;
         this._host.moveFoc = 0;
         this._host.searchChar = 0;
         this._host.charName = new Array();
         this._host.charTeamName = new Array();
         this._host.charAge = new Array();
         this._host.charGender = new Array();
         this._host.charRole = new Array();
         this._host.charHeel = new Array();
         this._host.charOldHeel = new Array();
         this._host.charTheme = new Array();
         this._host.charDeviceTheme = new Array();
         this._host.charThemeName = new Array();
         this._host.charThemeStart = new Array();
         this._host.charLight = new Array();
         this._host.charTitan = new Array();
         this._host.charPyro = new Array();
         this._host.charGear = new Array();
         this._host.charProp = new Array();
         this._host.stat = 0;
         this._host.charStat = new Array();
         this._host.charOldStat = new Array();
         this._host.charNewStat = new Array();
         this._host.charPeaked = new Array();
         this._host.coz = 0;
         this._host.charBuild = new Array();
         this._host.charHeight = new Array();
         this._host.charBaggy = new Array();
         this._host.charFlesh = new Array();
         this._host.charLimb = new Array();
         this._host.charR = new Array();
         this._host.charG = new Array();
         this._host.charB = new Array();
         this._host.charPads = new Array();
         this._host.charBrows = new Array();
         this._host.charEyes = new Array();
         this._host.charHairStyle = new Array();
         this._host.charHairLength = new Array();
         this._host.charShave = new Array();
         this._host.charBeard = new Array();
         this._host.charMove = new Array();
         this._host.charBackMove = new Array();
         this._host.charGroundMove = new Array();
         this._host.charAttack = new Array();
         this._host.charCrush = new Array();
         this._host.charStance = new Array();
         this._host.charWalk = new Array();
         this._host.charTaunt = new Array();
         this._host.charFed = new Array();
         this._host.charOldFed = new Array();
         this._host.charWorth = new Array();
         this._host.charContract = new Array();
         this._host.charOldContract = new Array();
         this._host.charNewContract = new Array();
         this._host.charSalary = new Array();
         this._host.charOldSalary = new Array();
         this._host.charNewSalary = new Array();
         this._host.charClause = new Array();
         this._host.charVacant = new Array();
         this._host.charOldVacant = new Array();
         this._host.charInjured = new Array();
         this._host.charOldInjured = new Array();
         this._host.charInjuryTime = new Array();
         this._host.charHealth = new Array();
         this._host.charOldHealth = new Array();
         this._host.charNewHealth = new Array();
         this._host.charTraining = new Array();
         this._host.charArrived = new Array();
         this._host.charWorked = new Array();
         this._host.charRelationship = new Array();
         this._host.charAgreement = new Array();
         this._host.charEvent = new Array();
         this._host.charEditBlock = new Array();
         this._host.limb = 0;
         this._host.no_limbs = 22;
         this._host.limbFoc = 0;
         this._host.limbOldFoc = 0;
         this._host.limbX = new Array();
         this._host.limbY = new Array();
         this._host.limbUpdate = new Array();
         this._host.limbName = new Array();
         this._host.limbName[1] = "Hips";
         this._host.limbName[2] = "Body";
         this._host.limbName[3] = "Head";
         this._host.limbName[4] = "R_Thigh";
         this._host.limbName[5] = "R_Leg";
         this._host.limbName[6] = "L_Thigh";
         this._host.limbName[7] = "L_Leg";
         this._host.limbName[8] = "R_Bicep";
         this._host.limbName[9] = "R_Arm";
         this._host.limbName[10] = "R_Hand";
         this._host.limbName[11] = "L_Bicep";
         this._host.limbName[12] = "L_Arm";
         this._host.limbName[13] = "L_Hand";
         this._host.limbName[14] = "R_Foot";
         this._host.limbName[15] = "L_Foot";
         this._host.limbName[20] = "Neck";
         this._host.limbName[21] = "Beard";
         this._host.LoadDefaultChars();
         this._host.fed = 1;
         this._host.no_feds = 12;
         this._host.fedLeader = 2;
         this._host.fedOldLeader = 0;
         this._host.fedLoser = 1;
         this._host.fedOldLoser = 0;
         this._host.gFed = new Array();
         this._host.fedBlocked = new Array();
         this._host.fedName = new Array();
         this._host.fedShortName = new Array();
         this._host.fedPop = new Array();
         this._host.fedOldPop = new Array();
         this._host.fedNewPop = new Array();
         this._host.fedRep = new Array();
         this._host.fedOldRep = new Array();
         this._host.fedNewRep = new Array();
         this._host.fedBank = new Array();
         this._host.fedRoster = new Array();
         this._host.fedSize = new Array();
         this._host.fedOwner = new Array();
         this._host.fedBooker = new Array();
         this._host.fedChamp = new Array();
         this._host.fedOldChamp = new Array();
         this._host.fedBeltName = new Array();
         this._host.fedPolicy = new Array();
         this._host.fedBannedMove = new Array();
         for (this._host.fed = 0; this._host.fed <= this._host.no_feds; ++this._host.fed)
         {
            this._host.fedName[this._host.fed] = "Promotion #" + this._host.fed;
            this._host.fedShortName[this._host.fed] = "Fed" + this._host.fed;
            this._host.fedPop[this._host.fed] = this._host.Rnd(50, 100);
            this._host.fedNewPop[this._host.fed] = this._host.fedPop[this._host.fed];
            this._host.fedOldPop[this._host.fed] = this._host.fedPop[this._host.fed];
            this._host.fedRep[this._host.fed] = this._host.Rnd(50, 100);
            this._host.fedBank[this._host.fed] = this._host.Rnd(10000, 1000000);
            this._host.fedPolicy[this._host.fed] = 0;
            this._host.fedRoster[this._host.fed] = new Array();
            this._host.fedSize[this._host.fed] = 0;
            this._host.fedRoster[this._host.fed][0] = 0;
            this._host.fedBooker[this._host.fed] = 0;
            this._host.fedChamp[this._host.fed] = new Array();
            for (this._host.count = 1; this._host.count <= 5; this._host.fedChamp[this._host.fed][this._host.count] = 0, ++this._host.count)
            {
            }
            this._host.fedOldChamp[this._host.fed] = new Array();
            for (this._host.count = 1; this._host.count <= 5; this._host.fedOldChamp[this._host.fed][this._host.count] = this._host.fedChamp[this._host.fed][this._host.count], ++this._host.count)
            {
            }
            this._host.fedBeltName[this._host.fed] = new Array();
            this._host.fedBeltName[this._host.fed][1] = "World";
            this._host.fedBeltName[this._host.fed][2] = "Inter";
         }
         this._host.fed = 0;
         this._host.fedName[this._host.fed] = "Legends";
         this._host.fedShortName[this._host.fed] = this._host.fedName[this._host.fed];
         this._host.fed = 1;
         this._host.fedName[this._host.fed] = "Federation Online";
         this._host.fedShortName[this._host.fed] = "FedOn";
         this._host.fedBeltName[this._host.fed][1] = "World";
         this._host.fedBeltName[this._host.fed][2] = "Inter";
         this._host.fed = 2;
         this._host.fedName[this._host.fed] = "All American Wrestling";
         this._host.fedShortName[this._host.fed] = "AAW";
         this._host.fedBeltName[this._host.fed][1] = "World";
         this._host.fedBeltName[this._host.fed][2] = "United States";
         this._host.fed = 3;
         this._host.fedName[this._host.fed] = "United Kingdom Wrestling";
         this._host.fedShortName[this._host.fed] = "UKW";
         this._host.fedBeltName[this._host.fed][1] = "World";
         this._host.fedBeltName[this._host.fed][2] = "Television";
         this._host.fed = 4;
         this._host.fedName[this._host.fed] = "Rising Sun Puroresu";
         this._host.fedShortName[this._host.fed] = "RSP";
         this._host.fedBeltName[this._host.fed][1] = "IWGP";
         this._host.fedBeltName[this._host.fed][2] = "Super Junior";
         this._host.fed = 5;
         this._host.fedName[this._host.fed] = "Maple Leaf Grappling";
         this._host.fedShortName[this._host.fed] = "MLG";
         this._host.fedBeltName[this._host.fed][1] = "Heavyweight";
         this._host.fedBeltName[this._host.fed][2] = "Lightweight";
         this._host.fed = 6;
         this._host.fedName[this._host.fed] = "Super Lucha Libre";
         this._host.fedShortName[this._host.fed] = "SLL";
         this._host.fedBeltName[this._host.fed][1] = "Heavyweight";
         this._host.fedBeltName[this._host.fed][2] = "Cruiserweight";
         this._host.fed = 7;
         this._host.fedName[this._host.fed] = "Wrestling School";
         this._host.fedShortName[this._host.fed] = "School";
         this._host.fedBeltName[this._host.fed][1] = "Post-Graduate";
         this._host.fedBeltName[this._host.fed][2] = "Under-Graduate";
         this._host.fed = 8;
         this._host.fedName[this._host.fed] = "Hollywood";
         this._host.fedShortName[this._host.fed] = this._host.fedName[this._host.fed];
         this._host.fed = 9;
         this._host.fedName[this._host.fed] = "Strong Style Wrestling";
         this._host.fedShortName[this._host.fed] = "SSW";
         this._host.fedBeltName[this._host.fed][1] = "Heavyweight";
         this._host.fedBeltName[this._host.fed][2] = "Lightweight";
         this._host.fed = 10;
         this._host.fedName[this._host.fed] = "House of hardcore";
         this._host.fedShortName[this._host.fed] = "SSW";
         this._host.fedBeltName[this._host.fed][1] = "Heavyweight";
         this._host.fedBeltName[this._host.fed][2] = "Lightweight";
         this._host.fed = 11;
         this._host.fedName[this._host.fed] = "Strong";
         this._host.fedShortName[this._host.fed] = "SSW";
         this._host.fedBeltName[this._host.fed][1] = "Heavyweight";
         this._host.fedBeltName[this._host.fed][2] = "Lightweight";
         this._host.fed = 12;
         this._host.fedName[this._host.fed] = "AEW";
         this._host.fedShortName[this._host.fed] = "SSW";
         this._host.fedBeltName[this._host.fed][1] = "Heavyweight";
         this._host.fedBeltName[this._host.fed][2] = "Lightweight";
         this._host.fedCountry = new Array();
         this._host.fedCity = new Array();
         for (this._host.fed = 0; this._host.fed <= this._host.no_feds; ++this._host.fed)
         {
            this._host.fedCountry[this._host.fed] = "America";
            this._host.fedCity[this._host.fed] = new Array();
            this._host.fedCity[this._host.fed][0] = "Parts Unknown";
            this._host.fedCity[this._host.fed][1] = "Los Angeles";
            this._host.fedCity[this._host.fed][2] = "Philadelphia";
            this._host.fedCity[this._host.fed][3] = "Dallas";
            this._host.fedCity[this._host.fed][4] = "Miami";
            this._host.fedCity[this._host.fed][5] = "Chicago";
            this._host.fedCity[this._host.fed][6] = "Alaska";
            this._host.fedCity[this._host.fed][7] = "Las Vegas";
            this._host.fedCity[this._host.fed][8] = "New York";
            this._host.fedCity[this._host.fed][9] = "London";
            this._host.fedCity[this._host.fed][10] = "Boston";
            this._host.fedCity[this._host.fed][11] = "Detroit";
            this._host.fedCity[this._host.fed][12] = "Cincinatti";
            this._host.fedCity[this._host.fed][13] = "Pittsburgh";
            this._host.fedCity[this._host.fed][14] = "Kansas";
            this._host.fedCity[this._host.fed][15] = "Seattle";
         }
         this._host.fed = 3;
         this._host.fedCountry[this._host.fed] = "Britain";
         this._host.fedCity[this._host.fed][1] = "Wembley";
         this._host.fedCity[this._host.fed][2] = "Grimsby";
         this._host.fedCity[this._host.fed][3] = "Glasgow";
         this._host.fedCity[this._host.fed][4] = "Cleethorpes";
         this._host.fedCity[this._host.fed][5] = "Stratford";
         this._host.fedCity[this._host.fed][6] = "Edinburgh";
         this._host.fedCity[this._host.fed][7] = "Dublin";
         this._host.fedCity[this._host.fed][8] = "Manchester";
         this._host.fedCity[this._host.fed][9] = "London";
         this._host.fedCity[this._host.fed][10] = "Oxford";
         this._host.fedCity[this._host.fed][11] = "Lincoln";
         this._host.fedCity[this._host.fed][12] = "Hull";
         this._host.fedCity[this._host.fed][13] = "Cambridge";
         this._host.fedCity[this._host.fed][14] = "Swansea";
         this._host.fedCity[this._host.fed][15] = "Cardiff";
         this._host.fed = 4;
         this._host.fedCountry[this._host.fed] = "Japan";
         this._host.fedCity[this._host.fed][1] = "Tokyo";
         this._host.fedCity[this._host.fed][2] = "Kyoto";
         this._host.fedCity[this._host.fed][3] = "Osaka";
         this._host.fedCity[this._host.fed][4] = "Hainan";
         this._host.fedCity[this._host.fed][5] = "Chengdu";
         this._host.fedCity[this._host.fed][6] = "Hokkaido";
         this._host.fedCity[this._host.fed][7] = "Shanghai";
         this._host.fedCity[this._host.fed][8] = "Beijing";
         this._host.fedCity[this._host.fed][9] = "London";
         this._host.fedCity[this._host.fed][10] = "Yokohama";
         this._host.fedCity[this._host.fed][11] = "Kawasaki";
         this._host.fedCity[this._host.fed][12] = "Satsuma";
         this._host.fedCity[this._host.fed][13] = "Hiroshima";
         this._host.fedCity[this._host.fed][14] = "Nagoya";
         this._host.fedCity[this._host.fed][15] = "Sakai";
         this._host.fed = 5;
         this._host.fedCountry[this._host.fed] = "Canada";
         this._host.fedCity[this._host.fed][1] = "Toronto";
         this._host.fedCity[this._host.fed][2] = "The Dungeon";
         this._host.fedCity[this._host.fed][3] = "Saskatoon";
         this._host.fedCity[this._host.fed][4] = "Sauble Beach";
         this._host.fedCity[this._host.fed][5] = "Edmonton";
         this._host.fedCity[this._host.fed][6] = "Calgary";
         this._host.fedCity[this._host.fed][7] = "Vancouver";
         this._host.fedCity[this._host.fed][8] = "Montreal";
         this._host.fedCity[this._host.fed][9] = "London";
         this._host.fedCity[this._host.fed][10] = "Winnipeg";
         this._host.fedCity[this._host.fed][11] = "Victoria";
         this._host.fedCity[this._host.fed][12] = "Ottawa";
         this._host.fedCity[this._host.fed][13] = "Whitehorse";
         this._host.fedCity[this._host.fed][14] = "Yellowknife";
         this._host.fedCity[this._host.fed][15] = "Charlottetown";
         this._host.fed = 6;
         this._host.fedCountry[this._host.fed] = "Mexico";
         this._host.fedCity[this._host.fed][1] = "Mexico City";
         this._host.fedCity[this._host.fed][2] = "Ensenada";
         this._host.fedCity[this._host.fed][3] = "Tijuana";
         this._host.fedCity[this._host.fed][4] = "Cancun";
         this._host.fedCity[this._host.fed][5] = "Merida";
         this._host.fedCity[this._host.fed][6] = "Leon";
         this._host.fedCity[this._host.fed][7] = "Acapulco";
         this._host.fedCity[this._host.fed][8] = "Guadalajara";
         this._host.fedCity[this._host.fed][9] = "London";
         this._host.fedCity[this._host.fed][10] = "Tampico";
         this._host.fedCity[this._host.fed][11] = "San Luis";
         this._host.fedCity[this._host.fed][12] = "Manzanillo";
         this._host.fedCity[this._host.fed][13] = "Durango";
         this._host.fedCity[this._host.fed][14] = "Matamoros";
         this._host.fedCity[this._host.fed][15] = "Nuevo Laredo";
         this._host.fed = 7;
         this._host.fedCountry[this._host.fed] = "Melbourne";
         this._host.fedCity[this._host.fed][1] = "Mexico City";
         this._host.fedCity[this._host.fed][2] = "Ensenada";
         this._host.fedCity[this._host.fed][3] = "Tijuana";
         this._host.fedCity[this._host.fed][4] = "Cancun";
         this._host.fedCity[this._host.fed][5] = "Merida";
         this._host.fedCity[this._host.fed][6] = "Leon";
         this._host.fedCity[this._host.fed][7] = "Acapulco";
         this._host.fedCity[this._host.fed][8] = "Guadalajara";
         this._host.fedCity[this._host.fed][9] = "London";
         this._host.fedCity[this._host.fed][10] = "Tampico";
         this._host.fedCity[this._host.fed][11] = "San Luis";
         this._host.fedCity[this._host.fed][12] = "Manzanillo";
         this._host.fedCity[this._host.fed][13] = "Durango";
         this._host.fedCity[this._host.fed][14] = "Matamoros";
         this._host.fedCity[this._host.fed][15] = "Nuevo Laredo";
         this._host.pChar = new Array();
         this._host.pCostume = new Array();
         this._host.pMould = new Array();
         this._host.pBuild = new Array();
         this._host.pModel = new Array();
         this._host.pLimb = new Array();
         this._host.pScale = new Array();
         this._host.pRole = new Array();
         this._host.pTeam = new Array();
         this._host.pManager = new Array();
         this._host.pClient = new Array();
         this._host.pActive = new Array();
         this._host.pX = new Array();
         this._host.pY = new Array();
         this._host.pZ = new Array();
         this._host.pOldX = new Array();
         this._host.pOldY = new Array();
         this._host.pOldZ = new Array();
         this._host.pOffsetY = new Array();
         this._host.pOffsetTY = new Array();
         this._host.pA = new Array();
         this._host.pTA = new Array();
         this._host.pTurnSpeed = new Array();
         this._host.pAccel = new Array();
         this._host.pRopes = new Array();
         this._host.pPlatform = new Array();
         this._host.pOldPlatform = new Array();
         this._host.pPlatformX = new Array();
         this._host.pPlatformY = new Array();
         this._host.pPlatformZ = new Array();
         this._host.pPlatformA = new Array();
         this._host.pPlatformBind = new Array();
         this._host.pStep = new Array();
         this._host.pSeat = new Array();
         this._host.pExcusedWorld = new Array();
         this._host.pExcusedPlays = new Array();
         this._host.pExcusedItems = new Array();
         this._host.pFrames = new Array();
         this._host.pOldAnim = new Array();
         this._host.pAnim = new Array();
         this._host.pAnimTim = new Array();
         this._host.pAnimFrame = new Array();
         this._host.pOldFrame = new Array();
         this._host.pUpperFrame = new Array();
         this._host.pLowerFrame = new Array();
         this._host.pLimbFrame = new Array();
         this._host.pOldLimbFrame = new Array();
         this._host.pTransition = new Array();
         this._host.pLimbTransition = new Array();
         this._host.pInstantFrame = new Array();
         this._host.pHeadTim = new Array();
         this._host.pAnimSeq = new Array();
         this._host.pWalkTim = new Array();
         this._host.pHurtTim = new Array();
         this._host.pBreathe = new Array();
         this._host.pBreatheTim = new Array();
         this._host.pStance = new Array();
         this._host.pSell = new Array();
         this._host.pSellTim = new Array();
         this._host.pLeftSell = new Array();
         this._host.pRightSell = new Array();
         this._host.pSellA = new Array();
         this._host.pInjured = new Array();
         this._host.pBlind = new Array();
         this._host.pDizzy = new Array();
         this._host.pTaunt = new Array();
         this._host.pTauntAnim = new Array();
         this._host.pTauntTim = new Array();
         this._host.pReaction = new Array();
         this._host.pAcknowledge = new Array();
         this._host.pCharge = new Array();
         this._host.pSting = new Array();
         this._host.pMultiSting = new Array();
         this._host.pItemSting = new Array();
         this._host.pWeapSting = new Array();
         this._host.pCageSting = new Array();
         this._host.pRopeSting = new Array();
         this._host.pRunUp = new Array();
         this._host.pGravity = new Array();
         this._host.pHangTime = new Array();
         this._host.pGround = new Array();
         this._host.pLandX = new Array();
         this._host.pLandY = new Array();
         this._host.pLandZ = new Array();
         this._host.pBounceY = new Array();
         this._host.pBounceTY = new Array();
         this._host.pSink = new Array();
         this._host.pDashState = new Array();
         this._host.pDashTim = new Array();
         this._host.pTravel = new Array();
         this._host.pTravelA = new Array();
         this._host.pTravelTim = new Array();
         this._host.pFallA = new Array();
         this._host.pFallTurn = new Array();
         this._host.pLimbTex = new Array();
         this._host.pBlinkTim = new Array();
         this._host.pBrows = new Array();
         this._host.pOldBrows = new Array();
         this._host.pBrowLayer = new Array();
         this._host.pEyes = new Array();
         this._host.pOldEyes = new Array();
         this._host.pEyeLayer = new Array();
         this._host.pMouth = new Array();
         this._host.pOldMouth = new Array();
         this._host.pMouthLayer = new Array();
         this._host.pSpeaking = new Array();
         this._host.pBlood = new Array();
         this._host.pControl = new Array();
         this._host.pGamepad = new Array();
         this._host.pAttack = new Array();
         this._host.pOldAttack = new Array();
         this._host.pGrapple = new Array();
         this._host.pOldGrapple = new Array();
         this._host.pRun = new Array();
         this._host.pOldRun = new Array();
         this._host.pPickUp = new Array();
         this._host.pOldPickUp = new Array();
         this._host.pPin = new Array();
         this._host.pSetFire = new Array();
         this._host.pAttackMode = new Array();
         this._host.pSwitchTim = new Array();
         this._host.pFoc = new Array();
         this._host.pAgenda = new Array();
         this._host.pOldAgenda = new Array();
         this._host.pTX = new Array();
         this._host.pTZ = new Array();
         this._host.pTY = new Array();
         this._host.pGoalX = new Array();
         this._host.pGoalZ = new Array();
         this._host.pCheckpoint = new Array();
         this._host.pRunX = new Array();
         this._host.pRunZ = new Array();
         this._host.pFollow = new Array();
         this._host.pFriction = new Array();
         this._host.pNowhere = new Array();
         this._host.pSatisfied = new Array();
         this._host.pAnger = new Array();
         this._host.pChaosTim = new Array();
         this._host.pCarrying = new Array();
         this._host.pHolding = new Array();
         this._host.pWeaponVictim = new Array();
         this._host.pItemVictim = new Array();
         this._host.pPop = new Array();
         this._host.pStat = new Array();
         this._host.pHealth = new Array();
         this._host.pHealthLimit = new Array();
         this._host.pShowHealth = new Array();
         this._host.pHP = new Array();
         this._host.pDT = new Array();
         this._host.pHeat = new Array();
         this._host.pShowHeat = new Array();
         this._host.pSpecial = new Array();
         this._host.oldGrappler = 0;
         this._host.pGrappling = new Array();
         this._host.pGrappler = new Array();
         this._host.pGrappleAssist = new Array();
         this._host.pMoveA = new Array();
         this._host.pMoveY = new Array();
         this._host.pReverse = new Array();
         this._host.pStretched = new Array();
         this._host.pStretchTim = new Array();
         this._host.pTapping = new Array();
         this._host.pReleaseAnim = new Array();
         this._host.pAttacker = new Array();
         this._host.pPinning = new Array();
         this._host.pPinner = new Array();
         this._host.pPinCount = new Array();
         this._host.pOutCount = new Array();
         this._host.pCountTim = new Array();
         this._host.pRefVictim = new Array();
         this._host.pRefAward = new Array();
         this._host.pChecked = new Array();
         this._host.pEliminated = new Array();
         this._host.pEliminatedTim = new Array();
         this._host.pFalls = new Array();
         this._host.pDeclare = new Array();
         this._host.pDeclareDelay = new Array();
         this._host.pShadow = new Array();
         this._host.pLabelSprite = new Array();
         this._host.pLabel = new Array();
         this._host.pOldLabel = new Array();
         this._host.pLabelFlash = new Array();
         this._host.pWhisperTim = new Array();
         this._host.pWhisperText = new Array();
         this._host.team = 1;
         this._host.teamLegal = new Array();
         this._host.teamSize = new Array();
         this._host.teamFalls = new Array();
         this._host.teamHealth = new Array();
         this._host.meter = new Array();
         this._host.meterPortrait = new Array();
         this._host.meterFoc = new Array();
         this._host.meterOldFoc = new Array();
         this._host.animFiles = 0;
         this._host.animStandardFiles = 21;
         this._host.animMoveFiles = 24;
         this._host.animAppendix = new Array();
         this._host.animID = new Array();
         this._host.no_stances = 10;
         this._host.no_walks = 4;
         this._host.tauntStandard = new Array();
         this._host.tauntReferee = new Array();
         this._host.tauntCelebrate = new Array();
         this._host.tauntDisappoint = new Array();
         this._host.tauntSpeech = new Array();
         this._host.tauntNews = new Array();
         this._host.tauntSeq = new Array();
         this._host.tauntSpeed = new Array();
         this._host.tauntLoop = new Array();
         this._host.LoadAnimations();
         this._host.libMove = new Array(0, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268, 269, 270, 271, 272, 273, 275, 276, 277, 278, 279, 280, 281, 282, 283, 284, 285, 286, 287, 288, 289, 290, 291, 292, 293, 294, 295, 296, 297, 298, 299, 336, 338, 347, 351, 352, 355, 356, 357, 358, 360, 365, 368, 373, 378, 379, 823, 830, 834, 910, 911, 912, 913, 914, 915, 916, 917, 918, 919, 920, 921, 922, 923, 925, 926, 927, 928, 930, 931, 932, 933, 934, 935, 936, 937, 938, 939, 940, 941, 942, 943, 944, 945, 946, 947, 949, 950, 951, 952, 953, 954, 955, 956, 957, 999, 3015, 3016, 3017, 3018, 3025, 3027, 3028, 3029, 3031, 3032, 3033, 3034, 3035, 3036, 3037, 3110, 3111, 3112, 3113, 3114, 3115, 3116, 3117, 3118, 3119, 3120, 3121, 3310, 3311, 3312, 3313, 3315, 3316, 3317, 3319, 3320, 3321, 3322, 3323, 3326, 3327, 3328, 3329, 3330, 3333, 8060, 8062, 8067, 8052, 8055, 8100, 8200, 466, 8201, 8205, 8206, 8207, 8208, 8209, 8210, 8211, 8213, 8214, 8215, 8217, 8218, 8219, 353, 314, 311, 354, 367, 3010, 3011, 3012, 3013, 3022, 3023, 3024, 3026, 3331, 3332, 8001, 8050, 8053, 8054, 8058, 8059, 8101, 369, 371, 372, 376, 377, 8300, 8301, 8302, 8303, 8304, 8305, 8306, 8307, 8310, 8311, 8312, 8313, 8314, 8315, 8317, 8318, 8319, 8320, 8321, 8322, 8323, 8324, 8325, 8326, 8327, 8328, 8329, 8400, 8401, 8402, 8403, 8404, 8405, 8406, 8407, 8408, 8409, 8410, 8411, 8412, 8316, 8413, 8414, 8415, 8416, 8417, 8420, 8421, 8422, 8423, 8424, 8426, 8427, 8428, 8429, 8430, 8433, 8434, 8435, 8436, 8440, 8441, 8442, 8443, 8444, 8445, 8446, 8447, 8448);
         this._host.libRunMove = new Array(0, 244, 245, 253, 257, 258, 259, 260, 261, 262, 263, 264, 265, 267, 280, 281, 282, 283, 284, 285, 287, 288, 289, 290, 291, 295, 299, 314, 319, 328, 332, 333, 365, 381, 813, 834, 910, 925, 926, 999, 8050, 8052, 8055, 8211, 8218, 8206, 924, 369, 334, 311, 322, 321, 3012, 8307, 8302, 8305, 8300, 8310, 8311, 8315, 8319, 8320, 8323, 8324, 8325, 8326, 8328, 8327, 8329, 390, 391, 392, 396, 389, 8400, 8405, 8403, 8413, 8408, 8416, 8058, 8100, 3011, 8409, 8060, 8414, 8430, 8432, 8447, 8448);
         this._host.libFlyMove = new Array(0, 244, 245, 253, 257, 258, 259, 260, 261, 262, 263, 264, 280, 281, 282, 283, 284, 285, 286, 287, 288, 289, 290, 291, 295, 299, 314, 319, 320, 326, 328, 330, 331, 333, 336, 337, 338, 351, 357, 359, 360, 365, 415, 834, 910, 925, 926, 999, 3010, 8052, 8055, 8211, 3324, 8211, 8310, 8315, 8319, 8320, 8323, 8325, 8326, 390, 391, 392, 8400, 8405, 8432, 8409, 389);
         this._host.libFlyCounter = new Array(0, 211, 212, 213, 214, 215, 216, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 255, 256, 257, 258, 259, 260, 263, 265, 271, 272, 273, 274, 275, 276, 278, 280, 281, 285, 286, 288, 289, 293, 296, 297, 299, 314, 315, 316, 330, 331, 325, 336, 337, 338, 357, 358, 939, 940, 941, 942, 943, 944, 945, 921, 922, 925, 926, 999, 3010, 3033, 8050, 8052, 8054, 8055, 8062, 8067);
         this._host.libBackwardLean = new Array(0, 215, 216, 238, 239, 251, 252, 258, 259, 265, 274, 315, 316, 328, 337);
         this._host.libFrontDrag = new Array(0, 213, 218, 229, 230, 231, 235, 236, 240, 241, 242, 244, 246, 253, 257, 258, 260, 271, 272, 273, 275, 278, 280, 281, 289, 295, 296, 357, 925, 999, 8219, 8418);
         this._host.libCornerMove = new Array(0, 510, 511, 512, 513, 514, 521, 523, 530, 531, 3316, 533, 535, 536, 537, 538, 539, 540, 385, 541);
         this._host.textMove = new Array();
         this._host.textMove[0] = "[RANDOM]";
         this._host.textMove[210] = "Irish Whip";
         this._host.textMove[211] = "Body Slam";
         this._host.textMove[212] = "Press Slam";
         this._host.textMove[213] = "Gorilla Press Slam";
         this._host.textMove[214] = "Piledriver";
         this._host.textMove[215] = "Powerbomb";
         this._host.textMove[216] = "Batista Bomb";
         this._host.textMove[217] = "Test Of Strength";
         this._host.textMove[218] = "Powerslam";
         this._host.textMove[219] = "Sitting Bodyslam";
         this._host.textMove[220] = "Backbreaker";
         this._host.textMove[221] = "Front Powerslam";
         this._host.textMove[222] = "Emerald Flowsion";
         this._host.textMove[223] = "Shoulder Powerslam";
         this._host.textMove[224] = "Tombstone Piledriver";
         this._host.textMove[225] = "Shoulder Breaker";
         this._host.textMove[226] = "Shoulder Slam";
         this._host.textMove[227] = "Inverted Piledriver";
         this._host.textMove[228] = "Shoulder Drop";
         this._host.textMove[229] = "Belly-To-Belly Suplex";
         this._host.textMove[230] = "Belly-To-Belly Slam";
         this._host.textMove[231] = "Spinebuster Turn";
         this._host.textMove[232] = "Spinebuster Drop";
         this._host.textMove[233] = "Inverted Atomic Drop";
         this._host.textMove[234] = "Belly-To-Belly Drop";
         this._host.textMove[235] = "Northern Lights Suplex";
         this._host.textMove[236] = "Back Body Drop";
         this._host.textMove[237] = "Pedigree";
         this._host.textMove[238] = "Rock Bottom";
         this._host.textMove[239] = "Choke Slam[KINGREAL]";
         this._host.textMove[240] = "Suplex";
         this._host.textMove[241] = "Brainbuster";
         this._host.textMove[242] = "Jackhammer";
         this._host.textMove[243] = "Front Suplex";
         this._host.textMove[244] = "Sitting Stunner";
         this._host.textMove[245] = "RKO";
         this._host.textMove[246] = "Samoan Drop";
         this._host.textMove[247] = "Death Valley Driver";
         this._host.textMove[248] = "Attitude Adjustment";
         this._host.textMove[249] = "F-5";
         this._host.textMove[250] = "Go To Sleep";
         this._host.textMove[251] = "Side Slam";
         this._host.textMove[252] = "Side Backbreaker";
         this._host.textMove[253] = "Headlock Takedown";
         this._host.textMove[254] = "Headlock";
         this._host.textMove[255] = "Bulldog";
         this._host.textMove[256] = "Headlock Drop";
         this._host.textMove[257] = "Snapmare";
         this._host.textMove[258] = "Neckbreaker";
         this._host.textMove[259] = "Falling Neckbreaker";
         this._host.textMove[260] = "DDT";
         this._host.textMove[261] = "Tornado DDT";
         this._host.textMove[262] = "Jumping DDT";
         this._host.textMove[263] = "Spear";
         this._host.textMove[264] = "Clothesline Drop";
         this._host.textMove[265] = "Standing Clothesline";
         this._host.textMove[266] = "Sleeper Hold";
         this._host.textMove[267] = "Drop Toe Hold";
         this._host.textMove[268] = "Arm Bar";
         this._host.textMove[269] = "Hammerlock";
         this._host.textMove[270] = "Small Package";
         this._host.textMove[271] = "Underhook Suplex";
         this._host.textMove[272] = "Gutwrench Suplex";
         this._host.textMove[273] = "Hip Toss";
         this._host.textMove[274] = "Crucifix Drop";
         this._host.textMove[275] = "MDKO";
         this._host.textMove[276] = "Throat Toss";
         this._host.textMove[277] = "Sister Abigail";
         this._host.textMove[278] = "Fisherman\'s Suplex";
         this._host.textMove[279] = "Headbutt";
         this._host.textMove[280] = "Hurricanranna";
         this._host.textMove[281] = "Flying Head Scissors";
         this._host.textMove[282] = "Plancha";
         this._host.textMove[283] = "Sunset Flip";
         this._host.textMove[284] = "Canandian Destroyer";
         this._host.textMove[285] = "Head Stomp";
         this._host.textMove[286] = "X Factor";
         this._host.textMove[287] = "High Cross Body";
         this._host.textMove[288] = "Monkey Flip";
         this._host.textMove[289] = "Code Breaker";
         this._host.textMove[290] = "Thesz Press";
         this._host.textMove[291] = "Sling Blade";
         this._host.textMove[292] = "Bear Hug";
         this._host.textMove[293] = "Pop-Up Drop";
         this._host.textMove[294] = "Dirty Deeds";
         this._host.textMove[295] = "Standing Forearm Strike";
         this._host.textMove[296] = "Shoulder F6";
         this._host.textMove[297] = "Shoulder UFO";
         this._host.textMove[298] = "Shoulder HeadStomp";
         this._host.textMove[299] = "Head Stomp 2";
         this._host.textMove[910] = "Russian Legsweep";
         this._host.textMove[911] = "Underhook Powerbomb";
         this._host.textMove[912] = "Underhook Piledriver";
         this._host.textMove[913] = "Underhook Pancake";
         this._host.textMove[914] = "Shoulder Sitting Slam";
         this._host.textMove[915] = "Crucifix Drop";
         this._host.textMove[916] = "Gutwrench Powerbomb";
         this._host.textMove[917] = "Gutwrench Piledriver";
         this._host.textMove[918] = "Suplex Toss";
         this._host.textMove[919] = "Suplex Gutwrench";
         this._host.textMove[920] = "Suplex Northern Lights";
         this._host.textMove[921] = "Shoulder TKO";
         this._host.textMove[922] = "Shoulder Dangerous";
         this._host.textMove[923] = "Shoulder F7";
         this._host.textMove[924] = "Low Blow";
         this._host.textMove[925] = "Standing Moonsault Slam";
         this._host.textMove[926] = "Sunset Powerbomb";
         this._host.textMove[927] = "Gutwrench Crucifix";
         this._host.textMove[928] = "Overhead Neckbreaker";
         this._host.textMove[930] = "Suplex Slam";
         this._host.textMove[931] = "Falcon Arrow";
         this._host.textMove[932] = "Suplex Fusion";
         this._host.textMove[933] = "Suplex Powerslam";
         this._host.textMove[934] = "Suplex Tombstone";
         this._host.textMove[935] = "Suplex Shoulder Breaker";
         this._host.textMove[936] = "Suplex Shoulder Slam";
         this._host.textMove[937] = "Screwdriver";
         this._host.textMove[938] = "Suplex Shoulder Drop";
         this._host.textMove[939] = "Pop-Up Powerbomb";
         this._host.textMove[940] = "Pop-Up Sitting Powerbomb";
         this._host.textMove[941] = "Pop-Up Chokeslam";
         this._host.textMove[942] = "Pop-Up RKO";
         this._host.textMove[943] = "Pop-Up Spinebuster";
         this._host.textMove[944] = "Pop-Up Spinebuster Turn";
         this._host.textMove[945] = "Pop-Up Atomic Drop";
         this._host.textMove[946] = "Pop-Up Spear";
         this._host.textMove[947] = "Pop-Up Clothesline";
         this._host.textMove[948] = "Pop-Up Powerslam";
         this._host.textMove[949] = "Pop-Up Knee Strike";
         this._host.textMove[950] = "Pop-Up X factor";
         this._host.textMove[951] = "Pop-Up Tombstone";
         this._host.textMove[952] = "Pop-Up Code breaker";
         this._host.textMove[953] = "Pop-Up MDKO";
         this._host.textMove[954] = "Pop-Up Headstomp";
         this._host.textMove[955] = "Pop-Up German Suplex";
         this._host.textMove[956] = "Pop-Up Shoulder Powerslam";
         this._host.textMove[957] = "Pop-Up Samoan Drop";
         this._host.textMove[999] = "Standing Clothesline 2";
         this._host.textMove[3010] = "Double Stomp";
         this._host.textMove[3011] = "Hidden Blade";
         this._host.textMove[3012] = "Spinning Back Elbow";
         this._host.textMove[3013] = "Shoulder Slamcrack";
         this._host.textMove[3015] = "Package Pildrive";
         this._host.textMove[3016] = "(F.Online) BFT";
         this._host.textMove[3017] = "(F.Online) Low Blow 1";
         this._host.textMove[3018] = "(F.Online) Riptide";
         this._host.textMove[3021] = "Omega Driver";
         this._host.textMove[3022] = "(F.Online)Yes kicks";
         this._host.textMove[3023] = "(F.Online) Cross Rhodes 2";
         this._host.textMove[3024] = "(F.Online) JML Driver";
         this._host.textMove[3025] = "(F.Online) Devile Kiss";
         this._host.textMove[3026] = "(F.Online) Spear 1";
         this._host.textMove[3027] = "Black Widow";
         this._host.textMove[3028] = "Body Swinging Drop";
         this._host.textMove[3029] = "Shoulder Boulder 2";
         this._host.textMove[3030] = "Shoulder Boulder";
         this._host.textMove[3031] = "Shoulder Suplex";
         this._host.textMove[3032] = "Body Fisherman\'s Suplex";
         this._host.textMove[3033] = "(F.Online) yES Lock";
         this._host.textMove[3034] = "(F.Online) Triple German Suplex";
         this._host.textMove[3035] = "Choke slam";
         this._host.textMove[3036] = "Body Slam 2";
         this._host.textMove[3037] = "Shoulder Toss";
         this._host.textMove[3110] = "Suplex Knee Strike";
         this._host.textMove[3111] = "Suplex Code breaker";
         this._host.textMove[3112] = "Suplex Sleep";
         this._host.textMove[3113] = "Suplex Backbreaker";
         this._host.textMove[3114] = "SFF";
         this._host.textMove[3115] = "Suplex Zigzag";
         this._host.textMove[3116] = "Suplex Reverse";
         this._host.textMove[3117] = "Suplex Facedrop";
         this._host.textMove[3118] = "Suplex Powerbomb";
         this._host.textMove[3119] = "Suplex Cut";
         this._host.textMove[3120] = "Suplex Head Breaker";
         this._host.textMove[3121] = "Suplex Package";
         this._host.textMove[3310] = "Powerbomb Knee Strike";
         this._host.textMove[3311] = "Powerbomb Facebuster";
         this._host.textMove[3312] = "Powerbomb Headstomp";
         this._host.textMove[3313] = "Dark Clash";
         this._host.textMove[3314] = "Powerbomb Backbreaker";
         this._host.textMove[3315] = "Powerbomb Code Breaker";
         this._host.textMove[3316] = "Powerbomb Throwaway";
         this._host.textMove[3317] = "Powerbomb Face Drop";
         this._host.textMove[3318] = "Powerbomb Piledriver";
         this._host.textMove[3319] = "Powerbomb Chokeslam";
         this._host.textMove[3320] = "Powerbomb Toss";
         this._host.textMove[3321] = "The Last Ride";
         this._host.textMove[3322] = "Powerbomb X-Factor";
         this._host.textMove[3323] = "Powerbomb Neckbreaker";
         this._host.textMove[3324] = "Powerbomb Tornado DDT";
         this._host.textMove[3325] = "Powerbomb KKO";
         this._host.textMove[3326] = "Package Piledriver";
         this._host.textMove[3327] = "Powerbomb German Suplex";
         this._host.textMove[3328] = "Powerbomb DDT";
         this._host.textMove[3329] = "Powerbomb MDKO";
         this._host.textMove[3330] = "Powerbomb Breaker";
         this._host.textMove[3331] = "Dark Clash (RIP)";
         this._host.textMove[3332] = "Death Bomb";
         this._host.textMove[3333] = "Piledriver Turn";
         this._host.textMove[8001] = "Violet Knee";
         this._host.textMove[8050] = "Standing Knee Strike";
         this._host.textMove[8052] = "Spear (Roll)";
         this._host.textMove[8053] = "Muler Curve";
         this._host.textMove[8054] = "Backlift Shoulder Knee Strike";
         this._host.textMove[8055] = "Spear 2";
         this._host.textMove[8056] = "BackLift Shoulder Slam";
         this._host.textMove[8057] = "Dark Clash";
         this._host.textMove[8058] = "Hell Clothesline";
         this._host.textMove[8059] = "Double Kill";
         this._host.textMove[8060] = "low blow";
         this._host.textMove[8062] = "Shoulder Head breaker";
         this._host.textMove[8067] = "Super Kick";
         this._host.textMove[8073] = "Spear (Roll)";
         this._host.textMove[8100] = "Bigby Clothesline";
         this._host.textMove[8101] = "Fisherman\'s Fade To Hell";
         this._host.textMove[510] = "Lift Up";
         this._host.textMove[511] = "Superplex";
         this._host.textMove[512] = "Hurricanranna";
         this._host.textMove[513] = "SuperRKO";
         this._host.textMove[514] = "SuperAA";
         this._host.textMove[521] = "Mounted Punches";
         this._host.textMove[523] = "Shoulder Barges";
         this._host.textMove[530] = "Drag Down";
         this._host.textMove[531] = "Head Smashes";
         this._host.textMove[533] = "Superplex into Falcon Arrow";
         this._host.textMove[538] = "Helluva Kick";
         this._host.textMove[535] = "619 1";
         this._host.textMove[536] = "619 2";
         this._host.textMove[537] = "Corner Clothesline";
         this._host.textMove[534] = "Avalanche RKO";
         this._host.textMove[539] = "Bucklebomb";
         this._host.textMove[540] = "Cannonball";
         this._host.textMove[541] = "Starship Pain";
         this._host.textMove[8200] = "Choke Slam(MAT DICKIE)";
         this._host.textMove[8201] = "Rollover AA";
         this._host.textMove[8205] = "Neutralizer";
         this._host.textMove[8206] = "Super Kick";
         this._host.textMove[8207] = "Hammerlock DDT";
         this._host.textMove[8208] = "Alabama Slam";
         this._host.textMove[8209] = "End of Days";
         this._host.textMove[8210] = "Styles Clash";
         this._host.textMove[8211] = "Destino";
         this._host.textMove[8212] = "Strong Sitting Thing";
         this._host.textMove[8213] = "Storm Breaker";
         this._host.textMove[8214] = "Bro To Sleep";
         this._host.textMove[8215] = "Murphy\'s Law";
         this._host.textMove[8216] = "Fameasser";
         this._host.textMove[8217] = "Burning Hammer";
         this._host.textMove[8218] = "Orton\'s Backbreaker";
         this._host.textMove[8219] = "Muscle Buster";
         this._host.textMove[8300] = "Kinshasa";
         this._host.textMove[8301] = "Irish Curse";
         this._host.textMove[8302] = "Last Shot";
         this._host.textMove[8303] = "Fairytale Ending";
         this._host.textMove[8304] = "error";
         this._host.textMove[8305] = "Sunset Powerbomb(MIKE)";
         this._host.textMove[8306] = "Low Blow 2(MIKE)";
         this._host.textMove[8307] = "The Message";
         this._host.textMove[8310] = "Sitting Jawbreaker";
         this._host.textMove[8311] = "Snap DDT";
         this._host.textMove[8312] = "Killswitch";
         this._host.textMove[8313] = "Twist of Fate";
         this._host.textMove[8314] = "Bitter Ending";
         this._host.textMove[8315] = "Spear 5";
         this._host.textMove[8316] = "Alley oop Facebuster";
         this._host.textMove[8317] = "Gullotine Choke";
         this._host.textMove[8318] = "Paradigm Shift";
         this._host.textMove[8319] = "Spear 4";
         this._host.textMove[8320] = "Spear 3";
         this._host.textMove[8321] = "Kamigoye";
         this._host.textMove[8322] = "Fall Forward Single Underhook DDT";
         this._host.textMove[8323] = "Salida del Sol";
         this._host.textMove[8324] = "Avada Kedavra";
         this._host.textMove[8325] = "Spanish Fly";
         this._host.textMove[8326] = "Falling Neckbreaker 2";
         this._host.textMove[8327] = "MDKO into Koji Clutch";
         this._host.textMove[8328] = "MDKO 2";
         this._host.textMove[8329] = "Calf Crusher";
         this._host.textMove[8400] = "(Online)RKO";
         this._host.textMove[8401] = "(Online)F-5";
         this._host.textMove[8402] = "5 kncule Sufle";
         this._host.textMove[8403] = "(Online)Claymore";
         this._host.textMove[8404] = "(Online)End Of DAys";
         this._host.textMove[8405] = "(Online)Unpretty-Her";
         this._host.textMove[8406] = "(Online) Face OFF";
         this._host.textMove[8407] = "Sipke Punches";
         this._host.textMove[8408] = "(F.Online) Crub Stomp";
         this._host.textMove[8409] = "(F.Online) Spear 2";
         this._host.textMove[8410] = "Northern Light Suplex_PIN";
         this._host.textMove[8411] = "(F.Online) Samon Spike 2";
         this._host.textMove[8412] = "(F.Online) Blue Thunder Bomb";
         this._host.textMove[8413] = "6";
         this._host.textMove[8414] = "(F.Online) Spear";
         this._host.textMove[8415] = "(F.Online) Dirty Deeds";
         this._host.textMove[8416] = "(F.Online) Natural Selection";
         this._host.textMove[8417] = "(F.Online) ATD Under";
         this._host.textMove[8418] = "(F.Online) Beat The Bodhran";
         this._host.textMove[8419] = "(F.online)Jaded";
         this._host.textMove[8420] = "(F.Online) Style Clash";
         this._host.textMove[8421] = "(F.online) Punt Kick";
         this._host.textMove[8422] = "(F.Online) Samoan Spike";
         this._host.textMove[8423] = "(F.Online) Low Blow 2";
         this._host.textMove[8424] = "(F.Online) South Of Heaven";
         this._host.textMove[8425] = "(F.Online) Samon Spike 2";
         this._host.textMove[8426] = "(F.Online) Chop";
         this._host.textMove[8427] = "(F.Online) Penta Driver";
         this._host.textMove[8428] = "(F.Online) SOS";
         this._host.textMove[8429] = "(F.Online) Fallway Slam";
         this._host.textMove[8430] = "(F.Online) Paydirt";
         this._host.textMove[8431] = "(F.Online) TRiple CrossRhodes";
         this._host.textMove[8432] = "(F.Online) METeORA";
         this._host.textMove[8433] = "(F.Online) Samon Strike";
         this._host.textMove[8434] = "(F.Online) H_bomb";
         this._host.textMove[8435] = "(F.Online) Uranage Slam";
         this._host.textMove[8436] = "(F.Online) Mandible Claw";
         this._host.textMove[8437] = "Edge-O-matic";
         this._host.textMove[8438] = "(F.Online)Backstabber";
         this._host.textMove[8439] = "(F.Online)LumberJack";
         this._host.textMove[8440] = "Skull Crushing Finale";
         this._host.textMove[8441] = "(F.Online) Ciampa";
         this._host.textMove[8442] = "(F.Online) Last Ride";
         this._host.textMove[8443] = "(F.Online) Batista Bomb";
         this._host.textMove[8444] = "(F.Online) Gunther bomb";
         this._host.textMove[8445] = "(F.Online) Jackknife";
         this._host.textMove[8446] = "(F.Online) Triple Powerbomb";
         this._host.textMove[8447] = "(F.Online) Superkick";
         this._host.textMove[8448] = "(F.Online) Breaker Spear";
         this._host.libBackMove = new Array(0, 310, 311, 312, 313, 314, 315, 316, 317, 318, 319, 320, 321, 322, 323, 324, 325, 326, 327, 328, 329, 330, 331, 332, 333, 334, 335, 337, 339, 340, 341, 342, 343, 346, 347, 348, 353, 354, 361, 363, 367, 370, 374, 380, 381, 258, 259, 265, 295, 296, 297, 298, 921, 922, 923, 926, 999, 3034, 3021, 8056, 8067, 8100, 385, 386, 372, 376, 377, 8054, 388, 389, 390, 391, 392, 393, 394, 395, 396, 397, 398, 8419, 3023, 3024, 3018, 8405, 8431, 8437, 8438, 8439, 8440);
         this._host.libRearDrag = new Array(0, 258, 311, 312, 315, 326, 333);
         this._host.textMove[310] = "Break Down To Ground";
         this._host.textMove[311] = "German Suplex";
         this._host.textMove[312] = "Dragon Suplex";
         this._host.textMove[313] = "Full Nelson";
         this._host.textMove[314] = "Skull Crusher";
         this._host.textMove[315] = "Back Suplex";
         this._host.textMove[316] = "Atomic Drop";
         this._host.textMove[317] = "Sleeper Hold";
         this._host.textMove[318] = "Russian Legsweep";
         this._host.textMove[319] = "Victory Roll";
         this._host.textMove[320] = "Crucifix";
         this._host.textMove[321] = "School Boy Roll-Up";
         this._host.textMove[322] = "Sitting Roll-Up";
         this._host.textMove[323] = "Arm Bar";
         this._host.textMove[324] = "Hammerlock";
         this._host.textMove[325] = "Death Drop";
         this._host.textMove[326] = "Reverse Suplex";
         this._host.textMove[327] = "Backslide";
         this._host.textMove[328] = "Zig Zag";
         this._host.textMove[329] = "Abdominal Stretch";
         this._host.textMove[330] = "Rear Naked Choke";
         this._host.textMove[331] = "Front Choke";
         this._host.textMove[332] = "Rear Takedown";
         this._host.textMove[333] = "Backstabber";
         this._host.textMove[334] = "Skull Crusher 2";
         this._host.textMove[335] = "Backlift Stabbed";
         this._host.textMove[336] = "MLR STO";
         this._host.textMove[337] = "Full Nelson Slam";
         this._host.textMove[338] = "MDDT";
         this._host.textMove[339] = "Wristlock Knee Strike";
         this._host.textMove[340] = "Cross Breaker";
         this._host.textMove[341] = "Twisted Metal";
         this._host.textMove[342] = "Slam Test";
         this._host.textMove[343] = "Backlift MDKO";
         this._host.textMove[345] = "Evil Shot";
         this._host.textMove[346] = "Backlift Slam";
         this._host.textMove[347] = "German DDT";
         this._host.textMove[348] = "Front Drop Test";
         this._host.textMove[351] = "Body Death drop";
         this._host.textMove[352] = "Suplex Cross";
         this._host.textMove[353] = "Shoulder Headbreaker";
         this._host.textMove[354] = "Chair Driver";
         this._host.textMove[355] = "Fisherman\'s Arrow";
         this._host.textMove[356] = "Fishaman Drop";
         this._host.textMove[357] = "1916";
         this._host.textMove[358] = "KKO";
         this._host.textMove[359] = "Package Piledriver";
         this._host.textMove[360] = "Iron Slam";
         this._host.textMove[361] = "Backlift Neckbreaker";
         this._host.textMove[363] = "Wrislock Dashin Next";
         this._host.textMove[364] = "Chokeup Clothesline";
         this._host.textMove[365] = "STO";
         this._host.textMove[367] = "Back Suplex Powerbomb";
         this._host.textMove[368] = "Headlock Scissor Drop";
         this._host.textMove[369] = "Apex Stunner";
         this._host.textMove[370] = "1619";
         this._host.textMove[371] = "Hell Yard";
         this._host.textMove[372] = "Wristlock Curve Assault";
         this._host.textMove[373] = "Wristlock Forearm Strike";
         this._host.textMove[374] = "Wristlock Clothesline";
         this._host.textMove[375] = "Wristlock Bicycle Kick";
         this._host.textMove[376] = "Wristlock Blackmass";
         this._host.textMove[377] = "Wristlock Phenomental";
         this._host.textMove[378] = "Fisherman\'s Hammer";
         this._host.textMove[379] = "Collarbone HipToss Slam";
         this._host.textMove[380] = "Rolling Death Drop";
         this._host.textMove[381] = "Reverse Hurricanranna";
         this._host.textMove[385] = "Chaos Theory";
         this._host.textMove[386] = "Lumbar Check";
         this._host.textMove[387] = "LUMBAR CHECK 2";
         this._host.textMove[388] = "Wheelbarrow Facebuster";
         this._host.textMove[389] = "Zig Zag 2";
         this._host.textMove[390] = "Frankensteiner";
         this._host.textMove[391] = "Leaping Bulldog";
         this._host.textMove[392] = "Leaping RKO";
         this._host.textMove[393] = "One Winged Angel";
         this._host.textMove[394] = "Rack Bomb";
         this._host.textMove[395] = "Rainmaker";
         this._host.textMove[396] = "Rollup Powerbomb";
         this._host.textMove[397] = "Rollup Sitting Powerbomb";
         this._host.textMove[398] = "Snap Dragon Suplex";
         this._host.libGroundMove = new Array();
         this._host.libGroundMove[1] = new Array(0, 414, 412, 413, 415, 416, 417, 418, 419, 421, 422, 423, 424, 425, 814, 239, 240, 242, 255, 257, 260, 285, 286, 311, 326, 339, 824, 833, 931, 8421, 8402, 8407, 8434);
         this._host.libGroundMove[2] = new Array(0, 452, 453, 454, 455, 456, 457, 458, 459, 460, 461, 462, 463, 464, 465, 810, 826, 265, 276, 8053, 467, 468);
         this._host.textMove[412] = "Sleeper Hold";
         this._host.textMove[413] = "Arm Bar";
         this._host.textMove[414] = "Drag Up From Behind";
         this._host.textMove[415] = "Lying Headlock";
         this._host.textMove[416] = "Mounted Punches";
         this._host.textMove[417] = "Camel Clutch";
         this._host.textMove[418] = "Cobra Clutch";
         this._host.textMove[419] = "Dragon Sleeper";
         this._host.textMove[420] = "Guillotine Choke";
         this._host.textMove[421] = "Choke Hold";
         this._host.textMove[422] = "Crossface";
         this._host.textMove[423] = "Bow & Arrow";
         this._host.textMove[424] = "Anaconda Vice";
         this._host.textMove[425] = "MMA Mount";
         this._host.textMove[452] = "Drag Up By Legs";
         this._host.textMove[453] = "Slingshot";
         this._host.textMove[454] = "Ankle Lock (Low)";
         this._host.textMove[455] = "Ankle Lock (High)";
         this._host.textMove[456] = "Scorpion Lock";
         this._host.textMove[457] = "Boston Crab";
         this._host.textMove[458] = "Half Crab";
         this._host.textMove[459] = "Elevated Crab";
         this._host.textMove[460] = "Giant Swing";
         this._host.textMove[461] = "Spinning Toe Hold";
         this._host.textMove[462] = "Side Leglock";
         this._host.textMove[463] = "Figure 4 Leglock";
         this._host.textMove[464] = "STF";
         this._host.textMove[465] = "Powerbomb";
         this._host.textMove[810] = "Mounted Punches";
         this._host.textMove[813] = "MMA Mount";
         this._host.textMove[814] = "Lying Dragon Sleeper";
         this._host.textMove[824] = "Persian Lock";
         this._host.textMove[826] = "Kimura Lock";
         this._host.textMove[833] = "Violet Lock";
         this._host.textMove[823] = "Front Facelock";
         this._host.textMove[830] = "Muay Thai Clinch";
         this._host.textMove[834] = "Cartwheel Takedown";
         this._host.textMove[466] = "Black Mass";
         this._host.textMove[467] = "Dis-Arm-Her";
         this._host.textMove[468] = "Gargano Escape";
         this._host.libAttack = new Array();
         this._host.libAttack[1] = new Array();
         this._host.libAttack[1][0] = 0;
         for (this._host.count = 1; this._host.count <= 23; this._host.libAttack[1][this._host.count] = 1000 + this._host.count, ++this._host.count)
         {
         }
         this._host.libAttack[1][24] = 1051;
         this._host.libAttack[1][25] = 1052;
         this._host.libAttack[2] = new Array(0, 1030, 1031, 1032, 1033, 1034, 1035, 1036, 1037, 1038, 1039, 1040, 1041, 1042, 1043, 1044, 1045, 1050);
         this._host.libAttack[3] = new Array(0, 1101, 1102, 1103, 1105, 1106, 1107, 1108, 1109, 1110, 1111, 1112, 1113, 1114, 1115, 1116, 1117, 1118, 1119, 1120, 1121, 1122, 1123, 1124, 1125, 1127, 1128, 1129, 1130, 1131, 1132, 1133, 1134, 1135, 1136, 1137, 1138, 1139, 1140, 1141, 1142, 1143, 1145, 1146, 1147, 1148, 1149, 1150, 1151, 1152, 1153, 1154, 1155, 1156, 1157, 1158, 1159, 1160, 1161, 1162, 1163, 1164);
         this._host.libAttack[4] = this._host.libAttack[3];
         this._host.libAttack[5] = new Array(0, 1302, 1303, 1304, 1305, 1306, 1307, 1308, 1309, 1310, 1311, 1321, 1322, 1323, 1324, 1325, 1326, 1328, 1329, 1330, 1331, 1332, 1350, 1351, 1352, 1355, 1360, 1361, 1362, 1363, 1364);
         this._host.libAttack[6] = this._host.libAttack[5];
         this._host.libAttack[7] = this._host.libAttack[5];
         this._host.libAttack[8] = new Array(0, 1302, 1304, 1305, 1306, 1307, 1311, 1321, 1326, 1329, 1330, 1331, 1332, 1350, 1351, 1352, 1354, 1355, 1356, 1357, 1358, 1359, 1361, 1363, 1364, 1369, 1370);
         this._host.textMove[1001] = "Right Stab";
         this._host.textMove[1002] = "Quick Right Uppercut";
         this._host.textMove[1003] = "Right Uppercut";
         this._host.textMove[1004] = "Right Backhand";
         this._host.textMove[1005] = "Quick Right Hook";
         this._host.textMove[1006] = "Quick Overhand Right";
         this._host.textMove[1007] = "Slap 1";
         this._host.textMove[1008] = "Slap 2";
         this._host.textMove[1009] = "Right Hook";
         this._host.textMove[1010] = "Big Right Uppercut";
         this._host.textMove[1011] = "Big Right Hook";
         this._host.textMove[1012] = "Right Jab";
         this._host.textMove[1013] = "Big Overhand Right";
         this._host.textMove[1014] = "Bitch Slap";
         this._host.textMove[1015] = "Right Jab";
         this._host.textMove[1016] = "Straight Right Jab";
         this._host.textMove[1017] = "Big Right Hand";
         this._host.textMove[1018] = "Huge Right Jab";
         this._host.textMove[1019] = "High Kick";
         this._host.textMove[1020] = "Left Hook";
         this._host.textMove[1021] = "Big Left Uppercut";
         this._host.textMove[1022] = "Left Jab 1";
         this._host.textMove[1023] = "Left Jab 2";
         this._host.textMove[1030] = "Right Body Blow";
         this._host.textMove[1031] = "Right Body Hook";
         this._host.textMove[1032] = "Low Right Uppercut";
         this._host.textMove[1033] = "Low Right Jab";
         this._host.textMove[1034] = "Huge Low Right Jab";
         this._host.textMove[1035] = "Right Kick";
         this._host.textMove[1036] = "Right Extension Kick";
         this._host.textMove[1037] = "Right Side Kick";
         this._host.textMove[1038] = "Right Shin Kick";
         this._host.textMove[1039] = "Oblique Kick";
         this._host.textMove[1040] = "Left Body Blow";
         this._host.textMove[1041] = "Left Body Hook";
         this._host.textMove[1042] = "Left Extension Kick";
         this._host.textMove[1043] = "Left Side Kick";
         this._host.textMove[1044] = "Left Shin Kick";
         this._host.textMove[1045] = "Stomp Kick";
         this._host.textMove[1050] = "Push Kick";
         this._host.textMove[1051] = "Chop";
         this._host.textMove[1052] = "Big Boot";
         this._host.textMove[1101] = "Double Axe-Handle";
         this._host.textMove[1102] = "Superman Punch";
         this._host.textMove[1103] = "Clothesline";
         this._host.textMove[1104] = "Rear Elbow";
         this._host.textMove[1105] = "Forearm Strike";
         this._host.textMove[1106] = "Spinning Forearm";
         this._host.textMove[1107] = "Spinning Punch";
         this._host.textMove[1108] = "Diving Clothesline";
         this._host.textMove[1109] = "Shoulder Tackle";
         this._host.textMove[1110] = "Dropkick";
         this._host.textMove[1111] = "Spinning Heel Kick";
         this._host.textMove[1112] = "Jumping Spin Kick";
         this._host.textMove[1113] = "Super Kick";
         this._host.textMove[1114] = "Bicycle Kick";
         this._host.textMove[1115] = "Big Boot";
         this._host.textMove[1116] = "High Knee";
         this._host.textMove[1117] = "Front Dropkick";
         this._host.textMove[1118] = "Flying Knee";
         this._host.textMove[1119] = "Headbutt";
         this._host.textMove[1120] = "Low Spinning Kick";
         this._host.textMove[1121] = "Spinning Back Elbow";
         this._host.textMove[1122] = "Roundhouse Kick";
         this._host.textMove[1123] = "Bicycle Knee";
         this._host.textMove[1124] = "Kinshasa";
         this._host.textMove[1125] = "Spinning Knee";
         this._host.textMove[1126] = "Dashin Next";
         this._host.textMove[1127] = "Powerpunch";
         this._host.textMove[1128] = "Throat Kick";
         this._host.textMove[1129] = "Claymore";
         this._host.textMove[1130] = "Blackmass";
         this._host.textMove[1131] = "Jumping Forearm";
         this._host.textMove[1132] = "360 degree Turning kick";
         this._host.textMove[1133] = "Spinning Big Boot";
         this._host.textMove[1134] = "Bicycle Big Boot";
         this._host.textMove[1135] = "Tornado Kick";
         this._host.textMove[1136] = "Hurricane Kick";
         this._host.textMove[1137] = "Super Kick 2";
         this._host.textMove[1138] = "Bicycle Knee 2";
         this._host.textMove[1139] = "Pele Kick";
         this._host.textMove[1140] = "Flying 360d Kick";
         this._host.textMove[1141] = "High Knee 2";
         this._host.textMove[1142] = "Sweep";
         this._host.textMove[1143] = "Flying Clothesline";
         this._host.textMove[1144] = "Vector Throat";
         this._host.textMove[1145] = "High spinning Kick";
         this._host.textMove[1146] = "Claymore (Old)";
         this._host.textMove[1147] = "Dashing Next";
         this._host.textMove[1148] = "Superman Punch 2";
         this._host.textMove[1149] = "Flying Knee 2";
         this._host.textMove[1150] = "Phenomenal Forearm";
         this._host.textMove[1151] = "Flying Knee 3";
         this._host.textMove[1152] = "Calf Kick";
         this._host.textMove[1153] = "Shoulder Block";
         this._host.textMove[1154] = "The Kungside Kick";
         this._host.textMove[1155] = "(Online)Hidden blade";
         this._host.textMove[1156] = "(Online)Body Tackle";
         this._host.textMove[1157] = "(Online)Discuss Elbow";
         this._host.textMove[1158] = "(Online)Superman Clothsline";
         this._host.textMove[1159] = "(Online) Super Kick";
         this._host.textMove[1160] = "(Online)Helicopter";
         this._host.textMove[1161] = "(Online)Axe Kick";
         this._host.textMove[1162] = "(Online)Power Clothsline";
         this._host.textMove[1163] = "(Online)Magic Shot";
         this._host.textMove[1164] = "(Online)Judus Effect";
         this._host.textMove[1165] = ",";
         this._host.textMove[1166] = ",";
         this._host.textMove[1167] = ",";
         this._host.textMove[1168] = ",";
         this._host.textMove[1169] = ",";
         this._host.textMove[1170] = ",";
         this._host.textMove[1171] = ",";
         this._host.textMove[1172] = ",";
         this._host.textMove[1173] = ",";
         this._host.textMove[1174] = ",";
         this._host.textMove[1175] = ",";
         this._host.textMove[1176] = ",";
         this._host.textMove[1302] = "Superman Punch";
         this._host.textMove[1303] = "Double Axe-Handle";
         this._host.textMove[1304] = "Clothesline";
         this._host.textMove[1305] = "Shoulder Tackle";
         this._host.textMove[1306] = "Dropkick";
         this._host.textMove[1307] = "Spinning Heel Kick";
         this._host.textMove[1308] = "Spinning Kick";
         this._host.textMove[1309] = "Bicycle Kick";
         this._host.textMove[1310] = "High Knee";
         this._host.textMove[1311] = "Suicide Dive";
         this._host.textMove[1321] = "Front Dropkick";
         this._host.textMove[1322] = "Flying Knee";
         this._host.textMove[1323] = "Bicycle Knee";
         this._host.textMove[1324] = "Spinning Knee";
         this._host.textMove[1325] = "Punt Kick";
         this._host.textMove[1326] = "Phenomenal Forearm";
         this._host.textMove[1327] = "Dashina Next";
         this._host.textMove[1328] = "Flying Clothesline 2";
         this._host.textMove[1329] = "Tornado Kick";
         this._host.textMove[1330] = "Art Kick";
         this._host.textMove[1331] = "Diving Swantom";
         this._host.textMove[1332] = "(MPOPOSKI)European Uppercut";
         this._host.libCrush = new Array();
         this._host.libCrush[2] = new Array(0, 1201, 1202, 1203, 1204, 1205);
         this._host.libCrush[1] = this._host.libCrush[2];
         this._host.libCrush[3] = new Array(0, 1210, 1211, 1212, 1213, 1214, 1215, 1216, 1217, 1218, 1219, 1220, 1221, 1222, 1223, 1224, 1225, 1226, 1227, 1228, 1229);
         this._host.libCrush[4] = this._host.libCrush[3];
         this._host.libCrush[5] = new Array(0, 1350, 1351, 1352, 1353, 1354, 1355, 1356, 1357, 1358, 1359, 1360, 1361, 1362, 1363, 1364, 1365, 1366, 1367, 1368, 1369, 1370, 1371, 1372, 1373, 1374, 1375, 1376, 1377, 1378, 1379, 1380, 1381, 1382);
         this._host.libCrush[6] = this._host.libCrush[5];
         this._host.libCrush[7] = this._host.libCrush[5];
         this._host.libCrush[8] = new Array(0, 1350, 1351, 1352, 1354, 1355, 1356, 1358, 1359, 1361, 1362, 1363, 1364, 1367, 1368, 1369, 1370, 1374, 1375, 1376, 1377, 1378, 1379);
         this._host.textMove[1201] = "Stomp";
         this._host.textMove[1202] = "Kick";
         this._host.textMove[1204] = "Right Punch";
         this._host.textMove[1205] = "Left Punch";
         this._host.textMove[1203] = "Double Axe-Handle";
         this._host.textMove[1210] = "Leg Drop";
         this._host.textMove[1211] = "Swanton Bomb";
         this._host.textMove[1212] = "Splash";
         this._host.textMove[1213] = "Moonsault";
         this._host.textMove[1214] = "Frog Splash";
         this._host.textMove[1215] = "450 Splash";
         this._host.textMove[1216] = "Shooting Star Splash";
         this._host.textMove[1217] = "Corkscrew Splash";
         this._host.textMove[1218] = "Somersault Senton";
         this._host.textMove[1219] = "Somersault Leg Drop";
         this._host.textMove[1220] = "Senton Bomb";
         this._host.textMove[1221] = "Elbow Drop";
         this._host.textMove[1222] = "Knee Drop";
         this._host.textMove[1223] = "Double Stomp";
         this._host.textMove[1224] = "Senton [wyatt]";
         this._host.textMove[1225] = "H_BOMB";
         this._host.textMove[1226] = "Knee drop [Aj style]";
         this._host.textMove[1227] = "Big Elbow";
         this._host.textMove[1228] = "Diving Headbutt";
         this._host.textMove[1229] = "Spin Legdrop";
         this._host.textMove[1350] = "Swanton Bomb";
         this._host.textMove[1351] = "Splash";
         this._host.textMove[1352] = "Moonsault";
         this._host.textMove[1353] = "Leg Drop";
         this._host.textMove[1354] = "Frog Splash";
         this._host.textMove[1355] = "450 Splash";
         this._host.textMove[1356] = "Shooting Star Press";
         this._host.textMove[1357] = "Corkscrew Splash";
         this._host.textMove[1358] = "Somersault Senton";
         this._host.textMove[1359] = "Somersault Leg Drop";
         this._host.textMove[1360] = "Senton Bomb";
         this._host.textMove[1361] = "Elbow Drop";
         this._host.textMove[1362] = "Knee Drop";
         this._host.textMove[1363] = "Double Stomp";
         this._host.textMove[1364] = "Diving Splash";
         this._host.textMove[1365] = "Corkscrew Arrow";
         this._host.textMove[1366] = "Diving Headbutt";
         this._host.textMove[1367] = "Coffin Drop";
         this._host.textMove[1368] = "Spiral Tap";
         this._host.textMove[1369] = "Parkour Splash";
         this._host.textMove[1370] = "Olympic Jump";
         this._host.textMove[1371] = "Ali Arrow";
         this._host.textMove[1372] = "Shooting Star Press 2";
         this._host.textMove[1373] = "Starship Pain";
         this._host.textMove[1374] = "(F.ONLINE) frog Splash";
         this._host.textMove[1375] = "(F.ONLINE)uSO splash";
         this._host.textMove[1376] = "(F.ONLINE)twist Bliss";
         this._host.textMove[1377] = "(F.ONLINE) Sit Moonsault";
         this._host.textMove[1378] = "(F.ONLINE) Cupde Grace";
         this._host.textMove[1379] = "(F.ONLINE) Insane Elbow";
         this._host.textMove[1380] = "(F.ONLINE) soon";
         this._host.textMove[1381] = "(F.ONLINE) soon";
         this._host.textMove[1382] = "(F.ONLINE) soon";
         this._host.negTopic = 0;
         this._host.negVariable = 0;
         this._host.negSetting = 1;
         this._host.negView = 0;
         this._host.negChar = 1;
         this._host.negVisitor = 0;
         this._host.negInfo = 0;
         this._host.negVerdict = 0;
         this._host.negStage = 0;
         this._host.optionA = "";
         this._host.optionB = "";
         this._host.negWorth = 0;
         this._host.negContractWorth = 0;
         this._host.negClauseWorth = 0;
         this._host.negPayOff = 0;
         this._host.negSalary = 0;
         this._host.negContract = 0;
         this._host.negClause = new Array();
         this._host.negOldClause = new Array();
         this._host.negOldPayOff = 0;
         this._host.negOldSalary = 0;
         this._host.negOldContract = 0;
         this._host.negPayment = 0;
         this._host.negOldPayment = 0;
         this._host.negMax = 0;
         this._host.negSignTim = 0;
         this._host.negChangeTim = 0;
         this._host.negChances = 0;
         this._host.negPitch = 0;
         this._host.negPayOffPrefer = 0;
         this._host.negClausePrefer = new Array();
         this._host.negPayOffLimit = 0;
         this._host.negSalaryLimit = 0;
         this._host.negContractLimit = 0;
         this._host.negClauseLimit = new Array();
         this._host.negBuyOut = 0;
         this._host.negArriveDelay = 0;
         this._host.negChanged = 0;
         this._host.no_renewals = 0;
         this._host.negRenewChar = new Array();
         this._host.negRenewTopic = new Array();
         this._host.gamMeetings = 0;
         this._host.revContext = "";
         this._host.revResult = "";
         this._host.revTime = "";
         this._host.no_events = 0;
         this._host.eEvent = new Array();
         this._host.eBG = new Array();
         this._host.eZoom = new Array();
         this._host.eChar = new Array();
         this._host.eCostume = new Array();
         this._host.eAnim = new Array();
         this._host.eDir = new Array();
         this._host.eHeadline = new Array();
         this._host.eSubline = new Array();
         this._host.eText = new Array();
         this._host.eReaction = new Array();
         this._host.eVariable = 0;
         this._host.eFatality = 0;
         this._host.eStatFoc = 0;
         this._host.eStatChange = new Array();
         this._host.gPhotoWidth = 555 * (this._host.screenDeviceWidth / this._host.screenWidth);
         this._host.gPhotoHeight = 278 * (this._host.screenDeviceHeight / this._host.screenHeight);
         this._host.gScreenshot = new BitmapData(this._host.screenDeviceWidth, this._host.screenDeviceHeight);
         this._host.gScreenPortion = new BitmapData(this._host.gPhotoWidth, this._host.gPhotoHeight);
         trace("Included all files.");
         this._host.LoadOptions();
         this._host.screen = 0;
         this._host.stop();
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.oldScreen = this._host.screen;
         this._host.gBackground = new Bitmap(new IntroBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.gBackground.visible = false;
         this._host.gRingLoader = new RingLoader();
         this._host.addChild(this._host.gRingLoader);
         this._host.gRingLoader.scaleX = this._host.resX;
         this._host.gRingLoader.scaleY = this._host.resY;
         this._host.gRingLoader.x = 300 * this._host.resX;
         this._host.gRingLoader.y = 250 * this._host.resY;
         this._host.gRingLoader.gotoAndStop(1);
         this._host.gRingLoader.visible = false;
         this._host.gControlDiagram = null;
         this._host.gLoader = new LoadMeter();
         this._host.addChild(this._host.gLoader);
         this._host.gLoader.scaleX = this._host.resX;
         this._host.gLoader.scaleY = this._host.resY;
         this._host.gLoader.x = 300 * this._host.resX;
         this._host.gLoader.y = 335 * this._host.resY;
         this._host.gLoader.Meter.scaleX = 0;
         this._host.gLoader.visible = false;
         this._host.gSkip = new SkipIcon();
         this._host.addChild(this._host.gSkip);
         this._host.gSkip.scaleX = this._host.resX;
         this._host.gSkip.scaleY = this._host.resY;
         this._host.gSkip.x = 530 * this._host.resX;
         this._host.gSkip.y = 340 * this._host.resY;
         this._host.gSkip.alpha = 0;
         this._host.addEventListener(Event.ENTER_FRAME, this._host.LoaderScreen);
      }

      public function frame2():*
      {
         this._host.screen = 1;
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.GamepadLogic();
         this._host.camX = 0;
         this._host.camY = 0;
         this._host.gBackground = new Bitmap(new TitleBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.linkFoc = 0;
         this._host.gLinkLogo = new Array();
         for (this._host.n = 1; this._host.n <= 3; ++this._host.n)
         {
            if (this._host.n == 1)
            {
               this._host.gLinkLogo[this._host.n] = new FacebookMat();
            }
            if (this._host.n == 2)
            {
               this._host.gLinkLogo[this._host.n] = new TwitterMat();
            }
            if (this._host.n == 3)
            {
               this._host.gLinkLogo[this._host.n] = new YouTubeMat();
            }
            this._host.addChild(this._host.gLinkLogo[this._host.n]);
            this._host.gLinkLogo[this._host.n].alpha = 0;
            this._host.gLinkLogo[this._host.n].scaleX = this._host.resX;
            this._host.gLinkLogo[this._host.n].scaleY = this._host.resY;
         }
         this._host.gLinkLogo[1].x = 488 * this._host.resX;
         this._host.gLinkLogo[1].y = 367 * this._host.resY;
         this._host.gLinkLogo[2].x = 510 * this._host.resX;
         this._host.gLinkLogo[2].y = 346 * this._host.resY;
         this._host.gLinkLogo[3].x = 531 * this._host.resX;
         this._host.gLinkLogo[3].y = 329 * this._host.resY;
         this._host.menuArrow[0] = new BackArrow();
         this._host.addChild(this._host.menuArrow[0]);
         this._host.menuArrow[0].scaleX = this._host.resX;
         this._host.menuArrow[0].scaleY = this._host.resY;
         this._host.n = 0;
         this._host.menuArrow[0].x = 55 * this._host.resX;
         this._host.menuArrow[0].y = 45 * this._host.resY;
         this._host.ChangeColour(this._host.menuArrow[0], 1.25, 0.1, 0.1);
         this._host.menuArrow[0].alpha = 0.05;
         this._host.screenPage = 11;
         this._host.foc = 1;
         this._host.oldFoc = this._host.foc;
         this._host.ChangeMenu();
         this._host.LoadTextFields(10);
         this._host.gPurchase[0] = null;
         if (this._host.screenPage >= 11 && this._host.optDevice >= 2)
         {
            this._host.gPurchase[0] = new PurchaseStatus();
            this._host.addChild(this._host.gPurchase[0]);
            this._host.gPurchase[0].scaleX = this._host.resX * 0.8;
            this._host.gPurchase[0].scaleY = this._host.resY * 0.8;
            this._host.gPurchase[0].x = 520 * this._host.resX;
            this._host.gPurchase[0].y = 75 * this._host.resY;
            this._host.UpdatePurchaseDisplay();
         }
         this._host.gLoader = null;
         if (this._host.screenLoaded < 100)
         {
            this._host.gLoader = new LoadMeter();
            this._host.addChild(this._host.gLoader);
            this._host.gLoader.scaleX = this._host.resX;
            this._host.gLoader.scaleY = this._host.resY;
            this._host.gLoader.x = 300 * this._host.resX;
            this._host.gLoader.y = 335 * this._host.resY;
            this._host.gLoader.Meter.scaleX = this._host.screenLoaded / 100 * this._host.resX;
         }
         this._host.addEventListener(Event.ENTER_FRAME, this._host.TitleScreen);
      }

      public function frame3():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         if (this._host.optGamepad > 0 && this._host.optMultiplayer < 0)
         {
            this._host.optMultiplayer = 0;
         }
         this._host.camX = 0;
         this._host.camY = 0;
         this._host.gBackground = new Bitmap(new MenuBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.menuArrow[0] = new BackArrow();
         this._host.addChild(this._host.menuArrow[0]);
         this._host.menuArrow[0].scaleX = this._host.resX;
         this._host.menuArrow[0].scaleY = this._host.resY;
         this._host.menuArrow[0].x = 55 * this._host.resX;
         this._host.menuArrow[0].y = 45 * this._host.resY;
         this._host.ChangeColour(this._host.menuArrow[0], 1.25, 0.1, 0.1);
         this._host.menuArrow[0].alpha = 0.05;
         this._host.gDisplayIcon = new DisplayIcon();
         this._host.addChild(this._host.gDisplayIcon);
         this._host.gDisplayIcon.scaleX = this._host.resX;
         this._host.gDisplayIcon.scaleY = this._host.resY;
         this._host.gDisplayIcon.x = 535 * this._host.resX;
         this._host.gDisplayIcon.y = 65 * this._host.resY;
         this._host.listX = 300;
         this._host.listY = 40;
         this._host.spacing = 40;
         if (this._host.optTV > 0)
         {
            this._host.offsetX = 137;
         }
         else
         {
            this._host.offsetX = 142;
         }
         this._host.n = 1;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Controls";
         this._host.listY += this._host.spacing;
         this._host.n = 2;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Team Control";
         this._host.listY += this._host.spacing;
         this._host.n = 3;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "CPU Level";
         this._host.listY += this._host.spacing + 4;
         this._host.n = 4;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Match Length";
         this._host.listY += this._host.spacing;
         this._host.n = 5;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Game Speed";
         this._host.listY += this._host.spacing + 4;
         this._host.n = 6;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX - this._host.offsetX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Referees";
         this._host.n = 7;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX + this._host.offsetX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Managers";
         this._host.listY += this._host.spacing;
         this._host.n = 8;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX - this._host.offsetX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Interferences";
         this._host.n = 9;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX + this._host.offsetX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Entrances";
         this._host.listY += this._host.spacing + 4;
         this._host.n = 10;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Music Volume";
         this._host.listY += this._host.spacing + 1;
         this._host.n = 11;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Display";
         this._host.LoadMenuBoxes(this._host.n);
         for (this._host.cyc = 6; this._host.cyc <= 9; this._host.menuBox[this._host.cyc].scaleX *= 0.9, ++this._host.cyc)
         {
         }
         this._host.LoadTextFields(10);
         this._host.foc = 1;
         this._host.oldFoc = this._host.foc;
         this._host.addEventListener(Event.ENTER_FRAME, this._host.OptionsScreen);
      }

      public function frame4():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.camX = 0;
         this._host.camY = 0;
         this._host.gBackground = new Bitmap(new MenuBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.menuArrow[0] = new BackArrow();
         this._host.addChild(this._host.menuArrow[0]);
         this._host.menuArrow[0].scaleX = this._host.resX;
         this._host.menuArrow[0].scaleY = this._host.resY;
         this._host.menuArrow[0].x = 55 * this._host.resX;
         this._host.menuArrow[0].y = 45 * this._host.resY;
         this._host.ChangeColour(this._host.menuArrow[0], 1.25, 0.1, 0.1);
         this._host.menuArrow[0].alpha = 0.05;
         this._host.listX = 300;
         this._host.listY = 40;
         this._host.spacing = 40;
         if (this._host.optTV > 0)
         {
            this._host.offsetX = 137;
         }
         else
         {
            this._host.offsetX = 142;
         }
         this._host.n = 1;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Cast Limit";
         this._host.listY += this._host.spacing;
         this._host.n = 2;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Models";
         this._host.listY += this._host.spacing;
         this._host.n = 3;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Shadows";
         this._host.listY += this._host.spacing + 5;
         this._host.n = 4;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Item Limit";
         this._host.listY += this._host.spacing;
         this._host.n = 5;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Ropes";
         this._host.listY += this._host.spacing;
         this._host.n = 6;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Arena";
         this._host.listY += this._host.spacing;
         this._host.n = 7;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Lighting";
         this._host.listY += this._host.spacing + 5;
         this._host.n = 8;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Meters";
         this._host.listY += this._host.spacing;
         if (this._host.optDevice <= 1 || this._host.optGamepad > 0)
         {
            this._host.n += 1;
            this._host.menuType[this._host.n] = 3;
            this._host.menuX[this._host.n] = this._host.listX;
            this._host.menuY[this._host.n] = this._host.listY;
            this._host.menuTitle[this._host.n] = "Key Prompts";
            if (this._host.optGamepad > 0)
            {
               this._host.menuTitle[this._host.n] = "Button Prompts";
            }
         }
         if (this._host.screenSize >= 5 && this._host.optDevice >= 2 && this._host.optDevice <= 4 && this._host.optControl > 0 && this._host.optGamepad <= 0)
         {
            this._host.n += 1;
            this._host.menuType[this._host.n] = 3;
            this._host.menuX[this._host.n] = this._host.listX;
            this._host.menuY[this._host.n] = this._host.listY;
            this._host.menuTitle[this._host.n] = "Button Size";
         }
         this._host.LoadMenuBoxes(this._host.n);
         this._host.LoadTextFields(10);
         this._host.foc = 1;
         this._host.oldFoc = this._host.foc;
         this._host.addEventListener(Event.ENTER_FRAME, this._host.DisplayScreen);
      }

      public function frame5():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.camX = 0;
         this._host.camY = 0;
         this._host.gBackground = new Bitmap(new MenuBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.menuArrow[0] = new BackArrow();
         this._host.addChild(this._host.menuArrow[0]);
         this._host.menuArrow[0].scaleX = this._host.resX;
         this._host.menuArrow[0].scaleY = this._host.resY;
         this._host.n = 0;
         this._host.menuArrow[0].x = 55 * this._host.resX;
         this._host.menuArrow[0].y = 45 * this._host.resY;
         this._host.ChangeColour(this._host.menuArrow[0], 1.25, 0.1, 0.1);
         this._host.menuArrow[0].alpha = 0.05;
         this._host.purchaseTim = new Array();
         this._host.listX = 195;
         for (this._host.cyc = 1; this._host.cyc <= 2; ++this._host.cyc)
         {
            if (this._host.cyc == 1)
            {
               this._host.gPurchase[this._host.cyc] = new ProPurchase();
            }
            if (this._host.cyc == 2)
            {
               this._host.gPurchase[this._host.cyc] = new BackstagePurchase();
            }
            this._host.addChild(this._host.gPurchase[this._host.cyc]);
            this._host.gPurchase[this._host.cyc].scaleX = this._host.resX * 0.65;
            this._host.gPurchase[this._host.cyc].scaleY = this._host.resY * 0.65;
            this._host.gPurchase[this._host.cyc].x = this._host.listX * this._host.resX;
            this._host.listX += 210;
            this._host.gPurchase[this._host.cyc].y = 150 * this._host.resY;
            this._host.gPurchase[this._host.cyc].gotoAndStop(1 + this._host.gamPaid[this._host.cyc]);
            if (this._host.gPurchase[this._host.cyc].Price != null)
            {
               if (this._host.productPrice < 4)
               {
                  this._host.gPurchase[this._host.cyc].Price.gotoAndStop(2);
               }
               else
               {
                  this._host.gPurchase[this._host.cyc].Price.gotoAndStop(1);
               }
            }
            this._host.purchaseTim[this._host.cyc] = 0;
         }
         this._host.foc = 1;
         this._host.oldFoc = this._host.foc;
         this._host.n = 1;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = 300;
         this._host.menuY[this._host.n] = 305;
         this._host.menuTitle[this._host.n] = "Restore Purchases";
         this._host.listY += this._host.spacing;
         this._host.n = 2;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = 300;
         this._host.menuY[this._host.n] = 355;
         this._host.menuTitle[this._host.n] = "Visit Store";
         this._host.listY += this._host.spacing;
         this._host.LoadMenuBoxes(this._host.n);
         this._host.LoadTextFields(this._host.menuTextCount + 10);
         this._host.gamPaid[0] = this._host.gamPaid[1] + this._host.gamPaid[2];
         this._host.addEventListener(Event.ENTER_FRAME, this._host.PurchaseScreen);
      }

      public function frame6():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.gCrossover = new Crossover();
         this._host.addChild(this._host.gCrossover);
         this._host.gCrossover.gotoAndStop(this._host.onlineData[3]);
         this._host.gCrossover.scaleX = this._host.resX;
         this._host.gCrossover.scaleY = this._host.resY;
         this._host.gCrossover.x = 300 * this._host.resX;
         this._host.gCrossover.y = 200 * this._host.resY;
         this._host.foc = 1;
         this._host.oldFoc = this._host.foc;
         this._host.n = 1;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = 300;
         this._host.menuY[this._host.n] = 315;
         this._host.menuTitle[this._host.n] = "Download Now";
         this._host.listY += this._host.spacing;
         this._host.n = 2;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = 300;
         this._host.menuY[this._host.n] = 360;
         this._host.menuTitle[this._host.n] = "No Thanks";
         this._host.listY += this._host.spacing;
         this._host.LoadMenuBoxes(this._host.n);
         this._host.addEventListener(Event.ENTER_FRAME, this._host.CrossoverScreen);
      }

      public function frame7():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.camX = 0;
         this._host.camY = 0;
         this._host.gBackground = new Bitmap(new MenuBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.menuArrow[0] = new BackArrow();
         this._host.addChild(this._host.menuArrow[0]);
         this._host.menuArrow[0].scaleX = this._host.resX;
         this._host.menuArrow[0].scaleY = this._host.resY;
         this._host.menuArrow[0].x = 55 * this._host.resX;
         this._host.menuArrow[0].y = 45 * this._host.resY;
         this._host.ChangeColour(this._host.menuArrow[0], 1.25, 0.1, 0.1);
         this._host.menuArrow[0].alpha = 0.05;
         this._host.listX = 300;
         this._host.listY = 50;
         this._host.spacing = 44;
         this._host.n = 1;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "The Revolution Begins";
         this._host.listY += this._host.spacing;
         this._host.n = 2;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "War Games";
         this._host.listY += this._host.spacing;
         this._host.n = 3;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Japan Tour";
         this._host.listY += this._host.spacing;
         this._host.n = 4;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "USA Tour";
         this._host.listY += this._host.spacing;
         this._host.n = 5;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "6 Sides Of Steal";
         this._host.listY += this._host.spacing;
         this._host.n = 6;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "UK Tour";
         this._host.listY += this._host.spacing;
         this._host.n = 7;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Satire Series";
         this._host.listY += this._host.spacing;
         this._host.n = 8;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Mexico Tour";
         this._host.listY += this._host.spacing;
         this._host.LoadMenuBoxes(this._host.n);
         this._host.LoadTextFields(10);
         this._host.foc = 1;
         this._host.oldFoc = this._host.foc;
         this._host.addEventListener(Event.ENTER_FRAME, this._host.CardSelectScreen);
      }

      public function frame8():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         if (this._host.AdViable())
         {
            if (this._host.adIntro > 0)
            {
               this._host.adRequest = -1;
               this._host.adIntro = 0;
            }
            if (this._host.adRequest == 0)
            {
               this._host.PrepareInterstitial();
            }
            else
            {
               if (this._host.adRequest < 0)
               {
                  this._host.DisplayInterstitial(1);
               }
               if (this._host.adRequest > 0)
               {
                  this._host.DisplayVideoAd();
               }
            }
         }
         if (this._host.gamMode == 2)
         {
            this._host.fed = this._host.charFed[this._host.gamChar];
         }
         this._host.camX = 0;
         this._host.camY = 0;
         this._host.gBackground = new Bitmap(new CardBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         for (this._host.cyc = 0; this._host.cyc <= 16; ++this._host.cyc)
         {
            this._host.cardShape[this._host.cyc] = 1;
            this._host.cardX[this._host.cyc] = 300;
            this._host.cardY[this._host.cyc] = 200;
            this._host.cardText[this._host.cyc] = new Array();
            this._host.cardColour[this._host.cyc] = new Array();
            this._host.cardActive[this._host.cyc] = 1;
            if (this._host.gamCard < 0)
            {
               if (this._host.cyc == 1 && this._host.gamTutorialProgress < 99)
               {
                  this._host.cardActive[this._host.cyc] = 0;
               }
               if (this._host.cyc == 3 && this._host.gamTutorialProgress < 5)
               {
                  this._host.cardActive[this._host.cyc] = 0;
               }
               if (this._host.cyc == 4 && this._host.gamTutorialProgress < 9)
               {
                  this._host.cardActive[this._host.cyc] = 0;
               }
               if (this._host.cyc == 5 && this._host.gamTutorialProgress < 13)
               {
                  this._host.cardActive[this._host.cyc] = 0;
               }
               if (this._host.cyc == 6 && this._host.gamTutorialProgress < 15)
               {
                  this._host.cardActive[this._host.cyc] = 0;
               }
               if (this._host.cyc == 7 && this._host.gamTutorialProgress < 18)
               {
                  this._host.cardActive[this._host.cyc] = 0;
               }
               if (this._host.cyc == 8 && this._host.gamTutorialProgress < 20)
               {
                  this._host.cardActive[this._host.cyc] = 0;
               }
               if (this._host.cyc == 9 && this._host.gamTutorialProgress < 23)
               {
                  this._host.cardActive[this._host.cyc] = 0;
               }
            }
            if (this._host.cardActive[this._host.cyc] > 0)
            {
               this._host.count = 0;
               while (this._host.count <= 5)
               {
                  this._host.cardText[this._host.cyc][this._host.count] = "";
                  this._host.cardColour[this._host.cyc][this._host.count] = 0;
                  ++this._host.count;
               }
               if (this._host.gamMode > 0)
               {
                  this._host.cardColour[this._host.cyc][1] = 85;
               }
               else
               {
                  this._host.cardColour[this._host.cyc][1] = 10027008;
               }
               this._host.cardR[this._host.cyc] = 0.1;
               this._host.cardG[this._host.cyc] = 0.1;
               this._host.cardB[this._host.cyc] = 0.1;
            }
            else
            {
               this._host.count = 0;
               while (this._host.count <= 5)
               {
                  this._host.cardText[this._host.cyc][this._host.count] = "";
                  this._host.cardColour[this._host.cyc][this._host.count] = 6693410;
                  ++this._host.count;
               }
               this._host.cardR[this._host.cyc] = 0.3;
               this._host.cardG[this._host.cyc] = 0.1;
               this._host.cardB[this._host.cyc] = 0.1;
            }
         }
         this._host.no_segments = 10;
         if (this._host.gamCard == -1)
         {
            this._host.no_segments = 9;
         }
         if (this._host.gamMode > 0 && this._host.gamSchedule[this._host.gamDate] == 1)
         {
            this._host.no_segments = 7;
         }
         if (this._host.gamMode > 0 && this._host.gamSchedule[this._host.gamDate] == 4)
         {
            this._host.no_segments = 4;
         }
         this._host.n = 0;
         this._host.listY = 90;
         this._host.AddRow(1);
         if (this._host.no_segments <= 4)
         {
            this._host.AddRow(1);
            this._host.AddRow(1);
            this._host.AddRow(1);
         }
         if (this._host.no_segments > this._host.n)
         {
            this._host.AddRow(2);
         }
         if (this._host.no_segments > this._host.n)
         {
            this._host.AddRow(3);
         }
         if (this._host.no_segments > this._host.n)
         {
            this._host.AddRow(this._host.no_segments - 6);
         }
         this._host.no_boxes = this._host.n;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_boxes; ++this._host.cyc)
         {
            trace("Describing segment " + this._host.cyc + " of " + this._host.no_boxes);
            this._host.DescribeSegment(this._host.cyc, 0);
            if (this._host.gamMode == 2)
            {
               if (this._host.segTime[this._host.cyc] + this._host.segScore[this._host.cyc] > 0)
               {
                  trace("Restoring booking data for segment " + this._host.cyc + " of " + this._host.no_boxes);
                  for (this._host.count = 1; this._host.count <= 5; this._host.cardText[this._host.cyc][this._host.count] = this._host.segCardText[this._host.cyc][this._host.count], ++this._host.count)
                  {
                  }
               }
               if (this._host.segCardHighlight[this._host.cyc] == 2)
               {
                  this._host.cardColour[this._host.cyc][2] = 21760;
                  this._host.cardColour[this._host.cyc][4] = 5570560;
               }
               if (this._host.segCardHighlight[this._host.cyc] == 4)
               {
                  this._host.cardColour[this._host.cyc][2] = 5570560;
                  this._host.cardColour[this._host.cyc][4] = 21760;
               }
            }
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_boxes; ++this._host.cyc)
         {
            this._host.cardBox[this._host.cyc] = new CardBox();
            this._host.addChild(this._host.cardBox[this._host.cyc]);
            this._host.cardBox[this._host.cyc].gotoAndStop(this._host.cardShape[this._host.cyc]);
            this._host.cardBox[this._host.cyc].scaleX = this._host.resX;
            this._host.cardBox[this._host.cyc].scaleY = this._host.resY;
            this._host.cardX[this._host.cyc] *= this._host.resX;
            this._host.cardY[this._host.cyc] *= this._host.resY;
            this._host.cardBox[this._host.cyc].x = this._host.cardX[this._host.cyc];
            this._host.cardBox[this._host.cyc].y = this._host.cardY[this._host.cyc];
            if (this._host.cardShape[this._host.cyc] == 1)
            {
               this._host.cardWidth[this._host.cyc] = 600 * this._host.resX;
               this._host.cardHeight[this._host.cyc] = 94 * this._host.resY;
            }
            if (this._host.cardShape[this._host.cyc] == 2)
            {
               this._host.cardWidth[this._host.cyc] = 302 * this._host.resX;
               this._host.cardHeight[this._host.cyc] = 94 * this._host.resY;
            }
            if (this._host.cardShape[this._host.cyc] == 3)
            {
               this._host.cardWidth[this._host.cyc] = 204 * this._host.resX;
               this._host.cardHeight[this._host.cyc] = 94 * this._host.resY;
            }
            if (this._host.cardShape[this._host.cyc] == 4)
            {
               this._host.cardWidth[this._host.cyc] = 154 * this._host.resX;
               this._host.cardHeight[this._host.cyc] = 94 * this._host.resY;
            }
            this._host.ChangeColour(this._host.cardBox[this._host.cyc].Border, this._host.cardR[this._host.cyc], this._host.cardG[this._host.cyc], this._host.cardB[this._host.cyc]);
            this._host.cardRatingScaleX[this._host.cyc] = this._host.cardBox[this._host.cyc].Rating.scaleX;
            this._host.cardRatingScaleY[this._host.cyc] = this._host.cardBox[this._host.cyc].Rating.scaleY;
            this._host.cardBox[this._host.cyc].Rating.gotoAndStop(this._host.GetMatchRating(this._host.segScore[this._host.cyc]));
            if (this._host.gamMode != 2 || this._host.segScore[this._host.cyc] + this._host.segTime[this._host.cyc] == 0)
            {
               this._host.cardBox[this._host.cyc].Rating.visible = false;
            }
            this._host.cardBox[this._host.cyc].Text01.text = this._host.cardText[this._host.cyc][1];
            this._host.cardBox[this._host.cyc].Text01.textColor = this._host.cardColour[this._host.cyc][1];
            this._host.cardBox[this._host.cyc].Text02.text = this._host.cardText[this._host.cyc][2];
            this._host.cardBox[this._host.cyc].Text02.textColor = this._host.cardColour[this._host.cyc][2];
            this._host.cardBox[this._host.cyc].Text03.text = this._host.cardText[this._host.cyc][3];
            this._host.cardBox[this._host.cyc].Text03.textColor = this._host.cardColour[this._host.cyc][3];
            this._host.cardBox[this._host.cyc].Text04.text = this._host.cardText[this._host.cyc][4];
            this._host.cardBox[this._host.cyc].Text04.textColor = this._host.cardColour[this._host.cyc][4];
            this._host.cardBox[this._host.cyc].Text05.text = this._host.cardText[this._host.cyc][5];
            this._host.cardBox[this._host.cyc].Text05.textColor = this._host.cardColour[this._host.cyc][5];
            if (this._host.cardShape[this._host.cyc] == 1)
            {
               if (this._host.cardBox[this._host.cyc].Rating.visible == true)
               {
                  this._host.offsetY = 24;
               }
               else
               {
                  this._host.offsetY = 17;
               }
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text01, 0, -this._host.offsetY, 20);
               if (this._host.cardText[this._host.cyc][1] == "")
               {
                  this._host.offsetY = 0;
               }
               else
               {
                  this._host.offsetY = 13;
               }
               if (this._host.cardBox[this._host.cyc].Rating.visible == true && this._host.offsetY > 0)
               {
                  this._host.offsetY -= 10;
               }
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text02, -1027, this._host.offsetY, 14);
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text03, 0, this._host.offsetY, 4);
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text04, 1027, this._host.offsetY, 14);
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text05, 0, this._host.offsetY, 25);
            }
            if (this._host.cardShape[this._host.cyc] == 2)
            {
               if (this._host.cardBox[this._host.cyc].Rating.visible == true)
               {
                  this._host.offsetY = 25;
               }
               else
               {
                  this._host.offsetY = 20;
               }
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text01, 0, -this._host.offsetY, 20);
               if (this._host.cardText[this._host.cyc][1] == "")
               {
                  this._host.offsetY = 0;
               }
               else
               {
                  this._host.offsetY = 10;
               }
               if (this._host.cardBox[this._host.cyc].Rating.visible == true && this._host.offsetY > 0)
               {
                  this._host.offsetY -= 10;
               }
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text02, -1012, this._host.offsetY, 8);
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text03, 0, this._host.offsetY, 4);
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text04, 1012, this._host.offsetY, 8);
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text05, 0, this._host.offsetY, 20);
            }
            if (this._host.cardShape[this._host.cyc] == 3)
            {
               if (this._host.cardBox[this._host.cyc].Rating.visible == true)
               {
                  this._host.offsetY = 32;
               }
               else
               {
                  this._host.offsetY = 30;
               }
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text01, 0, -this._host.offsetY, 20);
               if (this._host.cardText[this._host.cyc][1] == "")
               {
                  this._host.offsetY = 0;
               }
               else
               {
                  this._host.offsetY = 7;
               }
               this._host.offsetZ = 18;
               if (this._host.cardBox[this._host.cyc].Rating.visible == true)
               {
                  this._host.offsetY -= 6;
                  if (this._host.cardText[this._host.cyc][1] != "")
                  {
                     this._host.offsetZ = 16;
                  }
               }
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text02, 0, this._host.offsetY - this._host.offsetZ, 12);
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text03, 0, this._host.offsetY, 4);
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text04, 0, this._host.offsetY + this._host.offsetZ, 12);
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text05, 0, this._host.offsetY, 15);
            }
            if (this._host.cardShape[this._host.cyc] == 4)
            {
               if (this._host.cardBox[this._host.cyc].Rating.visible == true)
               {
                  this._host.offsetY = 33;
               }
               else
               {
                  this._host.offsetY = 31;
               }
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text01, 0, -this._host.offsetY, 20);
               if (this._host.cardText[this._host.cyc][1] == "")
               {
                  this._host.offsetY = 0;
               }
               else
               {
                  this._host.offsetY = 7;
               }
               this._host.offsetZ = 20;
               if (this._host.cardBox[this._host.cyc].Rating.visible == true)
               {
                  this._host.offsetY -= 8;
                  if (this._host.cardText[this._host.cyc][1] == "")
                  {
                     this._host.offsetZ = 18;
                  }
                  else
                  {
                     this._host.offsetZ = 16;
                  }
               }
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text02, 0, this._host.offsetY - this._host.offsetZ, 12);
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text03, 0, this._host.offsetY, 4);
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text04, 0, this._host.offsetY + this._host.offsetZ, 12);
               this._host.ResizeTextfield(this._host.cardBox[this._host.cyc].Text05, 0, this._host.offsetY, 15);
            }
            this._host.cardBox[this._host.cyc].alpha = 0.75;
         }
         for (this._host.count = 1; this._host.count <= this._host.no_boxes; ++this._host.count)
         {
            this._host.cyc = this._host.no_boxes + 1 - this._host.count;
            this._host.setChildIndex(this._host.cardBox[this._host.cyc], this._host.numChildren - 1);
         }
         this._host.LoadTextFields(10);
         if (this._host.optGamepad > 0)
         {
            if (this._host.gamCard < 0)
            {
               this._host.foc = 2;
            }
            else
            {
               this._host.foc = 1;
            }
         }
         else
         {
            this._host.foc = 0;
         }
         this._host.oldFoc = this._host.foc;
         this._host.confirmer = 0;
         this._host.revealTim = 0;
         this._host.revealFoc = 0;
         this._host.sPage.play();
         this._host.addEventListener(Event.ENTER_FRAME, this._host.CardScreen);
      }

      public function frame9():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.camX = 0;
         this._host.camY = 0;
         this._host.gBackground = new Bitmap(new TVBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.menuArrow[0] = new BackArrow();
         this._host.addChild(this._host.menuArrow[0]);
         this._host.menuArrow[0].scaleX = this._host.resX;
         this._host.menuArrow[0].scaleY = this._host.resY;
         this._host.menuArrow[0].x = 55 * this._host.resX;
         this._host.menuArrow[0].y = 45 * this._host.resY;
         this._host.ChangeColour(this._host.menuArrow[0], 1.25, 0.1, 0.1);
         this._host.menuArrow[0].alpha = 0.05;
         this._host.gSearchIcon = new SearchIcon();
         this._host.addChild(this._host.gSearchIcon);
         this._host.gSearchIcon.scaleX = this._host.resX;
         this._host.gSearchIcon.scaleY = this._host.resY;
         this._host.gSearchIcon.x = 555 * this._host.resX;
         this._host.gSearchIcon.y = 45 * this._host.resY;
         if (this._host.screenAgenda == 3)
         {
            this._host.gSearchIcon.visible = false;
         }
         this._host.gFed = new Array();
         if (this._host.optTV > 0)
         {
            this._host.offset = 5;
         }
         else
         {
            this._host.offset = 0;
         }
         this._host.listX = 60 + this._host.offset;
         this._host.listY = 82 - this._host.offset;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_feds; ++this._host.cyc)
         {
            this._host.gFed[this._host.cyc] = new FedClip();
            this._host.addChild(this._host.gFed[this._host.cyc]);
            this._host.gFed[this._host.cyc].scaleX = 0.25 * this._host.resX;
            this._host.gFed[this._host.cyc].scaleY = 0.25 * this._host.resY;
            this._host.gFed[this._host.cyc].x = this._host.listX * this._host.resX;
            this._host.gFed[this._host.cyc].y = this._host.listY * this._host.resY;
            this._host.gFed[this._host.cyc].gotoAndStop(this._host.cyc);
            this._host.listX += 195 - this._host.offset;
            if (this._host.listX > 600)
            {
               this._host.listY += 83 - this._host.offset;
               this._host.listX = 60 + this._host.offset;
            }
            this._host.fedBlocked[this._host.cyc] = 0;
            if (this._host.screenAgenda == 3)
            {
               if (this._host.cyc == 8)
               {
                  this._host.fedBlocked[this._host.cyc] = 1;
               }
               if (this._host.gamMode == 1 && this._host.gamPaid[1] == 0 && this._host.cyc != 7)
               {
                  this._host.fedBlocked[this._host.cyc] = 1;
               }
               if (this._host.gamMode == 2 && this._host.gamPaid[1] == 0 && this._host.cyc != 1)
               {
                  this._host.fedBlocked[this._host.cyc] = 1;
               }
            }
            if (this._host.fedBlocked[this._host.cyc] > 0 || this._host.optGamepad > 0)
            {
               this._host.ChangeColour(this._host.gFed[this._host.cyc], 0.5, 0.5, 0.5);
            }
         }
         if (this._host.fed > 0)
         {
            this._host.foc = this._host.fed;
         }
         else
         {
            this._host.foc = 1;
         }
         this._host.oldFoc = this._host.foc;
         this._host.LoadTextFields(10);
         this._host.stringer = "Please select a roster:";
         if (this._host.screenAgenda == 1 && this._host.moveFoc > 0)
         {
            this._host.stringer = "Please select a new roster:";
         }
         this._host.DisplayText(0, this._host.stringer, 105 * this._host.resX, 55 * this._host.resY, 0, this._host.fontRevolution, 40, 1, 16777215, 0, 100);
         this._host.addEventListener(Event.ENTER_FRAME, this._host.RosterSelectScreen);
      }

      public function frame10():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.screenLoaded = 0;
         this._host.camX = 0;
         this._host.camY = 0;
         this._host.gBackground = new Bitmap(new TVBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.LoadCamera();
         this._host.arena = this._host.scene.addChildFromFile("arenas/backstage/menu_bg.zf3d");
         this._host.arena.setPosition(0, -20, 100);
         this._host.menuArrow[0] = new BackArrow();
         this._host.addChild(this._host.menuArrow[0]);
         this._host.menuArrow[0].scaleX = this._host.resX;
         this._host.menuArrow[0].scaleY = this._host.resY;
         this._host.menuArrow[0].x = 55 * this._host.resX;
         this._host.menuArrow[0].y = 45 * this._host.resY;
         this._host.ChangeColour(this._host.menuArrow[0], 1.25, 0.1, 0.1);
         this._host.menuArrow[0].alpha = 0.05;
         for (this._host.cyc = 1; this._host.cyc <= 5; ++this._host.cyc)
         {
            this._host.menuIcon[this._host.cyc] = new ChampIcon();
            this._host.addChild(this._host.menuIcon[this._host.cyc]);
            this._host.menuIcon[this._host.cyc].gotoAndStop(this._host.cyc);
            this._host.menuIcon[this._host.cyc].scaleX = this._host.resX;
            this._host.menuIcon[this._host.cyc].scaleY = this._host.resY;
            this._host.menuIcon[this._host.cyc].visible = false;
         }
         this._host.cDoubleClick = 0;
         this._host.cDoubleClickTim = 0;
         this._host.foc = 1;
         this._host.oldFoc = 0;
         this._host.moveFoc = 0;
         this._host.no_boxes = this._host.fedSize[this._host.fed];
         this._host.scrollLimit = 0;
         this._host.menuTextCount = 0;
         this._host.menuBox = new Array();
         this._host.listX = 101;
         this._host.listY = 155;
         this._host.scrollY = 0;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_boxes; ++this._host.cyc)
         {
            this._host.char = this._host.fedRoster[this._host.fed][this._host.cyc];
            if (this._host.searchChar > 0)
            {
               if (this._host.char == this._host.searchChar)
               {
                  this._host.foc = this._host.cyc;
               }
            }
            else
            {
               if (this._host.screenAgenda == 1 || this._host.screenAgenda == 3 || this._host.screenAgenda == 8)
               {
                  if (this._host.char == this._host.editChar)
                  {
                     this._host.foc = this._host.cyc;
                  }
               }
               if (this._host.screenAgenda == 2 && this._host.char == this._host.matchCast[this._host.matchCastSlot])
               {
                  this._host.foc = this._host.cyc;
               }
               if (this._host.screenAgenda == 4 && this._host.char == this._host.charRelationship[this._host.editChar][this._host.matchCastSlot])
               {
                  this._host.foc = this._host.cyc;
               }
               if (this._host.screenAgenda == 7 && this._host.char == this._host.cueChar[this._host.matchCastSlot])
               {
                  this._host.foc = this._host.cyc;
               }
            }
            this._host.menuBox[this._host.cyc] = new MenuBox();
            this._host.addChild(this._host.menuBox[this._host.cyc]);
            this._host.menuBox[this._host.cyc].gotoAndStop(1);
            this._host.menuBox[this._host.cyc].TitleText.text = "";
            this._host.menuBox[this._host.cyc].TitleText.visible = false;
            this._host.menuBox[this._host.cyc].TitleOutline.text = "";
            this._host.menuBox[this._host.cyc].TitleOutline.visible = false;
            this._host.menuTextCount += 1;
            this._host.menuTitleID[this._host.cyc] = this._host.menuTextCount;
            this._host.menuBox[this._host.cyc].scaleX = this._host.resX;
            this._host.menuBox[this._host.cyc].scaleY = this._host.resY;
            this._host.menuX[this._host.cyc] = this._host.listX * this._host.resX;
            this._host.menuY[this._host.cyc] = this._host.listY * this._host.resY;
            this._host.menuBox[this._host.cyc].x = this._host.scrollX + this._host.menuX[this._host.cyc];
            this._host.menuBox[this._host.cyc].y = this._host.scrollY + this._host.menuY[this._host.cyc];
            this._host.menuActive[this._host.cyc] = 0;
            this._host.menuClicked[this._host.cyc] = 0;
            this._host.ChangeColour(this._host.menuBox[this._host.cyc], 0.5, 0.5, 0.5);
            this._host.menuColoured[this._host.cyc] = -1;
            this._host.menuBox[this._host.cyc].Highlight.visible = false;
            this._host.BindChampIcons(this._host.char, this._host.menuX[this._host.cyc], this._host.menuY[this._host.cyc]);
            if (this._host.cyc > 18)
            {
               this._host.scrollLimit = (this._host.listX + 101 - 600) * this._host.resX;
            }
            if (this._host.optTV > 0)
            {
               this._host.offsetY = -2;
            }
            else
            {
               this._host.offsetY = 0;
            }
            if (this._host.cyc < 18)
            {
               this._host.listX += 199;
               if (this._host.listX > 600)
               {
                  this._host.listX = 101;
                  this._host.listY += 45 + this._host.offsetY;
               }
            }
            else
            {
               this._host.listY += 45 + this._host.offsetY;
               if (this._host.listY > 400)
               {
                  this._host.listX += 199;
                  this._host.listY = 155;
               }
            }
            if (this._host.cyc == 18)
            {
               this._host.listX = 701;
               this._host.listY = 155;
            }
         }
         this._host.LoadTextFields(this._host.menuTextCount + 10);
         this._host.scrollTX = this._host.scrollX;
         if (this._host.scrollTX < -(this._host.menuX[this._host.foc] - 100 * this._host.resX))
         {
            this._host.scrollTX = -(this._host.menuX[this._host.foc] - 100 * this._host.resX);
         }
         if (this._host.menuX[this._host.foc] > this._host.screenWidth && this._host.scrollTX > -(this._host.menuX[this._host.foc] - this._host.screenWidth + 100 * this._host.resX))
         {
            this._host.scrollTX = -(this._host.menuX[this._host.foc] - this._host.screenWidth + 100 * this._host.resX);
         }
         this._host.scrollX = this._host.scrollTX;
         if (this._host.optTV > 0)
         {
            this._host.offsetY = 5;
         }
         else
         {
            this._host.offsetY = 0;
         }
         this._host.LoadProfile(this._host.fedRoster[this._host.fed][this._host.foc], 375, 28 + this._host.offsetY, 1, 1, 1);
         this._host.gScreenMask = new Bitmap(new MenuBG());
         this._host.addChild(this._host.gScreenMask);
         this._host.gScreenMask.scaleX = this._host.resX;
         this._host.gScreenMask.scaleY = this._host.resY;
         this._host.setChildIndex(this._host.gFed[0], this._host.numChildren - 1);
         this._host.addEventListener(Event.ENTER_FRAME, this._host.CharSelectScreen);
      }

      public function frame11():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 5;
         this._host.gBackground = new Bitmap(new CardBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.screenPage = 2;
         this._host.foc = 1;
         this._host.oldFoc = this._host.foc;
         if (this._host.screenAgenda == 7)
         {
            this._host.screenPage = 3;
            this._host.foc = 2 + this._host.matchCastSlot;
            this._host.screenAgenda = 2;
         }
         this._host.lastPage = this._host.screenPage;
         this._host.gTabs = new TabClip();
         this._host.addChild(this._host.gTabs);
         this._host.gTabs.scaleX = this._host.resX;
         this._host.gTabs.scaleY = this._host.resY;
         if (this._host.optControl == 0)
         {
            this._host.gTabs.Label06.text = "Watch";
            this._host.gTabs.RearLabel06.text = "Watch";
         }
         this._host.UpdateTabs();
         this._host.ChangeMenu();
         this._host.LoadTextFields(10);
         if (this._host.gamMode == 2)
         {
            this._host.fed = this._host.charFed[this._host.gamChar];
         }
         this._host.no_plays = this._host.no_wrestlers + this._host.no_refs;
         this._host.ConsistentRules();
         this._host.matchLegit = 1;
         this._host.oldWrestlerCount = this._host.no_wrestlers;
         this._host.oldRefCount = this._host.no_refs;
         this._host.ResetCast();
         if (this._host.gamMode == 2)
         {
            this._host.fed = this._host.charFed[this._host.gamChar];
         }
         this._host.no_plays = this._host.no_wrestlers + this._host.no_refs;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
         {
            if (this._host.gamMode == 2 && this._host.matchCast[this._host.cyc] > 0)
            {
               if (this._host.charFed[this._host.matchCast[this._host.cyc]] != this._host.fed || this._host.charVacant[this._host.matchCast[this._host.cyc]] > 0)
               {
                  this._host.matchCast[this._host.cyc] = 0;
               }
            }
            if (this._host.matchCast[this._host.cyc] == 0 || this._host.matchCast[this._host.cyc] == null)
            {
               trace("Filling empty casting slot " + this._host.cyc);
               this._host.its = 0;
               do
               {
                  this._host.v = this._host.Rnd(1, this._host.no_chars);
                  this._host.its += 1;
                  if (this._host.gamMode == 2 && this._host.its < 100)
                  {
                     this._host.v = this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])];
                  }
               }
               while (Boolean(this._host.FindInCast(this._host.v)) || this._host.gamMode == 2 && this._host.charVacant[this._host.v] > 0);

               this._host.matchCast[this._host.cyc] = this._host.v;
            }
            this._host.pChar[this._host.cyc] = this._host.matchCast[this._host.cyc];
         }
         this._host.matchStartPromo = this._host.promoLib[this._host.promoCategory][this._host.promoScript];
         this._host.nameBox = new Array();
         this._host.nameX = new Array();
         this._host.nameY = new Array();
         this._host.nameOldX = new Array();
         this._host.nameOldY = new Array();
         this._host.nameScale = new Array();
         if (this._host.no_wrestlers > 10)
         {
            this._host.spacing = 32;
            this._host.listX = 100;
            this._host.listY = 130;
            if (this._host.no_wrestlers <= 18)
            {
               this._host.spacing = 40;
               this._host.listY = 220 - this._host.spacing * 2;
            }
            if (this._host.no_wrestlers <= 15)
            {
               this._host.spacing = 40;
               this._host.listY = 210 - this._host.spacing * 1.5;
            }
            if (this._host.no_wrestlers <= 12)
            {
               this._host.spacing = 40;
               this._host.listY = 210 - this._host.spacing * 1;
            }
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_wrestlers; ++this._host.cyc)
            {
               this._host.nameX[this._host.cyc] = this._host.listX;
               this._host.nameY[this._host.cyc] = this._host.listY;
               this._host.listX += 200;
               if (this._host.listX > 600)
               {
                  this._host.listY += this._host.spacing;
                  this._host.listX = 100;
               }
            }
         }
         else
         {
            if (this._host.matchTeams > 0)
            {
               this._host.spacing = 50 - this._host.no_wrestlers;
               this._host.listY = 210 - this._host.spacing * 2;
               if (this._host.no_wrestlers <= 8)
               {
                  this._host.listY = 210 - this._host.spacing * 1.5;
               }
               if (this._host.no_wrestlers <= 6)
               {
                  this._host.listY = 210 - this._host.spacing * 1;
               }
               if (this._host.no_wrestlers <= 4)
               {
                  this._host.listY = 210 - this._host.spacing * 0.5;
               }
               if (this._host.no_wrestlers <= 2)
               {
                  this._host.listY = 210;
               }
               if (this._host.no_refs == 0)
               {
                  this._host.listY += 10;
               }
               this._host.listYA = this._host.listY;
               this._host.listYB = this._host.listY;
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_wrestlers; ++this._host.cyc)
               {
                  if (this._host.cyc <= int(this._host.no_wrestlers / 2))
                  {
                     this._host.nameX[this._host.cyc] = 300 - 160;
                     this._host.nameY[this._host.cyc] = this._host.listYA;
                     this._host.listYA += this._host.spacing;
                  }
                  else
                  {
                     this._host.nameX[this._host.cyc] = 300 + 160;
                     this._host.nameY[this._host.cyc] = this._host.listYB;
                     this._host.listYB += this._host.spacing;
                  }
               }
            }
            if (this._host.matchTeams <= 0 && this._host.no_wrestlers > 4)
            {
               this._host.spacing = 40;
               this._host.listX = 300 - 140;
               this._host.listY = 210 - this._host.spacing * 2;
               if (this._host.no_refs == 0)
               {
                  this._host.listY += 10;
               }
               if (this._host.no_wrestlers <= 8)
               {
                  this._host.listY = 210 - this._host.spacing * 1.5;
               }
               if (this._host.no_wrestlers <= 6)
               {
                  this._host.listY = 210 - this._host.spacing * 1;
               }
               if (this._host.no_wrestlers <= 4)
               {
                  this._host.listY = 210 - this._host.spacing * 0.5;
               }
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_wrestlers; ++this._host.cyc)
               {
                  this._host.nameX[this._host.cyc] = this._host.listX;
                  this._host.nameY[this._host.cyc] = this._host.listY;
                  this._host.listX += 280;
                  if (this._host.listX > 600)
                  {
                     this._host.listY += this._host.spacing;
                     this._host.listX = 300 - 140;
                  }
               }
            }
            if (this._host.matchTeams <= 0 && this._host.no_wrestlers == 4)
            {
               this._host.nameX[1] = 300 - 160;
               this._host.nameY[1] = 210 - 50;
               this._host.nameX[2] = 300 + 160;
               this._host.nameY[2] = 210 - 50;
               this._host.nameX[3] = 300 - 160;
               this._host.nameY[3] = 210 + 50;
               this._host.nameX[4] = 300 + 160;
               this._host.nameY[4] = 210 + 50;
            }
            if (this._host.matchTeams <= 0 && this._host.no_wrestlers == 3)
            {
               this._host.nameX[1] = 300 - 160;
               this._host.nameY[1] = 210 - 50;
               this._host.nameX[2] = 300 + 160;
               this._host.nameY[2] = 210 - 50;
               this._host.nameX[3] = 300;
               this._host.nameY[3] = 210 + 50;
            }
            if (this._host.no_wrestlers == 2)
            {
               this._host.nameX[1] = 300 - 160;
               this._host.nameY[1] = 210;
               this._host.nameX[2] = 300 + 160;
               this._host.nameY[2] = 210;
            }
         }
         if (this._host.no_refs == 1)
         {
            this._host.nameX[this._host.no_wrestlers + 1] = 300;
            this._host.nameY[this._host.no_wrestlers + 1] = 365;
         }
         if (this._host.no_refs == 2)
         {
            this._host.nameX[this._host.no_wrestlers + 1] = 300 - 130;
            this._host.nameY[this._host.no_wrestlers + 1] = 365;
            this._host.nameX[this._host.no_wrestlers + 2] = 300 + 130;
            this._host.nameY[this._host.no_wrestlers + 2] = 365;
         }
         if (this._host.screenPage == 2)
         {
            this._host.DrawMatchText();
         }
         this._host.no_names = this._host.no_plays;
         if (this._host.optGamepad > 0 && this._host.matchCastSlot > 0 && this._host.matchCastSlot <= this._host.no_names)
         {
            this._host.foc = this._host.matchCastSlot;
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_names; ++this._host.cyc)
         {
            this._host.nameBox[this._host.cyc] = new NameLine();
            this._host.addChild(this._host.nameBox[this._host.cyc]);
            this._host.nameBox[this._host.cyc].Name.text = this._host.charName[this._host.pChar[this._host.cyc]];
            this._host.ResizeTextfield(this._host.nameBox[this._host.cyc].Name, 0, 0, 14);
            if (this._host.optGamepad > 0 && this._host.foc == this._host.cyc)
            {
               this._host.nameBox[this._host.cyc].Name.textColor = 16777215;
            }
            if (this._host.no_wrestlers > 10)
            {
               this._host.nameScale[this._host.cyc] = 0.75;
            }
            else
            {
               this._host.nameScale[this._host.cyc] = 1;
            }
            this._host.nameBox[this._host.cyc].scaleX = this._host.nameScale[this._host.cyc] * this._host.resX;
            this._host.nameBox[this._host.cyc].scaleY = this._host.nameScale[this._host.cyc] * this._host.resY;
            this._host.nameBox[this._host.cyc].x = this._host.nameX[this._host.cyc];
            this._host.nameBox[this._host.cyc].y = this._host.nameY[this._host.cyc];
            this._host.nameOldX[this._host.cyc] = this._host.nameX[this._host.cyc];
            this._host.nameOldY[this._host.cyc] = this._host.nameY[this._host.cyc];
            if (this._host.screenPage != 2)
            {
               this._host.nameBox[this._host.cyc].visible = false;
            }
         }
         this._host.moveFoc = 0;
         this._host.oldStick = 0;
         this._host.gCash = new CashIcon();
         this._host.addChild(this._host.gCash);
         this._host.gCash.scaleX = this._host.resX;
         this._host.gCash.scaleY = this._host.resY;
         this._host.gCash.x = 548 * this._host.resX;
         this._host.gCash.y = 372 * this._host.resY;
         if (this._host.optTV > 0)
         {
            this._host.gCash.x -= 5;
            this._host.gCash.y -= 5;
         }
         this._host.gCash.visible = false;
         this._host.gPen = new PenCursor();
         this._host.addChild(this._host.gPen);
         this._host.gPen.scaleX = this._host.resX;
         this._host.gPen.scaleY = this._host.resY;
         this._host.gPen.x = this._host.mouseX;
         this._host.gPen.y = this._host.mouseY;
         if (this._host.gPen.x < this._host.screenWidth / 2)
         {
            this._host.gPen.scaleX = -1;
         }
         else
         {
            this._host.gPen.scaleX = 1;
         }
         if (this._host.optDevice >= 2 && this._host.optGamepad > 0)
         {
            this._host.gPen.visible = false;
         }
         this._host.sPage.play();
         this._host.addEventListener(Event.ENTER_FRAME, this._host.MatchSetupScreen);
      }

      public function frame12():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.camX = 0;
         this._host.camY = 0;
         this._host.gBackground = new Bitmap(new MenuBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.menuArrow[0] = new BackArrow();
         this._host.addChild(this._host.menuArrow[0]);
         this._host.menuArrow[0].scaleX = this._host.resX;
         this._host.menuArrow[0].scaleY = this._host.resY;
         this._host.menuArrow[0].x = 55 * this._host.resX;
         this._host.menuArrow[0].y = 45 * this._host.resY;
         this._host.ChangeColour(this._host.menuArrow[0], 1.25, 0.1, 0.1);
         this._host.menuArrow[0].alpha = 0.05;
         this._host.gSearchIcon = new SearchIcon();
         this._host.addChild(this._host.gSearchIcon);
         this._host.gSearchIcon.scaleX = this._host.resX;
         this._host.gSearchIcon.scaleY = this._host.resY;
         this._host.gSearchIcon.x = 121 * this._host.resX;
         this._host.gSearchIcon.y = 33 * this._host.resY;
         this._host.gAlphabet = new Alphabet();
         this._host.addChild(this._host.gAlphabet);
         this._host.gAlphabet.scaleX = this._host.resX;
         this._host.gAlphabet.scaleY = this._host.resY;
         this._host.gAlphabet.x = 342 * this._host.resX;
         this._host.gAlphabet.y = 58 * this._host.resY;
         this._host.LoadTextFields(100);
         this._host.searchCriteria = "A";
         this._host.oldCriteria = "";
         this._host.no_results = 0;
         this._host.searchResult = new Array();
         this._host.foc = 0;
         this._host.oldFoc = this._host.foc;
         this._host.searchChar = 0;
         this._host.addEventListener(Event.ENTER_FRAME, this._host.SearchScreen);
      }

      public function frame13():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.AdvanceDate();
         this._host.camX = 0;
         this._host.camY = 0;
         this._host.gBackground = new Bitmap(new ClassicBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.gLogo = new ClassicLogo();
         this._host.addChild(this._host.gLogo);
         this._host.gLogo.scaleX = this._host.resX;
         this._host.gLogo.scaleY = this._host.resY;
         this._host.gLogo.x = 300 * this._host.resX;
         this._host.gLogo.y = 245 * this._host.resY;
         this._host.LoadTextFields(1);
         this._host.scrollX = 900;
         this._host.addEventListener(Event.ENTER_FRAME, this._host.NewDateScreen);
      }

      public function frame14():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         if (Boolean(this._host.AdViable()) && this._host.adShowing == 0)
         {
            this._host.ShowAd(this._host.screenWidth - this._host.adWidth, this._host.screenHeight - this._host.adHeight, this._host.adWidth, this._host.adHeight);
         }
         this._host.screenLoaded = 0;
         this._host.foc = 1;
         this._host.oldFoc = this._host.foc;
         this._host.eStatFoc = 0;
         for (this._host.count = 0; this._host.count <= 10; this._host.eStatChange[this._host.count] = 0, ++this._host.count)
         {
         }
         this._host.LoadCamera();
         this._host.arena = this._host.scene.addChildFromFile("arenas/backstage/editor_bg.zf3d");
         this._host.arena.setPosition(-22, -29, 150);
         this._host.gArticle = new ReviewPage();
         this._host.addChild(this._host.gArticle);
         this._host.gArticle.scaleX = this._host.resX;
         this._host.gArticle.scaleY = this._host.resY;
         this._host.UpdateArticle();
         this._host.LoadTextFields(10);
         if (this._host.optTV > 0)
         {
            this._host.offsetX = -5;
            this._host.offsetY = 5;
         }
         else
         {
            this._host.offsetX = 0;
            this._host.offsetY = 0;
         }
         this._host.LoadProfile(this._host.eChar[this._host.foc][1], 370 + this._host.offsetX, 160 + this._host.offsetY, -1, 1, 1);
         this._host.MaskLoading(this._host.DescribeDate(this._host.gamDate, 0));
         this._host.addEventListener(Event.ENTER_FRAME, this._host.NewsScreen);
      }

      public function frame15():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.screenLoaded = 0;
         this._host.fed = this._host.charFed[this._host.gamChar];
         if (this._host.gamMode == 2)
         {
            this._host.fedBooker[this._host.fed] = this._host.gamChar;
         }
         this._host.RestoreArena();
         if (this._host.gamMode == 1)
         {
            this._host.BookDate(this._host.gamDate);
         }
         if (this._host.gamSchedule[this._host.gamDate] == 1)
         {
            this._host.no_segments = 7;
         }
         else
         {
            this._host.no_segments = 10;
         }
         this._host.camX = 0;
         this._host.camY = 0;
         this._host.gBackground = new Bitmap(new MenuBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.LoadCamera();
         this._host.arena = this._host.scene.addChildFromFile("arenas/backstage/menu_bg.zf3d");
         this._host.arena.setPosition(0, -20, 100);
         this._host.menuArrow[0] = new BackArrow();
         this._host.addChild(this._host.menuArrow[0]);
         this._host.menuArrow[0].scaleX = this._host.resX;
         this._host.menuArrow[0].scaleY = this._host.resY;
         this._host.menuArrow[0].x = 55 * this._host.resX;
         this._host.menuArrow[0].y = 45 * this._host.resY;
         this._host.ChangeColour(this._host.menuArrow[0], 1.25, 0.1, 0.1);
         this._host.menuArrow[0].alpha = 0.05;
         this._host.focChar = this._host.gamChar;
         this._host.focDate = this._host.gamDate;
         this._host.oldDate = -1;
         this._host.previewRules = 0;
         this._host.cDoubleClickTim = 0;
         this._host.scrollTX = 525 - this._host.GetMonth(this._host.focDate) * 220;
         if (this._host.scrollTX < -1935)
         {
            this._host.scrollTX = -1935;
         }
         if (this._host.scrollTX > 120)
         {
            this._host.scrollTX = 120;
         }
         this._host.scrollX = this._host.scrollTX;
         this._host.listX = this._host.scrollX;
         this._host.listY = 190;
         this._host.gMonth = new Array();
         for (this._host.month = 1; this._host.month <= 12; ++this._host.month)
         {
            this._host.gMonth[this._host.month] = new MonthBox();
            this._host.addChild(this._host.gMonth[this._host.month]);
            this._host.gMonth[this._host.month].scaleX = this._host.resX;
            this._host.gMonth[this._host.month].scaleY = this._host.resY;
            this._host.gMonth[this._host.month].x = this._host.listX * this._host.resX;
            this._host.gMonth[this._host.month].y = this._host.listY * this._host.resY;
            this._host.gMonth[this._host.month].Name.text = this._host.textMonth[this._host.month];
            this._host.gMonth[this._host.month].NameOutline.text = this._host.textMonth[this._host.month];
            for (this._host.week = 1; this._host.week <= 4; ++this._host.week)
            {
               if (this._host.week == 1)
               {
                  this._host.weekClip = this._host.gMonth[this._host.month].Week01;
               }
               if (this._host.week == 2)
               {
                  this._host.weekClip = this._host.gMonth[this._host.month].Week02;
               }
               if (this._host.week == 3)
               {
                  this._host.weekClip = this._host.gMonth[this._host.month].Week03;
               }
               if (this._host.week == 4)
               {
                  this._host.weekClip = this._host.gMonth[this._host.month].Week04;
               }
               this._host.date = this._host.GetDate(this._host.month, this._host.week);
               this._host.weekClip.gotoAndStop(this._host.gamSchedule[this._host.date] + 1);
            }
            this._host.listX += 220;
         }
         if (this._host.gamMode == 2)
         {
            this._host.gRatings = new StarRating();
            this._host.addChild(this._host.gRatings);
            this._host.gRatings.scaleX = this._host.resX;
            this._host.gRatings.scaleY = this._host.resY;
            this._host.gRatings.x = 300 * this._host.resX;
            this._host.gRatings.y = 147 * this._host.resY;
            this._host.gRatings.gotoAndStop(1);
            this._host.gRatings.visible = false;
         }
         this._host.gWarning = new WarningIcon();
         this._host.addChild(this._host.gWarning);
         this._host.gWarning.scaleX = this._host.resX;
         this._host.gWarning.scaleY = this._host.resY;
         this._host.gWarning.visible = false;
         if (this._host.optTV > 0)
         {
            this._host.offsetY = -5;
         }
         else
         {
            this._host.offsetY = 0;
         }
         this._host.n = 1;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = 300;
         this._host.menuY[this._host.n] = 365 + this._host.offsetY * 2;
         this._host.menuTitle[this._host.n] = ">>> Proceed >>>";
         if (this._host.gamMode == 2)
         {
            if (this._host.gamSchedule[this._host.gamDate] > 0)
            {
               this._host.menuTitle[1] = "Card";
            }
            this._host.n = 2;
            this._host.menuType[this._host.n] = 1;
            this._host.menuX[this._host.n] = 190;
            this._host.menuY[this._host.n] = 315 + this._host.offsetY;
            this._host.menuTitle[this._host.n] = "Edit Roster";
            this._host.n = 3;
            this._host.menuType[this._host.n] = 1;
            this._host.menuX[this._host.n] = 410;
            this._host.menuY[this._host.n] = 315 + this._host.offsetY;
            this._host.menuTitle[this._host.n] = "Hire Talent";
         }
         else
         {
            this._host.n = 2;
            this._host.menuType[this._host.n] = 1;
            this._host.menuX[this._host.n] = 190;
            this._host.menuY[this._host.n] = 315 + this._host.offsetY;
            this._host.menuTitle[this._host.n] = "Edit Character";
            this._host.n = 3;
            this._host.menuType[this._host.n] = 1;
            this._host.menuX[this._host.n] = 410;
            this._host.menuY[this._host.n] = 315 + this._host.offsetY;
            this._host.menuTitle[this._host.n] = "Training";
         }
         this._host.LoadMenuBoxes(this._host.n);
         this._host.LoadTextFields(this._host.menuTextCount + 10);
         this._host.foc = 1;
         this._host.oldFoc = this._host.foc;
         if (this._host.optTV > 0)
         {
            this._host.offsetY = 5;
         }
         else
         {
            this._host.offsetY = 0;
         }
         if (this._host.gamMode == 1)
         {
            this._host.LoadProfile(this._host.gamChar, 375, 28 + this._host.offsetY, 1, 1, 1);
         }
         if (this._host.optTV > 0)
         {
            this._host.offsetX = -10;
         }
         else
         {
            this._host.offsetX = 0;
         }
         if (this._host.gamMode == 2)
         {
            this._host.LoadProfile(this._host.gamChar, 375 + this._host.offsetX, 28 + this._host.offsetY, 2, 1, 0);
         }
         this._host.MaskLoading("");
         this._host.addEventListener(Event.ENTER_FRAME, this._host.CalendarScreen);
      }

      public function frame16():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         if (Boolean(this._host.AdViable()) && this._host.adShowing == 0)
         {
            this._host.ShowAd(this._host.screenWidth - this._host.adWidth, this._host.screenHeight - this._host.adHeight, this._host.adWidth, this._host.adHeight);
         }
         this._host.foc = 1;
         this._host.oldFoc = this._host.foc;
         this._host.eStatFoc = 0;
         for (this._host.count = 0; this._host.count <= 10; this._host.eStatChange[this._host.count] = 0, ++this._host.count)
         {
         }
         this._host.gArticle = new ReviewPage();
         this._host.addChild(this._host.gArticle);
         this._host.gArticle.scaleX = this._host.resX;
         this._host.gArticle.scaleY = this._host.resY;
         this._host.UpdateArticle();
         this._host.gPhoto = new Bitmap(this._host.gScreenPortion);
         this._host.addChild(this._host.gPhoto);
         this._host.gPhoto.scaleX = this._host.screenWidth / this._host.screenDeviceWidth;
         this._host.gPhoto.scaleY = this._host.screenHeight / this._host.screenDeviceHeight;
         this._host.gPhoto.scaleX *= 0.45;
         this._host.gPhoto.scaleY *= 0.45;
         this._host.gPhoto.x = 28 * this._host.resX;
         this._host.gPhoto.y = 135 * this._host.resY;
         this._host.gRatings = null;
         if (this._host.gamMode == 2 && this._host.gamMeetings > 0 && this._host.matchRated > 0)
         {
            this._host.gRatings = new StarRating();
            this._host.addChild(this._host.gRatings);
            this._host.gRatings.scaleX = this._host.resX;
            this._host.gRatings.scaleY = this._host.resY;
            this._host.gRatings.x = 152 * this._host.resX;
            this._host.gRatings.y = 251 * this._host.resY;
            if (this._host.optTV > 0)
            {
               this._host.gRatings.y -= 12;
            }
            this._host.gRatings.gotoAndStop(this._host.GetMatchRating(this._host.entTotal));
         }
         this._host.LoadTextFields(10);
         this._host.offsetX = 0;
         this._host.offsetY = 0;
         this._host.LoadProfile(this._host.eChar[this._host.foc][1], 370 + this._host.offsetX, 160 + this._host.offsetY, -1, 0, 1);
         this._host.sPage.play();
         this._host.addEventListener(Event.ENTER_FRAME, this._host.ReviewScreen);
      }

      public function frame17():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.adShown = 0;
         if (this._host.AdViable())
         {
            this._host.PrepareInterstitial();
         }
         this._host.camX = 0;
         this._host.camY = 0;
         this._host.gBackground = new Bitmap(new ClassicBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.foc = 0;
         this._host.fed = this._host.charFed[this._host.gamChar];
         this._host.CalculateFinances();
         if (this._host.gamMode == 2)
         {
            this._host.gFinances = new BookingFinances();
         }
         else
         {
            this._host.gFinances = new CareerFinances();
         }
         this._host.addChild(this._host.gFinances);
         this._host.gFinances.scaleX = 1.23 * this._host.resX;
         this._host.gFinances.scaleY = 1.23 * this._host.resY;
         this._host.gFinances.x = 300 * this._host.resX;
         this._host.gFinances.y = 213 * this._host.resY;
         if (this._host.optTV > 0)
         {
            this._host.gFinances.y -= 5;
         }
         this._host.gFinances.Promotion.gotoAndStop(this._host.fed);
         this._host.gFinances.Dateline.text = this._host.DescribeDate(this._host.gamDate, 0);
         this._host.gFinances.EventName.text = this._host.textEvent[this._host.gamSchedule[this._host.gamDate]];
         if (this._host.fed == 7 && this._host.gamSchedule[this._host.gamDate] == 1)
         {
            this._host.gFinances.EventName.text = "Training Session";
         }
         this._host.UpdateFinances();
         this._host.LoadTextFields(0);
         this._host.addEventListener(Event.ENTER_FRAME, this._host.FinanceScreen);
      }

      public function frame18():*
      {
         this._host.stop();
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.camX = 0;
         this._host.camY = 0;
         this._host.gBackground = new Bitmap(new TVBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.fed = this._host.charFed[this._host.gamChar];
         this._host.UpdateTVListings();
         this._host.RankTVShows();
         this._host.listX = 300;
         this._host.listY = 58;
         this._host.spacing = 31;
         for (this._host.cyc = 1; this._host.cyc <= 10; ++this._host.cyc)
         {
            this._host.gChart[this._host.cyc] = new TVListing();
            this._host.addChild(this._host.gChart[this._host.cyc]);
            this._host.gChart[this._host.cyc].scaleX = this._host.resX;
            this._host.gChart[this._host.cyc].scaleY = this._host.resY;
            this._host.gChart[this._host.cyc].x = this._host.listX * this._host.resX;
            this._host.gChart[this._host.cyc].y = this._host.listY * this._host.resY;
            this._host.gChart[this._host.cyc].Rank.text = this._host.cyc + ".";
            this._host.gChart[this._host.cyc].Name.text = this._host.showName[this._host.chartShow[this._host.cyc]];
            if (this._host.chartShow[this._host.cyc] == this._host.fed)
            {
               this._host.gChart[this._host.cyc].Name.textColor = 16772608;
            }
            this._host.gChart[this._host.cyc].Score.text = this._host.showPop[this._host.chartShow[this._host.cyc]] + "%";
            if (this._host.chartShow[this._host.cyc] == this._host.fed)
            {
               if (this._host.fedPop[this._host.fed] > this._host.fedOldPop[this._host.fed])
               {
                  this._host.gChart[this._host.cyc].Score.textColor = 65280;
               }
               if (this._host.fedPop[this._host.fed] < this._host.fedOldPop[this._host.fed])
               {
                  this._host.gChart[this._host.cyc].Score.textColor = 16711680;
               }
            }
            this._host.gChart[this._host.cyc].Status.gotoAndStop(3);
            if (this._host.showRanked[this._host.chartShow[this._host.cyc]] > this._host.showOldRank[this._host.chartShow[this._host.cyc]])
            {
               this._host.gChart[this._host.cyc].Status.gotoAndStop(2);
            }
            if (this._host.showRanked[this._host.chartShow[this._host.cyc]] < this._host.showOldRank[this._host.chartShow[this._host.cyc]])
            {
               this._host.gChart[this._host.cyc].Status.gotoAndStop(4);
            }
            if (this._host.showOldRank[this._host.chartShow[this._host.cyc]] > 10 || this._host.showOldRank[this._host.chartShow[this._host.cyc]] < 1)
            {
               this._host.gChart[this._host.cyc].Status.gotoAndStop(1);
            }
            this._host.gChart[this._host.cyc].visible = false;
            this._host.listY += this._host.spacing;
         }
         this._host.foc = 10;
         this._host.showTim = 10;
         this._host.LoadTextFields(0);
         this._host.addEventListener(Event.ENTER_FRAME, this._host.ChartsScreen);
      }

      public function frame19():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.stage.frameRate = this._host.optFrameRate;
         if (this._host.AdViable())
         {
            if (this._host.adRequest == 0)
            {
               if (this._host.gamMode > 0 && this._host.adShowing == 0)
               {
                  if (this._host.optEntrances > 0 || this._host.matchStartPromo > 0)
                  {
                     this._host.ShowAd(this._host.screenWidth - this._host.adWidth, 0, this._host.adWidth, this._host.adHeight);
                  }
               }
               if (this._host.gamMode != 1)
               {
                  this._host.PrepareInterstitial();
               }
            }
            if (this._host.adRequest < 0)
            {
               this._host.DisplayInterstitial(1);
            }
            if (this._host.adRequest > 0)
            {
               if (this._host.matchStartPromo < 90 || this._host.matchStartPromo >= 100)
               {
                  this._host.DisplayVideoAd();
               }
            }
         }
         this._host.screenLoaded = 0;
         this._host.ResetMatch();
         this._host.gLoading = new MatchLoader();
         this._host.addChild(this._host.gLoading);
         this._host.gLoading.scaleX = this._host.resX;
         this._host.gLoading.scaleY = this._host.resY;
         this._host.UpdateLoadingDescription();
         this._host.chTheme.stop();
         this._host.chThemePlaying = 0;
         this._host.LoadAtmos();
         this._host.LoadCamera();
         this._host.LoadArena();
         this._host.AddExtras();
         this._host.LoadPlayers();
         this._host.AssignControls();
         if (this._host.matchPlayer > 0 && this._host.camDefaultFoc > 0)
         {
            this._host.camDefaultFoc = this._host.matchPlayer;
         }
         if (this._host.matchPlayer == 0)
         {
            this._host.camDefaultFoc = 0;
         }
         if (this._host.no_items > 0)
         {
            this._host.LoadItems();
         }
         if (this._host.no_weaps > 0)
         {
            this._host.LoadWeapons();
         }
         if (this._host.optControl > 0 && this._host.optDevice >= 2 && this._host.optGamepad <= 0)
         {
            this._host.LoadVirtualControls();
         }
         this._host.keyMessageTim = 0;
         this._host.gKey[1] = null;
         if (this._host.optDevice <= 1 || this._host.optGamepad > 0)
         {
            if (this._host.optControl > 0 && this._host.optMultiplayer <= 0 && this._host.optKeyPrompts > 0)
            {
               this._host.LoadKeyPrompts();
            }
         }
         if (this._host.optMeters > 0)
         {
            if (this._host.optTV > 0)
            {
               this._host.offsetX = 10;
               this._host.offsetY = 8;
            }
            else
            {
               this._host.offsetX = 0;
               this._host.offsetY = 0;
            }
            if (this._host.matchPlayer > 0)
            {
               this._host.LoadHealthMeter(1, this._host.matchPlayer, 20 + this._host.offsetX, 25 + this._host.offsetY);
               if (this._host.matchPlayer == 1)
               {
                  this._host.LoadHealthMeter(2, 2, 580 - this._host.offsetX, 25 + this._host.offsetY);
               }
               else
               {
                  this._host.LoadHealthMeter(2, 1, 580 - this._host.offsetX, 25 + this._host.offsetY);
               }
            }
            else
            {
               this._host.LoadHealthMeter(1, 1, 20 + this._host.offsetX, 25 + this._host.offsetY);
               this._host.LoadHealthMeter(2, 2, 580 - this._host.offsetX, 25 + this._host.offsetY);
            }
         }
         this._host.matchRated = 0;
         if (this._host.gamMode == 2 && this._host.matchLegit > 0 && this._host.gamTutorial == 0)
         {
            this._host.matchRated = 1;
         }
         if (this._host.matchRated > 0)
         {
            this._host.InitialRatings();
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 13)
         {
            this._host.gNameplate[this._host.cyc] = new FistIcon();
            this._host.addChild(this._host.gNameplate[this._host.cyc]);
            this._host.gNameplate[this._host.cyc].scaleX = this._host.resX;
            this._host.gNameplate[this._host.cyc].scaleY = this._host.resY;
            this._host.gNameplate[this._host.cyc].gotoAndStop(this._host.cyc);
            this._host.gNameplate[this._host.cyc].visible = false;
            ++this._host.cyc;
         }
         this._host.comTim = 0;
         this._host.gSkip = null;
         if (this._host.optEntrances > 0 && this._host.optDevice >= 2 && this._host.optGamepad <= 0)
         {
            this._host.gSkip = new SkipIcon();
            this._host.addChild(this._host.gSkip);
            this._host.gSkip.scaleX = this._host.resX;
            this._host.gSkip.scaleY = this._host.resY;
            this._host.gSkip.x = 540 * this._host.resX;
            this._host.gSkip.y = 345 * this._host.resY;
            this._host.gSkip.alpha = 0;
         }
         this._host.LoadSpeechBubble();
         this._host.gBlackout = new Blackout();
         this._host.addChild(this._host.gBlackout);
         this._host.gBlackout.scaleX = this._host.resX;
         this._host.gBlackout.scaleY = this._host.resY;
         this._host.gBlackout.visible = false;
         this._host.screenPage = 1;
         this._host.foc = 1;
         this._host.oldFoc = this._host.foc;
         this._host.ChangeMenu();
         this._host.cyc = 1;
         while (this._host.cyc <= this._host.no_boxes)
         {
            this._host.menuActive[this._host.cyc] = -1;
            this._host.menuBox[this._host.cyc].visible = false;
            ++this._host.cyc;
         }
         this._host.LoadTextFields(10);
         this._host.setChildIndex(this._host.gLoading, this._host.numChildren - 1);
         this._host.stage.focus = this._host.stage;
         this._host.addEventListener(Event.ENTER_FRAME, this._host.GameScreen);
      }

      public function frame20():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         if (this._host.gamMode > 0 && this._host.screenAgenda == 3)
         {
            this._host.GenerateCareer();
         }
         this._host.screenLoaded = 0;
         this._host.gLoading = new MatchLoader();
         this._host.addChild(this._host.gLoading);
         this._host.gLoading.scaleX = this._host.resX;
         this._host.gLoading.scaleY = this._host.resY;
         this._host.UpdateLoadingDescription();
         this._host.LoadCamera();
         this._host.MeasureBlocks();
         this._host.MeasureCorners();
         this._host.MeasureRopes();
         this._host.arena = this._host.scene.addChildFromFile("arenas/backstage/editor_bg.zf3d");
         this._host.arena.setPosition(0, -20, 100);
         this._host.CopyCharacter(this._host.editChar, 0);
         this._host.charFed[0] = this._host.charFed[this._host.editChar];
         this._host.CopyCharacter(this._host.editChar, this._host.no_chars + 1);
         this._host.charFed[this._host.no_chars + 1] = this._host.charFed[this._host.editChar];
         this._host.no_plays = 2;
         this._host.pChar[1] = this._host.editChar;
         this._host.pChar[2] = this._host.Rnd(1, this._host.no_chars);
         this._host.LoadPlayers();
         this._host.oldCostume = this._host.pCostume[1];
         this._host.editMould = this._host.charBuild[this._host.editChar];
         this._host.limbFoc = 3;
         this._host.limbOldFoc = this._host.limbFoc;
         for (this._host.cyc = 0; this._host.cyc <= 3; ++this._host.cyc)
         {
            this._host.menuArrow[this._host.cyc] = new BackArrow();
            this._host.addChild(this._host.menuArrow[this._host.cyc]);
            this._host.menuArrow[this._host.cyc].scaleX = this._host.resX;
            this._host.menuArrow[this._host.cyc].scaleY = this._host.resY;
         }
         this._host.n = 0;
         this._host.menuArrow[this._host.n].x = 55 * this._host.resX;
         this._host.menuArrow[this._host.n].y = 45 * this._host.resY;
         this._host.ChangeColour(this._host.menuArrow[this._host.n], 1.25, 0.1, 0.1);
         this._host.n = 1;
         this._host.menuArrow[this._host.n].x = 295 * this._host.resX;
         this._host.menuArrow[this._host.n].y = 170 * this._host.resY;
         this._host.menuArrow[this._host.n].rotation = -140;
         this._host.ChangeColour(this._host.menuArrow[this._host.n], 0.1, 1.25, 0.1);
         this._host.n = 2;
         this._host.menuArrow[this._host.n].x = 565 * this._host.resX;
         this._host.menuArrow[this._host.n].y = 150 * this._host.resY;
         this._host.menuArrow[this._host.n].rotation = 40;
         this._host.ChangeColour(this._host.menuArrow[this._host.n], 0.25, 0.25, 1.25);
         this._host.n = 3;
         this._host.menuArrow[this._host.n].x = 425 * this._host.resX;
         this._host.menuArrow[this._host.n].y = 255 * this._host.resY;
         this._host.menuArrow[this._host.n].rotation = -90;
         this._host.ChangeColour(this._host.menuArrow[this._host.n], 1.25, 1, 0.5);
         for (this._host.cyc = 0; this._host.cyc <= 3; ++this._host.cyc)
         {
            if (this._host.cyc > 0)
            {
               this._host.menuArrow[this._host.cyc].alpha = 0;
            }
            else
            {
               this._host.menuArrow[this._host.cyc].alpha = 0.05;
            }
         }
         this._host.gCash = new CashIcon();
         this._host.addChild(this._host.gCash);
         this._host.gCash.scaleX = this._host.resX;
         this._host.gCash.scaleY = this._host.resY;
         this._host.gCash.x = 52 * this._host.resX;
         this._host.gCash.y = 372 * this._host.resY;
         if (this._host.optTV > 0)
         {
            this._host.gCash.x += 5;
            this._host.gCash.y -= 5;
         }
         this._host.gCash.visible = false;
         this._host.screenPage = 0;
         this._host.foc = 1;
         this._host.oldFoc = this._host.foc;
         if (this._host.screenAgenda == 4)
         {
            this._host.screenPage = 160;
            this._host.foc = this._host.matchCastSlot + 1;
            this._host.screenAgenda = 1;
         }
         if (this._host.editReload > 0)
         {
            this._host.screenPage = 110;
            this._host.foc = 6;
            this._host.editReload = 0;
         }
         this._host.ChangeMenu();
         this._host.limbMap = new Array(0, 18, 3, 2, 8, 11, 9, 12, 1, 5);
         this._host.LoadTextFields(10);
         this._host.listX = 430;
         if (this._host.optTV > 0)
         {
            this._host.listX -= 5;
         }
         this._host.menuSlider = new Array();
         this._host.menuSlider[1] = new SliderR();
         this._host.addChild(this._host.menuSlider[1]);
         this._host.menuSlider[1].x = this._host.listX * this._host.resX;
         this._host.menuSlider[1].y = 45 * this._host.resY;
         this._host.menuSlider[2] = new SliderG();
         this._host.addChild(this._host.menuSlider[2]);
         this._host.menuSlider[2].x = this._host.listX * this._host.resX;
         this._host.menuSlider[2].y = 90 * this._host.resY;
         this._host.menuSlider[3] = new SliderB();
         this._host.addChild(this._host.menuSlider[3]);
         this._host.menuSlider[3].x = this._host.listX * this._host.resX;
         this._host.menuSlider[3].y = 135 * this._host.resY;
         for (this._host.count = 1; this._host.count <= 3; ++this._host.count)
         {
            this._host.menuSlider[this._host.count].scaleX = this._host.resX;
            this._host.menuSlider[this._host.count].scaleY = this._host.resY;
            this._host.menuSlider[this._host.count].visible = false;
         }
         if (this._host.NameOutline == null)
         {
            this._host.NameOutline = new TextField();
            this._host.NameOutline.type = TextFieldType.DYNAMIC;
            this._host.NameOutline.width = 200;
            this._host.NameOutline.height = 30;
            this._host.NameOutline.selectable = false;
            this._host.NameOutline.textColor = 0;
         }
         if (this._host.NameOutline.parent != this._host)
         {
            this._host.addChild(this._host.NameOutline);
         }
         if (this._host.NameBox == null)
         {
            this._host.NameBox = new TextField();
            this._host.NameBox.type = TextFieldType.INPUT;
            this._host.NameBox.width = 200;
            this._host.NameBox.height = 30;
            this._host.NameBox.maxChars = 24;
            this._host.NameBox.textColor = 16777215;
         }
         if (this._host.NameBox.parent != this._host)
         {
            this._host.addChild(this._host.NameBox);
         }
         this._host.NameBox.scaleX = this._host.resX;
         this._host.NameBox.scaleY = this._host.resY;
         this._host.NameOutline.scaleX = this._host.resX;
         this._host.NameOutline.scaleY = this._host.resY;
         this._host.NameBox.x = 393 * this._host.resX;
         this._host.NameBox.y = 35 * this._host.resY;
         if (this._host.optTV > 0)
         {
            this._host.NameBox.x -= 10;
         }
         this._host.NameOutline.x = this._host.NameBox.x + 1;
         this._host.NameOutline.y = this._host.NameBox.y + 1;
         this._host.NameBox.embedFonts = true;
         this._host.NameOutline.embedFonts = true;
         if (this._host.optOutline == 0)
         {
            this._host.NameOutline.visible = false;
         }
         if (this._host.optTextInput == 2)
         {
            this._host.textInputField = new StageText();
            this._host.textInputField.stage = this._host.stage;
            this._host.textInputField.viewPort = new Rectangle(this._host.NameBox.x, this._host.NameBox.y - 50 - 20 * this._host.resY, 200, 40 * this._host.resY);
            this._host.textInput = this._host.charName[this._host.editChar];
            this._host.textInputField.text = this._host.textInput;
            this._host.textInputField.visible = false;
         }
         this._host.setChildIndex(this._host.gLoading, this._host.numChildren - 1);
         this._host.addEventListener(Event.ENTER_FRAME, this._host.EditScreen);
      }

      public function frame21():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.screenLoaded = 0;
         this._host.gLoading = new MatchLoader();
         this._host.addChild(this._host.gLoading);
         this._host.gLoading.scaleX = this._host.resX;
         this._host.gLoading.scaleY = this._host.resY;
         this._host.UpdateLoadingDescription();
         this._host.arenaShape = -2;
         this._host.ringShape = 0;
         this._host.LoadCamera();
         this._host.LoadArena();
         this._host.no_plays = 2;
         if (this._host.gamMode == 1)
         {
            this._host.editChar = this._host.gamChar;
         }
         this._host.pChar[1] = this._host.editChar;
         this._host.pChar[2] = this._host.fedBooker[this._host.charFed[this._host.editChar]];
         if (this._host.charRelationship[this._host.editChar][2] > 0)
         {
            this._host.pChar[2] = this._host.charRelationship[this._host.editChar][2];
         }
         if (this._host.charRelationship[this._host.editChar][1] > 0)
         {
            this._host.pChar[2] = this._host.charRelationship[this._host.editChar][1];
         }
         for (this._host.cyc = 0; this._host.cyc <= this._host.no_builds; this._host.pMould[this._host.cyc] = 0, ++this._host.cyc)
         {
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
         {
            this._host.LoadPlayer(this._host.cyc);
            if (this._host.cyc == 1)
            {
               this._host.pX[this._host.cyc] = 120;
               this._host.pZ[this._host.cyc] = 20;
               this._host.pY[this._host.cyc] = this._host.arenaGround;
            }
            if (this._host.cyc == 2)
            {
               this._host.angle = this._host.Rnd(270, 360);
               this._host.range = 50;
               this._host.pX[this._host.cyc] = this._host.pX[1] + this._host.AdvanceX(this._host.angle, this._host.range);
               this._host.pZ[this._host.cyc] = this._host.pZ[1] + this._host.AdvanceZ(this._host.angle, this._host.range);
               this._host.pY[this._host.cyc] = this._host.arenaGround;
               if (this._host.pChar[2] == this._host.pChar[1])
               {
                  this._host.pY[this._host.cyc] = -1000;
               }
            }
            this._host.pGround[this._host.cyc] = this._host.pY[this._host.cyc];
            this._host.pActive[this._host.cyc] = 100;
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
         {
            if (this._host.cyc == 1)
            {
               this._host.v = 2;
            }
            else
            {
               this._host.v = 1;
            }
            if (this._host.pAnim[this._host.cyc] == 0)
            {
               this._host.pA[this._host.cyc] = this._host.LookAngle(this._host.pX[this._host.cyc], this._host.pZ[this._host.cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
            }
            this._host.pTA[this._host.cyc] = this._host.pA[this._host.cyc];
         }
         this._host.camX = 0;
         this._host.camZ = this._host.Rnd(-100, 0);
         this._host.camY = this._host.Rnd(5, 100);
         this._host.camFocX = (this._host.pX[1] + this._host.pX[2]) / 2;
         this._host.camFocZ = (this._host.pZ[1] + this._host.pZ[2]) / 2;
         this._host.camFocY = 20;
         this._host.menuArrow[0] = new BackArrow();
         this._host.addChild(this._host.menuArrow[0]);
         this._host.menuArrow[0].scaleX = this._host.resX;
         this._host.menuArrow[0].scaleY = this._host.resY;
         this._host.menuArrow[0].x = 55 * this._host.resX;
         this._host.menuArrow[0].y = 45 * this._host.resY;
         this._host.ChangeColour(this._host.menuArrow[0], 1.25, 0.1, 0.1);
         this._host.menuArrow[0].alpha = 0;
         this._host.listX = 300;
         this._host.listY = 100;
         this._host.spacing = 40;
         this._host.n = 2;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Strength";
         this._host.listY += this._host.spacing;
         this._host.n = 3;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Skill";
         this._host.listY += this._host.spacing;
         this._host.n = 4;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Agility";
         this._host.listY += this._host.spacing;
         this._host.n = 5;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Stamina";
         this._host.listY += this._host.spacing;
         this._host.n = 6;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Toughness";
         this._host.listY += this._host.spacing + 10;
         this._host.n = 7;
         this._host.menuType[this._host.n] = 1;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Sparring";
         this._host.listY += this._host.spacing + 10;
         this._host.n = 1;
         this._host.menuType[this._host.n] = 3;
         this._host.menuX[this._host.n] = this._host.listX;
         this._host.menuY[this._host.n] = this._host.listY;
         this._host.menuTitle[this._host.n] = "Input";
         this._host.LoadMenuBoxes(7);
         this._host.cyc = 1;
         while (this._host.cyc <= this._host.no_boxes)
         {
            this._host.menuActive[this._host.cyc] = -1;
            this._host.menuBox[this._host.cyc].visible = false;
            ++this._host.cyc;
         }
         this._host.LoadTextFields(10);
         this._host.gInfo = new InfoIcon();
         this._host.addChild(this._host.gInfo);
         this._host.gInfo.scaleX = this._host.resX;
         this._host.gInfo.scaleY = this._host.resY;
         this._host.gInfo.x = 545 * this._host.resX;
         this._host.gInfo.y = 50 * this._host.resY;
         this._host.gInfo.alpha = 0;
         this._host.negInfo = this._host.editChar;
         this._host.LoadProfile(this._host.negInfo, 275, 15, 0, 0, 0);
         this._host.gProfile.visible = false;
         this._host.gTrainMeter = new TrainingMeter();
         this._host.addChild(this._host.gTrainMeter);
         this._host.gTrainMeter.scaleX = this._host.resX;
         this._host.gTrainMeter.scaleY = this._host.resY;
         this._host.gTrainMeter.x = 130 * this._host.resX;
         this._host.gTrainMeter.y = 361 * this._host.resY;
         if (this._host.optTV > 0)
         {
            this._host.gTrainMeter.y -= 5;
            this._host.gTrainMeter.scaleX *= 0.9;
         }
         this._host.gTrainMeter.visible = false;
         this._host.foc = 2;
         this._host.oldFoc = this._host.foc;
         this._host.matchPromo = 0;
         this._host.screenPage = 0;
         this._host.trainState = 0;
         this._host.trainProgress = 0;
         this._host.trainExpect = 0;
         this._host.trainInput = 0;
         this._host.trainOldInput = 0;
         this._host.LoadSpeechBubble();
         this._host.setChildIndex(this._host.gLoading, this._host.numChildren - 1);
         this._host.addEventListener(Event.ENTER_FRAME, this._host.TrainingScreen);
      }

      public function frame22():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         if (Boolean(this._host.AdViable()) && this._host.adShowing == 0)
         {
            this._host.ShowAd(this._host.screenWidth - this._host.adWidth, 0, this._host.adWidth, this._host.adHeight);
         }
         if (this._host.gamMode == 2)
         {
            this._host.PrepareBookingTopic();
         }
         else
         {
            this._host.PrepareTopic();
         }
         this._host.PrepareMeeting();
         this._host.gInfo = new InfoIcon();
         this._host.addChild(this._host.gInfo);
         this._host.gInfo.scaleX = this._host.resX;
         this._host.gInfo.scaleY = this._host.resY;
         this._host.gInfo.x = 545 * this._host.resX;
         this._host.gInfo.y = 50 * this._host.resY;
         this._host.gInfo.alpha = 0;
         this._host.LoadProfile(this._host.negInfo, 275 - 30, 15, 0, 0, 1);
         this._host.gProfile.visible = false;
         this._host.gContract.visible = false;
         if (this._host.gamMode == 1)
         {
            this._host.negPayOff = this._host.charWorth[this._host.gamChar] * (0.5 + Math.random());
            if (this._host.fed == 7)
            {
               this._host.negPayOff /= 2;
            }
            if (this._host.negTopic == 18 || this._host.negTopic == 19 || this._host.negTopic == 34 || this._host.negTopic == 50)
            {
               this._host.negPayOff *= 2;
            }
         }
         if (this._host.gamMode == 2)
         {
            this._host.negPayOff = this._host.charWorth[this._host.negChar] * (0.5 + Math.random());
            if (this._host.charFed[this._host.negChar] == 7)
            {
               this._host.negPayOff /= 2;
            }
            if (this._host.negTopic == 2)
            {
               this._host.negPayOff = this._host.CountWages(this._host.fed) * 2;
            }
            if (this._host.negTopic == 21)
            {
               this._host.negPayOff /= 2;
            }
            if (this._host.negTopic == 34 || this._host.negTopic == 43 || this._host.negTopic == 44 || this._host.negTopic == 50 || this._host.negTopic == 250)
            {
               this._host.negPayOff = this._host.fedPop[this._host.fed] * this._host.fedPop[this._host.fed] * (this._host.fedPop[this._host.fed] / 10);
               this._host.negPayOff *= 0.25 + Math.random();
            }
            if (this._host.negTopic == 35)
            {
               this._host.negPayOff /= 2;
            }
            if (this._host.negTopic == 1001)
            {
               this._host.negPayOff = this._host.charSalary[this._host.negChar] * this._host.charContract[this._host.negChar];
               if (this._host.negPayOff < this._host.charWorth[this._host.negChar] * this._host.charContract[this._host.negChar])
               {
                  this._host.negPayOff = this._host.charWorth[this._host.negChar] * this._host.charContract[this._host.negChar];
               }
            }
         }
         this._host.negPayOff = this._host.RoundOff(this._host.negPayOff, 100);
         this._host.addEventListener(Event.ENTER_FRAME, this._host.MeetingScreen);
      }

      public function frame23():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         if (Boolean(this._host.AdViable()) && this._host.adShowing == 0)
         {
            this._host.ShowAd(this._host.screenWidth - this._host.adWidth, 0, this._host.adWidth, this._host.adHeight);
         }
         if (this._host.gamMode == 2)
         {
            this._host.BookingContractContext();
         }
         else
         {
            this._host.ContractContext();
         }
         this._host.PrepareMeeting();
         if (this._host.gamMode == 2)
         {
            this._host.PrepareBookingContract();
         }
         else
         {
            this._host.PrepareContract();
         }
         this._host.menuArrow[0] = new BackArrow();
         this._host.addChild(this._host.menuArrow[0]);
         this._host.menuArrow[0].scaleX = this._host.resX;
         this._host.menuArrow[0].scaleY = this._host.resY;
         this._host.menuArrow[0].x = 55 * this._host.resX;
         this._host.menuArrow[0].y = 45 * this._host.resY;
         this._host.ChangeColour(this._host.menuArrow[0], 1.25, 0.1, 0.1);
         this._host.menuArrow[0].alpha = 0;
         this._host.gContractPage = new ContractPage();
         this._host.addChild(this._host.gContractPage);
         this._host.gContractPage.scaleX = this._host.resX;
         this._host.gContractPage.scaleY = this._host.resY;
         this._host.gContractPage.x = 300 * this._host.resX;
         this._host.gContractPage.y = 248 * this._host.resY;
         if (this._host.optTV > 0)
         {
            this._host.gContractPage.y -= 10;
         }
         this._host.gContractPage.visible = false;
         this._host.gContractPage.PayOffTitle.selectable = false;
         this._host.gContractPage.PayOffSum.selectable = false;
         this._host.gContractPage.SalaryTitle.selectable = false;
         this._host.gContractPage.SalarySum.selectable = false;
         this._host.gContractPage.ContractTitle.selectable = false;
         this._host.gContractPage.ContractSum.selectable = false;
         this._host.gContractPage.CreativeTitle.selectable = false;
         this._host.gContractPage.PerformTitle.selectable = false;
         this._host.gContractPage.HealthTitle.selectable = false;
         this._host.gContractPage.Signature.selectable = false;
         this._host.gInfo = new InfoIcon();
         this._host.addChild(this._host.gInfo);
         this._host.gInfo.scaleX = this._host.resX;
         this._host.gInfo.scaleY = this._host.resY;
         this._host.gInfo.x = 545 * this._host.resX;
         this._host.gInfo.y = 50 * this._host.resY;
         this._host.gInfo.alpha = 0;
         this._host.negInfo = this._host.negChar;
         this._host.LoadProfile(this._host.negInfo, 275 - 30, 15, 0, 0, 1);
         this._host.gProfile.visible = false;
         this._host.gContract.visible = false;
         this._host.gPen = new PenCursor();
         this._host.addChild(this._host.gPen);
         this._host.gPen.scaleX = this._host.resX;
         this._host.gPen.scaleY = this._host.resY;
         this._host.gPen.x = 371 * this._host.resX;
         this._host.gPen.y = 330 * this._host.resY;
         this._host.gPen.visible = false;
         if (this._host.optGamepad > 0)
         {
            this._host.foc = 7;
         }
         else
         {
            this._host.foc = 1;
         }
         this._host.oldFoc = this._host.foc;
         this._host.addEventListener(Event.ENTER_FRAME, this._host.ContractScreen);
      }

      public function frame24():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         if (Boolean(this._host.AdViable()) && this._host.adShowing == 0)
         {
            this._host.ShowAd(this._host.screenWidth - this._host.adWidth, 0, this._host.adWidth, this._host.adHeight);
         }
         this._host.negTopic = 1;
         this._host.PrepareMeeting();
         this._host.negMatch = 2;
         this._host.negGimmick = 0;
         this._host.negChances = this._host.Rnd(0, 6);
         this._host.menuArrow[0] = new BackArrow();
         this._host.addChild(this._host.menuArrow[0]);
         this._host.menuArrow[0].scaleX = this._host.resX;
         this._host.menuArrow[0].scaleY = this._host.resY;
         this._host.menuArrow[0].x = 55 * this._host.resX;
         this._host.menuArrow[0].y = 45 * this._host.resY;
         this._host.ChangeColour(this._host.menuArrow[0], 1.25, 0.1, 0.1);
         this._host.menuArrow[0].alpha = 0;
         this._host.gContractPage = new MatchContract();
         this._host.addChild(this._host.gContractPage);
         this._host.gContractPage.scaleX = this._host.resX;
         this._host.gContractPage.scaleY = this._host.resY;
         this._host.gContractPage.x = 300 * this._host.resX;
         this._host.gContractPage.y = 318 * this._host.resY;
         if (this._host.optTV > 0)
         {
            this._host.gContractPage.y -= 10;
         }
         this._host.gContractPage.visible = false;
         this._host.gInfo = new InfoIcon();
         this._host.addChild(this._host.gInfo);
         this._host.gInfo.scaleX = this._host.resX;
         this._host.gInfo.scaleY = this._host.resY;
         this._host.gInfo.x = 545 * this._host.resX;
         this._host.gInfo.y = 50 * this._host.resY;
         this._host.gInfo.alpha = 0;
         this._host.negInfo = this._host.negChar;
         this._host.LoadProfile(this._host.negInfo, 275 - 30, 15, 0, 0, 1);
         this._host.gProfile.visible = false;
         this._host.gContract.visible = false;
         this._host.gPen = new PenCursor();
         this._host.addChild(this._host.gPen);
         this._host.gPen.scaleX = this._host.resX;
         this._host.gPen.scaleY = this._host.resY;
         this._host.gPen.x = 371 * this._host.resX;
         this._host.gPen.y = 330 * this._host.resY;
         this._host.gPen.visible = false;
         if (this._host.optGamepad > 0)
         {
            this._host.foc = 4;
         }
         else
         {
            this._host.foc = 1;
         }
         this._host.oldFoc = this._host.foc;
         this._host.addEventListener(Event.ENTER_FRAME, this._host.ArrangeMatchScreen);
      }

      public function frame25():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.chTheme.stop();
         this._host.chThemePlaying = 0;
         this._host.screenLoaded = 0;
         this._host.LoadCamera();
         this._host.no_items = 0;
         this._host.no_weaps = 0;
         this._host.ringShape = 1;
         this._host.ringSize = 1;
         this._host.LoadArena();
         this._host.no_plays = 2;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; this._host.pChar[this._host.cyc] = this._host.cyc, ++this._host.cyc)
         {
         }
         this._host.LoadPlayers();
         this._host.testFile = new Array();
         this._host.testFrame = new Array();
         this._host.testFile[1] = 1;
         this._host.testFile[2] = 1;
         this._host.testFrame[1] = 1;
         this._host.testFrame[2] = 1;
         this._host.testAngle = 0;
         this._host.testRange = 15;
         this._host.testAngleB = 0;
         this._host.testRangeB = 15;
         this._host.n = 1;
         this._host.menuType[this._host.n] = 2;
         this._host.menuX[this._host.n] = 100;
         this._host.menuY[this._host.n] = 30;
         this._host.menuTitle[this._host.n] = "File A";
         this._host.n = 2;
         this._host.menuType[this._host.n] = 2;
         this._host.menuX[this._host.n] = 500;
         this._host.menuY[this._host.n] = 30;
         this._host.menuTitle[this._host.n] = "File B";
         this._host.n = 3;
         this._host.menuType[this._host.n] = 2;
         this._host.menuX[this._host.n] = 100;
         this._host.menuY[this._host.n] = 70;
         this._host.menuTitle[this._host.n] = "Frame A";
         this._host.n = 4;
         this._host.menuType[this._host.n] = 2;
         this._host.menuX[this._host.n] = 500;
         this._host.menuY[this._host.n] = 70;
         this._host.menuTitle[this._host.n] = "Frame B";
         this._host.n = 5;
         this._host.menuType[this._host.n] = 2;
         this._host.menuX[this._host.n] = 100;
         this._host.menuY[this._host.n] = 110;
         this._host.menuTitle[this._host.n] = "Angle A";
         this._host.n = 6;
         this._host.menuType[this._host.n] = 2;
         this._host.menuX[this._host.n] = 500;
         this._host.menuY[this._host.n] = 110;
         this._host.menuTitle[this._host.n] = "Angle B";
         this._host.n = 7;
         this._host.menuType[this._host.n] = 2;
         this._host.menuX[this._host.n] = 100;
         this._host.menuY[this._host.n] = 150;
         this._host.menuTitle[this._host.n] = "Height A";
         this._host.n = 8;
         this._host.menuType[this._host.n] = 2;
         this._host.menuX[this._host.n] = 500;
         this._host.menuY[this._host.n] = 150;
         this._host.menuTitle[this._host.n] = "Height B";
         this._host.n = 9;
         this._host.menuType[this._host.n] = 2;
         this._host.menuX[this._host.n] = 190;
         this._host.menuY[this._host.n] = 360;
         this._host.menuTitle[this._host.n] = "Project Angle";
         this._host.n = 10;
         this._host.menuType[this._host.n] = 2;
         this._host.menuX[this._host.n] = 410;
         this._host.menuY[this._host.n] = 360;
         this._host.menuTitle[this._host.n] = "Project Range";
         this._host.LoadMenuBoxes(this._host.n);
         this._host.LoadTextFields(10);
         this._host.foc = 1;
         this._host.oldFoc = this._host.foc;
         this._host.addEventListener(Event.ENTER_FRAME, this._host.FramerScreen);
      }

      public function frame26():*
      {
         this._host.stop();
         this._host.go = 0;
         this._host.gotim = 0;
         this._host.keytim = 10;
         this._host.camX = 0;
         this._host.camY = 0;
         this._host.gBackground = new Bitmap(new ClassicBG());
         this._host.addChild(this._host.gBackground);
         this._host.gBackground.scaleX = this._host.resX;
         this._host.gBackground.scaleY = this._host.resY;
         this._host.gLogo = new ClassicLogo();
         this._host.addChild(this._host.gLogo);
         this._host.gLogo.scaleX = this._host.resX;
         this._host.gLogo.scaleY = this._host.resY;
         this._host.gLogo.x = 300 * this._host.resX;
         this._host.gLogo.y = 245 * this._host.resY;
         this._host.LoadTextFields(1);
         this._host.addEventListener(Event.ENTER_FRAME, this._host.DelayScreen);
      }

      public function frame27():*
      {
         this._host.stop();
         this._host.cClick = 0;
         this._host.cExit = 0;
         this._host.cAccess = 0;
         trace("Loading screen " + this._host.screen);
         if (this._host.screen == -1)
         {
            this._host._router.go("Framer");
         }
         if (this._host.screen == 1)
         {
            this._host._router.go("Titles");
         }
         if (this._host.screen == 2)
         {
            this._host._router.go("Options");
         }
         if (this._host.screen == 3)
         {
            this._host._router.go("Display");
         }
         if (this._host.screen == 5)
         {
            this._host._router.go("Purchases");
         }
         if (this._host.screen == 6)
         {
            this._host._router.go("Crossover");
         }
         if (this._host.screen == 10)
         {
            this._host._router.go("Roster Select");
         }
         if (this._host.screen == 11)
         {
            this._host._router.go("Character Select");
         }
         if (this._host.screen == 12)
         {
            this._host._router.go("Card Select");
         }
         if (this._host.screen == 13)
         {
            if (this._host.gamMode > 0 && this._host.optRestore > 0 && this._host.gamSaved == 0)
            {
               this._host._router.go("Delay");
            }
            else
            {
               this._host._router.go("Card");
            }
         }
         if (this._host.screen == 14)
         {
            this._host._router.go("Match Setup");
         }
         if (this._host.screen == 17)
         {
            this._host._router.go("Search");
         }
         if (this._host.screen == 20)
         {
            if (this._host.optRestore > 0 && this._host.gamSaved == 0)
            {
               this._host._router.go("Delay");
            }
            else
            {
               this._host._router.go("Calendar");
            }
         }
         if (this._host.screen == 21)
         {
            this._host._router.go("News");
         }
         if (this._host.screen == 22)
         {
            this._host._router.go("Finances");
         }
         if (this._host.screen == 23)
         {
            this._host._router.go("New Date");
         }
         if (this._host.screen == 25)
         {
            this._host._router.go("Charts");
         }
         if (this._host.screen == 26)
         {
            this._host._router.go("Reviews");
         }
         if (this._host.screen == 50)
         {
            this._host._router.go("Game");
         }
         if (this._host.screen == 60)
         {
            this._host._router.go("Editor");
         }
         if (this._host.screen == 61)
         {
            this._host._router.go("Training");
         }
         if (this._host.screen == 70)
         {
            this._host._router.go("Meeting");
         }
         if (this._host.screen == 71)
         {
            this._host._router.go("Negotiations");
         }
         if (this._host.screen == 72)
         {
            this._host._router.go("Arrange Match");
         }
         this._host.sustainAd = 0;
         if (this._host.screen == 70 || this._host.screen == 71)
         {
            if (this._host.oldScreen == 70 || this._host.oldScreen == 71)
            {
               this._host.sustainAd = 1;
            }
         }
         if (this._host.adLoaded > 0 || this._host.adShowing > 0)
         {
            if (this._host.screen == 50 && this._host.oldScreen == 13 && this._host.adRequest == 0)
            {
               this._host.sustainAd = 1;
            }
            if (this._host.sustainAd == 0)
            {
               this._host.RemoveAd();
            }
         }
         this._host.oldScreen = this._host.screen;
      }

      public function MaskLoading(messageText:String):void
      {
         if (this._host.screen == 21)
         {
            this._host.gScreenMask = new Bitmap(new ClassicBG());
            trace("Loading old BG because screen=" + this._host.screen);
         }
         else
         {
            this._host.gScreenMask = new Bitmap(new MenuBG());
            trace("Loading new BG because screen=" + this._host.screen);
         }
         this._host.addChild(this._host.gScreenMask);
         this._host.gScreenMask.scaleX = this._host.resX;
         this._host.gScreenMask.scaleY = this._host.resY;
         this._host.gLogo = new ClassicLogo();
         this._host.addChild(this._host.gLogo);
         this._host.gLogo.scaleX = this._host.resX;
         this._host.gLogo.scaleY = this._host.resY;
         this._host.gLogo.x = 300 * this._host.resX;
         this._host.gLogo.y = 245 * this._host.resY;
         this._host.DisplayText(1, messageText, 300 * this._host.resX, 350 * this._host.resY, 1, this._host.fontComic, 30, 1, 16777215, 0, 100);
      }

      public function LoadingProgress(e:Event):void
      {
         this._host.screenLoaded = Math.round(this._host.scene.loadProgress);
         trace("3D Loading Progress: " + this._host.screenLoaded + "%");
      }

      public function ResourcesLoaded(e:Event):void
      {
         this._host.scene.removeEventListener(Scene3D.COMPLETE_EVENT, this._host.ResourcesLoaded);
         this._host.screenLoaded = 101;
         trace(this._host.screenLoaded);
         if (this._host.screen == 50 || this._host.screen == -1)
         {
            this._host.SetupArena();
            if (this._host.ringShape > 0)
            {
               this._host.SetupRing();
            }
            this._host.SetupPlayers(this._host.no_plays);
            if (this._host.no_items > 0)
            {
               this._host.SetupItems();
            }
            if (this._host.no_weaps > 0)
            {
               this._host.SetupWeapons();
            }
         }
         if (this._host.screen == 11 || this._host.screen == 20 || this._host.screen == 21)
         {
            this._host.SetupPlayers(this._host.no_portraits);
         }
         if (this._host.screen == 21)
         {
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_portraits; this._host.UpdateProfilePortrait(this._host.cyc, this._host.eChar[1][this._host.cyc]), ++this._host.cyc)
            {
            }
         }
         if (this._host.screen == 60)
         {
            this._host.SetupPlayers(this._host.no_plays);
         }
         if (this._host.screen == 61 || this._host.screen >= 70 && this._host.screen <= 79)
         {
            this._host.SetupArena();
            this._host.SetupPlayers(this._host.no_plays);
         }
      }

      public function LoadXMLData():void
      {
         var defaultURL:String = "config/globalConfig.xml";
         var loader:URLLoader = new URLLoader();
         var request:URLRequest = new URLRequest(defaultURL);
         loader.addEventListener(Event.COMPLETE, this._host.onXMLLoadComplete);
         loader.load(request);
      }

      public function onXMLLoadComplete(event:Event):void
      {
         var loader:URLLoader = URLLoader(event.target);
         this._host.xmlData = new XML(loader.data);
         loader.removeEventListener(Event.COMPLETE, this._host.onXMLLoadComplete);
         this._host.no_bodies = int(this._host.xmlData.textures.bodies);
         this._host.no_faces = int(this._host.xmlData.textures.faces);
         this._host.no_legs = int(this._host.xmlData.textures.legs);
         this._host.no_arms = int(this._host.xmlData.textures.arms);
         this._host.no_hands = int(this._host.xmlData.textures.hands);
         this._host.no_necks = int(this._host.xmlData.textures.necks);
         this._host.no_hairs = int(this._host.xmlData.textures.hairs);
         var arenaList:XMLList = this._host.xmlData.arenas.item;
         this._host.textCrowdQuality = new Array();
         this._host.textCrowdQuality = [];
         for each (var arena:XML in arenaList)
         {
            this._host.textCrowdQuality.push(arena.toString());
         }
         this._host.no_arenas = this._host.textCrowdQuality.length - 2;
         var titanList:XMLList = this._host.xmlData.titantrons.item;
         this._host.textTitan = new Array();
         this._host.textTitan = [];
         for each (var titan:XML in titanList)
         {
            this._host.textTitan.push(titan.toString());
         }
         this._host.no_Titan = this._host.textTitan.length - 1;
         var vtitanList:XMLList = this._host.xmlData.videotitantrons.item;
         this._host.videoTitan = new Array();
         this._host.videoTitan = [];
         for each (var vtitan:XML in vtitanList)
         {
            this._host.videoTitan.push(int(vtitan));
         }
         var gearList:XMLList = this._host.xmlData.entrancegears.item;
         this._host.textGear = new Array();
         this._host.textGear = [];
         for each (var gear:XML in gearList)
         {
            this._host.textGear.push(gear.toString());
         }
         this._host.no_gears = this._host.textGear.length - 1;
      }

   }
}
