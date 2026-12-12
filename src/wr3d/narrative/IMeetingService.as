package wr3d.narrative
{
   /**
    * Backstage meeting, booking meeting, recruitment, and contract verdict subsystem contract for WR3D.
    */
   public interface IMeetingService
   {
      function FindMeetings():void;
      function FindOfficeMeetings():void;
      function FindWrestlerMeetings():void;
      function FindMatchMeetings():void;
      function PrepareTopic():void;
      function PrepareMeeting():void;
      function MeetingScripts():void;
      function NextStage(newStage:int):void;
      function ChangeAttitude(char:int, attitude:int, happiness:int):void;
      function FindBoardMeetings():void;
      function FindStaffMeetings():void;
      function FindBookedMatchMeetings():void;
      function PrepareBookingTopic():void;
      function BookingMeetingScripts():void;
      function RecruitmentMeetings():void;
      function GetManagerVerdict():void;
      function GetPartnerVerdict():void;
      function GetManagerCut(char:int):int;
      function BookStable():void;
      function ArrangeMatchScripts():void;
      function GetMatchVerdict():void;
   }
}
