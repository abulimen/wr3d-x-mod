package wr3d.physics
{
   /**
    * Concrete collision, spatial bounds, item/weapon blocks, landing, and flight
    * physics subsystem for WR3D.
    *
    * Delegates host state access through an injected host reference so
    * MainTimeline remains thin while preserving 100% exact physics behavior.
    */
   public class PhysicsService implements IPhysicsService
   {
      private var _host:Object;

      public function PhysicsService(host:Object)
      {
         this._host = host;
      }

      public function MeasureBlocks():void
      {
         var ringWallHeight:* = NaN;
         this._host.n = 0;
         this._host.no_blocks = 0;
         ringWallHeight = this._host.ringTopRope;
         if (this._host.arenaCage > 0)
         {
            ringWallHeight = this._host.cageTop;
         }
         if (this._host.ringShape == 1)
         {
            this._host.inner = 60 * this._host.ringSize;
            this._host.outer = 83 * this._host.ringSize;
            if (this._host.no_ropes == 0)
            {
               this._host.inner = 73 * this._host.ringSize;
            }
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 0 - this._host.outer;
            this._host.blockZ[this._host.n][4] = 0 - this._host.outer;
            this._host.blockX[this._host.n][1] = this._host.outer;
            this._host.blockZ[this._host.n][1] = this._host.outer;
            this._host.blockX[this._host.n][3] = 0 - this._host.outer;
            this._host.blockZ[this._host.n][3] = this._host.inner;
            this._host.blockX[this._host.n][2] = this._host.outer;
            this._host.blockZ[this._host.n][2] = this._host.inner;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 1;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.inner;
            this._host.blockZ[this._host.n][4] = this._host.outer;
            this._host.blockX[this._host.n][1] = this._host.outer;
            this._host.blockZ[this._host.n][1] = this._host.outer;
            this._host.blockX[this._host.n][3] = this._host.inner;
            this._host.blockZ[this._host.n][3] = 0 - this._host.outer;
            this._host.blockX[this._host.n][2] = this._host.outer;
            this._host.blockZ[this._host.n][2] = 0 - this._host.outer;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 2;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 0 - this._host.outer;
            this._host.blockZ[this._host.n][4] = 0 - this._host.inner;
            this._host.blockX[this._host.n][1] = this._host.outer;
            this._host.blockZ[this._host.n][1] = 0 - this._host.inner;
            this._host.blockX[this._host.n][3] = 0 - this._host.outer;
            this._host.blockZ[this._host.n][3] = 0 - this._host.outer;
            this._host.blockX[this._host.n][2] = this._host.outer;
            this._host.blockZ[this._host.n][2] = 0 - this._host.outer;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 3;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 0 - this._host.outer;
            this._host.blockZ[this._host.n][4] = this._host.outer;
            this._host.blockX[this._host.n][1] = 0 - this._host.inner;
            this._host.blockZ[this._host.n][1] = this._host.outer;
            this._host.blockX[this._host.n][3] = 0 - this._host.outer;
            this._host.blockZ[this._host.n][3] = 0 - this._host.outer;
            this._host.blockX[this._host.n][2] = 0 - this._host.inner;
            this._host.blockZ[this._host.n][2] = 0 - this._host.outer;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 4;
            this._host.blockSquare[this._host.n] = 1;
         }
         if (this._host.ringShape == 2)
         {
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 29 * this._host.ringSize;
            this._host.blockZ[this._host.n][4] = 70 * this._host.ringSize;
            this._host.blockX[this._host.n][1] = 47 * this._host.ringSize;
            this._host.blockZ[this._host.n][1] = 84 * this._host.ringSize;
            this._host.blockX[this._host.n][3] = 67 * this._host.ringSize;
            this._host.blockZ[this._host.n][3] = 0 * this._host.ringSize;
            this._host.blockX[this._host.n][2] = 97 * this._host.ringSize;
            this._host.blockZ[this._host.n][2] = 0 * this._host.ringSize;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 2;
            this._host.blockSquare[this._host.n] = 0;
            if (this._host.no_ropes == 0)
            {
               this._host.blockX[this._host.n][4] += 12 * this._host.ringSize;
               this._host.blockX[this._host.n][3] += 12 * this._host.ringSize;
               this._host.blockZ[this._host.n][4] += 6 * this._host.ringSize;
            }
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 0 - this._host.blockX[this._host.n - 1][1];
            this._host.blockZ[this._host.n][4] = this._host.blockZ[this._host.n - 1][1];
            this._host.blockX[this._host.n][1] = 0 - this._host.blockX[this._host.n - 1][4];
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n - 1][4];
            this._host.blockX[this._host.n][3] = 0 - this._host.blockX[this._host.n - 1][2];
            this._host.blockZ[this._host.n][3] = this._host.blockZ[this._host.n - 1][2];
            this._host.blockX[this._host.n][2] = 0 - this._host.blockX[this._host.n - 1][3];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n - 1][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 6;
            this._host.blockSquare[this._host.n] = 0;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.blockX[1][3];
            this._host.blockZ[this._host.n][4] = this._host.blockZ[1][3];
            this._host.blockX[this._host.n][1] = this._host.blockX[1][2];
            this._host.blockZ[this._host.n][1] = this._host.blockZ[1][2];
            this._host.blockX[this._host.n][3] = this._host.blockX[1][4];
            this._host.blockZ[this._host.n][3] = 0 - this._host.blockZ[1][4];
            this._host.blockX[this._host.n][2] = this._host.blockX[1][1];
            this._host.blockZ[this._host.n][2] = 0 - this._host.blockZ[1][1];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 3;
            this._host.blockSquare[this._host.n] = 0;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 0 - this._host.blockX[this._host.n - 1][1];
            this._host.blockZ[this._host.n][4] = this._host.blockZ[this._host.n - 1][1];
            this._host.blockX[this._host.n][1] = 0 - this._host.blockX[this._host.n - 1][4];
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n - 1][4];
            this._host.blockX[this._host.n][3] = 0 - this._host.blockX[this._host.n - 1][2];
            this._host.blockZ[this._host.n][3] = this._host.blockZ[this._host.n - 1][2];
            this._host.blockX[this._host.n][2] = 0 - this._host.blockX[this._host.n - 1][3];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n - 1][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 5;
            this._host.blockSquare[this._host.n] = 0;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.blockX[1][3];
            this._host.blockZ[this._host.n][4] = 5 * this._host.ringSize;
            this._host.blockX[this._host.n][1] = 92 * this._host.ringSize;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -5 * this._host.ringSize;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 0 - this._host.blockX[this._host.n - 1][1];
            this._host.blockZ[this._host.n][4] = this._host.blockZ[this._host.n - 1][4];
            this._host.blockX[this._host.n][1] = 0 - this._host.blockX[this._host.n - 1][4];
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = this._host.blockZ[this._host.n - 1][3];
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -52 * this._host.ringSize;
            this._host.blockZ[this._host.n][4] = 84 * this._host.ringSize;
            this._host.blockX[this._host.n][1] = 52 * this._host.ringSize;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = 59 * this._host.ringSize;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 1;
            this._host.blockSquare[this._host.n] = 1;
            if (this._host.no_ropes == 0)
            {
               this._host.blockZ[this._host.n][3] = 72 * this._host.ringSize;
               this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            }
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.blockX[this._host.n - 1][4];
            this._host.blockZ[this._host.n][4] = 0 - this._host.blockZ[this._host.n - 1][3];
            this._host.blockX[this._host.n][1] = this._host.blockX[this._host.n - 1][1];
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = 0 - this._host.blockZ[this._host.n - 1][4];
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 4;
            this._host.blockSquare[this._host.n] = 1;
         }
         if (this._host.ringShape == 3)
         {
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 20 * this._host.ringSize;
            this._host.blockZ[this._host.n][4] = 60 * this._host.ringSize;
            this._host.blockX[this._host.n][1] = 38 * this._host.ringSize;
            this._host.blockZ[this._host.n][1] = 83 * this._host.ringSize;
            this._host.blockX[this._host.n][3] = 60 * this._host.ringSize;
            this._host.blockZ[this._host.n][3] = 20 * this._host.ringSize;
            this._host.blockX[this._host.n][2] = 83 * this._host.ringSize;
            this._host.blockZ[this._host.n][2] = 38 * this._host.ringSize;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 2;
            this._host.blockSquare[this._host.n] = 0;
            if (this._host.no_ropes == 0)
            {
               this._host.blockX[this._host.n][4] *= 1.25;
               this._host.blockZ[this._host.n][3] = this._host.blockX[this._host.n][4];
               this._host.blockZ[this._host.n][4] = 74 * this._host.ringSize;
               this._host.blockX[this._host.n][3] = this._host.blockZ[this._host.n][4];
            }
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 0 - this._host.blockX[this._host.n - 1][1];
            this._host.blockZ[this._host.n][4] = this._host.blockZ[this._host.n - 1][1];
            this._host.blockX[this._host.n][1] = 0 - this._host.blockX[this._host.n - 1][4];
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n - 1][4];
            this._host.blockX[this._host.n][3] = 0 - this._host.blockX[this._host.n - 1][2];
            this._host.blockZ[this._host.n][3] = this._host.blockZ[this._host.n - 1][2];
            this._host.blockX[this._host.n][2] = 0 - this._host.blockX[this._host.n - 1][3];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n - 1][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 8;
            this._host.blockSquare[this._host.n] = 0;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.blockX[1][3];
            this._host.blockZ[this._host.n][4] = 0 - this._host.blockZ[1][3];
            this._host.blockX[this._host.n][1] = this._host.blockX[1][2];
            this._host.blockZ[this._host.n][1] = 0 - this._host.blockZ[1][2];
            this._host.blockX[this._host.n][3] = this._host.blockX[1][4];
            this._host.blockZ[this._host.n][3] = 0 - this._host.blockZ[1][4];
            this._host.blockX[this._host.n][2] = this._host.blockX[1][1];
            this._host.blockZ[this._host.n][2] = 0 - this._host.blockZ[1][1];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 4;
            this._host.blockSquare[this._host.n] = 0;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 0 - this._host.blockX[this._host.n - 1][1];
            this._host.blockZ[this._host.n][4] = this._host.blockZ[this._host.n - 1][1];
            this._host.blockX[this._host.n][1] = 0 - this._host.blockX[this._host.n - 1][4];
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n - 1][4];
            this._host.blockX[this._host.n][3] = 0 - this._host.blockX[this._host.n - 1][2];
            this._host.blockZ[this._host.n][3] = this._host.blockZ[this._host.n - 1][2];
            this._host.blockX[this._host.n][2] = 0 - this._host.blockX[this._host.n - 1][3];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n - 1][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 6;
            this._host.blockSquare[this._host.n] = 0;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -38 * this._host.ringSize;
            this._host.blockZ[this._host.n][4] = 84 * this._host.ringSize;
            this._host.blockX[this._host.n][1] = 38 * this._host.ringSize;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = 57 * this._host.ringSize;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 1;
            this._host.blockSquare[this._host.n] = 1;
            if (this._host.no_ropes == 0)
            {
               this._host.blockZ[this._host.n][3] = 71 * this._host.ringSize;
               this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            }
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.blockX[this._host.n - 1][4];
            this._host.blockZ[this._host.n][4] = 0 - this._host.blockZ[this._host.n - 1][3];
            this._host.blockX[this._host.n][1] = this._host.blockX[this._host.n - 1][1];
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = 0 - this._host.blockZ[this._host.n - 1][4];
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 5;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 57 * this._host.ringSize;
            this._host.blockZ[this._host.n][4] = 40 * this._host.ringSize;
            this._host.blockX[this._host.n][1] = 84 * this._host.ringSize;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -40 * this._host.ringSize;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 3;
            this._host.blockSquare[this._host.n] = 1;
            if (this._host.no_ropes == 0)
            {
               this._host.blockX[this._host.n][4] = 71 * this._host.ringSize;
               this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            }
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 0 - this._host.blockX[this._host.n - 1][1];
            this._host.blockZ[this._host.n][4] = this._host.blockZ[this._host.n - 1][4];
            this._host.blockX[this._host.n][1] = 0 - this._host.blockX[this._host.n - 1][4];
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = this._host.blockZ[this._host.n - 1][3];
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 7;
            this._host.blockSquare[this._host.n] = 1;
         }
         if (this._host.ringShape == 4)
         {
            this._host.ringX = -77 * this._host.ringSize;
            this._host.ringZ = 0;
            this._host.inner = 60 * this._host.ringSize;
            this._host.outer = 83 * this._host.ringSize;
            if (this._host.no_ropes == 0)
            {
               this._host.inner = 73 * this._host.ringSize;
            }
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.ringX - this._host.outer;
            this._host.blockZ[this._host.n][4] = 0 - this._host.outer;
            this._host.blockX[this._host.n][1] = this._host.ringX + this._host.outer;
            this._host.blockZ[this._host.n][1] = this._host.outer;
            this._host.blockX[this._host.n][3] = this._host.ringX - this._host.outer;
            this._host.blockZ[this._host.n][3] = this._host.inner;
            this._host.blockX[this._host.n][2] = this._host.ringX + this._host.outer;
            this._host.blockZ[this._host.n][2] = this._host.inner;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 1;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.ringX + this._host.inner;
            this._host.blockZ[this._host.n][4] = this._host.outer;
            this._host.blockX[this._host.n][1] = this._host.ringX + this._host.outer;
            this._host.blockZ[this._host.n][1] = this._host.outer;
            this._host.blockX[this._host.n][3] = this._host.ringX + this._host.inner;
            this._host.blockZ[this._host.n][3] = 0 - this._host.outer;
            this._host.blockX[this._host.n][2] = this._host.ringX + this._host.outer;
            this._host.blockZ[this._host.n][2] = 0 - this._host.outer;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 2;
            this._host.blockSquare[this._host.n] = 1;
            if (this._host.no_ropes == 0)
            {
               this._host.blockY[this._host.n][2] = 0;
            }
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.ringX - this._host.outer;
            this._host.blockZ[this._host.n][4] = 0 - this._host.inner;
            this._host.blockX[this._host.n][1] = this._host.ringX + this._host.outer;
            this._host.blockZ[this._host.n][1] = 0 - this._host.inner;
            this._host.blockX[this._host.n][3] = this._host.ringX - this._host.outer;
            this._host.blockZ[this._host.n][3] = 0 - this._host.outer;
            this._host.blockX[this._host.n][2] = this._host.ringX + this._host.outer;
            this._host.blockZ[this._host.n][2] = 0 - this._host.outer;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 3;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.ringX - this._host.outer;
            this._host.blockZ[this._host.n][4] = this._host.outer;
            this._host.blockX[this._host.n][1] = this._host.ringX - this._host.inner;
            this._host.blockZ[this._host.n][1] = this._host.outer;
            this._host.blockX[this._host.n][3] = this._host.ringX - this._host.outer;
            this._host.blockZ[this._host.n][3] = 0 - this._host.outer;
            this._host.blockX[this._host.n][2] = this._host.ringX - this._host.inner;
            this._host.blockZ[this._host.n][2] = 0 - this._host.outer;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 4;
            this._host.blockSquare[this._host.n] = 1;
            this._host.ringX = 77 * this._host.ringSize;
            this._host.ringZ = 0;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.ringX - this._host.outer;
            this._host.blockZ[this._host.n][4] = 0 - this._host.outer;
            this._host.blockX[this._host.n][1] = this._host.ringX + this._host.outer;
            this._host.blockZ[this._host.n][1] = this._host.outer;
            this._host.blockX[this._host.n][3] = this._host.ringX - this._host.outer;
            this._host.blockZ[this._host.n][3] = this._host.inner;
            this._host.blockX[this._host.n][2] = this._host.ringX + this._host.outer;
            this._host.blockZ[this._host.n][2] = this._host.inner;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 5;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.ringX + this._host.inner;
            this._host.blockZ[this._host.n][4] = this._host.outer;
            this._host.blockX[this._host.n][1] = this._host.ringX + this._host.outer;
            this._host.blockZ[this._host.n][1] = this._host.outer;
            this._host.blockX[this._host.n][3] = this._host.ringX + this._host.inner;
            this._host.blockZ[this._host.n][3] = 0 - this._host.outer;
            this._host.blockX[this._host.n][2] = this._host.ringX + this._host.outer;
            this._host.blockZ[this._host.n][2] = 0 - this._host.outer;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 6;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.ringX - this._host.outer;
            this._host.blockZ[this._host.n][4] = 0 - this._host.inner;
            this._host.blockX[this._host.n][1] = this._host.ringX + this._host.outer;
            this._host.blockZ[this._host.n][1] = 0 - this._host.inner;
            this._host.blockX[this._host.n][3] = this._host.ringX - this._host.outer;
            this._host.blockZ[this._host.n][3] = 0 - this._host.outer;
            this._host.blockX[this._host.n][2] = this._host.ringX + this._host.outer;
            this._host.blockZ[this._host.n][2] = 0 - this._host.outer;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 7;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.ringX - this._host.outer;
            this._host.blockZ[this._host.n][4] = this._host.outer;
            this._host.blockX[this._host.n][1] = this._host.ringX - this._host.inner;
            this._host.blockZ[this._host.n][1] = this._host.outer;
            this._host.blockX[this._host.n][3] = this._host.ringX - this._host.outer;
            this._host.blockZ[this._host.n][3] = 0 - this._host.outer;
            this._host.blockX[this._host.n][2] = this._host.ringX - this._host.inner;
            this._host.blockZ[this._host.n][2] = 0 - this._host.outer;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = ringWallHeight;
            this._host.blockClimb[this._host.n] = 8;
            this._host.blockSquare[this._host.n] = 1;
            if (this._host.no_ropes == 0)
            {
               this._host.blockY[this._host.n][2] = 0;
            }
         }
         if (this._host.arenaShape >= 1 && this._host.arenaShape <= 21)
         {
            this._host.rangeX = 114;
            this._host.rangeZ = 114;
            this._host.spacing = 16;
            if (this._host.arenaShape == 4)
            {
               this._host.rangeX += 76;
            }
            trace("Barricades");
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 20;
            this._host.blockZ[this._host.n][4] = 310;
            this._host.blockX[this._host.n][1] = 36;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = 20;
            this._host.blockZ[this._host.n][3] = this._host.rangeZ;
            this._host.blockX[this._host.n][2] = 36;
            this._host.blockZ[this._host.n][2] = this._host.rangeZ;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -65;
            this._host.blockZ[this._host.n][4] = -123;
            this._host.blockX[this._host.n][1] = -55;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -162;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -125;
            this._host.blockZ[this._host.n][4] = 50;
            this._host.blockX[this._host.n][1] = -110;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -119;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 115;
            this._host.blockZ[this._host.n][4] = 50;
            this._host.blockX[this._host.n][1] = 125;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -120;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -120;
            this._host.blockZ[this._host.n][4] = -119;
            this._host.blockX[this._host.n][1] = -60;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -130;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -65;
            this._host.blockZ[this._host.n][4] = -151;
            this._host.blockX[this._host.n][1] = 65;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -161;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 60;
            this._host.blockZ[this._host.n][4] = -122;
            this._host.blockX[this._host.n][1] = 70;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -162;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 63;
            this._host.blockZ[this._host.n][4] = -120;
            this._host.blockX[this._host.n][1] = 121;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -130;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -20;
            this._host.blockZ[this._host.n][4] = 150;
            this._host.blockX[this._host.n][1] = -36;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = -20;
            this._host.blockZ[this._host.n][3] = this._host.rangeZ;
            this._host.blockX[this._host.n][2] = -36;
            this._host.blockZ[this._host.n][2] = this._host.rangeZ;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 20;
            this._host.blockZ[this._host.n][4] = this._host.rangeZ + this._host.spacing;
            this._host.blockX[this._host.n][1] = this._host.rangeX + this._host.spacing;
            this._host.blockZ[this._host.n][1] = this._host.rangeZ + this._host.spacing;
            this._host.blockX[this._host.n][3] = 20;
            this._host.blockZ[this._host.n][3] = this._host.rangeZ;
            this._host.blockX[this._host.n][2] = this._host.rangeX + this._host.spacing;
            this._host.blockZ[this._host.n][2] = this._host.rangeZ;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = this._host.rangeX;
            this._host.blockZ[this._host.n][4] = this._host.rangeZ + this._host.spacing;
            this._host.blockX[this._host.n][1] = this._host.rangeX + this._host.spacing;
            this._host.blockZ[this._host.n][1] = this._host.rangeZ + this._host.spacing;
            this._host.blockX[this._host.n][3] = this._host.rangeX;
            this._host.blockZ[this._host.n][3] = 0 - (this._host.rangeZ + this._host.spacing);
            this._host.blockX[this._host.n][2] = this._host.rangeX + this._host.spacing;
            this._host.blockZ[this._host.n][2] = 0 - (this._host.rangeZ + this._host.spacing);
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 0 - (this._host.rangeX + this._host.spacing);
            this._host.blockZ[this._host.n][4] = this._host.rangeZ + this._host.spacing;
            this._host.blockX[this._host.n][1] = 0 - this._host.rangeX;
            this._host.blockZ[this._host.n][1] = this._host.rangeZ + this._host.spacing;
            this._host.blockX[this._host.n][3] = 0 - (this._host.rangeX + this._host.spacing);
            this._host.blockZ[this._host.n][3] = 0 - (this._host.rangeZ + this._host.spacing);
            this._host.blockX[this._host.n][2] = 0 - this._host.rangeX;
            this._host.blockZ[this._host.n][2] = 0 - (this._host.rangeZ + this._host.spacing);
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 0 - (this._host.rangeX + this._host.spacing);
            this._host.blockZ[this._host.n][4] = this._host.rangeZ + this._host.spacing;
            this._host.blockX[this._host.n][1] = -20;
            this._host.blockZ[this._host.n][1] = this._host.rangeZ + this._host.spacing;
            this._host.blockX[this._host.n][3] = 0 - (this._host.rangeX + this._host.spacing);
            this._host.blockZ[this._host.n][3] = this._host.rangeZ;
            this._host.blockX[this._host.n][2] = -20;
            this._host.blockZ[this._host.n][2] = this._host.rangeZ;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -36;
            this._host.blockZ[this._host.n][4] = 310;
            this._host.blockX[this._host.n][1] = -20;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = -36;
            this._host.blockZ[this._host.n][3] = this._host.rangeZ;
            this._host.blockX[this._host.n][2] = -20;
            this._host.blockZ[this._host.n][2] = this._host.rangeZ;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -36;
            this._host.blockZ[this._host.n][4] = 310;
            this._host.blockX[this._host.n][1] = -20;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = -36;
            this._host.blockZ[this._host.n][3] = this._host.rangeZ;
            this._host.blockX[this._host.n][2] = -20;
            this._host.blockZ[this._host.n][2] = this._host.rangeZ;
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
         }
         if (this._host.arenaShape >= 1 && this._host.arenaShape <= 2)
         {
            this._host.rangeX = 300;
            this._host.rangeZ = 300;
            this._host.spacing = 16;
            if (this._host.matchPreset == 28)
            {
               this._host.inner = 90;
               this._host.outer = 98;
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = this._host.inner;
               this._host.blockZ[this._host.n][4] = this._host.outer;
               this._host.blockX[this._host.n][1] = this._host.outer;
               this._host.blockZ[this._host.n][1] = this._host.outer;
               this._host.blockX[this._host.n][3] = this._host.inner;
               this._host.blockZ[this._host.n][3] = -this._host.outer;
               this._host.blockX[this._host.n][2] = this._host.outer;
               this._host.blockZ[this._host.n][2] = -this._host.outer;
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 130;
               this._host.blockClimb[this._host.n] = 1000;
               this._host.blockSquare[this._host.n] = 1;
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = -this._host.outer;
               this._host.blockZ[this._host.n][4] = -this._host.inner;
               this._host.blockX[this._host.n][1] = this._host.outer;
               this._host.blockZ[this._host.n][1] = -this._host.inner;
               this._host.blockX[this._host.n][3] = -this._host.outer;
               this._host.blockZ[this._host.n][3] = -this._host.outer;
               this._host.blockX[this._host.n][2] = this._host.outer;
               this._host.blockZ[this._host.n][2] = -this._host.outer;
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 130;
               this._host.blockClimb[this._host.n] = 1000;
               this._host.blockSquare[this._host.n] = 1;
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = -this._host.outer;
               this._host.blockZ[this._host.n][4] = this._host.outer;
               this._host.blockX[this._host.n][1] = -this._host.inner;
               this._host.blockZ[this._host.n][1] = this._host.outer;
               this._host.blockX[this._host.n][3] = -this._host.outer;
               this._host.blockZ[this._host.n][3] = -this._host.outer;
               this._host.blockX[this._host.n][2] = -this._host.inner;
               this._host.blockZ[this._host.n][2] = -this._host.outer;
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 130;
               this._host.blockClimb[this._host.n] = 1000;
               this._host.blockSquare[this._host.n] = 1;
            }
            if (this._host.matchPreset == 29)
            {
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = -69;
               this._host.blockZ[this._host.n][4] = 64.5;
               this._host.blockX[this._host.n][1] = 69;
               this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
               this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
               this._host.blockZ[this._host.n][3] = 63.5;
               this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
               this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 100;
               this._host.blockClimb[this._host.n] = 1000;
               this._host.blockSquare[this._host.n] = 1;
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = 63.5;
               this._host.blockZ[this._host.n][4] = 69;
               this._host.blockX[this._host.n][1] = 64.5;
               this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
               this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
               this._host.blockZ[this._host.n][3] = -69;
               this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
               this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 100;
               this._host.blockClimb[this._host.n] = 1000;
               this._host.blockSquare[this._host.n] = 1;
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = -69;
               this._host.blockZ[this._host.n][4] = -63.5;
               this._host.blockX[this._host.n][1] = 69;
               this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
               this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
               this._host.blockZ[this._host.n][3] = -64.5;
               this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
               this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 100;
               this._host.blockClimb[this._host.n] = 1000;
               this._host.blockSquare[this._host.n] = 1;
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = -64.5;
               this._host.blockZ[this._host.n][4] = 69;
               this._host.blockX[this._host.n][1] = -63.5;
               this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
               this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
               this._host.blockZ[this._host.n][3] = -69;
               this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
               this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 100;
               this._host.blockClimb[this._host.n] = 1000;
               this._host.blockSquare[this._host.n] = 1;
            }
            if (this._host.matchPreset == 26)
            {
               trace("ChamberA");
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = -80;
               this._host.blockZ[this._host.n][4] = 118;
               this._host.blockX[this._host.n][1] = -22;
               this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
               this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
               this._host.blockZ[this._host.n][3] = 108;
               this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
               this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 167;
               this._host.blockClimb[this._host.n] = 1000;
               this._host.blockSquare[this._host.n] = 1;
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = 28;
               this._host.blockZ[this._host.n][4] = 107;
               this._host.blockX[this._host.n][1] = 73;
               this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
               this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
               this._host.blockZ[this._host.n][3] = 102;
               this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
               this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 167;
               this._host.blockClimb[this._host.n] = 1000;
               this._host.blockSquare[this._host.n] = 1;
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = 100;
               this._host.blockZ[this._host.n][4] = 80;
               this._host.blockX[this._host.n][1] = 115;
               this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
               this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
               this._host.blockZ[this._host.n][3] = -90;
               this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
               this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 167;
               this._host.blockClimb[this._host.n] = 0;
               this._host.blockSquare[this._host.n] = 1;
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = -100;
               this._host.blockZ[this._host.n][4] = -110;
               this._host.blockX[this._host.n][1] = 80;
               this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
               this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
               this._host.blockZ[this._host.n][3] = -118;
               this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
               this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 167;
               this._host.blockClimb[this._host.n] = 0;
               this._host.blockSquare[this._host.n] = 1;
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = -120;
               this._host.blockZ[this._host.n][4] = 80;
               this._host.blockX[this._host.n][1] = -115;
               this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
               this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
               this._host.blockZ[this._host.n][3] = -80;
               this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
               this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 167;
               this._host.blockClimb[this._host.n] = 0;
               this._host.blockSquare[this._host.n] = 1;
               trace("ChamberB");
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = 81;
               this._host.blockZ[this._host.n][4] = 107;
               this._host.blockX[this._host.n][1] = 104;
               this._host.blockZ[this._host.n][1] = 84;
               this._host.blockX[this._host.n][3] = 57;
               this._host.blockZ[this._host.n][3] = 80;
               this._host.blockX[this._host.n][2] = 77;
               this._host.blockZ[this._host.n][2] = 62;
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 90.5;
               this._host.blockClimb[this._host.n] = 1000;
               this._host.blockSquare[this._host.n] = 3;
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = -73;
               this._host.blockZ[this._host.n][4] = 89;
               this._host.blockX[this._host.n][1] = -93;
               this._host.blockZ[this._host.n][1] = 106;
               this._host.blockX[this._host.n][3] = -112;
               this._host.blockZ[this._host.n][3] = 89;
               this._host.blockX[this._host.n][2] = -98;
               this._host.blockZ[this._host.n][2] = 70;
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 90.5;
               this._host.blockClimb[this._host.n] = 1000;
               this._host.blockSquare[this._host.n] = 4;
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = -100;
               this._host.blockZ[this._host.n][4] = -58;
               this._host.blockX[this._host.n][1] = -120;
               this._host.blockZ[this._host.n][1] = -80;
               this._host.blockX[this._host.n][3] = -99;
               this._host.blockZ[this._host.n][3] = -99;
               this._host.blockX[this._host.n][2] = -78;
               this._host.blockZ[this._host.n][2] = -80;
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 88.5;
               this._host.blockClimb[this._host.n] = 1000;
               this._host.blockSquare[this._host.n] = 0;
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = 52;
               this._host.blockZ[this._host.n][4] = -82;
               this._host.blockX[this._host.n][1] = 72;
               this._host.blockZ[this._host.n][1] = -100;
               this._host.blockX[this._host.n][3] = 73;
               this._host.blockZ[this._host.n][3] = -61;
               this._host.blockX[this._host.n][2] = 91;
               this._host.blockZ[this._host.n][2] = -83;
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 90.5;
               this._host.blockClimb[this._host.n] = 1000;
               this._host.blockSquare[this._host.n] = 0;
            }
         }
         if (this._host.arenaShape == 0)
         {
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -500;
            this._host.blockZ[this._host.n][4] = 500;
            this._host.blockX[this._host.n][1] = 500;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = 250;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 200;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 500;
            this._host.blockZ[this._host.n][4] = 500;
            this._host.blockX[this._host.n][1] = 550;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -500;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 200;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -500;
            this._host.blockZ[this._host.n][4] = 500;
            this._host.blockX[this._host.n][1] = -400;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -500;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 200;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -500;
            this._host.blockZ[this._host.n][4] = -250;
            this._host.blockX[this._host.n][1] = 500;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -500;
            this._host.blockX[this._host.n][2] = 500;
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 200;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            trace("Internal walls");
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][1] = -170;
            this._host.blockX[this._host.n][4] = -180;
            this._host.blockZ[this._host.n][4] = 255;
            this._host.blockZ[this._host.n][3] = 100;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 150;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][1] = -170;
            this._host.blockX[this._host.n][4] = -180;
            this._host.blockZ[this._host.n][4] = -100;
            this._host.blockZ[this._host.n][3] = -255;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 150;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][1] = 180;
            this._host.blockX[this._host.n][4] = 170;
            this._host.blockZ[this._host.n][4] = 255;
            this._host.blockZ[this._host.n][3] = 50;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 150;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            trace("Climbable things");
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][1] = 170;
            this._host.blockX[this._host.n][4] = -170;
            this._host.blockZ[this._host.n][4] = -93;
            this._host.blockZ[this._host.n][3] = -103;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 20;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][1] = 375;
            this._host.blockX[this._host.n][4] = 180;
            this._host.blockZ[this._host.n][4] = -90;
            this._host.blockZ[this._host.n][3] = -100;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 24.5;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            trace("Cars");
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][1] = 295;
            this._host.blockX[this._host.n][4] = 163;
            this._host.blockZ[this._host.n][4] = 176;
            this._host.blockZ[this._host.n][3] = 80;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 28.5;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            trace("truck");
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][1] = 480;
            this._host.blockX[this._host.n][4] = 428;
            this._host.blockZ[this._host.n][4] = 97;
            this._host.blockZ[this._host.n][3] = -240;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 92;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            trace("others");
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][1] = -55;
            this._host.blockX[this._host.n][4] = -170;
            this._host.blockZ[this._host.n][4] = -148.5;
            this._host.blockZ[this._host.n][3] = -250;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 23;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            trace("Climable structure");
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -50;
            this._host.blockZ[this._host.n][4] = 255;
            this._host.blockX[this._host.n][1] = 10;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = 153;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 88;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
         }
         if (this._host.arenaShape == -1)
         {
            if (this._host.ringShape == 0)
            {
               ++this._host.n;
               this._host.blockX[this._host.n] = new Array();
               this._host.blockZ[this._host.n] = new Array();
               this._host.blockY[this._host.n] = new Array();
               this._host.blockX[this._host.n][4] = -50;
               this._host.blockZ[this._host.n][4] = 65;
               this._host.blockX[this._host.n][1] = 50;
               this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
               this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
               this._host.blockZ[this._host.n][3] = 10;
               this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
               this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
               this._host.blockY[this._host.n][1] = 0;
               this._host.blockY[this._host.n][2] = 19;
               this._host.blockClimb[this._host.n] = 1000;
               this._host.blockSquare[this._host.n] = 1;
            }
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -500;
            this._host.blockZ[this._host.n][4] = 135;
            this._host.blockX[this._host.n][1] = 500;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = 110;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 100;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 104;
            this._host.blockZ[this._host.n][4] = 500;
            this._host.blockX[this._host.n][1] = 500;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -500;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 100;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -500;
            this._host.blockZ[this._host.n][4] = 500;
            this._host.blockX[this._host.n][1] = -104;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -500;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 100;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -500;
            this._host.blockZ[this._host.n][4] = -110;
            this._host.blockX[this._host.n][1] = 500;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -500;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 100;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -112;
            this._host.blockZ[this._host.n][4] = 3;
            this._host.blockX[this._host.n][1] = -95;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -118;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 41;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -112;
            this._host.blockZ[this._host.n][4] = -95;
            this._host.blockX[this._host.n][1] = -42;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -118;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 41;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 89;
            this._host.blockZ[this._host.n][4] = 112;
            this._host.blockX[this._host.n][1] = 118;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = 44;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 38;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
         }
         if (this._host.arenaShape == -2)
         {
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -500;
            this._host.blockZ[this._host.n][4] = 500;
            this._host.blockX[this._host.n][1] = 500;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = 140;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 100;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 190;
            this._host.blockZ[this._host.n][4] = 500;
            this._host.blockX[this._host.n][1] = 500;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -500;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 100;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -500;
            this._host.blockZ[this._host.n][4] = -140;
            this._host.blockX[this._host.n][1] = 500;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -500;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 100;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -500;
            this._host.blockZ[this._host.n][4] = 500;
            this._host.blockX[this._host.n][1] = -190;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -500;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 100;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
         }
         if (this._host.arenaShape == -3)
         {
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -310;
            this._host.blockZ[this._host.n][4] = -110;
            this._host.blockX[this._host.n][1] = -300;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -285;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 163;
            this._host.blockClimb[this._host.n] = 1000;
            this._host.blockSquare[this._host.n] = 1;
         }
         if (this._host.arenaShape == -4)
         {
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -500;
            this._host.blockZ[this._host.n][4] = 500;
            this._host.blockX[this._host.n][1] = 500;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = 200;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 100;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = 200;
            this._host.blockZ[this._host.n][4] = 500;
            this._host.blockX[this._host.n][1] = 500;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -500;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 100;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -500;
            this._host.blockZ[this._host.n][4] = -200;
            this._host.blockX[this._host.n][1] = 500;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -500;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 100;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
            ++this._host.n;
            this._host.blockX[this._host.n] = new Array();
            this._host.blockZ[this._host.n] = new Array();
            this._host.blockY[this._host.n] = new Array();
            this._host.blockX[this._host.n][4] = -500;
            this._host.blockZ[this._host.n][4] = 500;
            this._host.blockX[this._host.n][1] = -200;
            this._host.blockZ[this._host.n][1] = this._host.blockZ[this._host.n][4];
            this._host.blockX[this._host.n][3] = this._host.blockX[this._host.n][4];
            this._host.blockZ[this._host.n][3] = -500;
            this._host.blockX[this._host.n][2] = this._host.blockX[this._host.n][1];
            this._host.blockZ[this._host.n][2] = this._host.blockZ[this._host.n][3];
            this._host.blockY[this._host.n][1] = 0;
            this._host.blockY[this._host.n][2] = 100;
            this._host.blockClimb[this._host.n] = 0;
            this._host.blockSquare[this._host.n] = 1;
         }
         this._host.no_blocks = this._host.n;
      }

      public function InsideBlock(v:int, checkX:Number, checkZ:Number, offset:Number):int
      {
         var inside:int = 0;
         var northEdge:Number = NaN;
         var southEdge:Number = NaN;
         var eastEdge:Number = NaN;
         var westEdge:Number = NaN;
         inside = 0;
         if (checkX > this._host.FindLowest(this._host.blockX[v][3], this._host.blockX[v][4]) - offset && checkX < this._host.FindHighest(this._host.blockX[v][1], this._host.blockX[v][2]) + offset)
         {
            if (checkZ > this._host.FindLowest(this._host.blockZ[v][2], this._host.blockZ[v][3]) - offset && checkZ < this._host.FindHighest(this._host.blockZ[v][1], this._host.blockZ[v][4]) + offset)
            {
               if (this._host.blockSquare[v] > 0)
               {
                  inside = 1;
               }
               else
               {
                  northEdge = this._host.AngleEdgeZ(this._host.blockX[v][4], this._host.blockZ[v][4], this._host.blockX[v][1], this._host.blockZ[v][1], checkX);
                  southEdge = this._host.AngleEdgeZ(this._host.blockX[v][3], this._host.blockZ[v][3], this._host.blockX[v][2], this._host.blockZ[v][2], checkX);
                  eastEdge = this._host.AngleEdgeX(this._host.blockX[v][2], this._host.blockZ[v][2], this._host.blockX[v][1], this._host.blockZ[v][1], checkZ);
                  westEdge = this._host.AngleEdgeX(this._host.blockX[v][3], this._host.blockZ[v][3], this._host.blockX[v][4], this._host.blockZ[v][4], checkZ);
                  if (checkX > westEdge - offset && checkX < eastEdge + offset && checkZ > southEdge - offset && checkZ < northEdge + offset)
                  {
                     inside = 1;
                  }
               }
            }
         }
         return inside;
      }

      public function EnforceBlocks(cyc:int):void
      {
         var tempX:Number = NaN;
         var tempZ:Number = NaN;
         var tempOldX:Number = NaN;
         var tempOldZ:Number = NaN;
         tempX = Number(this._host.pX[cyc]);
         var tempY:Number = Number(this._host.pY[cyc]);
         tempZ = Number(this._host.pZ[cyc]);
         tempOldX = Number(this._host.pOldX[cyc]);
         tempOldZ = Number(this._host.pOldZ[cyc]);
         this._host.runBlock = 0;
         this._host.plat = this._host.pPlatform[cyc];
         if (this._host.plat > 100 && this._host.plat < 1000)
         {
            if (this._host.iType[this._host.plat - 100] == 2 && this._host.pStep[cyc] < 6)
            {
               if (this._host.pY[cyc] < this._host.iY[this._host.plat - 100] + this._host.iHeight[this._host.iType[this._host.plat - 100]])
               {
                  if (this._host.AttackViable(cyc) <= 2)
                  {
                     this._host.pExcusedItems[cyc] = 1;
                     this._host.pExcusedPlays[cyc] = 1;
                  }
               }
            }
         }
         if (tempX != tempOldX || tempZ != tempOldZ || this._host.plat > 100 && this._host.plat < 1000)
         {
            if (this._host.pExcusedPlays[cyc] == 0)
            {
               this._host.PlayerBlocks(cyc);
            }
            if (this._host.no_items > 0 && this._host.pExcusedItems[cyc] == 0)
            {
               this._host.ItemBlocks(cyc);
            }
            if (this._host.pExcusedWorld[cyc] == 0)
            {
               if (this._host.plat >= 1000)
               {
                  this._host.PlatformBlocks(cyc);
               }
               if (this._host.plat >= 1 && this._host.plat <= 8 || this._host.plat >= 31 && this._host.plat <= 58)
               {
                  this._host.ApronBlocks(cyc);
               }
               if (this._host.no_blocks > 0)
               {
                  if (this._host.plat == 0)
                  {
                     this._host.WorldBlocks(cyc);
                  }
                  if (this._host.plat > 100 && this._host.plat < 1000)
                  {
                     this._host.WorldBlocks(cyc);
                  }
               }
            }
            if (this._host.no_items > 0)
            {
               if (this._host.pExcusedItems[cyc] == 0 || this._host.pAnim[cyc] >= 15 && this._host.pAnim[cyc] < 50 && this._host.pAnim[cyc] != 33 && this._host.pAnim[cyc] != 36 && this._host.pAnim[cyc] != 45)
               {
                  this._host.ExtraItemBlocks(cyc);
               }
            }
         }
         if (this._host.runBlock != 0)
         {
            if (this._host.pAnim[cyc] == 10 && this._host.pRun[cyc] < 0 || this._host.pAnim[cyc] == 15 && this._host.runBlock > 0)
            {
               this._host.PainSound(cyc, this._host.RndDec(0.5, 1));
               this._host.Pop(cyc, 0, 0);
               this._host.entScore += this._host.pPop[cyc];
               this._host.ProduceSound(this._host.sHighImpact[this._host.Rnd(3, 5)], this._host.pX[cyc], this._host.pZ[cyc], 1);
               this._host.pain = this._host.Rnd(1, 3) * 100;
               this._host.pHealth[cyc] -= this._host.pain;
               this._host.pDT[cyc] = this._host.GetDT(cyc, this._host.pain);
               this._host.pHP[cyc] = 0;
               this._host.pTravelA[cyc] = this._host.pA[cyc];
               this._host.pTravel[cyc] = 1;
               if (this._host.runBlock < 0 || this._host.Rnd(0, 1) == 0)
               {
                  this._host.pTravelA[cyc] = this._host.pA[cyc] + 180;
               }
               if (this._host.runBlock < 0)
               {
                  this._host.FindFallOuts(cyc, this._host.pA[cyc], 1, 1);
               }
               this._host.RiskHeadDamage(cyc, 1);
               if (this._host.runBlock == -1 || this._host.runBlock == -2)
               {
                  if (this._host.no_ropes == 0 && this._host.Rnd(0, 1) == 0)
                  {
                     this._host.pTravelA[cyc] = this._host.pA[cyc];
                  }
                  this._host.ShakeRing(0, 3);
                  if (this._host.arenaCage > 0)
                  {
                     this._host.nearest = this._host.NearestRopes(this._host.pX[cyc], this._host.pZ[cyc]);
                     this._host.ProduceSound(this._host.sCageSmash, this._host.pX[cyc], this._host.pZ[cyc], this._host.RndDec(0.5, 1));
                     if (this._host.pGround[cyc] == this._host.ringGround)
                     {
                        this._host.ShakeCage(this._host.nearest, -1, 3);
                     }
                     else
                     {
                        this._host.ShakeCage(this._host.nearest, 1, 3);
                     }
                     if (this._host.cageDoor[this._host.nearest] == 1 && this._host.Rnd(0, 4) == 0)
                     {
                        this._host.Pop(0, -2, 1);
                        this._host.entScore += this._host.pPop[cyc];
                        this._host.cageDoor[this._host.nearest] = 2;
                        this._host.cageAnim[this._host.nearest] = 12;
                        this._host.cageAnimTim[this._host.nearest] = 0;
                     }
                  }
               }
               if (this._host.runBlock > 100)
               {
                  this._host.v = this._host.runBlock - 100;
                  this._host.ProduceSound(this._host.sItem, this._host.iX[this._host.v], this._host.iZ[this._host.v], 1);
                  this._host.RockItem(this._host.v, this._host.Rnd(-5, 5), this._host.Rnd(-5, 5));
                  this._host.pHealth[cyc] -= this._host.iDamage[this._host.iType[this._host.v]];
               }
               if (this._host.runBlock > 0 && this._host.runBlock < 100)
               {
                  this._host.v = this._host.runBlock;
                  this._host.viable = this._host.AttackViable(this._host.v);
                  if (this._host.viable >= 1 && this._host.viable <= 2)
                  {
                     this._host.PainSound(this._host.v, this._host.RndDec(0.5, 1));
                     this._host.pain = this._host.Rnd(1, 3) * 100;
                     this._host.pHealth[this._host.v] -= this._host.pain;
                     this._host.pDT[this._host.v] = this._host.GetDT(this._host.v, this._host.pain);
                     this._host.pHP[this._host.v] -= this._host.pain / 50 * (150 - this._host.pStat[this._host.v][6]);
                     if (this._host.pRunUp[this._host.v] > 0)
                     {
                        this._host.pHP[this._host.v] = 0;
                     }
                     this._host.pTravelA[this._host.v] = this._host.pA[cyc];
                     this._host.pTravel[this._host.v] = 1;
                     this._host.ImpactChecks(cyc, this._host.v);
                     this._host.HitReaction(this._host.v, 11);
                  }
               }
            }
         }
         if (this._host.arenaShape == -1)
         {
            if (this._host.pZ[cyc] > 115 && this._host.pOldZ[cyc] < 115)
            {
               this._host.ProduceSound(this._host.sGlass, this._host.pX[cyc], this._host.pZ[cyc], 1);
               this._host.tWindow.filters[0].texture = this._host.tBrokenWindow;
            }
         }
         this._host.anim = this._host.pAnim[cyc];
         if (this._host.anim == 0 || this._host.anim == 10)
         {
            this._host.FixLocation(cyc);
         }
         if (this._host.pZ[cyc] > 320 && this._host.pActive[cyc] > 0)
         {
            if (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10)
            {
               if (this._host.pControl[cyc] == 0 && this._host.matchState > 0 && this._host.pEliminated[cyc] > 0)
               {
                  this._host.RemovePlayer(cyc);
               }
               if (cyc == this._host.matchPlayer && this._host.matchState < 0)
               {
                  this._host.sBack.play();
                  this._host.go = 1;
               }
            }
         }
         if (this._host.pActive[cyc] == 2 && this._host.pControl[cyc] == 0)
         {
            if (this._host.pOldZ[cyc] > 114 && this._host.pZ[cyc] < 114)
            {
               this._host.pAgenda[cyc] = 0;
               this._host.pOldAgenda[cyc] = -1;
               if (this._host.Rnd(0, 1) == 0 && this._host.ringShape >= 1 && this._host.ringShape <= 3)
               {
                  this._host.pGoalZ[cyc] = this._host.Rnd(90, 110);
                  this._host.pOldAgenda[cyc] = 0;
                  if (this._host.matchTeams > 0)
                  {
                     if (this._host.pTeam[cyc] == 2)
                     {
                        this._host.pGoalX[cyc] = this._host.Rnd(90, 120);
                     }
                     else
                     {
                        this._host.pGoalX[cyc] = -this._host.Rnd(90, 120);
                     }
                  }
                  else if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.pGoalX[cyc] = this._host.Rnd(90, 120);
                  }
                  else
                  {
                     this._host.pGoalX[cyc] = -this._host.Rnd(90, 120);
                  }
               }
            }
            this._host.range = 80 * this._host.ringSize;
            if (this._host.pOldX[cyc] > -this._host.range && this._host.pX[cyc] < -this._host.range || this._host.pOldX[cyc] < this._host.range && this._host.pX[cyc] > this._host.range)
            {
               if (this._host.ringShape >= 1 && this._host.ringShape <= 3)
               {
                  this._host.pAgenda[cyc] = 0;
                  this._host.pOldAgenda[cyc] = 0;
                  if (this._host.pX[cyc] < 0)
                  {
                     this._host.pGoalX[cyc] = -this._host.Rnd(90, 120);
                  }
                  else
                  {
                     this._host.pGoalX[cyc] = this._host.Rnd(90, 120);
                  }
                  this._host.pGoalZ[cyc] = -this._host.Rnd(90, 120);
               }
            }
         }
         if (this._host.pFriction[cyc] > 0)
         {
            this._host.pFriction[cyc] = this._host.pFriction[cyc] - 1;
         }
         if (this._host.pFriction[cyc] > 10)
         {
            this._host.pFriction[cyc] = 10;
         }
         this._host.moving = 0;
         this._host.anim = this._host.pAnim[cyc];
         if (this._host.anim == 10 || this._host.anim == 94)
         {
            this._host.moving = 1;
         }
         if (this._host.moving > 0 && Math.round(this._host.pX[cyc]) == Math.round(this._host.pOldX[cyc]) && Math.round(this._host.pZ[cyc]) == Math.round(this._host.pOldZ[cyc]))
         {
            this._host.pNowhere[cyc] += 1;
         }
         else if (this._host.pNowhere[cyc] > 0)
         {
            this._host.pNowhere[cyc] = this._host.pNowhere[cyc] - 1;
         }
         if (this._host.pAnim[cyc] != 15)
         {
            this._host.pOldX[cyc] = this._host.pX[cyc];
            this._host.pOldZ[cyc] = this._host.pZ[cyc];
         }
         this._host.pOldY[cyc] = this._host.pY[cyc];
         this._host.pExcusedPlays[cyc] = 0;
         this._host.pExcusedWorld[cyc] = 0;
         this._host.pExcusedItems[cyc] = 0;
      }

      public function WorldBlocks(cyc:int):void
      {
         var tempX:Number = NaN;
         var tempY:Number = NaN;
         var tempZ:Number = NaN;
         var tempOldX:Number = NaN;
         var tempOldY:Number = NaN;
         var tempOldZ:Number = NaN;
         var closestSide:int = 0;
         var northEdge:Number = NaN;
         var northDistance:Number = NaN;
         var southEdge:Number = NaN;
         var southDistance:Number = NaN;
         var eastEdge:Number = NaN;
         var eastDistance:Number = NaN;
         var westEdge:Number = NaN;
         var westDistance:Number = NaN;
         tempX = Number(this._host.pX[cyc]);
         tempY = Number(this._host.pY[cyc]);
         tempZ = Number(this._host.pZ[cyc]);
         tempOldX = Number(this._host.pOldX[cyc]);
         tempOldY = Number(this._host.pOldY[cyc]);
         tempOldZ = Number(this._host.pOldZ[cyc]);
         this._host.plat = this._host.pPlatform[cyc];
         for (this._host.v = 1; this._host.v <= this._host.no_blocks; ++this._host.v)
         {
            this._host.contact = 0;
            this._host.excused = 0;
            if (this._host.arenaShape == -1)
            {
               if (this._host.pAnim[cyc] >= 690 && this._host.pAnim[cyc] <= 699)
               {
                  if (tempZ >= 109 && tempX > -55 && tempX < 55)
                  {
                     this._host.excused = 1;
                     trace(this._host.gotim + " P" + cyc + " excused window because " + tempX + "x" + tempZ);
                  }
               }
            }
            this._host.tY = this._host.blockY[this._host.v][2];
            if (this._host.blockClimb[this._host.v] >= 1 && this._host.blockClimb[this._host.v] <= 8)
            {
               if (this._host.FlyViable(cyc) && this._host.pAnim[cyc] != 34 && this._host.pAnim[cyc] != 35)
               {
                  if (this._host.arenaCage > 0)
                  {
                     this._host.tY = this._host.cageTop - 25;
                  }
                  else
                  {
                     this._host.tY = this._host.ringGround - 1;
                  }
               }
               if (this._host.plat > 100 && this._host.plat < 1000)
               {
                  this._host.tY = tempY;
               }
            }
            if (tempY >= this._host.blockY[this._host.v][1] && tempY <= this._host.tY && this._host.excused == 0)
            {
               if (this._host.blockSquare[this._host.v] > 0)
               {
                  this._host.northSide = this._host.blockZ[this._host.v][1];
                  this._host.southSide = this._host.blockZ[this._host.v][2];
                  this._host.eastSide = this._host.blockX[this._host.v][1];
                  this._host.westSide = this._host.blockX[this._host.v][4];
                  if (tempX >= this._host.westSide && tempX <= this._host.eastSide && tempZ >= this._host.southSide && tempZ <= this._host.northSide)
                  {
                     if (tempOldY > this._host.blockY[this._host.v][2])
                     {
                        this._host.RedirectFlight(cyc);
                        trace("Staying above block " + this._host.v + " (" + this._host.pTravelA[cyc] + ")");
                     }
                     else
                     {
                        if (tempOldX >= this._host.westSide && tempOldX <= this._host.eastSide)
                        {
                           if (tempOldZ > this._host.northSide || tempOldZ < this._host.southSide)
                           {
                              this._host.contact = this._host.v;
                              this._host.pZ[cyc] = tempOldZ;
                              tempZ = Number(this._host.pZ[cyc]);
                              if ((this._host.ringShape == 1 || this._host.ringShape == 4) && this._host.blockClimb[this._host.v] >= 1 && this._host.blockClimb[this._host.v] <= 8)
                              {
                                 if (this._host.contact == 2 || this._host.contact == 4)
                                 {
                                    if (tempZ > 0)
                                    {
                                       this._host.contact = 1;
                                    }
                                    else
                                    {
                                       this._host.contact = 3;
                                    }
                                 }
                                 if (this._host.contact == 6 || this._host.contact == 8)
                                 {
                                    if (tempZ > 0)
                                    {
                                       this._host.contact = 5;
                                    }
                                    else
                                    {
                                       this._host.contact = 7;
                                    }
                                 }
                              }
                           }
                        }
                        if (tempOldZ >= this._host.southSide && tempOldZ <= this._host.northSide)
                        {
                           if (tempOldX < this._host.westSide || tempOldX > this._host.eastSide)
                           {
                              this._host.contact = this._host.v;
                              this._host.pX[cyc] = tempOldX;
                              tempX = Number(this._host.pX[cyc]);
                              if ((this._host.ringShape == 1 || this._host.ringShape == 4) && this._host.blockClimb[this._host.v] >= 1 && this._host.blockClimb[this._host.v] <= 8)
                              {
                                 if (this._host.contact == 1 || this._host.contact == 3)
                                 {
                                    if (tempX > 0)
                                    {
                                       this._host.contact = 2;
                                    }
                                    else
                                    {
                                       this._host.contact = 4;
                                    }
                                 }
                                 if (this._host.contact == 5 || this._host.contact == 7)
                                 {
                                    if (tempX > 0)
                                    {
                                       this._host.contact = 6;
                                    }
                                    else
                                    {
                                       this._host.contact = 4;
                                    }
                                 }
                              }
                           }
                        }
                        if (this._host.contact == 0)
                        {
                           if (tempOldX < this._host.westSide || tempOldX > this._host.eastSide)
                           {
                              this._host.contact = this._host.v;
                              this._host.pX[cyc] = tempOldX;
                              tempX = Number(this._host.pX[cyc]);
                           }
                           if (tempOldZ > this._host.northSide || tempOldZ < this._host.southSide)
                           {
                              this._host.contact = this._host.v;
                              this._host.pZ[cyc] = tempOldZ;
                              tempZ = Number(this._host.pZ[cyc]);
                           }
                        }
                     }
                  }
               }
               else if (tempX >= this._host.FindLowest(this._host.blockX[this._host.v][3], this._host.blockX[this._host.v][4]) && tempX <= this._host.FindHighest(this._host.blockX[this._host.v][1], this._host.blockX[this._host.v][2]))
               {
                  if (tempZ >= this._host.FindLowest(this._host.blockZ[this._host.v][2], this._host.blockZ[this._host.v][3]) && tempZ <= this._host.FindHighest(this._host.blockZ[this._host.v][1], this._host.blockZ[this._host.v][4]))
                  {
                     if (tempOldY > this._host.blockY[this._host.v][2])
                     {
                        if (this._host.InsideBlock(this._host.v, tempX, tempZ, 0))
                        {
                           this._host.RedirectFlight(cyc);
                           trace("Staying above block " + this._host.v);
                        }
                     }
                     else
                     {
                        closestSide = 0;
                        northEdge = this._host.AngleEdgeZ(this._host.blockX[this._host.v][4], this._host.blockZ[this._host.v][4], this._host.blockX[this._host.v][1], this._host.blockZ[this._host.v][1], tempOldX);
                        northDistance = Math.abs(tempOldZ - northEdge);
                        southEdge = this._host.AngleEdgeZ(this._host.blockX[this._host.v][3], this._host.blockZ[this._host.v][3], this._host.blockX[this._host.v][2], this._host.blockZ[this._host.v][2], tempOldX);
                        southDistance = Math.abs(tempOldZ - southEdge);
                        eastEdge = this._host.AngleEdgeX(this._host.blockX[this._host.v][2], this._host.blockZ[this._host.v][2], this._host.blockX[this._host.v][1], this._host.blockZ[this._host.v][1], tempOldZ);
                        eastDistance = Math.abs(tempOldX - eastEdge);
                        westEdge = this._host.AngleEdgeX(this._host.blockX[this._host.v][3], this._host.blockZ[this._host.v][3], this._host.blockX[this._host.v][4], this._host.blockZ[this._host.v][4], tempOldZ);
                        westDistance = Math.abs(tempOldX - westEdge);
                        if (tempOldX >= this._host.blockX[this._host.v][4] && tempOldX <= this._host.blockX[this._host.v][1] && tempOldZ > this._host.FindLowest(this._host.blockZ[this._host.v][1], this._host.blockZ[this._host.v][4]) && northDistance <= southDistance)
                        {
                           closestSide = 1;
                        }
                        if (tempOldX >= this._host.blockX[this._host.v][3] && tempOldX <= this._host.blockX[this._host.v][2] && tempOldZ < this._host.FindHighest(this._host.blockZ[this._host.v][2], this._host.blockZ[this._host.v][3]) && southDistance <= northDistance)
                        {
                           closestSide = 3;
                        }
                        if (tempOldZ >= this._host.blockZ[this._host.v][2] && tempOldZ <= this._host.blockZ[this._host.v][1] && tempOldX > this._host.FindLowest(this._host.blockX[this._host.v][1], this._host.blockX[this._host.v][2]) && eastDistance <= westDistance)
                        {
                           closestSide = 2;
                        }
                        if (tempOldZ >= this._host.blockZ[this._host.v][3] && tempOldZ <= this._host.blockZ[this._host.v][4] && tempOldX < this._host.FindHighest(this._host.blockX[this._host.v][3], this._host.blockX[this._host.v][4]) && westDistance <= eastDistance)
                        {
                           closestSide = 4;
                        }
                        if (tempX >= this._host.blockX[this._host.v][4] && tempX <= this._host.blockX[this._host.v][1] && closestSide == 1)
                        {
                           this._host.edgeZ = this._host.AngleEdgeZ(this._host.blockX[this._host.v][4], this._host.blockZ[this._host.v][4], this._host.blockX[this._host.v][1], this._host.blockZ[this._host.v][1], tempX);
                           if (tempZ < this._host.edgeZ)
                           {
                              this._host.pZ[cyc] = this._host.edgeZ;
                              tempZ = Number(this._host.pZ[cyc]);
                              this._host.contact = this._host.v;
                           }
                        }
                        if (tempX >= this._host.blockX[this._host.v][3] && tempX <= this._host.blockX[this._host.v][2] && closestSide == 3)
                        {
                           this._host.edgeZ = this._host.AngleEdgeZ(this._host.blockX[this._host.v][3], this._host.blockZ[this._host.v][3], this._host.blockX[this._host.v][2], this._host.blockZ[this._host.v][2], tempX);
                           if (tempZ > this._host.edgeZ)
                           {
                              this._host.pZ[cyc] = this._host.edgeZ;
                              tempZ = Number(this._host.pZ[cyc]);
                              this._host.contact = this._host.v;
                           }
                        }
                        if (tempZ >= this._host.blockZ[this._host.v][2] && tempZ <= this._host.blockZ[this._host.v][1] && closestSide == 2)
                        {
                           this._host.edgeX = this._host.AngleEdgeX(this._host.blockX[this._host.v][2], this._host.blockZ[this._host.v][2], this._host.blockX[this._host.v][1], this._host.blockZ[this._host.v][1], tempZ);
                           if (tempX < this._host.edgeX)
                           {
                              this._host.pX[cyc] = this._host.edgeX;
                              tempX = Number(this._host.pX[cyc]);
                              this._host.contact = this._host.v;
                           }
                        }
                        if (tempZ >= this._host.blockZ[this._host.v][3] && tempZ <= this._host.blockZ[this._host.v][4] && closestSide == 4)
                        {
                           this._host.edgeX = this._host.AngleEdgeX(this._host.blockX[this._host.v][3], this._host.blockZ[this._host.v][3], this._host.blockX[this._host.v][4], this._host.blockZ[this._host.v][4], tempZ);
                           if (tempX > this._host.edgeX)
                           {
                              this._host.pX[cyc] = this._host.edgeX;
                              tempX = Number(this._host.pX[cyc]);
                              this._host.contact = this._host.v;
                           }
                        }
                     }
                  }
               }
            }
            if (this._host.contact > 0)
            {
               this._host.pFriction[cyc] += 2;
               if (this._host.blockClimb[this._host.contact] >= 1 && this._host.blockClimb[this._host.contact] <= 8)
               {
                  this._host.runBlock = -1;
               }
               else
               {
                  this._host.runBlock = -3;
               }
            }
            if (this._host.contact > 0 && this._host.blockClimb[this._host.contact] > 0 && this._host.plat == 0)
            {
               this._host.n = this._host.blockClimb[this._host.contact];
               if (this._host.pAnim[cyc] == 10 && this._host.pRun[cyc] >= 0 && this._host.pDizzy[cyc] <= 0 && this._host.pBlind[cyc] <= 0)
               {
                  if (this._host.pFriction[cyc] >= 10)
                  {
                     this._host.FindCornerClimbing(cyc);
                  }
               }
               if (this._host.pRun[cyc] < 0 && this._host.pAnim[cyc] == 10)
               {
                  this._host.FindCornerSlumps(cyc, this._host.pA[cyc]);
                  if (this._host.pAnim[cyc] == 500 && this._host.pGround[cyc] == this._host.ringGround && this._host.Rnd(0, 3) == 0)
                  {
                     this._host.pAnim[cyc] = 10;
                     this._host.runBlock = -2;
                  }
               }
               if (this._host.no_ropes > 0 && this._host.n >= 1 && this._host.n <= this._host.no_ropes && this._host.runBlock != -2)
               {
                  if (this._host.pRun[cyc] != 0 && this._host.pAnim[cyc] == 10 || this._host.pAnim[cyc] >= 11 && this._host.pAnim[cyc] <= 14)
                  {
                     if (tempY == this._host.ringGround && this._host.ApronViable(this._host.n, tempX, tempZ) && this._host.pDizzy[cyc] <= 0 && this._host.pBlind[cyc] <= 0)
                     {
                        if (this._host.InsideRing(tempX, tempZ, -15))
                        {
                           if (this._host.pFoc[cyc] > 0 && this._host.pGround[this._host.pFoc[cyc]] == this._host.arenaGround && this._host.pRun[cyc] >= 0)
                           {
                              this._host.FindRollOuts(cyc);
                           }
                           else
                           {
                              this._host.abort = 0;
                              if (this._host.pControl[cyc] == 0 && this._host.pRun[cyc] >= 0)
                              {
                                 if (this._host.InsideRing(this._host.pTX[cyc], this._host.pTZ[cyc], -20) == 0)
                                 {
                                    this._host.abort = 1;
                                    trace("Preventing CPU whip because target is outside");
                                 }
                                 if (this._host.pFoc[cyc] > 0 && this._host.pAgenda[cyc] == 1 && this._host.pPlatform[this._host.pFoc[cyc]] >= 1 && this._host.pPlatform[this._host.pFoc[cyc]] <= 8)
                                 {
                                    this._host.abort = 0;
                                 }
                              }
                              if (this._host.abort == 0)
                              {
                                 this._host.ChangeAnim(cyc, 15);
                                 this._host.pTravelA[cyc] = this._host.ropeA[this._host.n] - 90;
                                 this._host.pPlatformX[cyc] = this._host.pX[cyc] + this._host.AdvanceX(this._host.pTravelA[cyc] + 90, 5 * this._host.ringSize);
                                 this._host.pPlatformZ[cyc] = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.pTravelA[cyc] + 90, 5 * this._host.ringSize);
                                 this._host.ropeAnim[this._host.n] = 30 + this._host.RopeSegment(this._host.n, this._host.pX[cyc], this._host.pZ[cyc]);
                                 this._host.ropeAnimTim[this._host.n] = 0;
                                 this._host.runBlock = 0;
                              }
                           }
                        }
                     }
                  }
                  if (tempY == this._host.ringGround && this._host.pPlatform[cyc] == 0 && this._host.ropeAnim[this._host.n] == 0)
                  {
                     this._host.ropeAnim[this._host.n] = 30 + this._host.RopeSegment(this._host.n, this._host.pX[cyc], this._host.pZ[cyc]);
                     this._host.ropeAnimTim[this._host.n] = this._host.Rnd(25, 57);
                  }
               }
               if (this._host.n >= 1 && this._host.n <= 8 && (this._host.pAnim[cyc] == 10 || this._host.pAnim[cyc] == 141) && this._host.pDizzy[cyc] <= 0 && this._host.pBlind[cyc] <= 0)
               {
                  if (this._host.pFriction[cyc] >= 10 || this._host.pRun[cyc] != 0 || this._host.pAgenda[cyc] == 2)
                  {
                     this._host.pFriction[cyc] = 0;
                     if (this._host.pGround[cyc] == this._host.ringGround && this._host.ApronViable(this._host.n, tempX, tempZ) && this._host.pRun[cyc] >= 0)
                     {
                        if (this._host.pControl[cyc] > 0)
                        {
                           this._host.range = -10;
                        }
                        else
                        {
                           this._host.range = -15;
                        }
                        if (this._host.ringShape == 2)
                        {
                           --this._host.range;
                        }
                        if (this._host.ringShape == 3)
                        {
                           this._host.range -= 3;
                        }
                        if (this._host.blockSquare[this._host.v] == 0)
                        {
                           this._host.range *= 1.5;
                        }
                        this._host.inside = this._host.InsideRing(tempX, tempZ, this._host.range);
                        if (this._host.inside > 0 && this._host.InsideRing(this._host.pTX[cyc], this._host.pTZ[cyc], this._host.range) != this._host.inside)
                        {
                           if (this._host.no_ropes > 0)
                           {
                              if (this._host.FindTags(cyc) == 0)
                              {
                                 this._host.pPlatform[cyc] = this._host.n;
                                 this._host.plat = this._host.pPlatform[cyc];
                                 this._host.ropeAnim[this._host.plat] = 10 + this._host.RopeSegment(this._host.plat, this._host.pX[cyc], this._host.pZ[cyc]);
                                 this._host.ropeAnimTim[this._host.plat] = 0;
                                 this._host.ChangeAnim(cyc, 20);
                                 this._host.pA[cyc] = this._host.ropeA[this._host.plat];
                                 this._host.pTravelA[cyc] = this._host.pA[cyc];
                                 this._host.pTravel[cyc] = 1.4;
                              }
                           }
                           else if (this._host.arenaCage > 0 && this._host.FindCageGap(cyc, this._host.n) == 0)
                           {
                              if (this._host.pCarrying[cyc] == 0)
                              {
                                 this._host.ChangeAnim(cyc, 40);
                                 this._host.pPlatform[cyc] = 30 + this._host.n;
                                 this._host.pPlatformA[cyc] = this._host.ropeA[this._host.pPlatform[cyc] - 30];
                              }
                           }
                           else if (this._host.ExitBlock(cyc) == 0)
                           {
                              this._host.ChangeAnim(cyc, 22);
                              this._host.pTravelA[cyc] = this._host.ropeA[this._host.n];
                              this._host.pTravel[cyc] = 1.4;
                           }
                        }
                     }
                     if ((this._host.pGround[cyc] == this._host.arenaGround || (this._host.matchPreset == 26 && this._host.pGround[cyc] == 25)) && this._host.ApronViable(this._host.n, tempX, tempZ) && this._host.EntryBlock(cyc) <= 1)
                     {
                        if (this._host.InsideRing(tempX, tempZ, 0) == 0)
                        {
                           this._host.angle = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
                           if (this._host.AngleDistance(this._host.angle, this._host.ropeA[this._host.n]) > 100)
                           {
                              this._host.blocked = 0;
                              if (this._host.pControl[cyc] == 0 && this._host.EntryBlock(cyc) > 0)
                              {
                                 if (this._host.InsideRing(this._host.pTX[cyc], this._host.pTZ[cyc], 0) == 0)
                                 {
                                    this._host.blocked = 1;
                                    trace("Preventing CPU from entering ring while walking around it");
                                 }
                                 else if (this._host.InsideRing(this._host.pTX[cyc], this._host.pTZ[cyc], -20) == 0 && this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pGoalX[cyc], this._host.pGoalZ[cyc], 20) == 0)
                                 {
                                    this._host.blocked = 1;
                                    trace("Preventing climb up until closer");
                                 }
                              }
                              if (this._host.pRun[cyc] < 0)
                              {
                                 if (this._host.TouchingCorner(this._host.pX[cyc], this._host.pZ[cyc], 20))
                                 {
                                    this._host.blocked = 1;
                                    trace("Blocked from rolling in because of corner");
                                 }
                              }
                              if (this._host.blocked == 0)
                              {
                                 if (this._host.arenaCage > 0 && this._host.FindCageGap(cyc, this._host.n) == 0)
                                 {
                                    if (this._host.pCarrying[cyc] == 0 && this._host.pRun[cyc] >= 0)
                                    {
                                       this._host.ChangeAnim(cyc, 40);
                                       this._host.pPlatform[cyc] = 50 + this._host.n;
                                       this._host.pPlatformA[cyc] = this._host.ropeA[this._host.pPlatform[cyc] - 50] + 180;
                                    }
                                 }
                                 else if (this._host.pRun[cyc] != 0 && this._host.EntryBlock(cyc) == 0 && this._host.pCarrying[cyc] == 0)
                                 {
                                    this._host.ChangeAnim(cyc, 37);
                                    this._host.runBlock = 0;
                                    this._host.pTravelA[cyc] = this._host.ropeA[this._host.n] + 180;
                                    this._host.pTravel[cyc] = 0;
                                    this._host.pPlatformY[cyc] = this._host.ringGround;
                                 }
                                 else if (this._host.pRun[cyc] >= 0)
                                 {
                                    this._host.pPlatform[cyc] = this._host.n;
                                    this._host.plat = this._host.pPlatform[cyc];
                                    this._host.ChangeAnim(cyc, 23);
                                    this._host.pTravelA[cyc] = this._host.ropeA[this._host.n] + 180;
                                    this._host.pTravel[cyc] = 0;
                                    this._host.pPlatformY[cyc] = this._host.ringGround;
                                 }
                              }
                           }
                        }
                     }
                  }
               }
               if (this._host.blockClimb[this._host.contact] >= 1000 && this._host.pAnim[cyc] == 10 && this._host.pRun[cyc] >= 0 && this._host.pDizzy[cyc] <= 0 && this._host.pBlind[cyc] <= 0)
               {
                  if (this._host.pFriction[cyc] >= 10)
                  {
                     this._host.v = this._host.contact;
                     this._host.pPlatform[cyc] = 1000 + this._host.v;
                     this._host.centreX = (this._host.blockX[this._host.v][4] + this._host.blockX[this._host.v][1]) / 2;
                     this._host.centreZ = (this._host.blockZ[this._host.v][2] + this._host.blockZ[this._host.v][1]) / 2;
                     this._host.angle = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.centreX, this._host.centreZ);
                     this._host.pPlatformA[cyc] = this._host.angle;
                     if (this._host.pX[cyc] >= this._host.blockX[this._host.v][4] && this._host.pX[cyc] <= this._host.blockX[this._host.v][1])
                     {
                        if (this._host.pZ[cyc] > this._host.blockZ[this._host.v][2])
                        {
                           this._host.pPlatformA[cyc] = 180;
                        }
                        if (this._host.pZ[cyc] < this._host.blockZ[this._host.v][1])
                        {
                           this._host.pPlatformA[cyc] = 0;
                        }
                     }
                     if (this._host.pZ[cyc] >= this._host.blockZ[this._host.v][2] && this._host.pZ[cyc] <= this._host.blockZ[this._host.v][1])
                     {
                        if (this._host.pX[cyc] < this._host.blockX[this._host.v][4])
                        {
                           this._host.pPlatformA[cyc] = 90;
                        }
                        if (this._host.pX[cyc] > this._host.blockX[this._host.v][1])
                        {
                           this._host.pPlatformA[cyc] = 270;
                        }
                     }
                     this._host.range = 8;
                     this._host.pPlatformX[cyc] = this._host.pX[cyc] + this._host.AdvanceX(this._host.pPlatformA[cyc], this._host.range);
                     this._host.pPlatformZ[cyc] = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.pPlatformA[cyc], this._host.range);
                     if (this._host.pPlatformX[cyc] < this._host.blockX[this._host.v][4] + this._host.range)
                     {
                        this._host.pPlatformX[cyc] = this._host.blockX[this._host.v][4] + this._host.range;
                     }
                     if (this._host.pPlatformX[cyc] > this._host.blockX[this._host.v][1] - this._host.range)
                     {
                        this._host.pPlatformX[cyc] = this._host.blockX[this._host.v][1] - this._host.range;
                     }
                     if (this._host.pPlatformZ[cyc] < this._host.blockZ[this._host.v][2] + this._host.range)
                     {
                        this._host.pPlatformZ[cyc] = this._host.blockZ[this._host.v][2] + this._host.range;
                     }
                     if (this._host.pPlatformZ[cyc] > this._host.blockZ[this._host.v][1] - this._host.range)
                     {
                        this._host.pPlatformZ[cyc] = this._host.blockZ[this._host.v][1] - this._host.range;
                     }
                     this._host.pPlatformY[cyc] = this._host.blockY[this._host.v][2];
                     this._host.ChangeAnim(cyc, 33);
                     this._host.pFriction[cyc] = 0;
                     trace("Platform=" + this._host.pPlatform[cyc] + " X=" + this._host.pPlatformX[cyc] + " Z=" + this._host.pPlatformZ[cyc]);
                  }
               }
            }
         }
      }

      public function PlatformBlocks(cyc:int):void
      {
         this._host.v = this._host.pPlatform[cyc] - 1000;
         this._host.range = 8;
         if (this._host.pX[cyc] < this._host.blockX[this._host.v][4] + this._host.range)
         {
            this._host.pX[cyc] = this._host.blockX[this._host.v][4] + this._host.range;
            if (this._host.pAnim[cyc] != 10)
            {
               this._host.pFriction[cyc] += 2;
            }
         }
         if (this._host.pX[cyc] > this._host.blockX[this._host.v][1] - this._host.range)
         {
            this._host.pX[cyc] = this._host.blockX[this._host.v][1] - this._host.range;
            if (this._host.pAnim[cyc] != 10)
            {
               this._host.pFriction[cyc] += 2;
            }
         }
         if (this._host.pZ[cyc] < this._host.blockZ[this._host.v][2] + this._host.range)
         {
            this._host.pZ[cyc] = this._host.blockZ[this._host.v][2] + this._host.range;
            if (this._host.pAnim[cyc] != 10)
            {
               this._host.pFriction[cyc] += 2;
            }
         }
         if (this._host.pZ[cyc] > this._host.blockZ[this._host.v][1] - this._host.range)
         {
            this._host.pZ[cyc] = this._host.blockZ[this._host.v][1] - this._host.range;
            if (this._host.pAnim[cyc] != 10)
            {
               this._host.pFriction[cyc] += 2;
            }
         }
         if (this._host.pAnim[cyc] == 10 && this._host.pRun[cyc] >= 0)
         {
            if (this._host.pControl[cyc] == 0 && this._host.pZ[cyc] > 114 && this._host.pTZ[cyc] > 305)
            {
               this._host.pTZ[cyc] = this._host.pZ[cyc];
               trace("Assisting CPU to get off barricade");
            }
            this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
            this._host.tX = this._host.pX[cyc] + this._host.AdvanceX(this._host.tA, 20);
            this._host.tZ = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.tA, 20);
            if (this._host.ClearLanding(cyc, this._host.tX, this._host.tZ, 5))
            {
               this._host.pFriction[cyc] += 2;
               if (this._host.pFriction[cyc] >= 10)
               {
                  this._host.pPlatformX[cyc] = this._host.tX;
                  this._host.pPlatformZ[cyc] = this._host.tZ;
                  this._host.pPlatformY[cyc] = this._host.pY[cyc];
                  this._host.pPlatformA[cyc] = this._host.tA;
                  if (this._host.AngleDistance(this._host.pA[cyc], this._host.pPlatformA[cyc]) < 90)
                  {
                     this._host.ChangeAnim(cyc, 35);
                  }
                  else
                  {
                     this._host.ChangeAnim(cyc, 34);
                  }
                  if (this._host.pAnim[cyc] == 34)
                  {
                     this._host.pPlatformA[cyc] = this._host.SnapAngle(0, this._host.pPlatformA[cyc]);
                  }
                  this._host.pPlatform[cyc] = 0;
               }
            }
         }
      }

      public function InsideRing(checkX:Number, checkZ:Number, offset:Number):int
      {
         var inside:int = 0;
         inside = 0;
         offset *= this._host.ringSize;
         if (offset < 0 && this._host.ringShape == 2)
         {
            offset *= 1.1;
         }
         if (offset < 0 && this._host.ringShape == 3)
         {
            offset *= 1.2;
         }
         if (this._host.no_ropes == 0 && offset < 0)
         {
            offset /= 2;
         }
         if (this._host.ringShape == 1)
         {
            if (checkX >= this._host.blockX[1][4] - offset && checkX <= this._host.blockX[1][1] + offset)
            {
               if (checkZ >= this._host.blockZ[3][2] - offset && checkZ <= this._host.blockZ[1][1] + offset)
               {
                  inside = 1;
               }
            }
         }
         if (this._host.ringShape == 2)
         {
            if (checkZ >= this._host.blockZ[8][2] - offset && checkZ <= this._host.blockZ[7][1] + offset)
            {
               if (checkX >= this._host.blockX[7][4] - offset && checkX <= this._host.blockX[7][1] + offset)
               {
                  inside = 1;
               }
               else
               {
                  if (checkZ > 0)
                  {
                     this._host.edgeX = this._host.AngleEdgeX(this._host.blockX[1][2] + offset, this._host.blockZ[1][2], this._host.blockX[1][1] + offset, this._host.blockZ[1][1], checkZ);
                  }
                  else
                  {
                     this._host.edgeX = this._host.AngleEdgeX(this._host.blockX[3][2] + offset, this._host.blockZ[3][2], this._host.blockX[3][1] + offset, this._host.blockZ[3][1], checkZ);
                  }
                  if (checkX > -this._host.edgeX && checkX < this._host.edgeX)
                  {
                     inside = 1;
                  }
               }
            }
         }
         if (this._host.ringShape == 3)
         {
            if (checkX >= this._host.blockX[8][4] - offset && checkX <= this._host.blockX[7][1] + offset && checkZ >= this._host.blockZ[6][2] - offset && checkZ <= this._host.blockZ[5][1] + offset)
            {
               if (checkX >= this._host.blockX[5][4] && checkX <= this._host.blockX[5][1])
               {
                  inside = 1;
               }
               if (checkZ >= this._host.blockZ[7][2] && checkZ <= this._host.blockZ[7][1])
               {
                  inside = 1;
               }
               if (inside == 0)
               {
                  if (checkZ > this._host.blockZ[7][1])
                  {
                     this._host.edgeX = this._host.AngleEdgeX(this._host.blockX[1][2] + offset, this._host.blockZ[1][2], this._host.blockX[1][1] + offset, this._host.blockZ[1][1], checkZ);
                  }
                  if (checkZ < this._host.blockZ[7][2])
                  {
                     this._host.edgeX = this._host.AngleEdgeX(this._host.blockX[3][2] + offset, this._host.blockZ[3][2], this._host.blockX[3][1] + offset, this._host.blockZ[3][1], checkZ);
                  }
                  if (checkX > -this._host.edgeX && checkX < this._host.edgeX)
                  {
                     inside = 1;
                  }
               }
            }
         }
         if (this._host.ringShape == 4)
         {
            if (checkZ >= this._host.blockZ[3][2] - offset && checkZ <= this._host.blockZ[1][1] + offset)
            {
               if (checkX >= this._host.blockX[1][4] - offset && checkX <= this._host.blockX[1][1] + offset)
               {
                  inside = 1;
               }
               if (checkX >= this._host.blockX[5][4] - offset && checkX <= this._host.blockX[5][1] + offset)
               {
                  inside = 2;
               }
            }
            if (inside > 0)
            {
               if (checkX <= 0)
               {
                  inside = 1;
               }
               else
               {
                  inside = 2;
               }
            }
         }
         return inside;
      }

      public function BetweenRings(checkX:Number, checkZ:Number):int
      {
         var inside:int = 0;
         inside = 0;
         if (this._host.ringShape == 4)
         {
            this._host.edgeX = 8 * this._host.ringSize;
            this._host.edgeZ = 64 * this._host.ringSize;
            if (this._host.no_ropes == 0)
            {
               this._host.edgeX = 18 * this._host.ringSize;
               this._host.edgeZ = 73 * this._host.ringSize;
            }
            if (checkZ >= -this._host.edgeZ && checkZ <= this._host.edgeZ)
            {
               if (checkX >= -this._host.edgeX && checkX <= this._host.edgeX)
               {
                  inside = 1;
               }
            }
         }
         return inside;
      }

      public function RingCentre(checkX:Number):Number
      {
         var centre:Number = NaN;
         centre = 0;
         if (this._host.ringShape == 4)
         {
            if (checkX < 0)
            {
               centre = -77 * this._host.ringSize;
            }
            else
            {
               centre = 77 * this._host.ringSize;
            }
         }
         return centre;
      }

      public function InsideBarriers(checkX:Number, checkZ:Number, offset:Number):int
      {
         var inside:int = 0;
         inside = 0;
         if (this._host.arenaShape >= 1 && this._host.arenaShape <= 4)
         {
            if (checkZ > -(114 + offset) && checkZ < 114 + offset)
            {
               if (this._host.arenaShape == 4)
               {
                  this._host.offsetX = 76;
               }
               else
               {
                  this._host.offsetX = 0;
               }
               if (checkX > -(114 + this._host.offsetX + offset) && checkX < 114 + this._host.offsetX + offset)
               {
                  inside = 1;
               }
            }
            if (checkZ >= 114 && checkZ < 305)
            {
               if (checkX > -(20 + offset) && checkX < 20 + offset)
               {
                  inside = 1;
               }
            }
         }
         return inside;
      }

      public function FixLocation(cyc:int):void
      {
         if (this._host.pPlatform[cyc] == 0)
         {
            if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 0))
            {
               if (this._host.pGround[cyc] < this._host.ringGround)
               {
                  this._host.pGround[cyc] = this._host.ringGround;
                  if (this._host.pY[cyc] < this._host.pGround[cyc])
                  {
                     this._host.pY[cyc] = this._host.pGround[cyc];
                  }
                  trace("Fixing P" + cyc + " to be inside");
               }
            }
            else
            {
               var targetOutsideGround:Number = (this._host.matchPreset == 26)
                  ? this._host.GetSmartAI().getEliminationChamberGround(this._host.pX[cyc], this._host.pZ[cyc])
                  : this._host.arenaGround;
               if (this._host.pGround[cyc] != targetOutsideGround)
               {
                  this._host.pGround[cyc] = targetOutsideGround;
                  if (this._host.pY[cyc] < targetOutsideGround)
                  {
                     this._host.pY[cyc] = targetOutsideGround;
                  }
               }
            }
         }
      }

      public function ApronBlocks(cyc:int):void
      {
         var tempX:Number = NaN;
         var tempZ:Number = NaN;
         tempX = Number(this._host.pX[cyc]);
         var tempY:Number = Number(this._host.pY[cyc]);
         tempZ = Number(this._host.pZ[cyc]);
         var tempOldX:Number = Number(this._host.pOldX[cyc]);
         var tempOldZ:Number = Number(this._host.pOldZ[cyc]);
         this._host.plat = this._host.pPlatform[cyc];
         this._host.mag = 1;
         if (this._host.plat >= 51 && this._host.plat <= 58)
         {
            this._host.plat -= 50;
            this._host.mag = 1.137;
         }
         if (this._host.plat >= 41 && this._host.plat <= 48)
         {
            this._host.plat -= 40;
            this._host.mag = 1.055;
         }
         if (this._host.plat >= 31 && this._host.plat <= 38)
         {
            this._host.plat -= 30;
            this._host.mag = 0.875 + 0.1 * this._host.ringSize;
         }
         if (this._host.ringShape == 1)
         {
            this._host.rangeX = 59 * this._host.ringSize * this._host.mag;
            this._host.edgeZ = 73 * this._host.ringSize * this._host.mag;
            if (this._host.plat == 1 || this._host.plat == 3)
            {
               if (tempX < -this._host.rangeX)
               {
                  this._host.pX[cyc] = -this._host.rangeX;
                  tempX = Number(this._host.pX[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (tempX > this._host.rangeX)
               {
                  this._host.pX[cyc] = this._host.rangeX;
                  tempX = Number(this._host.pX[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (this._host.plat == 1)
               {
                  this._host.pZ[cyc] = this._host.edgeZ;
                  tempZ = Number(this._host.pZ[cyc]);
               }
               if (this._host.plat == 3)
               {
                  this._host.pZ[cyc] = -this._host.edgeZ;
                  tempZ = Number(this._host.pZ[cyc]);
               }
            }
            if (this._host.plat == 2 || this._host.plat == 4)
            {
               if (tempZ > this._host.rangeX)
               {
                  this._host.pZ[cyc] = this._host.rangeX;
                  tempZ = Number(this._host.pZ[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (tempZ < -this._host.rangeX)
               {
                  this._host.pZ[cyc] = -this._host.rangeX;
                  tempZ = Number(this._host.pZ[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (this._host.plat == 2)
               {
                  this._host.pX[cyc] = this._host.edgeZ;
                  tempX = Number(this._host.pX[cyc]);
               }
               if (this._host.plat == 4)
               {
                  this._host.pX[cyc] = -this._host.edgeZ;
                  tempX = Number(this._host.pX[cyc]);
               }
            }
         }
         if (this._host.ringShape == 2)
         {
            if (this._host.mag != 1)
            {
               this._host.mag += this._host.mag / 60;
            }
            if (this._host.plat == 1 || this._host.plat == 4)
            {
               this._host.rangeX = 32 * this._host.ringSize * this._host.mag;
               this._host.edgeZ = 72 * this._host.ringSize * this._host.mag;
               if (tempX < -this._host.rangeX)
               {
                  this._host.pX[cyc] = -this._host.rangeX;
                  tempX = Number(this._host.pX[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (tempX > this._host.rangeX)
               {
                  this._host.pX[cyc] = this._host.rangeX;
                  tempX = Number(this._host.pX[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (this._host.plat == 1)
               {
                  this._host.pZ[cyc] = this._host.edgeZ;
                  tempZ = Number(this._host.pZ[cyc]);
               }
               if (this._host.plat == 4)
               {
                  this._host.pZ[cyc] = -this._host.edgeZ;
                  tempZ = Number(this._host.pZ[cyc]);
               }
            }
            if (this._host.plat == 2 || this._host.plat == 6)
            {
               if (tempZ > 65 * this._host.ringSize * this._host.mag)
               {
                  this._host.pZ[cyc] = 65 * this._host.ringSize * this._host.mag;
                  tempZ = Number(this._host.pZ[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (tempZ < 8 * this._host.ringSize * this._host.mag)
               {
                  this._host.pZ[cyc] = 8 * this._host.ringSize * this._host.mag;
                  tempZ = Number(this._host.pZ[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               this._host.edgeX = this._host.AngleEdgeX(79 * this._host.ringSize * this._host.mag, 8 * this._host.ringSize * this._host.mag, 45 * this._host.ringSize * this._host.mag, 65 * this._host.ringSize * this._host.mag, tempZ);
               if (this._host.plat == 2)
               {
                  this._host.pX[cyc] = this._host.edgeX;
                  tempX = Number(this._host.pX[cyc]);
               }
               if (this._host.plat == 6)
               {
                  this._host.pX[cyc] = -this._host.edgeX;
                  tempX = Number(this._host.pX[cyc]);
               }
            }
            if (this._host.plat == 3 || this._host.plat == 5)
            {
               if (tempZ > -8 * this._host.ringSize * this._host.mag)
               {
                  this._host.pZ[cyc] = -8 * this._host.ringSize * this._host.mag;
                  tempZ = Number(this._host.pZ[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (tempZ < -65 * this._host.ringSize * this._host.mag)
               {
                  this._host.pZ[cyc] = -65 * this._host.ringSize * this._host.mag;
                  tempZ = Number(this._host.pZ[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               this._host.edgeX = this._host.AngleEdgeX(45 * this._host.ringSize * this._host.mag, -65 * this._host.ringSize * this._host.mag, 79 * this._host.ringSize * this._host.mag, -8 * this._host.ringSize * this._host.mag, tempZ);
               if (this._host.plat == 3)
               {
                  this._host.pX[cyc] = this._host.edgeX;
                  tempX = Number(this._host.pX[cyc]);
               }
               if (this._host.plat == 5)
               {
                  this._host.pX[cyc] = -this._host.edgeX;
                  tempX = Number(this._host.pX[cyc]);
               }
            }
         }
         if (this._host.ringShape == 3)
         {
            if (this._host.mag != 1)
            {
               this._host.mag += this._host.mag / 33;
            }
            if (this._host.plat == 1 || this._host.plat == 5)
            {
               this._host.rangeX = 20 * this._host.ringSize * this._host.mag;
               this._host.edgeZ = 71 * this._host.ringSize * this._host.mag;
               if (tempX < -this._host.rangeX)
               {
                  this._host.pX[cyc] = -this._host.rangeX;
                  tempX = Number(this._host.pX[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (tempX > this._host.rangeX)
               {
                  this._host.pX[cyc] = this._host.rangeX;
                  tempX = Number(this._host.pX[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (this._host.plat == 1)
               {
                  this._host.pZ[cyc] = this._host.edgeZ;
                  tempZ = Number(this._host.pZ[cyc]);
               }
               if (this._host.plat == 5)
               {
                  this._host.pZ[cyc] = -this._host.edgeZ;
                  tempZ = Number(this._host.pZ[cyc]);
               }
            }
            if (this._host.plat == 3 || this._host.plat == 7)
            {
               this._host.rangeZ = 20 * this._host.ringSize * this._host.mag;
               this._host.edgeX = 71 * this._host.ringSize * this._host.mag;
               if (tempZ < -this._host.rangeZ)
               {
                  this._host.pZ[cyc] = -this._host.rangeZ;
                  tempZ = Number(this._host.pZ[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (tempZ > this._host.rangeZ)
               {
                  this._host.pZ[cyc] = this._host.rangeZ;
                  tempZ = Number(this._host.pZ[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (this._host.plat == 3)
               {
                  this._host.pX[cyc] = this._host.edgeX;
                  tempX = Number(this._host.pX[cyc]);
               }
               if (this._host.plat == 7)
               {
                  this._host.pX[cyc] = -this._host.edgeX;
                  tempX = Number(this._host.pX[cyc]);
               }
            }
            if (this._host.plat == 2 || this._host.plat == 8)
            {
               if (tempZ > 65 * this._host.ringSize * this._host.mag)
               {
                  this._host.pZ[cyc] = 65 * this._host.ringSize * this._host.mag;
                  tempZ = Number(this._host.pZ[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (tempZ < 38 * this._host.ringSize * this._host.mag)
               {
                  this._host.pZ[cyc] = 38 * this._host.ringSize * this._host.mag;
                  tempZ = Number(this._host.pZ[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               this._host.edgeX = this._host.AngleEdgeX(65 * this._host.ringSize * this._host.mag, 38 * this._host.ringSize * this._host.mag, 38 * this._host.ringSize * this._host.mag, 65 * this._host.ringSize * this._host.mag, tempZ);
               if (this._host.plat == 2)
               {
                  this._host.pX[cyc] = this._host.edgeX;
                  tempX = Number(this._host.pX[cyc]);
               }
               if (this._host.plat == 8)
               {
                  this._host.pX[cyc] = -this._host.edgeX;
                  tempX = Number(this._host.pX[cyc]);
               }
            }
            if (this._host.plat == 4 || this._host.plat == 6)
            {
               if (tempZ > -38 * this._host.ringSize * this._host.mag)
               {
                  this._host.pZ[cyc] = -38 * this._host.ringSize * this._host.mag;
                  tempZ = Number(this._host.pZ[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (tempZ < -65 * this._host.ringSize * this._host.mag)
               {
                  this._host.pZ[cyc] = -65 * this._host.ringSize * this._host.mag;
                  tempZ = Number(this._host.pZ[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               this._host.edgeX = this._host.AngleEdgeX(38 * this._host.ringSize * this._host.mag, -65 * this._host.ringSize * this._host.mag, 65 * this._host.ringSize * this._host.mag, -38 * this._host.ringSize * this._host.mag, tempZ);
               if (this._host.plat == 4)
               {
                  this._host.pX[cyc] = this._host.edgeX;
                  tempX = Number(this._host.pX[cyc]);
               }
               if (this._host.plat == 6)
               {
                  this._host.pX[cyc] = -this._host.edgeX;
                  tempX = Number(this._host.pX[cyc]);
               }
            }
         }
         if (this._host.ringShape == 4)
         {
            this._host.rangeX = 59 * this._host.ringSize * this._host.mag;
            this._host.edgeZ = 73 * this._host.ringSize * this._host.mag;
            if (this._host.plat == 1 || this._host.plat == 3)
            {
               if (tempX < -77 * this._host.ringSize - this._host.rangeX)
               {
                  this._host.pX[cyc] = -77 * this._host.ringSize - this._host.rangeX;
                  tempX = Number(this._host.pX[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (tempX > -77 * this._host.ringSize + this._host.rangeX)
               {
                  this._host.pX[cyc] = -77 * this._host.ringSize + this._host.rangeX;
                  tempX = Number(this._host.pX[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
            }
            if (this._host.plat == 5 || this._host.plat == 7)
            {
               if (tempX < 77 * this._host.ringSize - this._host.rangeX)
               {
                  this._host.pX[cyc] = 77 * this._host.ringSize - this._host.rangeX;
                  tempX = Number(this._host.pX[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (tempX > 77 * this._host.ringSize + this._host.rangeX)
               {
                  this._host.pX[cyc] = 77 * this._host.ringSize + this._host.rangeX;
                  tempX = Number(this._host.pX[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
            }
            if (this._host.plat == 1 || this._host.plat == 5)
            {
               this._host.pZ[cyc] = this._host.edgeZ;
               tempZ = Number(this._host.pZ[cyc]);
            }
            if (this._host.plat == 3 || this._host.plat == 7)
            {
               this._host.pZ[cyc] = -this._host.edgeZ;
               tempZ = Number(this._host.pZ[cyc]);
            }
            if (this._host.plat == 2 || this._host.plat == 4 || this._host.plat == 6 || this._host.plat == 8)
            {
               if (tempZ > this._host.rangeX)
               {
                  this._host.pZ[cyc] = this._host.rangeX;
                  tempZ = Number(this._host.pZ[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (tempZ < -this._host.rangeX)
               {
                  this._host.pZ[cyc] = -this._host.rangeX;
                  tempZ = Number(this._host.pZ[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
            }
            if (this._host.plat == 2 || this._host.plat == 8)
            {
               if (tempX <= 0)
               {
                  this._host.pPlatform[cyc] = 2;
                  this._host.plat = 2;
               }
               else
               {
                  this._host.pPlatform[cyc] = 8;
                  this._host.plat = 8;
               }
               if (tempX < -77 * this._host.ringSize + this._host.edgeZ)
               {
                  this._host.pX[cyc] = -77 * this._host.ringSize + this._host.edgeZ;
                  tempX = Number(this._host.pX[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
               if (tempX > 77 * this._host.ringSize - this._host.edgeZ)
               {
                  this._host.pX[cyc] = 77 * this._host.ringSize - this._host.edgeZ;
                  tempX = Number(this._host.pX[cyc]);
                  this._host.pFriction[cyc] += 2;
                  this._host.runBlock = -1;
               }
            }
            if (this._host.plat == 4)
            {
               this._host.pX[cyc] = -77 * this._host.ringSize - this._host.edgeZ;
               tempX = Number(this._host.pX[cyc]);
            }
            if (this._host.plat == 6)
            {
               this._host.pX[cyc] = 77 * this._host.ringSize + this._host.edgeZ;
               tempX = Number(this._host.pX[cyc]);
            }
         }
         if (this._host.pPlatform[cyc] >= 1 && this._host.pPlatform[cyc] <= 8)
         {
            if (this._host.pAnim[cyc] == 10 && this._host.pRun[cyc] >= 0 && this._host.pDizzy[cyc] <= 0 && this._host.pBlind[cyc] <= 0)
            {
               if (this._host.pFriction[cyc] >= 10)
               {
                  this._host.FindCornerClimbing(cyc);
               }
            }
         }
         if (this._host.pPlatform[cyc] >= 1 && this._host.pPlatform[cyc] <= 8 && this._host.pAnim[cyc] == 10 && this._host.pRun[cyc] >= 0 && this._host.pDizzy[cyc] <= 0 && this._host.pBlind[cyc] <= 0)
         {
            if (this._host.EntryBlock(cyc) != 1)
            {
               this._host.inside = 0;
               if (this._host.pControl[cyc] > 0)
               {
                  if (this._host.InsideRing(this._host.pTX[cyc], this._host.pTZ[cyc], -20))
                  {
                     this._host.inside = 1;
                  }
               }
               else
               {
                  this._host.angle = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
                  if (this._host.AngleDistance(this._host.angle, this._host.ropeA[this._host.plat]) > 100)
                  {
                     this._host.inside = 1;
                  }
                  this._host.v = this._host.pFoc[cyc];
                  if (this._host.arenaCage > 0 && this._host.v > 0 && this._host.pPlatform[this._host.v] >= 31 && this._host.pPlatform[this._host.v] <= 38)
                  {
                     if (this._host.InsideRing(this._host.pTX[cyc], this._host.pTZ[cyc], -20) == 0)
                     {
                        this._host.inside = 0;
                        trace("Preventing climb in while pursuing cage climber");
                     }
                  }
               }
               if (this._host.inside > 0)
               {
                  if (this._host.ringShape == 4 && (this._host.plat == 2 || this._host.plat == 8))
                  {
                     if (this._host.plat == 2 && tempX <= -4 * this._host.ringSize || this._host.plat == 8 && tempX >= 4 * this._host.ringSize)
                     {
                        this._host.pFriction[cyc] += 2;
                     }
                  }
                  else
                  {
                     this._host.pFriction[cyc] += 2;
                  }
                  if (this._host.pFriction[cyc] >= 10)
                  {
                     this._host.ropeAnim[this._host.plat] = 20 + this._host.RopeSegment(this._host.plat, this._host.pX[cyc], this._host.pZ[cyc]);
                     this._host.ropeAnimTim[this._host.plat] = 0;
                     this._host.ChangeAnim(cyc, 21);
                     this._host.pExcusedWorld[cyc] = 1;
                     this._host.pA[cyc] = this._host.ropeA[this._host.plat] + 180;
                     this._host.pTravelA[cyc] = this._host.pA[cyc];
                     this._host.pTravel[cyc] = 1.5;
                     this._host.pPlatform[cyc] = 0;
                     this._host.pFriction[cyc] = 0;
                  }
               }
            }
            if (this._host.ExitBlock(cyc) == 0)
            {
               if (this._host.InsideRing(this._host.pTX[cyc], this._host.pTZ[cyc], 0) == 0)
               {
                  this._host.pFriction[cyc] += 2;
                  this._host.blocked = 0;
                  if (this._host.ringShape == 4 && (this._host.plat == 2 || this._host.plat == 8))
                  {
                     this._host.blocked = 1;
                  }
                  if (this._host.pFriction[cyc] >= 10 && this._host.blocked == 0)
                  {
                     if (this._host.arenaCage > 0 && this._host.FindCageGap(cyc, this._host.plat) == 0)
                     {
                        this._host.ChangeAnim(cyc, 40);
                        this._host.pPlatformA[cyc] = this._host.ropeA[this._host.plat];
                        this._host.pPlatform[cyc] += 30;
                     }
                     else
                     {
                        this._host.ChangeAnim(cyc, 22);
                        this._host.pTravelA[cyc] = this._host.ropeA[this._host.plat];
                        this._host.pTravel[cyc] = 1.3;
                     }
                     this._host.pFriction[cyc] = 0;
                  }
               }
            }
         }
         if (this._host.pPlatform[cyc] >= 41 && this._host.pPlatform[cyc] <= 48)
         {
            if (this._host.pAnim[cyc] == 10 && this._host.pRun[cyc] >= 0 && this._host.pDizzy[cyc] <= 0 && this._host.pBlind[cyc] <= 0)
            {
               if (this._host.InsideRing(this._host.pTX[cyc], this._host.pTZ[cyc], -10))
               {
                  this._host.pFriction[cyc] += 2;
                  if (this._host.pFriction[cyc] >= 10)
                  {
                     this._host.pPlatformY[cyc] = this._host.cageTop;
                     this._host.pPlatform[cyc] -= 10;
                     this._host.pPlatformA[cyc] = this._host.ropeA[this._host.pPlatform[cyc] - 30];
                     this._host.ChangeAnim(cyc, 44);
                     this._host.pAnimTim[cyc] = -4;
                  }
               }
               if (this._host.InsideRing(this._host.pTX[cyc], this._host.pTZ[cyc], -1) == 0)
               {
                  this._host.pFriction[cyc] += 2;
                  if (this._host.pFriction[cyc] >= 10)
                  {
                     this._host.pPlatformY[cyc] = this._host.cageTop;
                     this._host.pPlatform[cyc] += 10;
                     this._host.pPlatformA[cyc] = this._host.ropeA[this._host.pPlatform[cyc] - 50] + 180;
                     this._host.ChangeAnim(cyc, 44);
                     this._host.pAnimTim[cyc] = -4;
                  }
               }
            }
            if (this._host.arenaCage >= 3 && this._host.arenaCage <= 4 && this._host.pAnim[cyc] != 44)
            {
               if (this._host.FindCageGap(cyc, this._host.pPlatform[cyc] - 40))
               {
                  this._host.pHP[cyc] = 0;
               }
            }
         }
      }

      public function ConfineToRing(cyc:int, plat:int):void
      {
         if (this._host.ringShape == 1 || this._host.ringShape == 4)
         {
            this._host.edgeX = 59 * this._host.ringSize;
            this._host.edgeZ = 59 * this._host.ringSize;
            this._host.offsetX = 0;
            if (this._host.ringShape == 4)
            {
               if (plat >= 5 && plat <= 8)
               {
                  this._host.offsetX = 77 * this._host.ringSize;
               }
               else
               {
                  this._host.offsetX = -77 * this._host.ringSize;
               }
            }
            if (plat == 1 || plat == 3 || plat == 5 || plat == 7)
            {
               if (this._host.pX[cyc] > this._host.offsetX + this._host.edgeX)
               {
                  this._host.pX[cyc] = this._host.pX[cyc] - 1;
               }
               if (this._host.pX[cyc] < this._host.offsetX - this._host.edgeX)
               {
                  this._host.pX[cyc] += 1;
               }
            }
            if (plat == 2 || plat == 4 || plat == 6 || plat == 8)
            {
               if (this._host.pZ[cyc] > this._host.edgeZ)
               {
                  this._host.pZ[cyc] = this._host.pZ[cyc] - 1;
               }
               if (this._host.pZ[cyc] < -this._host.edgeZ)
               {
                  this._host.pZ[cyc] += 1;
               }
            }
         }
         if (this._host.ringShape == 3)
         {
            if (plat == 2 || plat == 8 || plat == 4 || plat == 6)
            {
               this._host.southSide = 38 * this._host.ringSize;
               this._host.northSide = 65 * this._host.ringSize;
               if (plat == 4 || plat == 6)
               {
                  this._host.southSide = -65 * this._host.ringSize;
                  this._host.northSide = -38 * this._host.ringSize;
               }
               if (this._host.pZ[cyc] > this._host.northSide)
               {
                  this._host.pZ[cyc] = this._host.pZ[cyc] - 1;
               }
               if (this._host.pZ[cyc] < this._host.southSide)
               {
                  this._host.pZ[cyc] += 1;
               }
               if (this._host.animTim >= this._host.s * 4)
               {
                  if (this._host.pX[cyc] > 65 * this._host.ringSize)
                  {
                     this._host.pX[cyc] = this._host.pX[cyc] - 1;
                  }
                  if (this._host.pX[cyc] < -65 * this._host.ringSize)
                  {
                     this._host.pX[cyc] += 1;
                  }
               }
            }
            if (plat == 2 || plat == 8)
            {
               this._host.edgeX = this._host.AngleEdgeX(65 * this._host.ringSize, 38 * this._host.ringSize, 38 * this._host.ringSize, 65 * this._host.ringSize, this._host.pZ[cyc]);
               if (plat == 2 && this._host.pX[cyc] < this._host.edgeX)
               {
                  this._host.pX[cyc] = this._host.edgeX;
               }
               if (plat == 8 && this._host.pX[cyc] > -this._host.edgeX)
               {
                  this._host.pX[cyc] = -this._host.edgeX;
               }
            }
            if (plat == 4 || plat == 6)
            {
               this._host.edgeX = this._host.AngleEdgeX(38 * this._host.ringSize, -65 * this._host.ringSize, 65 * this._host.ringSize, -38 * this._host.ringSize, this._host.pZ[cyc]);
               if (plat == 4 && this._host.pX[cyc] < this._host.edgeX)
               {
                  this._host.pX[cyc] = this._host.edgeX;
               }
               if (plat == 6 && this._host.pX[cyc] > -this._host.edgeX)
               {
                  this._host.pX[cyc] = -this._host.edgeX;
               }
            }
         }
      }

      public function ApronViable(cyc:int, checkX:Number, checkZ:Number):int
      {
         var viable:int = 0;
         viable = 0;
         if (this._host.ringShape == 1)
         {
            this._host.range = 75 * this._host.ringSize;
            if (cyc == 1 || cyc == 3)
            {
               if (checkX >= -this._host.range && checkX <= this._host.range)
               {
                  viable = 1;
               }
            }
            if (cyc == 2 || cyc == 4)
            {
               if (checkZ >= -this._host.range && checkZ <= this._host.range)
               {
                  viable = 1;
               }
            }
         }
         if (this._host.ringShape == 2)
         {
            if (cyc == 1 || cyc == 4)
            {
               this._host.range = 32 * this._host.ringSize;
               if (checkX >= -this._host.range && checkX <= this._host.range)
               {
                  viable = 1;
               }
            }
            if (cyc == 2 || cyc == 6)
            {
               if (checkZ >= 8 * this._host.ringSize && checkZ <= 65 * this._host.ringSize)
               {
                  viable = 1;
               }
            }
            if (cyc == 3 || cyc == 5)
            {
               if (checkZ >= -65 * this._host.ringSize && checkZ <= -8 * this._host.ringSize)
               {
                  viable = 1;
               }
            }
         }
         if (this._host.ringShape == 3)
         {
            this._host.range = 20 * this._host.ringSize;
            if (cyc == 1 || cyc == 5)
            {
               if (checkX >= -this._host.range && checkX <= this._host.range)
               {
                  viable = 1;
               }
            }
            if (cyc == 3 || cyc == 7)
            {
               if (checkZ >= -this._host.range && checkZ <= this._host.range)
               {
                  viable = 1;
               }
            }
            if (cyc == 2 || cyc == 8)
            {
               if (checkZ >= 38 * this._host.ringSize && checkZ <= 80 * this._host.ringSize)
               {
                  viable = 1;
               }
            }
            if (cyc == 4 || cyc == 6)
            {
               if (checkZ >= -80 * this._host.ringSize && checkZ <= -38 * this._host.ringSize)
               {
                  viable = 1;
               }
            }
         }
         if (this._host.ringShape == 4)
         {
            this._host.range = 75 * this._host.ringSize;
            if (cyc == 1 || cyc == 3)
            {
               if (checkX >= -77 * this._host.ringSize - this._host.range && checkX <= -77 * this._host.ringSize + this._host.range)
               {
                  viable = 1;
               }
            }
            if (cyc == 5 || cyc == 7)
            {
               if (checkX >= 77 * this._host.ringSize - this._host.range && checkX <= 77 * this._host.ringSize + this._host.range)
               {
                  viable = 1;
               }
            }
            if (cyc == 2 || cyc == 4 || cyc == 6 || cyc == 8)
            {
               if (checkZ >= -this._host.range && checkZ <= this._host.range)
               {
                  viable = 1;
               }
            }
         }
         return viable;
      }

      public function MeasureItem(cyc:int):void
      {
         var count:int = 0;
         var tempX:Number = NaN;
         var pointX1:Number = NaN;
         var pointX2:Number = NaN;
         var pointX3:Number = NaN;
         var pointX4:Number = NaN;
         this._host.angle = this._host.iMeasureA[this._host.iType[cyc]];
         this._host.range = this._host.iMeasure[this._host.iType[cyc]];
         if (this._host.iType[cyc] == 2 && this._host.iBroken[cyc] > 0)
         {
            this._host.angle = 60;
            this._host.range = 30;
         }
         count = 0;
         for (count = 1; count <= 4; count++)
         {
            if (count == 1)
            {
               this._host.tA = this._host.iA[cyc] + this._host.angle;
            }
            if (count == 2)
            {
               this._host.tA = this._host.iA[cyc] + 180 - this._host.angle;
            }
            if (count == 3)
            {
               this._host.tA = this._host.iA[cyc] + 180 + this._host.angle;
            }
            if (count == 4)
            {
               this._host.tA = this._host.iA[cyc] - this._host.angle;
            }
            this._host.iPointX[cyc][count] = this._host.iX[cyc] + this._host.AdvanceX(this._host.tA, this._host.range);
            this._host.iPointZ[cyc][count] = this._host.iZ[cyc] + this._host.AdvanceZ(this._host.tA, this._host.range);
         }
         tempX = Number(this._host.iX[cyc]);
         var tempZ:Number = Number(this._host.iZ[cyc]);
         pointX1 = Number(this._host.iPointX[cyc][1]);
         var pointZ1:Number = Number(this._host.iPointZ[cyc][1]);
         pointX2 = Number(this._host.iPointX[cyc][2]);
         var pointZ2:Number = Number(this._host.iPointZ[cyc][2]);
         pointX3 = Number(this._host.iPointX[cyc][3]);
         var pointZ3:Number = Number(this._host.iPointZ[cyc][3]);
         pointX4 = Number(this._host.iPointX[cyc][4]);
         var pointZ4:Number = Number(this._host.iPointZ[cyc][4]);
         this._host.iNE[cyc] = 1;
         this._host.iSE[cyc] = 2;
         this._host.iSW[cyc] = 3;
         this._host.iNW[cyc] = 4;
         if (pointX1 >= tempX && pointX2 >= tempX)
         {
            this._host.iNE[cyc] = 1;
            this._host.iSE[cyc] = 2;
            this._host.iSW[cyc] = 3;
            this._host.iNW[cyc] = 4;
         }
         if (pointX1 >= tempX && pointX4 >= tempX)
         {
            this._host.iNE[cyc] = 4;
            this._host.iSE[cyc] = 1;
            this._host.iSW[cyc] = 2;
            this._host.iNW[cyc] = 3;
         }
         if (pointX3 >= tempX && pointX4 >= tempX)
         {
            this._host.iNE[cyc] = 3;
            this._host.iSE[cyc] = 4;
            this._host.iSW[cyc] = 1;
            this._host.iNW[cyc] = 2;
         }
         if (pointX2 >= tempX && pointX3 >= tempX)
         {
            this._host.iNE[cyc] = 2;
            this._host.iSE[cyc] = 3;
            this._host.iSW[cyc] = 4;
            this._host.iNW[cyc] = 1;
         }
         if (pointX1 > tempX)
         {
            if (pointX2 <= tempX && pointX3 <= tempX && pointX4 <= tempX)
            {
               this._host.iNE[cyc] = 1;
               this._host.iSE[cyc] = 2;
               this._host.iSW[cyc] = 3;
               this._host.iNW[cyc] = 4;
            }
         }
         if (pointX2 > tempX)
         {
            if (pointX1 <= tempX && pointX3 <= tempX && pointX4 <= tempX)
            {
               this._host.iNE[cyc] = 2;
               this._host.iSE[cyc] = 3;
               this._host.iSW[cyc] = 4;
               this._host.iNW[cyc] = 1;
            }
         }
         if (pointX3 > tempX)
         {
            if (pointX1 <= tempX && pointX2 <= tempX && pointX4 <= tempX)
            {
               this._host.iNE[cyc] = 3;
               this._host.iSE[cyc] = 4;
               this._host.iSW[cyc] = 1;
               this._host.iNW[cyc] = 2;
            }
         }
         if (pointX4 > tempX)
         {
            if (pointX1 <= tempX && pointX2 <= tempX && pointX3 <= tempX)
            {
               this._host.iNE[cyc] = 4;
               this._host.iSE[cyc] = 1;
               this._host.iSW[cyc] = 2;
               this._host.iNW[cyc] = 3;
            }
         }
         if (pointX1 < tempX)
         {
            if (pointX2 >= tempX && pointX3 <= tempX && pointX4 <= tempX)
            {
               this._host.iNE[cyc] = 2;
               this._host.iSE[cyc] = 3;
               this._host.iSW[cyc] = 4;
               this._host.iNW[cyc] = 1;
            }
         }
         if (pointX2 < tempX)
         {
            if (pointX1 >= tempX && pointX3 >= tempX && pointX4 >= tempX)
            {
               this._host.iNE[cyc] = 3;
               this._host.iSE[cyc] = 4;
               this._host.iSW[cyc] = 1;
               this._host.iNW[cyc] = 2;
            }
         }
         if (pointX3 < tempX)
         {
            if (pointX1 >= tempX && pointX2 >= tempX && pointX4 >= tempX)
            {
               this._host.iNE[cyc] = 4;
               this._host.iSE[cyc] = 1;
               this._host.iSW[cyc] = 2;
               this._host.iNW[cyc] = 3;
            }
         }
         if (pointX4 < tempX)
         {
            if (pointX1 >= tempX && pointX2 >= tempX && pointX3 >= tempX)
            {
               this._host.iNE[cyc] = 1;
               this._host.iSE[cyc] = 2;
               this._host.iSW[cyc] = 3;
               this._host.iNW[cyc] = 4;
            }
         }
      }

      public function RotateItemPoints(cyc:int, dir:int):void
      {
         this._host.iNE[cyc] += dir;
         if (this._host.iNE[cyc] < 1)
         {
            this._host.iNE[cyc] += 4;
         }
         if (this._host.iNE[cyc] > 4)
         {
            this._host.iNE[cyc] -= 4;
         }
         this._host.iSE[cyc] += dir;
         if (this._host.iSE[cyc] < 1)
         {
            this._host.iSE[cyc] += 4;
         }
         if (this._host.iSE[cyc] > 4)
         {
            this._host.iSE[cyc] -= 4;
         }
         this._host.iSW[cyc] += dir;
         if (this._host.iSW[cyc] < 1)
         {
            this._host.iSW[cyc] += 4;
         }
         if (this._host.iSW[cyc] > 4)
         {
            this._host.iSW[cyc] -= 4;
         }
         this._host.iNW[cyc] += dir;
         if (this._host.iNW[cyc] < 1)
         {
            this._host.iNW[cyc] += 4;
         }
         if (this._host.iNW[cyc] > 4)
         {
            this._host.iNW[cyc] -= 4;
         }
      }

      public function InsideItem(v:int, checkX:Number, checkZ:Number, offset:Number):int
      {
         var inside:int = 0;
         var xNE:Number = NaN;
         var zNE:Number = NaN;
         var xSE:Number = NaN;
         var zSE:Number = NaN;
         var xSW:Number = NaN;
         var zSW:Number = NaN;
         var xNW:Number = NaN;
         var zNW:Number = NaN;
         var northEdge:Number = NaN;
         var southEdge:Number = NaN;
         var eastEdge:Number = NaN;
         var westEdge:Number = NaN;
         inside = 0;
         xNE = Number(this._host.iPointX[v][this._host.iNE[v]]);
         zNE = Number(this._host.iPointZ[v][this._host.iNE[v]]);
         xSE = Number(this._host.iPointX[v][this._host.iSE[v]]);
         zSE = Number(this._host.iPointZ[v][this._host.iSE[v]]);
         xSW = Number(this._host.iPointX[v][this._host.iSW[v]]);
         zSW = Number(this._host.iPointZ[v][this._host.iSW[v]]);
         xNW = Number(this._host.iPointX[v][this._host.iNW[v]]);
         zNW = Number(this._host.iPointZ[v][this._host.iNW[v]]);
         this._host.offsetX = offset;
         this._host.offsetZ = offset;
         this._host.range = this._host.iMeasure[this._host.iType[v]] / 4;
         if (offset > 0)
         {
            this._host.range += offset;
         }
         if (this._host.GetDistance(checkX, checkZ, this._host.iX[v], this._host.iZ[v]) < this._host.range)
         {
            inside = 1;
            trace("Satisfied " + checkX + " x " + checkZ + " inside item centre");
         }
         if (inside == 0)
         {
            if (checkX > this._host.FindLowest(xSW, xNW) - this._host.offsetX && checkX < this._host.FindHighest(xNE, xSE) + this._host.offsetX)
            {
               if (checkZ > this._host.FindLowest(zSE, zSW) - this._host.offsetZ && checkZ < this._host.FindHighest(zNE, zNW) + this._host.offsetZ)
               {
                  northEdge = this._host.AngleEdgeZ(xNW, zNW, xNE, zNE, checkX);
                  southEdge = this._host.AngleEdgeZ(xSW, zSW, xSE, zSE, checkX);
                  eastEdge = this._host.AngleEdgeX(xSE, zSE, xNE, zNE, checkZ);
                  westEdge = this._host.AngleEdgeX(xSW, zSW, xNW, zNW, checkZ);
                  if (checkX > westEdge - this._host.offsetX && checkX < eastEdge + this._host.offsetX && checkZ > southEdge - this._host.offsetZ && checkZ < northEdge + this._host.offsetZ)
                  {
                     inside = 1;
                  }
               }
            }
         }
         return inside;
      }

      public function NearestItem(cyc:int):int
      {
         var nearest:int = 0;
         var v:int = 0;
         nearest = 0;
         if (this._host.no_items > 0)
         {
            this._host.distance = 0;
            this._host.hi = 999999;
            for (v = 1; v <= this._host.no_items; v++)
            {
               if (this._host.pY[cyc] == this._host.pGround[cyc] && this._host.pGround[cyc] == this._host.iGround[v])
               {
                  if (this._host.iCarrier[v] == 0 && this._host.iStacked[v] == 0)
                  {
                     this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.iX[v], this._host.iZ[v]);
                     if (this._host.distance < this._host.hi)
                     {
                        this._host.hi = this._host.distance;
                        nearest = v;
                     }
                  }
               }
            }
         }
         return nearest;
      }

      public function NearestItemSide(v:int, checkX:Number, checkZ:Number, includeAll:int):int
      {
         var nearest:int = 0;
         var hi:Number = NaN;
         nearest = 0;
         hi = 999999;
         if (v > 0)
         {
            for (this._host.count = 1; this._host.count <= 4; ++this._host.count)
            {
               if (this._host.count == 2 || this._host.count == 4 || includeAll > 0)
               {
                  if (this._host.count == 1)
                  {
                     this._host.angle = 0;
                  }
                  if (this._host.count == 2)
                  {
                     this._host.angle = 90;
                  }
                  if (this._host.count == 3)
                  {
                     this._host.angle = 180;
                  }
                  if (this._host.count == 4)
                  {
                     this._host.angle = -90;
                  }
                  this._host.projectX = this._host.iX[v] + this._host.AdvanceX(this._host.iA[v] + this._host.angle, this._host.iMeasure[this._host.iType[v]]);
                  this._host.projectZ = this._host.iZ[v] + this._host.AdvanceZ(this._host.iA[v] + this._host.angle, this._host.iMeasure[this._host.iType[v]]);
                  this._host.distance = this._host.GetDistance(checkX, checkZ, this._host.projectX, this._host.projectZ);
                  if (this._host.distance < hi)
                  {
                     nearest = this._host.angle;
                     hi = this._host.distance;
                  }
               }
            }
         }
         return nearest;
      }

      public function ScalingItem(cyc:int):int
      {
         var scaling:int = 0;
         var plat:int = 0;
         scaling = 0;
         plat = this._host.pPlatform[cyc] - 100;
         if (plat > 0 && plat < 900)
         {
            if (this._host.iType[plat] == 2 && this._host.pY[cyc] < this._host.iY[plat] + this._host.iHeight[this._host.iType[plat]])
            {
               scaling = 1;
            }
         }
         if (this._host.pAnim[cyc] == 45 || this._host.pAnim[cyc] == 47)
         {
            scaling = 1;
         }
         return scaling;
      }

      public function ItemBlocks(cyc:int):void
      {
         var tempX:Number = NaN;
         var tempY:Number = NaN;
         var tempZ:Number = NaN;
         var tempOldX:Number = NaN;
         var tempOldZ:Number = NaN;
         var v:int = 0;
         var NE:int = 0;
         var SE:int = 0;
         var SW:int = 0;
         var NW:int = 0;
         var closestSide:int = 0;
         var northEdge:Number = NaN;
         var northDistance:Number = NaN;
         var southEdge:Number = NaN;
         var southDistance:Number = NaN;
         var eastEdge:Number = NaN;
         var eastDistance:Number = NaN;
         var westEdge:Number = NaN;
         var westDistance:Number = NaN;
         tempX = Number(this._host.pX[cyc]);
         tempY = Number(this._host.pY[cyc]);
         tempZ = Number(this._host.pZ[cyc]);
         tempOldX = Number(this._host.pOldX[cyc]);
         var tempOldY:Number = Number(this._host.pOldY[cyc]);
         tempOldZ = Number(this._host.pOldZ[cyc]);
         v = 0;
         this._host.plat = this._host.pPlatform[cyc];
         for (v = 1; v <= this._host.no_items; v++)
         {
            if (this._host.iBroken[v] == 0 && this._host.iStacked[v] == 0 && this._host.plat != 100 + v && this._host.pCarrying[cyc] != v)
            {
               if (tempY >= this._host.iY[v] - this._host.iHeight[this._host.iType[v]] / 2 && tempY < this._host.iY[v] + this._host.iHeight[this._host.iType[v]])
               {
                  NE = int(this._host.iNE[v]);
                  SE = int(this._host.iSE[v]);
                  SW = int(this._host.iSW[v]);
                  NW = int(this._host.iNW[v]);
                  if (tempX >= this._host.FindLowest(this._host.iPointX[v][SW], this._host.iPointX[v][NW]) && tempX <= this._host.FindHighest(this._host.iPointX[v][NE], this._host.iPointX[v][SE]))
                  {
                     if (tempZ >= this._host.FindLowest(this._host.iPointZ[v][SE], this._host.iPointZ[v][SW]) && tempZ <= this._host.FindHighest(this._host.iPointZ[v][NE], this._host.iPointZ[v][NW]))
                     {
                        if (this._host.InsideItem(v, tempOldX, tempOldZ, -5) == 0)
                        {
                           this._host.contact = 0;
                           closestSide = 0;
                           northEdge = this._host.AngleEdgeZ(this._host.iPointX[v][NW], this._host.iPointZ[v][NW], this._host.iPointX[v][NE], this._host.iPointZ[v][NE], tempOldX);
                           northDistance = Math.abs(tempOldZ - northEdge);
                           southEdge = this._host.AngleEdgeZ(this._host.iPointX[v][SW], this._host.iPointZ[v][SW], this._host.iPointX[v][SE], this._host.iPointZ[v][SE], tempOldX);
                           southDistance = Math.abs(tempOldZ - southEdge);
                           eastEdge = this._host.AngleEdgeX(this._host.iPointX[v][SE], this._host.iPointZ[v][SE], this._host.iPointX[v][NE], this._host.iPointZ[v][NE], tempOldZ);
                           eastDistance = Math.abs(tempOldX - eastEdge);
                           westEdge = this._host.AngleEdgeX(this._host.iPointX[v][SW], this._host.iPointZ[v][SW], this._host.iPointX[v][NW], this._host.iPointZ[v][NW], tempOldZ);
                           westDistance = Math.abs(tempOldX - westEdge);
                           if (tempOldX >= this._host.iPointX[v][NW] && tempOldX <= this._host.iPointX[v][NE] && tempOldZ >= this._host.FindLowest(this._host.iPointZ[v][NE], this._host.iPointZ[v][NW]) && northDistance <= southDistance)
                           {
                              closestSide = 1;
                           }
                           if (tempOldX >= this._host.iPointX[v][SW] && tempOldX <= this._host.iPointX[v][SE] && tempOldZ <= this._host.FindHighest(this._host.iPointZ[v][SE], this._host.iPointZ[v][SW]) && southDistance <= northDistance)
                           {
                              closestSide = 3;
                           }
                           if (tempOldZ >= this._host.iPointZ[v][SE] && tempOldZ <= this._host.iPointZ[v][NE] && tempOldX >= this._host.FindLowest(this._host.iPointX[v][NE], this._host.iPointX[v][SE]) && eastDistance <= westDistance)
                           {
                              closestSide = 2;
                           }
                           if (tempOldZ >= this._host.iPointZ[v][SW] && tempOldZ <= this._host.iPointZ[v][NW] && tempOldX <= this._host.FindHighest(this._host.iPointX[v][SW], this._host.iPointX[v][NW]) && westDistance <= eastDistance)
                           {
                              closestSide = 4;
                           }
                           if (tempX >= this._host.iPointX[v][NW] && tempX <= this._host.iPointX[v][NE] && closestSide == 1)
                           {
                              this._host.edgeZ = this._host.AngleEdgeZ(this._host.iPointX[v][NW], this._host.iPointZ[v][NW], this._host.iPointX[v][NE], this._host.iPointZ[v][NE], tempX);
                              if (tempZ < this._host.edgeZ)
                              {
                                 trace(this._host.pZ[cyc] + " offends against edgeZ=" + this._host.edgeZ + " of item " + v);
                                 this._host.pZ[cyc] = this._host.edgeZ;
                                 tempZ = Number(this._host.pZ[cyc]);
                                 this._host.contact = v;
                              }
                           }
                           if (tempX >= this._host.iPointX[v][SW] && tempX <= this._host.iPointX[v][SE] && closestSide == 3)
                           {
                              this._host.edgeZ = this._host.AngleEdgeZ(this._host.iPointX[v][SW], this._host.iPointZ[v][SW], this._host.iPointX[v][SE], this._host.iPointZ[v][SE], tempX);
                              if (tempZ > this._host.edgeZ)
                              {
                                 trace(this._host.pZ[cyc] + " offends against edgeZ=" + this._host.edgeZ + " of item " + v);
                                 this._host.pZ[cyc] = this._host.edgeZ;
                                 tempZ = Number(this._host.pZ[cyc]);
                                 this._host.contact = v;
                              }
                           }
                           if (tempZ >= this._host.iPointZ[v][SE] && tempZ <= this._host.iPointZ[v][NE] && closestSide == 2)
                           {
                              this._host.edgeX = this._host.AngleEdgeX(this._host.iPointX[v][SE], this._host.iPointZ[v][SE], this._host.iPointX[v][NE], this._host.iPointZ[v][NE], tempZ);
                              if (tempX < this._host.edgeX)
                              {
                                 trace(this._host.pX[cyc] + " offends against edgeX=" + this._host.edgeX + " of item " + v);
                                 this._host.pX[cyc] = this._host.edgeX;
                                 tempX = Number(this._host.pX[cyc]);
                                 this._host.contact = v;
                              }
                           }
                           if (tempZ >= this._host.iPointZ[v][SW] && tempZ <= this._host.iPointZ[v][NW] && closestSide == 4)
                           {
                              this._host.edgeX = this._host.AngleEdgeX(this._host.iPointX[v][SW], this._host.iPointZ[v][SW], this._host.iPointX[v][NW], this._host.iPointZ[v][NW], tempZ);
                              if (tempX > this._host.edgeX)
                              {
                                 trace(this._host.pX[cyc] + " offends against edgeX=" + this._host.edgeX + " of item " + v);
                                 this._host.pX[cyc] = this._host.edgeX;
                                 tempX = Number(this._host.pX[cyc]);
                                 this._host.contact = v;
                              }
                           }
                           if (this._host.contact > 0)
                           {
                              this._host.pFriction[cyc] += 2;
                              this._host.runBlock = 100 + v;
                              if (this._host.pAnim[cyc] == 10 || this._host.pAnim[cyc] == 201 || this._host.pAnim[cyc] == 301)
                              {
                                 if (this._host.pAnimTim[cyc] >= 0 && this._host.pRun[cyc] >= 0 && this._host.plat == 0 && tempY == this._host.iGround[v] && this._host.pDizzy[cyc] <= 0 && this._host.pBlind[cyc] <= 0)
                                 {
                                    if (this._host.pFriction[cyc] >= 10 || this._host.iType[v] == 2 && this._host.pFriction[cyc] >= 6 && this._host.pControl[cyc] > 0)
                                    {
                                       if (this._host.pControl[cyc] == 0)
                                       {
                                          this._host.randy = this._host.Rnd(0, 2);
                                          if (this._host.randy == 0 && this._host.pCarrying[cyc] == 0 && this._host.pAnim[cyc] == 10)
                                          {
                                             this._host.pPickUp[cyc] = v;
                                             this._host.pAgenda[cyc] = 3;
                                             this._host.contact = 0;
                                          }
                                          else if (this._host.randy == 1 && this._host.pGrappling[cyc] == 0)
                                          {
                                             if (this._host.pPlatform[this._host.pFoc[cyc]] != 100 + this._host.TopOfStack(v))
                                             {
                                                this._host.pAgenda[cyc] = 0;
                                                this._host.pOldAgenda[cyc] = -1;
                                                this._host.contact = 0;
                                             }
                                          }
                                       }
                                       if (this._host.contact > 0)
                                       {
                                          this._host.MountItem(cyc, v);
                                       }
                                       this._host.pFriction[cyc] = 0;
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
         if (this._host.plat > 100 && this._host.plat < 1000)
         {
            v = this._host.plat - 100;
            if (this._host.iType[v] == 2 && this._host.pPlatformBind[cyc] < 1)
            {
               this._host.pPlatformBind[cyc] = 1;
            }
            if (this._host.pPlatformBind[cyc] <= 0)
            {
               if (this._host.InsideItem(v, this._host.pX[cyc], this._host.pZ[cyc], -10) == 0)
               {
                  this._host.pX[cyc] = this._host.pOldX[cyc];
                  this._host.pZ[cyc] = this._host.pOldZ[cyc];
                  trace("Resorting to oldX/Z to stay inside");
               }
               if (this._host.pGrappling[cyc] == 0 && this._host.pGrappler[cyc] == 0)
               {
                  if (this._host.InsideItem(v, this._host.pX[cyc], this._host.pZ[cyc], 0) == 0)
                  {
                     this._host.pPlatform[cyc] = 0;
                     trace("Losing platform because not inside");
                     if (this._host.pY[cyc] > this._host.pGround[cyc] + 20 && Boolean(this._host.CollapseViable(cyc)))
                     {
                        this._host.ImpactChecks(0, cyc);
                        this._host.TriggerFall(cyc);
                     }
                  }
                  else if (this._host.InsideItem(v, this._host.pX[cyc], this._host.pZ[cyc], -10) == 0)
                  {
                     this._host.pPlatformBind[cyc] = 10;
                     trace("Rebinding to stay inside");
                  }
               }
            }
            if (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10)
            {
               if (this._host.BaseOfStack(v) > 0)
               {
                  this._host.MountItem(cyc, this._host.TopOfStack(v));
                  this._host.pPlatformBind[cyc] = 0;
                  trace("Ascending to next level of stack");
               }
            }
            if (this._host.pPlatformBind[cyc] > 0)
            {
               this._host.pX[cyc] = this._host.SmoothTransition(this._host.pX[cyc], this._host.iX[v], 3 + this._host.pPlatformBind[cyc]);
               this._host.pZ[cyc] = this._host.SmoothTransition(this._host.pZ[cyc], this._host.iZ[v], 3 + this._host.pPlatformBind[cyc]);
               this._host.pPlatformBind[cyc] = this._host.pPlatformBind[cyc] - 1;
            }
            this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.iY[v] + this._host.iHeight[this._host.iType[v]], 3);
            this._host.pGround[cyc] = this._host.iGround[v];
            if (this._host.pAnim[cyc] == 10 && this._host.pRun[cyc] >= 0)
            {
               this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
               this._host.tX = this._host.pX[cyc] + this._host.AdvanceX(this._host.tA, 15);
               this._host.tZ = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.tA, 15);
               this._host.blocked = 1;
               this._host.inside = this._host.InsideItem(v, this._host.tX, this._host.tZ, 0);
               if (this._host.inside == 0)
               {
                  if (this._host.ClearLanding(cyc, this._host.tX, this._host.tZ, 0))
                  {
                     if (this._host.InsideRing(this._host.tX, this._host.tZ, 0) == 0 || this._host.pGround[cyc] == this._host.ringGround)
                     {
                        this._host.blocked = 0;
                        this._host.pFriction[cyc] += 2;
                        if (this._host.pFriction[cyc] >= 10)
                        {
                           if (this._host.InsideRing(this._host.tX, this._host.tZ, 0))
                           {
                              this._host.pGround[cyc] = this._host.ringGround;
                           }
                           else
                           {
                              this._host.pGround[cyc] = this._host.GetSmartAI().getEliminationChamberGround(this._host.tX, this._host.tZ);
                           }
                           this._host.tX = this._host.pX[cyc] + this._host.AdvanceX(this._host.tA, 25);
                           this._host.tZ = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.tA, 25);
                           this._host.pPlatformX[cyc] = this._host.tX;
                           this._host.pPlatformZ[cyc] = this._host.tZ;
                           this._host.pPlatformY[cyc] = this._host.pY[cyc];
                           this._host.pPlatformA[cyc] = this._host.tA;
                           if (this._host.AngleDistance(this._host.pA[cyc], this._host.pPlatformA[cyc]) < 90)
                           {
                              this._host.ChangeAnim(cyc, 35);
                           }
                           else
                           {
                              this._host.ChangeAnim(cyc, 34);
                           }
                           this._host.pPlatform[cyc] = 0;
                           this._host.pFriction[cyc] = 0;
                           this._host.RockItem(v, this._host.Rnd(-5, 5), this._host.Rnd(-5, 5));
                        }
                     }
                  }
               }
               if (this._host.blocked == 1 && this._host.inside == 0 && this._host.pControl[cyc] == 0)
               {
                  this._host.pGoalX[cyc] = this._host.iX[v] + this._host.Rnd(-50, 50);
                  this._host.pGoalZ[cyc] = this._host.iZ[v] + this._host.Rnd(-50, 50);
                  this._host.pAgenda[cyc] = 0;
                  this._host.pOldAgenda[cyc] = 0;
                  trace("Changing goal to " + this._host.pGoalX[cyc] + " x " + this._host.pGoalZ[cyc] + " to get off item");
               }
            }
            if (this._host.iBroken[v] > 0)
            {
               if (this._host.iStacked[v] > 0 && this._host.iBroken[this._host.iStacked[v]] == 0)
               {
                  v = int(this._host.iStacked[v]);
                  this._host.pPlatform[cyc] = 100 + v;
                  this._host.RockItem(v, this._host.Rnd(-5, 5), this._host.Rnd(-5, 5));
               }
               else if ((this._host.Rnd(0, 1) == 0 || this._host.pY[cyc] > this._host.pGround[cyc] + 20) && Boolean(this._host.CollapseViable(cyc)))
               {
                  this._host.ImpactChecks(0, cyc);
                  this._host.TriggerFall(cyc);
               }
               else
               {
                  this._host.pPlatform[cyc] = 0;
               }
            }
            if (this._host.pGround[cyc] != this._host.iGround[v])
            {
               if (this._host.CollapseViable(cyc))
               {
                  this._host.ImpactChecks(0, cyc);
                  this._host.TriggerFall(cyc);
               }
            }
            if (this._host.iCarrier[v] > 0)
            {
               if (this._host.Rnd(0, 10) == 0 && Boolean(this._host.CollapseViable(cyc)))
               {
                  this._host.ImpactChecks(0, cyc);
                  this._host.TriggerFall(cyc);
               }
            }
            if (this._host.pRun[cyc] < 0)
            {
               this._host.pHP[cyc] = 0;
            }
         }
      }

      public function ExtraItemBlocks(cyc:int):void
      {
         var tempX:Number = NaN;
         var tempY:Number = NaN;
         var tempZ:Number = NaN;
         var v:int = 0;
         tempX = Number(this._host.pX[cyc]);
         tempY = Number(this._host.pY[cyc]);
         tempZ = Number(this._host.pZ[cyc]);
         this._host.plat = this._host.pPlatform[cyc];
         for (v = 1; v <= this._host.no_items; v++)
         {
            if (this._host.iBroken[v] == 0 && this._host.iStacked[v] == 0 && this._host.iCarrier[v] == 0 && this._host.plat != 100 + v)
            {
               if (tempY <= this._host.iY[v] || this._host.pAnim[cyc] == 22)
               {
                  if (this._host.InsideItem(v, tempX, tempZ, -2))
                  {
                     this._host.ProduceSound(this._host.sItem, this._host.iX[v], this._host.iZ[v], Math.random() / 4);
                     this._host.RockItem(v, this._host.Rnd(-2, 2), this._host.Rnd(-2, 2));
                     this._host.iTravelA[v] = this._host.LookAngle(tempX, tempZ, this._host.iX[v], this._host.iZ[v]);
                     this._host.distance = this._host.GetDistance(tempX, tempZ, this._host.iX[v], this._host.iZ[v]);
                     trace(tempX + " x " + tempZ + " pushing away item at distance of " + this._host.distance);
                     if (this._host.distance > this._host.iMeasure[this._host.iType[v]] * 1.25)
                     {
                        this._host.distance = this._host.iMeasure[this._host.iType[v]] * 1.25;
                     }
                     this._host.iTravel[v] = (this._host.iMeasure[this._host.iType[v]] * 1.5 - this._host.distance) / 10;
                  }
               }
            }
         }
      }

      public function FindSmashes(cyc:int, impactY:Number, landing:int, includeHumans:int):void
      {
         var checkX:Number = NaN;
         var checkZ:Number = NaN;
         var plat:int = 0;
         var v:int = 0;
         var viable:int = 0;
         var contact:int = 0;
         var smashCount:int = 0;
         if (cyc > 0)
         {
            checkX = Number(this._host.pX[cyc]);
            checkZ = Number(this._host.pZ[cyc]);
            plat = int(this._host.pPlatform[cyc]);
            v = 0;
            viable = 0;
            contact = 0;
            smashCount = 0;
            if (this._host.no_items > 0)
            {
               for (v = 1; v <= this._host.no_items; v++)
               {
                  if ((this._host.pItemSting[cyc][v] > 0 || landing < 0) && plat != 100 + v)
                  {
                     this._host.rangeY = 10;
                     if (this._host.iBroken[v] == 0)
                     {
                        this._host.rangeY += this._host.iHeight[this._host.iType[v]];
                     }
                     if (impactY >= this._host.iY[v] && impactY < this._host.iY[v] + this._host.rangeY * 1.25)
                     {
                        viable = 1;
                        if (this._host.iBroken[v] == 0 && landing < 0)
                        {
                           viable = 0;
                        }
                        if (this._host.iGround[v] != this._host.pGround[cyc])
                        {
                           viable = 0;
                        }
                        if (viable > 0)
                        {
                           contact = 0;
                           this._host.range = 0;
                           if (this._host.pGrappler[cyc] > 0 && this._host.pAnim[this._host.pGrappler[cyc]] == 460)
                           {
                              this._host.range = 10;
                           }
                           if (this._host.InsideItem(v, checkX, checkZ, this._host.range))
                           {
                              smashCount += 1;
                              this._host.pain = this._host.iDamage[this._host.iType[v]] / smashCount;
                              if (this._host.iBroken[v] > 0 && impactY <= this._host.iY[v] + this._host.rangeY)
                              {
                                 this._host.ProduceSound(this._host.iSound[this._host.iType[v]], this._host.iX[v], this._host.iZ[v], this._host.RndDec(0.25, 0.5));
                                 this._host.iAnim[v] = 11;
                                 this._host.iAnimTim[v] = 0;
                                 this._host.entHardcore += this._host.pain / 2;
                                 this._host.RockItem(v, this._host.Rnd(-5, 5), this._host.Rnd(-5, 5));
                                 this._host.iTravelA[v] = this._host.LookAngle(this._host.iX[v], this._host.iZ[v], checkX, checkZ);
                                 this._host.iTravel[v] = 0.5;
                                 contact = 11;
                              }
                              else
                              {
                                 if (landing > 0 && this._host.pGrappling[cyc] == 0 && this._host.iBroken[v] == 0)
                                 {
                                    this._host.min = this._host.rangeY * 0.75;
                                    this._host.chance = 1;
                                    if (this._host.iType[v] == 2)
                                    {
                                       this._host.min = this._host.rangeY * 0.25;
                                       this._host.chance = 1;
                                    }
                                    if (impactY > this._host.iY[v] + this._host.min && impactY < this._host.iY[v] + this._host.rangeY * 1.25 && this._host.pOldAnim[cyc] != 45 && this._host.pOldAnim[cyc] != 47)
                                    {
                                       if (v == this._host.TopOfStack(v) && this._host.Rnd(0, this._host.chance) == 0)
                                       {
                                          if (this._host.GetDistance(this._host.pPlatformX[cyc], this._host.pPlatformZ[cyc], this._host.iX[v], this._host.iZ[v]) > 30)
                                          {
                                             if (!(this._host.iType[v] == 2 && impactY < this._host.iY[v] + this._host.rangeY))
                                             {
                                                contact = 1;
                                             }
                                          }
                                       }
                                    }
                                 }
                                 if (contact >= 1 && contact <= 2)
                                 {
                                    trace("Placed on item from impactY of " + impactY);
                                    this._host.ProduceSound(this._host.sItem, this._host.iX[v], this._host.iZ[v], 1);
                                    this._host.ProduceSound(this._host.sThud, this._host.iX[v], this._host.iZ[v], 1);
                                    this._host.RockItem(v, this._host.Rnd(-5, 5), this._host.Rnd(-5, 5));
                                    this._host.pPlatform[cyc] = 100 + v;
                                    this._host.pPlatformBind[cyc] = 5;
                                    this._host.pPlatformX[cyc] = this._host.iX[v];
                                    this._host.pPlatformZ[cyc] = this._host.iZ[v];
                                    this._host.pPlatformY[cyc] = this._host.iY[v] + this._host.iHeight[this._host.iType[v]];
                                    this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc], 3);
                                    this._host.pGround[cyc] = this._host.iGround[v];
                                    this._host.pOldX[cyc] = this._host.iX[v];
                                    this._host.pOldZ[cyc] = this._host.iZ[v];
                                    this._host.pOldY[cyc] = this._host.pPlatformY[cyc];
                                    this._host.pExcusedItems[cyc] = 1;
                                    if (contact == 1)
                                    {
                                       if (landing == 2)
                                       {
                                          this._host.SellFrontFall(cyc);
                                       }
                                       else
                                       {
                                          this._host.SellBackFall(cyc);
                                       }
                                    }
                                    this._host.pDT[cyc] = this._host.GetDT(cyc, this._host.Rnd(100, 500));
                                    this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
                                    this._host.pGrappling[this._host.pGrappler[cyc]] = 0;
                                    this._host.pGrappler[cyc] = 0;
                                    this._host.pGravity[cyc] = 0;
                                    if (contact == 2)
                                    {
                                       this._host.ChangeAnim(cyc, 47);
                                       this._host.pStep[cyc] = Math.round((impactY - this._host.iY[v]) / 15);
                                       trace("Height difference of " + (impactY - this._host.iY[v]) + " gives ladder step " + this._host.pStep[cyc]);
                                       if (this._host.pStep[cyc] < 2)
                                       {
                                          this._host.pStep[cyc] = 2;
                                       }
                                       if (this._host.pStep[cyc] > 4)
                                       {
                                          this._host.pStep[cyc] = 4;
                                       }
                                       this._host.pPlatformA[cyc] = this._host.CleanAngle(this._host.iA[v] + this._host.NearestItemSide(v, this._host.pX[cyc], this._host.pZ[cyc], 0) + 180);
                                       if (this._host.pHP[cyc] < 100)
                                       {
                                          this._host.pHP[cyc] = 100;
                                       }
                                    }
                                 }
                                 if (contact == 0 && impactY <= this._host.iY[v] + this._host.rangeY)
                                 {
                                    if (this._host.iType[v] == 5)
                                    {
                                       this._host.chance = 2;
                                    }
                                    else
                                    {
                                       this._host.chance = 1;
                                    }
                                    this._host.randy = this._host.Rnd(0, this._host.chance);
                                    if (this._host.randy == 0)
                                    {
                                       this._host.ProduceSound(this._host.sItem, this._host.iX[v], this._host.iZ[v], 1);
                                       this._host.ProduceSound(this._host.sThud, this._host.iX[v], this._host.iZ[v], 1);
                                       this._host.RockItem(v, this._host.Rnd(-5, 5), this._host.Rnd(-5, 5));
                                       if (this._host.iStacked[v] == 0 && this._host.iCarrier[v] == 0 && this._host.iRider[v] == 0)
                                       {
                                          this._host.iTravelA[v] = this._host.LookAngle(checkX, checkZ, this._host.iX[v], this._host.iZ[v]);
                                          this._host.distance = this._host.GetDistance(checkX, checkZ, this._host.iX[v], this._host.iZ[v]);
                                          this._host.iTravel[v] = (this._host.iMeasure[this._host.iType[v]] * 1.75 - this._host.distance) / 10;
                                          contact = 12;
                                       }
                                    }
                                    else
                                    {
                                       this._host.BreakItem(cyc, v);
                                       this._host.RockItem(v, this._host.Rnd(-5, 5), this._host.Rnd(-5, 5));
                                       this._host.iTravelA[v] = this._host.LookAngle(this._host.iX[v], this._host.iZ[v], checkX, checkZ);
                                       this._host.iTravel[v] = 1;
                                       if (this._host.pGravity[cyc] < 0 && this._host.iType[v] != 2)
                                       {
                                          this._host.pGravity[cyc] /= 2;
                                       }
                                       this._host.pain *= 3; // MODDED: Mega submission damage
                                       contact = 10;
                                    }
                                 }
                              }
                              if (contact > 0)
                              {
                                 if (this._host.iCarrier[v] > 0)
                                 {
                                    this._host.pCarrying[this._host.iCarrier[v]] = 0;
                                    this._host.iCarrier[v] = 0;
                                 }
                                 this._host.PainSound(cyc, 1);
                                 if (landing < 0)
                                 {
                                    this._host.pain /= 2;
                                 }
                                 this._host.pHealth[cyc] -= this._host.pain;
                                 this._host.GetLimbDamageService().applyGrappleMoveImpact(cyc, 1, 6, 0, true);
                                 if (this._host.GetCameraShake != null && this._host.GetCameraShake() != null)
                                 {
                                    this._host.GetCameraShake().onSlamImpact(7, false, true);
                                 }
                                 if (this._host.AttackViable(cyc) <= 2)
                                 {
                                    this._host.pDT[cyc] += this._host.AddDT(this._host.pain);
                                 }
                                 if (this._host.pAnim[cyc] != 47)
                                 {
                                    this._host.pHP[cyc] = 0;
                                 }
                                 this._host.RiskInjury(cyc, 0, 1);
                                 this._host.RiskHeadDamage(cyc, 1);
                                 this._host.pItemSting[cyc][v] = 0;
                              }
                           }
                        }
                     }
                  }
               }
            }
            if (this._host.no_weaps > 0 && (this._host.pAnim[cyc] < 20 || this._host.pAnim[cyc] >= 50))
            {
               smashCount = 0;
               for (v = 1; v <= this._host.no_weaps; v++)
               {
                  if ((this._host.pWeapSting[cyc][v] > 0 || landing < 0) && this._host.weapHolder[v] == 0)
                  {
                     if (impactY >= this._host.weapY[v] && impactY < this._host.weapY[v] + 10)
                     {
                        this._host.range = 5 + this._host.weapSize[this._host.weapType[v]];
                        this._host.distance = this._host.GetDistance(checkX, checkZ, this._host.weapX[v], this._host.weapZ[v]);
                        if (this._host.distance < this._host.range)
                        {
                           this._host.ProduceSound(this._host.weapSound[this._host.weapType[v]], this._host.weapX[v], this._host.weapZ[v], 1);
                           this._host.RockWeapon(v, this._host.Rnd(-10, 10), this._host.Rnd(-10, 10));
                           this._host.weapTravelA[v] = this._host.LookAngle(checkX, checkZ, this._host.weapX[v], this._host.weapZ[v]);
                           this._host.weapTravel[v] = this._host.RndDec(0, 1);
                           this._host.weapTurn[v] = this._host.Rnd(-10, 10);
                           this._host.weapA[v] += this._host.weapTurn[v];
                           smashCount += 1;
                           this._host.pain = this._host.weapDamage[this._host.weapType[v]] / smashCount;
                           if (landing < 0)
                           {
                              this._host.pain /= 2;
                           }
                           this._host.PainSound(cyc, 1);
                           this._host.pHealth[cyc] -= this._host.pain;
                           this._host.pHP[cyc] = 0;
                           if (this._host.AttackViable(cyc) <= 2)
                           {
                              this._host.pDT[cyc] += this._host.AddDT(this._host.pain);
                           }
                           this._host.RiskInjury(cyc, 0, 1);
                           this._host.RiskHeadDamage(cyc, 1);
                           this._host.pWeapSting[cyc][v] = 0;
                        }
                     }
                  }
               }
            }
            if (this._host.arenaCage > 0 && landing >= 0)
            {
               if ((this._host.pAnim[cyc] < 20 || this._host.pAnim[cyc] >= 50) && this._host.FlyViable(cyc) == 0)
               {
                  if (impactY > this._host.ringGround - 5 && impactY < this._host.cageTop)
                  {
                     if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 5))
                     {
                        if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -25) == 0)
                        {
                           this._host.side = this._host.NearestRopes(this._host.pX[cyc], this._host.pZ[cyc]);
                           if (this._host.pCageSting[cyc][this._host.side] > 0)
                           {
                              if (this._host.side != 2 && this._host.side != 8 || this._host.ringShape != 4)
                              {
                                 this._host.ProduceSound(this._host.sCageSmash, this._host.pX[cyc], this._host.pZ[cyc], this._host.RndDec(0.5, 1));
                                 if (this._host.pGround[cyc] == this._host.ringGround)
                                 {
                                    this._host.ShakeCage(this._host.side, -1, 3);
                                 }
                                 else
                                 {
                                    this._host.ShakeCage(this._host.side, 1, 3);
                                 }
                                 this._host.Pop(0, -1, 0);
                                 this._host.entScore += this._host.pPop[cyc];
                                 this._host.pain = 100;
                                 this._host.PainSound(cyc, 1);
                                 this._host.pHealth[cyc] -= this._host.pain;
                                 this._host.GetLimbDamageService().applyGrappleMoveImpact(cyc, 1, 6, 0, true);
                                 if (this._host.GetCameraShake != null && this._host.GetCameraShake() != null)
                                 {
                                    this._host.GetCameraShake().onSlamImpact(7, false, true);
                                 }
                                 if (this._host.pPlatform[cyc] == 0)
                                 {
                                    this._host.pHP[cyc] = 0;
                                 }
                                 if (this._host.AttackViable(cyc) <= 2)
                                 {
                                    this._host.pDT[cyc] += this._host.AddDT(this._host.pain);
                                 }
                                 this._host.RiskInjury(cyc, 0, 1);
                                 this._host.RiskHeadDamage(cyc, 1);
                                 if (this._host.cageDoor[this._host.side] == 1 && this._host.Rnd(0, 4) == 0)
                                 {
                                    this._host.Pop(0, -2, 1);
                                    this._host.entScore += this._host.pPop[cyc];
                                    this._host.cageDoor[this._host.side] = 2;
                                    this._host.cageAnim[this._host.side] = 12;
                                    this._host.cageAnimTim[this._host.side] = 0;
                                 }
                                 this._host.pCageSting[cyc][this._host.side] = 0;
                              }
                           }
                        }
                     }
                  }
               }
            }
            if (includeHumans > 0 && landing >= 0)
            {
               for (v = 1; v <= this._host.no_plays; v++)
               {
                  if (cyc != v && this._host.pMultiSting[cyc][v] > 0 && this._host.pActive[v] > 0)
                  {
                     if (cyc != this._host.pGrappling[v] && v != this._host.pGrappling[cyc] && v != this._host.pGrappleAssist[cyc] && cyc != this._host.pGrappleAssist[v])
                     {
                        viable = this._host.AttackViable(v);
                        if (this._host.pAnim[cyc] >= 682 && this._host.pAnim[cyc] <= 683 || this._host.pAnim[cyc] >= 680 && this._host.pAnim[cyc] <= 681 && (this._host.pAnimTim[cyc] > 5 || this._host.Rnd(0, 1) == 0))
                        {
                           if (this._host.pGround[v] == this._host.ringGround && this._host.pPlatform[v] == 0)
                           {
                              viable = 0;
                           }
                        }
                        if (viable > 0 && this._host.pAttacker[cyc] != v && this._host.pAttacker[v] != cyc)
                        {
                           this._host.distance = this._host.GetDistance(checkX, checkZ, this._host.pX[v], this._host.pZ[v]);
                           this._host.range = 15 * this._host.pScale[cyc] * this._host.pScale[v];
                           if (this._host.pGrappler[cyc] > 0 && this._host.pAnim[this._host.pGrappler[cyc]] == 460)
                           {
                              this._host.range * 1.5;
                           }
                           if (viable >= 3)
                           {
                              this._host.range *= 2;
                           }
                           trace("distance=" + this._host.distance + " range=" + this._host.range);
                           if (this._host.distance < this._host.range && impactY >= this._host.pY[v])
                           {
                              contact = 0;
                              if (this._host.pHP[v] > 0)
                              {
                                 if (viable == 1 && impactY < this._host.pY[v] + 40 * this._host.pScale[v])
                                 {
                                    contact = 11;
                                 }
                                 if (viable == 2 && impactY < this._host.pY[v] + 25 * this._host.pScale[v])
                                 {
                                    contact = 12;
                                 }
                              }
                              if (viable >= 3 && impactY < this._host.pY[v] + 10 * this._host.pScale[v])
                              {
                                 contact = this._host.LyingContact(v, checkX, checkZ, 10);
                              }
                              if (viable <= 2 && this._host.Rnd(0, 1) == 0)
                              {
                                 contact = 0;
                                 this._host.pMultiSting[cyc][v] = 0;
                              }
                              if (contact > 0)
                              {
                                 if (viable >= 3)
                                 {
                                    this._host.ProduceSound(this._host.sLowImpact[this._host.Rnd(1, 4)], this._host.pX[v], this._host.pZ[v], 1);
                                 }
                                 else
                                 {
                                    this._host.ProduceSound(this._host.sHighImpact[this._host.Rnd(1, 4)], this._host.pX[v], this._host.pZ[v], 1);
                                 }
                                 this._host.PainSound(v, 1);
                                 this._host.Pop(0, -1, 0);
                                 this._host.entScore += this._host.pPop[v];
                                 this._host.pHealth[cyc] -= this._host.pScale[v] * 100;
                                 this._host.pHealth[v] -= this._host.pScale[cyc] * 100;
                                 this._host.pHP[v] = 0;
                                 this._host.pDT[cyc] += this._host.AddDT(this._host.pScale[v] * 50);
                                 this._host.pDT[v] += this._host.AddDT(this._host.pScale[cyc] * 50);
                                 this._host.RiskInjury(cyc, 0, -1);
                                 this._host.RiskInjury(v, 0, -1);
                                 this._host.ImpactChecks(0, v);
                                 this._host.HitReaction(v, contact);
                                 this._host.pTravelA[v] = this._host.LookAngle(checkX, checkZ, this._host.pX[v], this._host.pZ[v]);
                                 if (viable >= 3)
                                 {
                                    this._host.pTravel[v] = this._host.RndDec(0, 1);
                                 }
                                 else
                                 {
                                    this._host.pTravel[v] = this._host.RndDec(1, 2);
                                 }
                                 this._host.pMultiSting[cyc][v] = 0;
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
      }

      public function WeaponBlocks(cyc:int):void
      {
         var tempX:Number = NaN;
         var tempY:Number = NaN;
         var tempZ:Number = NaN;
         var tempOldX:Number = NaN;
         var tempOldZ:Number = NaN;
         var v:int = 0;
         var rebound:int = 0;
         tempX = Number(this._host.weapX[cyc]);
         tempY = Number(this._host.weapY[cyc]);
         tempZ = Number(this._host.weapZ[cyc]);
         tempOldX = Number(this._host.weapOldX[cyc]);
         var tempOldY:Number = Number(this._host.weapOldY[cyc]);
         tempOldZ = Number(this._host.weapOldZ[cyc]);
         v = 0;
         rebound = 0;
         if (this._host.arenaCage == 0 && tempY < this._host.ringGround)
         {
            if (this._host.InsideRing(tempX, tempZ, 0))
            {
               if (this._host.InsideRing(tempOldX, tempOldZ, 0) == 0)
               {
                  rebound = 1;
               }
            }
         }
         if (this._host.arenaCage > 0 && tempY >= this._host.ringGround && tempY < this._host.cageTop)
         {
            if (this._host.InsideRing(tempX, tempZ, 0) > 0)
            {
               if (this._host.InsideRing(tempOldX, tempOldZ, 0) == 0)
               {
                  rebound = 2;
               }
            }
            else if (this._host.InsideRing(tempOldX, tempOldZ, 0))
            {
               rebound = 2;
            }
         }
         for (v = 1; v <= this._host.no_blocks; v++)
         {
            if (this._host.blockClimb[v] == 0 || this._host.blockClimb[v] > 8)
            {
               if (tempY < this._host.blockY[v][2])
               {
                  if (this._host.InsideBlock(v, tempX, tempZ, 0))
                  {
                     if (this._host.InsideBlock(v, tempOldX, tempOldZ, 0) == 0)
                     {
                        rebound = 1;
                     }
                  }
               }
            }
         }
         if (this._host.weapTravel[cyc] > 1 && tempY > this._host.weapGround[cyc])
         {
            this._host.range = this._host.weapSize[this._host.weapType[cyc]];
            for (v = 1; v <= this._host.no_plays; v++)
            {
               if (this._host.pWeapSting[v][cyc] > 0 && tempY >= this._host.pY[v])
               {
                  this._host.viable = this._host.AttackViable(v);
                  if (this._host.viable > 0)
                  {
                     this._host.distance = this._host.GetDistance(tempX, tempZ, this._host.pX[v], this._host.pZ[v]);
                     if (this._host.distance < this._host.range)
                     {
                        this._host.contact = 0;
                        if (this._host.viable == 1 && tempY > this._host.pY[v] + 5 && tempY < this._host.pY[v] + 40 * this._host.pScale[v])
                        {
                           if (tempY < this._host.pY[v] + 25 * this._host.pScale[v])
                           {
                              this._host.contact = 12;
                           }
                           else
                           {
                              this._host.contact = 11;
                           }
                        }
                        if (this._host.viable == 2 && tempY > this._host.pY[v] + 5 && tempY < this._host.pY[v] + 30 * this._host.pScale[v])
                        {
                           if (tempY < this._host.pY[v] + 15 * this._host.pScale[v])
                           {
                              this._host.contact = 12;
                           }
                           else
                           {
                              this._host.contact = 11;
                           }
                        }
                        if (this._host.viable >= 3 && tempY < this._host.pY[v] + 10 * this._host.pScale[v])
                        {
                           this._host.contact = this._host.LyingContact(v, tempX, tempZ, 10);
                        }
                        if (this._host.contact > 0)
                        {
                           this._host.PainSound(v, 1);
                           this._host.Pop(0, -1, 1);
                           if (this._host.contact == 11)
                           {
                              this._host.RiskHeadDamage(v, 1);
                           }
                           this._host.pain = this._host.weapDamage[this._host.weapType[cyc]];
                           this._host.pHealth[v] -= this._host.pain;
                           this._host.pHP[v] -= this._host.pain * 2;
                           this._host.pDT[v] = this._host.GetDT(v, this._host.pain);
                           this._host.pHeat[v] -= 50;
                           this._host.entScore += this._host.pain / 2;
                           this._host.entHardcore += this._host.pain / 2;
                           this._host.randy = this._host.Rnd(0, 20);
                           if (this._host.randy <= 1 || this._host.randy <= 5 && this._host.pPlatform[v] > 0 || this._host.pRunUp[v] > 0)
                           {
                              this._host.pHP[v] = 0;
                           }
                           this._host.ImpactChecks(0, v);
                           this._host.HitReaction(v, this._host.contact);
                           if (this._host.pHolding[v] == 0 && this._host.Rnd(-100, this._host.pStat[v][3]) > 50)
                           {
                              if (this._host.Facing(v, this._host.weapX[cyc], this._host.weapZ[cyc], 90) > 0)
                              {
                                 this._host.AcquireWeapon(v, cyc);
                              }
                           }
                           this._host.pWeapSting[v][cyc] = 0;
                           rebound = 1;
                        }
                     }
                  }
               }
            }
         }
         if (rebound > 0)
         {
            this._host.ProduceSound(this._host.weapSound[this._host.weapType[cyc]], this._host.weapX[cyc], this._host.weapZ[cyc], this._host.weapTravel[cyc] / 10);
            if (rebound == 2)
            {
               this._host.weapX[cyc] = this._host.weapOldX[cyc];
               this._host.weapZ[cyc] = this._host.weapOldZ[cyc];
            }
            if (this._host.weapGravity[cyc] < this._host.weapWeight[this._host.weapType[cyc]])
            {
               this._host.weapGravity[cyc] = this._host.weapWeight[this._host.weapType[cyc]];
            }
            this._host.weapTravelA[cyc] += 180;
            this._host.weapTravel[cyc] *= 0.5;
            this._host.weapTurn[cyc] = this._host.Rnd(-5, 5);
            this._host.RockWeapon(cyc, this._host.Rnd(-5, 5), this._host.Rnd(-5, 5));
         }
      }

      public function BlockViable(cyc:int, v:int):int
      {
         var viable:int = 0;
         viable = 0;
         if (cyc != v && this._host.pActive[cyc] > 0 && this._host.pActive[v] > 0)
         {
            viable = 1;
            if (v == this._host.pPinning[cyc] || cyc == this._host.pPinning[v] || v == this._host.pPinner[cyc] || cyc == this._host.pPinner[v])
            {
               viable = 0;
            }
            if (this._host.AttackViable(v) == 4)
            {
               viable = 0;
            }
            if (this._host.FlyViable(v))
            {
               viable = 0;
            }
            if (v == this._host.pGrappling[cyc] || cyc == this._host.pGrappling[v] || v == this._host.pGrappler[cyc] || cyc == this._host.pGrappler[v])
            {
               viable = 0;
            }
            if (this._host.pGrappler[cyc] > 0)
            {
               this._host.g = this._host.pGrappler[cyc];
            }
            else
            {
               this._host.g = cyc;
            }
            if (this._host.pAnim[this._host.g] >= 202 && this._host.pAnim[this._host.g] < 300)
            {
               viable = 0;
            }
            if (this._host.pAnim[this._host.g] >= 302 && this._host.pAnim[this._host.g] < 400)
            {
               viable = 0;
            }
            if (this._host.pAnim[this._host.g] >= 411 && this._host.pAnim[this._host.g] < 450)
            {
               viable = 0;
            }
            if (this._host.pAnim[this._host.g] >= 451 && this._host.pAnim[this._host.g] < 500)
            {
               viable = 0;
            }
            if (this._host.pAnim[this._host.g] >= 510 && this._host.pAnim[this._host.g] < 600)
            {
               viable = 0;
            }
            if (this._host.pAnim[this._host.g] >= 900 && this._host.pAnim[this._host.g] < 1000)
            {
               viable = 0;
            }
            if (this._host.pAnim[this._host.g] >= 3000 && this._host.pAnim[this._host.g] < 9000)
            {
               viable = 0;
            }
            if (this._host.pActive[cyc] == 1 && cyc == this._host.matchEnter)
            {
               viable = 0;
            }
         }
         return viable;
      }

      public function PlayerBlocks(cyc:int):void
      {
         var tempX:Number = NaN;
         var tempY:Number = NaN;
         var tempZ:Number = NaN;
         var tempOldX:Number = NaN;
         var tempOldZ:Number = NaN;
         tempX = Number(this._host.pX[cyc]);
         tempY = Number(this._host.pY[cyc]);
         tempZ = Number(this._host.pZ[cyc]);
         tempOldX = Number(this._host.pOldX[cyc]);
         tempOldZ = Number(this._host.pOldZ[cyc]);
         for (this._host.v = 1; this._host.v <= this._host.no_plays; ++this._host.v)
         {
            if (this._host.BlockViable(cyc, this._host.v))
            {
               if (tempY > this._host.pY[this._host.v] - 40 && tempY < this._host.pY[this._host.v] + 40)
               {
                  this._host.range = 8 * this._host.pScale[this._host.v];
                  this._host.northSide = this._host.pZ[this._host.v] + this._host.range;
                  this._host.southSide = this._host.pZ[this._host.v] - this._host.range;
                  this._host.eastSide = this._host.pX[this._host.v] + this._host.range;
                  this._host.westSide = this._host.pX[this._host.v] - this._host.range;
                  if (tempX > this._host.westSide && tempX < this._host.eastSide && tempZ > this._host.southSide && tempZ < this._host.northSide)
                  {
                     if (tempOldZ >= this._host.northSide || tempOldZ <= this._host.southSide)
                     {
                        this._host.pZ[cyc] = tempOldZ;
                        tempZ = Number(this._host.pZ[cyc]);
                        this._host.runBlock = this._host.v;
                     }
                     if (tempOldX <= this._host.westSide || tempOldX >= this._host.eastSide)
                     {
                        this._host.pX[cyc] = tempOldX;
                        tempX = Number(this._host.pX[cyc]);
                        this._host.runBlock = this._host.v;
                     }
                     if (this._host.pAnim[this._host.v] == 200 || this._host.pAnim[this._host.v] >= 1000 && this._host.pAnim[this._host.v] < 1200)
                     {
                        if (this._host.pAnimTim[this._host.v] >= 100)
                        {
                           this._host.runBlock = 0;
                        }
                     }
                  }
               }
            }
         }
      }

      public function Advance(cyc:int, angle:Number, distance:Number):void
      {
         this._host.pX[cyc] += this._host.AdvanceX(angle, distance);
         this._host.pZ[cyc] += this._host.AdvanceZ(angle, distance);
      }

      public function EntryBlock(cyc:int):int
      {
         var blocked:int = 0;
         blocked = 0;
         if (this._host.matchState > 0 && this._host.pRole[cyc] != 3)
         {
            if (this._host.LegalMan(cyc) == 0 && this._host.pChaosTim[cyc] <= 0)
            {
               if (this._host.pRole[cyc] == 1 && this._host.pEliminated[cyc] == 0)
               {
                  blocked = 1;
               }
               else
               {
                  blocked = 2;
               }
            }
            if (this._host.matchCountOuts == 3)
            {
               if (this._host.pRole[cyc] == 2 || this._host.pEliminated[cyc] > 0)
               {
                  blocked = 2;
               }
            }
         }
         return blocked;
      }

      public function ExitBlock(cyc:int):int
      {
         var blocked:int = 0;
         blocked = 0;
         if (this._host.matchState > 0 && this._host.matchCountOuts == 3)
         {
            if (this._host.LegalMan(cyc))
            {
               blocked = 1;
            }
         }
         return blocked;
      }

      public function FindImpacts(cyc:int, sweetSpot:int, range:Number, impactY:Number, pain:Number, weapon:Number):void
      {
         var passV:int = 0;
         var passContact:int = 0;
         var passDistance:Number = NaN;
         var angleRange:int = 0;
         range *= this._host.pScale[cyc] * 0.9;
         impactY = this._host.pY[cyc] + impactY * this._host.pScale[cyc];
         pain = Math.round(this._host.pStat[cyc][2] * pain);
         if (this._host.pSpecial[cyc] > 0)
         {
            pain *= 2.0; // MODDED: Flying moves more devastating in special mode
         }
         if (this._host.pRunUp[cyc] > 0)
         {
            pain *= 2.0; // MODDED: Flying moves more devastating in special mode
         }
         if (this._host.Rnd(0, 10) == 0)
         {
            pain *= 3; // MODDED: Mega submission damage
         }
         passV = 0;
         passContact = 0;
         passDistance = 0;
         angleRange = 25;
         for (this._host.v = 1; this._host.v <= this._host.no_plays; ++this._host.v)
         {
            if (cyc != this._host.v && this._host.pActive[this._host.v] > 0 && this._host.pSting[cyc] > 0)
            {
               if (this._host.pTeam[this._host.v] != this._host.pTeam[cyc] || this._host.pFoc[cyc] == this._host.v || passV == 0)
               {
                  if (this._host.pAnim[cyc] == 200)
                  {
                     this._host.viable = this._host.GrabViable(this._host.v);
                  }
                  else
                  {
                     this._host.viable = this._host.AttackViable(this._host.v);
                  }
                  if (this._host.viable > 0)
                  {
                     this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
                     if (this._host.pAnim[this._host.v] >= 500 && this._host.pAnim[this._host.v] <= 504)
                     {
                        this._host.distance *= 1.25;
                     }
                     if (this._host.distance < range && impactY > this._host.pY[this._host.v] - 5)
                     {
                        this._host.angle = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
                        angleRange = 25 * (range / this._host.distance);
                        if (this._host.pAnim[cyc] == 1082)
                        {
                           angleRange *= 1.25;
                           trace("Hind kick range = " + angleRange);
                        }
                        if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] + sweetSpot) <= angleRange || this._host.distance <= 5)
                        {
                           this._host.contact = 0;
                           if (this._host.viable >= 1 && this._host.viable <= 2 && impactY < this._host.pY[this._host.v] + 50 * this._host.pScale[this._host.v])
                           {
                              this._host.contact = 11;
                              if (impactY < this._host.pY[this._host.v] + 25 * this._host.pScale[this._host.v])
                              {
                                 this._host.contact = 12;
                              }
                              if (this._host.contact == 12 && this._host.Rnd(0, 2) == 0)
                              {
                                 this._host.contact = this._host.Rnd(13, 14);
                              }
                              if (impactY <= this._host.pY[this._host.v] + 16 * this._host.pScale[this._host.v])
                              {
                                 if (this._host.pAnim[cyc] >= 1030 && this._host.pAnim[cyc] <= 1039)
                                 {
                                    this._host.contact = 13;
                                 }
                                 else
                                 {
                                    this._host.contact = 14;
                                 }
                                 if (this._host.Rnd(0, 2) == 0)
                                 {
                                    this._host.contact = this._host.Rnd(13, 14);
                                 }
                              }
                              if ((this._host.pAnim[cyc] == 1082 || this._host.pAnim[cyc] == 1083) && this._host.Rnd(0, 2) == 0)
                              {
                                 this._host.contact = this._host.Rnd(13, 14);
                              }
                           }
                           if (this._host.viable >= 3 && impactY < this._host.pY[this._host.v] + 10 * this._host.pScale[this._host.v] && this._host.pAnim[cyc] != 200)
                           {
                              this._host.impactX = this._host.pX[cyc] + this._host.AdvanceX(this._host.pA[cyc], range);
                              this._host.impactZ = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.pA[cyc], range);
                              this._host.contact = this._host.LyingContact(this._host.v, this._host.impactX, this._host.impactZ, 10);
                           }
                           if (this._host.pAnim[this._host.v] == 12 || this._host.pAnim[this._host.v] == 14)
                           {
                              if (this._host.pFoc[cyc] == this._host.v && this._host.pFoc[this._host.v] == cyc)
                              {
                                 this._host.contact = 0;
                              }
                           }
                           if (this._host.pAnim[this._host.v] >= 22 && this._host.pAnim[this._host.v] <= 23 || this._host.pAnim[this._host.v] >= 37 && this._host.pAnim[this._host.v] <= 38)
                           {
                              if (this._host.pY[cyc] > this._host.pY[this._host.v])
                              {
                                 this._host.contact = 0;
                              }
                           }
                           if (this._host.pAnim[cyc] == 200)
                           {
                              if (this._host.CageDivide(cyc, this._host.v))
                              {
                                 this._host.contact = 0;
                              }
                           }
                           if (this._host.contact > 0 && this._host.pFoc[this._host.v] == cyc && this._host.pSting[this._host.v] > 0 && this._host.pAnimTim[this._host.v] <= 107)
                           {
                              if (this._host.MidAttack(this._host.v) < 0 && this._host.Rnd(0, 1) == 0)
                              {
                                 if (this._host.Facing(this._host.v, this._host.pX[cyc], this._host.pZ[cyc], 45) > 0)
                                 {
                                    this._host.contact = 0;
                                    trace("P" + this._host.v + " immune because mid-attack");
                                 }
                              }
                              if (this._host.MidAttack(this._host.v) > 0 && this._host.Rnd(0, 2) > 0)
                              {
                                 if (this._host.Facing(this._host.v, this._host.pX[cyc], this._host.pZ[cyc], 45) > 0)
                                 {
                                    this._host.contact = 0;
                                    trace("P" + this._host.v + " immune because mid-attack");
                                 }
                              }
                           }
                           if (this._host.contact > 0)
                           {
                              passV = this._host.v;
                              passContact = this._host.contact;
                              passDistance = this._host.distance;
                              this._host.pSting[cyc] = -this._host.v;
                           }
                        }
                     }
                  }
               }
            }
            if (this._host.pSting[cyc] <= 0)
            {
               break;
            }
         }
         if (passV > 0 && passContact > 0)
         {
            this._host.v = passV;
            this._host.contact = passContact;
            this._host.distance = passDistance;
            if (this._host.distance < 5)
            {
               this._host.distance = 5;
            }
            if (this._host.MidAttack(this._host.v) > 0)
            {
               this._host.pOffsetTY[this._host.v] = 0;
               this._host.pY[this._host.v] = (this._host.pY[this._host.v] + this._host.pGround[this._host.v]) / 2;
               if (this._host.pRunUp[this._host.v] < 1)
               {
                  this._host.pRunUp[this._host.v] = 1;
               }
            }
            this._host.oldGrappler = this._host.pGrappler[this._host.v];
            if (this._host.pGrappling[this._host.v] > 0 && (this._host.pAnim[this._host.v] == 201 || this._host.pAnim[this._host.v] == 301))
            {
               this._host.oldGrappler = this._host.pGrappling[this._host.v];
            }
            this._host.ImpactChecks(cyc, this._host.v);
            if (this._host.contact >= 11 && this._host.contact <= 12)
            {
               this._host.RiskParry(cyc, this._host.v);
            }
            if (this._host.pAnim[cyc] >= 0 && this._host.pAnim[cyc] != 200 && this._host.pAnim[cyc] != 217)
            {
               if (pain >= 400)
               {
                  this._host.PainSound(this._host.v, 1);
                  this._host.Pop(cyc, -1, 0.5);
                  if (this._host.contact == 3 || this._host.contact == 11)
                  {
                     this._host.sound = this._host.sHighImpact[5];
                  }
                  else
                  {
                     this._host.sound = this._host.sLowImpact[5];
                  }
               }
               if (pain >= 200 && pain < 400)
               {
                  this._host.PainSound(this._host.v, 0.75);
                  this._host.Pop(cyc, -1, 0.25);
                  if (this._host.contact == 3 || this._host.contact == 11)
                  {
                     this._host.sound = this._host.sHighImpact[this._host.Rnd(3, 4)];
                  }
                  else
                  {
                     this._host.sound = this._host.sLowImpact[this._host.Rnd(3, 4)];
                  }
               }
               if (pain < 200)
               {
                  this._host.PainSound(this._host.v, 0.5);
                  this._host.Pop(cyc, 0, 0);
                  if (this._host.contact == 3 || this._host.contact == 11)
                  {
                     this._host.sound = this._host.sHighImpact[this._host.Rnd(1, 2)];
                  }
                  else
                  {
                     this._host.sound = this._host.sLowImpact[this._host.Rnd(1, 2)];
                  }
               }
               this._host.ProduceSound(this._host.sound, this._host.pX[this._host.v], this._host.pZ[this._host.v], this._host.pStat[cyc][2] / 90);
               pain *= this._host.GetStrikePowerMult(cyc);
               if (this._host.pAnim[cyc] >= 1080)
               {
                  if (this._host.GetSignatureFinisher().shouldTriggerSignatureOnInput(cyc, 1))
                  {
                     pain *= this._host.GetSignatureFinisher().consumeSignature(cyc);
                     this._host.Pop(cyc, -1, 0.85);
                  }
                  else if (this._host.GetSignatureFinisher().shouldTriggerFinisherOnInput(cyc, 1))
                  {
                     pain *= this._host.GetSignatureFinisher().consumeFinisher(cyc);
                     this._host.Pop(cyc, -1, 1.0);
                     this._host.pHP[this._host.v] = 0;
                  }
               }
               this._host.pHealth[this._host.v] -= pain;
               this._host.ApplyLimbDamageByContact(this._host.v, this._host.contact, pain, false);
               if (this._host.GetCameraShake != null && this._host.GetCameraShake() != null)
               {
                  var isHeavyHit:Boolean = (pain >= 250 || this._host.pAnim[cyc] >= 1080);
                  var isWeapHit:Boolean = (this._host.pHolding[cyc] > 0);
                  this._host.GetCameraShake().onStrikeImpact(pain, isHeavyHit, isWeapHit);
               }
               if (this._host.pControl[cyc] > 0 && this._host.pControl[this._host.v] == 0)
               {
                  this._host.GetImmuneAI().recordPlayerAttack(cyc, this._host.v, 1, 0);
               }
               this._host.pDT[this._host.v] = this._host.GetDT(this._host.v, pain);
               this._host.pHP[this._host.v] -= pain / 50 * (150 - this._host.pStat[this._host.v][6]);
               if (this._host.pRunUp[this._host.v] > 0 || this._host.pAnim[cyc] == 99 || this._host.pAnim[cyc] == 1081 || this._host.pAnim[cyc] >= 1100 && this._host.pAnim[cyc] < 1200)
               {
                  var kdChance:Number = this._host.GetWeightPhysics().getStrikeKnockdownChance(cyc, this._host.v, this._host.pAnim[cyc], false);
                  if (Math.random() < kdChance)
                  {
                     this._host.pHP[this._host.v] = 0;
                  }
                  else
                  {
                     // Heavy stagger/recoil (clearly heavier than a basic strike, just barely not enough to fall)
                     this._host.pHP[this._host.v] = 5;
                     if (this._host.pDizzy[this._host.v] < 12)
                     {
                        this._host.pDizzy[this._host.v] = 12;
                     }
                     this._host.pTravel[this._host.v] = 1.6;
                     this._host.pTravelA[this._host.v] = this._host.pA[cyc];
                     this._host.HitReaction(this._host.v, 12);
                  }
                  this._host.pRun[this._host.v] = 0;
               }
               if (this._host.pAnim[cyc] >= 1080 && this._host.pAnim[cyc] < 1090 && this._host.Rnd(0, 6) == 0)
               {
                  this._host.pHP[this._host.v] = 0;
               }
               if (this._host.pAnim[cyc] >= 1100 && this._host.pAnim[cyc] < 1200)
               {
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
               this._host.pHeat[cyc] += pain / 10;
               this._host.pHeat[this._host.v] -= pain / 10;
               this._host.entScore += pain / 2;
               if (weapon > 0)
               {
                  this._host.WeaponImpact(cyc, this._host.v, this._host.contact, weapon);
               }
               this._host.DoubleImpact(cyc, this._host.v);
               this._host.HitReaction(this._host.v, this._host.contact);
               this._host.pTravelA[this._host.v] = this._host.pA[cyc] - sweetSpot;
               this._host.pTravel[this._host.v] = range / this._host.distance;
               if (this._host.pAnim[cyc] == 1081 || this._host.pAnim[cyc] == 1104)
               {
                  this._host.pTravelA[this._host.v] = this._host.pTravelA[cyc];
               }
               if (this._host.pAnim[cyc] == 1080 || this._host.pAnim[cyc] == 1082)
               {
                  this._host.pTravel[this._host.v] *= 1.5;
               }
               if (this._host.distance < range * 0.5 && this._host.pTravel[cyc] > 0 && this._host.pAnim[cyc] != 1118)
               {
                  this._host.pTravel[cyc] = -(this._host.pTravel[cyc] / 2);
                  trace("Backing off against close victim");
               }
               this._host.TriggerAttackMoves(cyc, this._host.v);
               if (this._host.matchPromo == 0 && cyc == this._host.matchPlayer && this._host.gamTutorial > 0)
               {
                  if (this._host.Rnd(0, 10) == 0 && this._host.gamTutorial == 6)
                  {
                     this._host.TriggerPromo(100 + this._host.gamTutorial);
                  }
                  if (this._host.Rnd(0, 10) <= 1 && this._host.gamTutorial == 7 && this._host.pAnim[cyc] >= 1100)
                  {
                     this._host.TriggerPromo(100 + this._host.gamTutorial);
                  }
               }
            }
            if (this._host.pAnim[cyc] == 200)
            {
               this._host.PainSound(this._host.v, 0.75);
               this._host.Pop(cyc, 0, 0.25);
               this._host.ProduceSound(this._host.sLowImpact[this._host.Rnd(1, 4)], this._host.pX[this._host.v], this._host.pZ[this._host.v], 0.5);
               this._host.w = this._host.pHolding[cyc];
               if (this._host.w > 0 && this._host.weapWear[this._host.w] == 0)
               {
                  this._host.ProduceSound(this._host.weapSound[this._host.weapType[this._host.w]], this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
               }
               this._host.pHeat[cyc] += 10;
               this._host.pHeat[this._host.v] -= 10;
               this._host.entScore += (this._host.pPop[cyc] + this._host.pPop[this._host.v]) / 2;
               this._host.InstantMoves(cyc, this._host.v);
            }
         }
      }

      public function ImpactChecks(cyc:int, v:int):void
      {
         var lem:int = 0;
         lem = 0;
         lem = int(this._host.pGrappling[v]);
         if (lem > 0)
         {
            if (this._host.pAnim[v] >= 201 && this._host.pAnim[v] <= 209 || this._host.pAnim[v] >= 301 && this._host.pAnim[v] <= 309)
            {
               this._host.HitReaction(lem, 12);
               this._host.pTravel[lem] = 0;
            }
            if (this._host.pAnim[v] == 410 || this._host.pAnim[v] == 450)
            {
               if (this._host.pAnim[lem] == -1)
               {
                  this._host.GroundReaction(lem, 2);
                  this._host.pTravel[lem] = 0;
               }
            }
            if (this._host.pAnim[v] >= 201 && this._host.pAnim[v] < 400 || this._host.pAnim[v] >= 410 && this._host.pAnim[v] < 500 || this._host.pAnim[v] >= 800 && this._host.pAnim[v] < 1000)
            {
               if (this._host.pStretched[lem] != 0 || this._host.pPinning[v] > 0)
               {
                  this._host.ChangeAnim(v, this._host.pReleaseAnim[v]);
                  this._host.pTravel[v] = 0;
                  this._host.ChangeAnim(lem, this._host.pReleaseAnim[lem]);
                  this._host.pTravel[lem] = 0;
                  if (this._host.pAnim[lem] == 711)
                  {
                     this._host.pAnimTim[lem] = 5;
                  }
               }
            }
            this._host.pGrappler[lem] = 0;
            this._host.pGrappling[v] = 0;
            if (this._host.pAnim[lem] == -1)
            {
               this._host.GroundReaction(lem, 2);
               this._host.pTravel[lem] = 0;
            }
            if (this._host.pGrappleAssist[v] > 0)
            {
               this._host.ChangeAnim(this._host.pGrappleAssist[v], 0);
               this._host.pGrappleAssist[v] = 0;
            }
            if (this._host.pGrappleAssist[lem] > 0)
            {
               this._host.ChangeAnim(this._host.pGrappleAssist[lem], 0);
               this._host.pGrappleAssist[lem] = 0;
            }
         }
         lem = int(this._host.pGrappler[v]);
         if (lem > 0)
         {
            if (this._host.pAnim[lem] >= 201 && this._host.pAnim[lem] <= 209 || this._host.pAnim[lem] >= 301 && this._host.pAnim[lem] <= 309)
            {
               this._host.ChangeAnim(lem, 0);
               this._host.pAnimTim[lem] = -5;
               this._host.pAccel[lem] = 0.5;
            }
            if (this._host.pAnim[lem] >= 400 && this._host.pAnim[lem] <= 401 || this._host.pAnim[lem] == 410 || this._host.pAnim[lem] == 450)
            {
               if (this._host.pAnim[v] == -1)
               {
                  this._host.GroundReaction(v, 2);
               }
               this._host.ChangeAnim(lem, 96);
               this._host.pAnimTim[lem] = -5;
               this._host.pAccel[lem] = 0.5;
            }
            if (this._host.pAnim[lem] >= 201 && this._host.pAnim[lem] < 400 || this._host.pAnim[lem] >= 410 && this._host.pAnim[lem] < 500 || this._host.pAnim[lem] >= 800 && this._host.pAnim[lem] < 1000)
            {
               if (this._host.pStretched[v] != 0 || this._host.pPinner[v] > 0)
               {
                  this._host.ChangeAnim(v, this._host.pReleaseAnim[v]);
                  this._host.pTravel[v] = 0;
                  if (this._host.pAnim[v] == 711)
                  {
                     this._host.pAnimTim[v] = 5;
                  }
                  this._host.ChangeAnim(lem, this._host.pReleaseAnim[lem]);
                  this._host.pTravel[lem] = 0;
               }
            }
            this._host.pGrappler[v] = 0;
            this._host.pGrappling[lem] = 0;
            if (this._host.pAnim[v] == -1)
            {
               this._host.GroundReaction(v, 2);
               this._host.pTravel[v] = 0;
            }
            if (this._host.pGrappleAssist[v] > 0)
            {
               this._host.ChangeAnim(this._host.pGrappleAssist[v], 0);
               this._host.pGrappleAssist[v] = 0;
            }
            if (this._host.pGrappleAssist[lem] > 0)
            {
               this._host.ChangeAnim(this._host.pGrappleAssist[lem], 0);
               this._host.pGrappleAssist[lem] = 0;
            }
         }
         lem = int(this._host.pPinning[v]);
         if (lem > 0)
         {
            if (this._host.pAnim[lem] != 101)
            {
               this._host.ChangeAnim(lem, this._host.pReleaseAnim[lem]);
               this._host.pTravel[lem] = 0;
            }
            this._host.pPinner[lem] = 0;
            this._host.pPinning[v] = 0;
            if (this._host.pPinCount[lem] > 0)
            {
               this._host.Pop(lem, -1, 0.5 * this._host.pPinCount[lem]);
               this._host.entScore += this._host.pPop[lem] * this._host.pPinCount[lem];
            }
         }
         lem = int(this._host.pPinner[v]);
         if (lem > 0)
         {
            if (this._host.pAnim[lem] == 100)
            {
               this._host.ChangeAnim(lem, this._host.Rnd(102, 104));
            }
            else
            {
               this._host.ChangeAnim(lem, this._host.pReleaseAnim[lem]);
               this._host.pTravel[lem] = 0;
            }
            this._host.pPinner[v] = 0;
            this._host.pPinning[lem] = 0;
            if (this._host.pPinCount[v] > 0)
            {
               this._host.Pop(v, -1, 0.5 * this._host.pPinCount[v]);
               this._host.entScore += this._host.pPop[v] * this._host.pPinCount[v];
            }
         }
         if (this._host.pRole[v] == 3)
         {
            if (this._host.pRefVictim[v] > 0)
            {
               this._host.Pop(this._host.pRefVictim[v], -1, 1);
               this._host.pChecked[this._host.pRefVictim[v]] = 0;
               this._host.pRefVictim[v] = 0;
            }
            if (this._host.matchCounter == cyc)
            {
               this._host.matchCounter = 0;
            }
            if (cyc > 0 && this._host.pRole[cyc] == 1 && this._host.pEliminated[v] == 0 && this._host.pControl[v] == 0 && this._host.matchState > 0)
            {
               if (this._host.Rnd(0, 100) == 0 && this._host.matchPromo == 0)
               {
                  this._host.TriggerPromo(this._host.Rnd(329, 330));
                  this._host.promoActor[1] = cyc;
                  this._host.promoActor[2] = v;
               }
            }
         }
         if (this._host.pRole[v] != 1 && this._host.pHP[v] > 0 && this._host.pReaction[v] == 0)
         {
            if (this._host.AttackViable(v) < 3)
            {
               this._host.pReaction[v] = this._host.GetTaunt(this._host.tauntReferee);
            }
         }
         if (cyc > 0 && this._host.pTeam[v] == this._host.pTeam[cyc] && this._host.pEliminated[v] == 0 && this._host.pControl[v] == 0 && this._host.matchState > 0)
         {
            if (this._host.Rnd(0, 50) == 0 && this._host.matchPromo == 0)
            {
               this._host.TriggerPromo(this._host.Rnd(327, 328));
               this._host.promoActor[1] = cyc;
               this._host.promoActor[2] = v;
            }
         }
         if (this._host.pAnim[cyc] == 15)
         {
            this._host.pX[v] = this._host.pOldX[v];
            this._host.pZ[v] = this._host.pOldZ[v];
            this._host.pHP[v] = 0;
         }
         this._host.pTaunt[v] = 0;
         if (this._host.pBlinkTim[v] == 0)
         {
            this._host.pBlinkTim[v] = this._host.Rnd(-15, 15);
         }
         if (this._host.pAnim[cyc] != 200 && this._host.pAnim[cyc] != 400 && this._host.pAnim[cyc] != 1301)
         {
            if (this._host.pPlatform[v] >= 11 && this._host.pPlatform[v] != this._host.pPlatform[cyc] || this._host.pY[v] > this._host.pGround[v] + 5 || this._host.pAnim[v] == 32)
            {
               this._host.pHP[v] = 0;
            }
            if (this._host.pPlatform[v] > 0 && this._host.Rnd(0, 5) == 0)
            {
               this._host.pHP[v] = 0;
            }
         }
         if (this._host.pAnim[v] >= 139 && this._host.pAnim[v] < 150)
         {
            this._host.pPickUp[v] = 0;
         }
         if (cyc > 0)
         {
            this._host.pAttacker[v] = cyc;
            if (this._host.pRole[cyc] != 3)
            {
               this._host.pFoc[v] = cyc;
               this._host.pAnger[v] = this._host.Rnd(-25, 50);
               if (this._host.pAgenda[cyc] != 2)
               {
                  this._host.pAgenda[v] = 1;
               }
            }
            if (cyc == this._host.meterFoc[1] && this._host.pRole[v] != 3)
            {
               this._host.meterFoc[2] = v;
            }
            if (v == this._host.meterFoc[1] && this._host.pRole[cyc] != 3)
            {
               this._host.meterFoc[2] = cyc;
            }
         }
      }

      public function FindGroundImpacts(cyc:int, range:Number, spread:Number, impactY:Number, pain:Number, weapon:Number):void
      {
         range *= this._host.pScale[cyc];
         this._host.impactX = this._host.pX[cyc] + this._host.AdvanceX(this._host.pTravelA[cyc], range);
         this._host.impactZ = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.pTravelA[cyc], range);
         impactY = this._host.pY[cyc] + impactY * this._host.pScale[cyc];
         pain = Math.round(this._host.pStat[cyc][2] * pain);
         if (this._host.pSpecial[cyc] > 0)
         {
            pain *= 2.0; // MODDED: Flying moves more devastating in special mode
         }
         if (this._host.pRunUp[cyc] > 0)
         {
            pain *= 2.0; // MODDED: Flying moves more devastating in special mode
         }
         for (this._host.v = 1; this._host.v <= this._host.no_plays; ++this._host.v)
         {
            if (cyc != this._host.v && this._host.pActive[this._host.v] > 0 && this._host.pMultiSting[cyc][this._host.v] > 0)
            {
               if (this._host.pTeam[this._host.v] != this._host.pTeam[cyc] || this._host.pFoc[cyc] == this._host.v || this._host.pAnger[cyc] > 0 || this._host.pSting[cyc] > 0)
               {
                  this._host.viable = this._host.AttackViable(this._host.v);
                  this._host.contact = 0;
                  this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
                  if (this._host.pAnim[cyc] == 400)
                  {
                     if (this._host.pPlatform[cyc] != this._host.pPlatform[this._host.v] || this._host.pGround[cyc] != this._host.pGround[this._host.v])
                     {
                        if (this._host.BetweenRings(this._host.pX[cyc], this._host.pZ[cyc]) == 0 || this._host.BetweenRings(this._host.pX[this._host.v], this._host.pZ[this._host.v]) == 0)
                        {
                           this._host.viable = 0;
                           trace("Wrong level for grapple");
                        }
                     }
                  }
                  if (this._host.RisingImmunity(this._host.v))
                  {
                     this._host.viable = 0;
                     trace("Immune because getting up");
                  }
                  if (this._host.viable >= 3 && this._host.distance < 50 && impactY >= this._host.pY[this._host.v])
                  {
                     if (this._host.viable == 3 && impactY < this._host.pY[this._host.v] + 10)
                     {
                        this._host.contact = this._host.LyingContact(this._host.v, this._host.impactX, this._host.impactZ, spread);
                     }
                     if (this._host.viable == 4 && impactY < this._host.pY[this._host.v] + 5)
                     {
                        this._host.contact = this._host.LyingContact(this._host.v, this._host.impactX, this._host.impactZ, spread);
                     }
                     if (this._host.contact > 0)
                     {
                        this._host.ImpactChecks(cyc, this._host.v);
                        if (this._host.pAnim[cyc] != 400)
                        {
                           if (pain > 200)
                           {
                              this._host.PainSound(this._host.v, 0.75);
                              this._host.Pop(cyc, -1, 0.25);
                              if (this._host.contact == 3 || this._host.contact == 11)
                              {
                                 this._host.sound = this._host.sHighImpact[this._host.Rnd(3, 4)];
                              }
                              else
                              {
                                 this._host.sound = this._host.sLowImpact[this._host.Rnd(3, 4)];
                              }
                           }
                           else
                           {
                              this._host.PainSound(this._host.v, 0.5);
                              this._host.Pop(cyc, 0, 0);
                              if (this._host.contact == 3 || this._host.contact == 11)
                              {
                                 this._host.sound = this._host.sHighImpact[this._host.Rnd(1, 2)];
                              }
                              else
                              {
                                 this._host.sound = this._host.sLowImpact[this._host.Rnd(1, 2)];
                              }
                           }
                           this._host.ProduceSound(this._host.sound, this._host.pX[this._host.v], this._host.pY[this._host.v], this._host.pStat[cyc][2] / 100);
                           pain *= this._host.GetStrikePowerMult(cyc);
                           if (this._host.GetDualHand().isLeftGuarding(this._host.v))
                           {
                              pain = this._host.GetDualHand().applyBlockedHit(this._host.v, pain);
                              var gw:int = this._host.GetDualHand().getLeftItem(this._host.v);
                              if (gw > 0 && this._host.weapSound != null)
                              {
                                 this._host.ProduceSound(this._host.weapSound[this._host.weapType[gw]], this._host.pX[this._host.v], this._host.pY[this._host.v], 0.4);
                              }
                           }
                           this._host.pHealth[this._host.v] -= pain;
                           this._host.ApplyLimbDamageByContact(this._host.v, this._host.contact, pain, false);
                           this._host.entScore += pain / 2;
                           this._host.pHeat[cyc] += pain / 10;
                           this._host.pHeat[this._host.v] -= pain / 10;
                           if (this._host.viable >= 3)
                           {
                              this._host.GroundReaction(this._host.v, this._host.contact);
                           }
                           else
                           {
                              this._host.pHP[this._host.v] = 0;
                              this._host.ChangeAnim(this._host.v, 50);
                           }
                           if (weapon > 0)
                           {
                              this._host.WeaponImpact(cyc, this._host.v, this._host.contact, weapon);
                           }
                           if (this._host.contact == 3)
                           {
                              this._host.RiskHeadDamage(this._host.v, 0);
                           }
                           if (this._host.MidAttack(cyc) > 0)
                           {
                              this._host.ShakePlatform(this._host.v, 1);
                           }
                           else
                           {
                              this._host.ShakePlatform(this._host.v, 0);
                           }
                           if (this._host.MidAttack(cyc) > 0 || this._host.pAnim[cyc] == 1291)
                           {
                              this._host.FindSmashes(this._host.v, this._host.pY[this._host.v], -1, 0);
                           }
                           this._host.pTravelA[this._host.v] = this._host.pA[cyc];
                           this._host.pTravel[this._host.v] = 0;
                           this._host.pBounceTY[this._host.v] = -this._host.Rnd(1, 2);
                           if (this._host.pAnim[cyc] != 1211 && this._host.pAnim[cyc] != 1213 && this._host.pAnim[cyc] != 1218 && this._host.pAnim[cyc] != 1220)
                           {
                              this._host.pTravel[cyc] /= 2;
                           }
                           if (this._host.matchPromo == 0 && cyc == this._host.matchPlayer && this._host.gamTutorial == 8)
                           {
                              if (this._host.Rnd(0, 10) == 0 || this._host.Rnd(0, 10) <= 1 && this._host.pAnim[cyc] >= 1210)
                              {
                                 this._host.TriggerPromo(100 + this._host.gamTutorial);
                              }
                           }
                        }
                        if (this._host.pAnim[cyc] == 400)
                        {
                           this._host.PainSound(this._host.v, 0.75);
                           this._host.Pop(cyc, 0, 0.25);
                           this._host.ProduceSound(this._host.sLowImpact[this._host.Rnd(1, 4)], this._host.pX[this._host.v], this._host.pZ[this._host.v], 0.5);
                           this._host.w = this._host.pHolding[cyc];
                           if (this._host.w > 0 && this._host.weapWear[this._host.w] == 0)
                           {
                              this._host.ProduceSound(this._host.weapSound[this._host.weapType[this._host.w]], this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
                           }
                           this._host.pHeat[cyc] += 10;
                           this._host.pHeat[this._host.v] -= 10;
                           this._host.entScore += (this._host.pPop[cyc] + this._host.pPop[this._host.v]) / 2;
                           this._host.pGrappling[cyc] = this._host.v;
                           this._host.pGrappler[this._host.v] = cyc;
                           this._host.pFoc[cyc] = this._host.v;
                           this._host.ChangeAnim(cyc, 401);
                           this._host.GroundReaction(this._host.v, 0);
                           if (this._host.pAnim[this._host.v] == 73)
                           {
                              this._host.pAnimTim[this._host.v] = 5;
                           }
                           this._host.pStretched[this._host.v] = 0;
                        }
                        this._host.pSting[cyc] = 0;
                        this._host.pMultiSting[cyc][this._host.v] = 0;
                     }
                  }
               }
            }
         }
      }

      public function LyingContact(cyc:int, checkX:Number, checkZ:Number, range:Number):int
      {
         var contact:int = 0;
         var viable:int = 0;
         var orient:int = 0;
         trace("Looking for lying contact at X=" + checkX + " Z=" + checkZ);
         contact = 0;
         if (range < 10)
         {
            range = 10;
         }
         range *= this._host.pScale[cyc];
         if (this._host.ReachedCord(checkX, checkZ, this._host.pX[cyc], this._host.pZ[cyc], range))
         {
            contact = 2;
            trace("Contact with body (broad)");
         }
         viable = this._host.AttackViable(cyc);
         if (viable >= 3)
         {
            orient = this._host.LyingOrientation(cyc);
            this._host.offset = 10 * this._host.pScale[cyc];
            if (viable <= 3)
            {
               this._host.offset /= 2;
            }
            if (contact != 2)
            {
               if (orient == 1 || orient == -2)
               {
                  this._host.angle = this._host.pA[cyc] + 180;
               }
               else
               {
                  this._host.angle = this._host.pA[cyc];
               }
               this._host.projectX = this._host.pX[cyc] + this._host.AdvanceX(this._host.angle, this._host.offset);
               this._host.projectZ = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.angle, this._host.offset);
               if (this._host.ReachedCord(checkX, checkZ, this._host.projectX, this._host.projectZ, range))
               {
                  contact = 3;
                  trace("Contact with head");
               }
            }
            if (orient == 2 || orient == -1)
            {
               this._host.angle = this._host.pA[cyc] + 180;
            }
            else
            {
               this._host.angle = this._host.pA[cyc];
            }
            this._host.projectX = this._host.pX[cyc] + this._host.AdvanceX(this._host.angle, this._host.offset);
            this._host.projectZ = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.angle, this._host.offset);
            if (this._host.ReachedCord(checkX, checkZ, this._host.projectX, this._host.projectZ, range))
            {
               contact = 1;
               trace("Contact with legs");
            }
         }
         if (this._host.ReachedCord(checkX, checkZ, this._host.pX[cyc], this._host.pZ[cyc], range / 2))
         {
            contact = 2;
            trace("Contact with body (small)");
         }
         return contact;
      }

      public function LyingOrientation(cyc:int):int
      {
         var anim:int = 0;
         var animTim:int = 0;
         var animFrame:int = 0;
         var orient:int = 0;
         anim = int(this._host.pAnim[cyc]);
         animTim = int(this._host.pAnimTim[cyc]);
         animFrame = int(this._host.pAnimFrame[cyc]);
         orient = 1;
         if (anim == 59)
         {
            orient = 2;
         }
         if (anim >= 720 && anim <= 729 || anim == 731 || anim >= 740 && anim <= 742)
         {
            orient = 2;
         }
         if (anim == 70 || anim == 71 || anim == 78 || anim == 79 || anim == 85)
         {
            orient = 2;
         }
         if (anim == 76 && animTim > 5)
         {
            orient = 2;
         }
         if (anim == 77 && animTim <= 1)
         {
            orient = 2;
         }
         if (anim == 91 || anim >= 93 && anim <= 96)
         {
            orient = 2;
         }
         if (this._host.AttackViable(cyc) == 3)
         {
            orient = 2;
         }
         if (animFrame == this._host.animID[2] + 74 || animFrame == this._host.animID[2] + 75 || animFrame == this._host.animID[2] + 76)
         {
            orient = 2;
         }
         if (animFrame == this._host.animID[2] + 95 || animFrame == this._host.animID[2] + 96 || animFrame == this._host.animID[8] + 82)
         {
            orient = 2;
         }
         if (animFrame == this._host.animID[2] + 68 || animFrame == this._host.animID[2] + 75)
         {
            orient = 2;
         }
         if (animFrame == this._host.animID[2] + 65 || animFrame == this._host.animID[2] + 106)
         {
            orient = 2;
         }
         if (animFrame == this._host.animID[2] + 50 || animFrame == this._host.animID[2] + 51 || animFrame == this._host.animID[2] + 67)
         {
            orient = -2;
         }
         if (anim == 700 && animTim <= 6)
         {
            orient = 2;
         }
         if (anim == 73)
         {
            if (animFrame == this._host.animID[2] + 46 || animFrame == this._host.animID[2] + 49)
            {
               orient = 1;
            }
            else
            {
               orient = 2;
            }
         }
         return orient;
      }

      public function CheckLanding(cyc:int):void
      {
         var aimInside:int = 0;
         var v:int = 0;
         aimInside = 0;
         v = int(this._host.pFoc[cyc]);
         if (this._host.ringShape > 0)
         {
            while (this._host.InsideRing(this._host.pLandX[cyc], this._host.pLandZ[cyc], 5) && this._host.InsideRing(this._host.pLandX[cyc], this._host.pLandZ[cyc], -25) == 0 && this._host.BetweenRings(this._host.pLandX[cyc], this._host.pLandZ[cyc]) == 0)
            {
               this._host.offsetX = 0;
               if (this._host.ringShape == 4)
               {
                  if (this._host.pLandX[cyc] <= 0)
                  {
                     this._host.offsetX = -77;
                  }
                  else
                  {
                     this._host.offsetX = 77;
                  }
               }
               if (this._host.pAnim[cyc] == 1300)
               {
                  if (Boolean(this._host.InsideRing(this._host.pLandX[cyc], this._host.pLandZ[cyc], -5)) && Boolean(this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 0)))
                  {
                     if (Boolean(this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -20)) || Boolean(this._host.InsideRing(this._host.pLandX[cyc], this._host.pLandZ[cyc], -15)) || this._host.Rnd(0, 1) == 0)
                     {
                        aimInside = 1;
                     }
                  }
               }
               else
               {
                  if (Boolean(this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -20)) && Boolean(this._host.InsideRing(this._host.pLandX[cyc], this._host.pLandZ[cyc], -20)))
                  {
                     aimInside = 1;
                  }
                  if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -20) == 0 && Boolean(this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 0)))
                  {
                     aimInside = this._host.Rnd(0, 1);
                  }
                  if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 0) == 0 && Boolean(this._host.InsideRing(this._host.pLandX[cyc], this._host.pLandZ[cyc], 0)))
                  {
                     aimInside = 1;
                  }
               }
               if (aimInside > 0)
               {
                  this._host.angle = this._host.LookAngle(this._host.pLandX[cyc], this._host.pLandZ[cyc], this._host.offsetX, 0);
                  trace("Redirecting flight inside");
               }
               else
               {
                  this._host.angle = this._host.LookAngle(this._host.offsetX, 0, this._host.pLandX[cyc], this._host.pLandZ[cyc]);
                  trace("Redirecting flight outside");
               }
               this._host.pLandX[cyc] += this._host.AdvanceX(this._host.angle, 5);
               this._host.pLandZ[cyc] += this._host.AdvanceZ(this._host.angle, 5);
               trace("Changing LandX=" + this._host.pLandX[cyc] + " and LandZ=" + this._host.pLandZ[cyc] + " to stay out of ropes");
            }
         }
         if (this._host.arenaCage > 0)
         {
            if (this._host.FindCageGap(cyc, this._host.NearestRopes(this._host.pX[cyc], this._host.pZ[cyc])) == 0)
            {
               if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 0))
               {
                  aimInside = 1;
               }
               else
               {
                  aimInside = 0;
               }
               if (this._host.pPlatform[cyc] >= 31 && this._host.pPlatform[cyc] <= 38)
               {
                  aimInside = 1;
               }
               if (this._host.pPlatform[cyc] >= 51 && this._host.pPlatform[cyc] <= 58)
               {
                  aimInside = 0;
               }
               if (this._host.pPlatform[cyc] >= 41 && this._host.pPlatform[cyc] <= 48)
               {
                  aimInside = this._host.Rnd(0, 1);
                  if (this._host.pAnim[cyc] == 1300 && v > 0)
                  {
                     aimInside = 0;
                     if (this._host.pGround[v] == this._host.ringGround || this._host.pPlatform[v] >= 31 && this._host.pPlatform[v] <= 38)
                     {
                        aimInside = 1;
                     }
                     if (this._host.pPlatform[v] >= 51 && this._host.pPlatform[v] <= 58)
                     {
                        if (this._host.pPlatform[v] == this._host.pPlatform[cyc] + 10)
                        {
                           aimInside = 0;
                        }
                        else
                        {
                           aimInside = 1;
                        }
                     }
                     if (this._host.pGround[v] == this._host.arenaGround)
                     {
                        if (this._host.NearestRopes(this._host.pX[v], this._host.pZ[v]) + 40 == this._host.pPlatform[cyc])
                        {
                           aimInside = 0;
                        }
                        else
                        {
                           aimInside = 1;
                        }
                     }
                  }
               }
               if (this._host.pAnim[cyc] == 692)
               {
                  if (this._host.pPlatform[cyc] >= 31 && this._host.pPlatform[cyc] <= 38)
                  {
                     aimInside = 0;
                  }
                  if (this._host.pPlatform[cyc] >= 51 && this._host.pPlatform[cyc] <= 58)
                  {
                     aimInside = 1;
                  }
               }
               if (aimInside == 1)
               {
                  while (this._host.InsideRing(this._host.pLandX[cyc], this._host.pLandZ[cyc], -25) == 0)
                  {
                     this._host.pLandX[cyc] = this._host.pX[cyc] + this._host.Rnd(-50, 50);
                     this._host.pLandZ[cyc] = this._host.pZ[cyc] + this._host.Rnd(-50, 50);
                     trace("Changing LandX=" + this._host.pLandX[cyc] + " LandZ=" + this._host.pLandZ[cyc] + " to stay inside of cage");
                  }
               }
               else
               {
                  while (this._host.InsideRing(this._host.pLandX[cyc], this._host.pLandZ[cyc], 5))
                  {
                     this._host.pLandX[cyc] = this._host.pX[cyc] + this._host.Rnd(-50, 50);
                     this._host.pLandZ[cyc] = this._host.pZ[cyc] + this._host.Rnd(-50, 50);
                     trace("Changing LandX=" + this._host.pLandX[cyc] + " LandZ=" + this._host.pLandZ[cyc] + " to stay outside of cage");
                  }
               }
            }
         }
         if (this._host.arenaShape > 0 && this._host.pLandZ[cyc] >= 155)
         {
            if (this._host.pLandX[cyc] < -15)
            {
               this._host.pLandX[cyc] = -15;
            }
            if (this._host.pLandX[cyc] > 15)
            {
               this._host.pLandX[cyc] = 15;
            }
         }
         if (this._host.arenaShape <= 0)
         {
            if (this._host.pLandZ[cyc] <= 110 || this._host.pZ[cyc] < 109 || this._host.pX[cyc] < -55 || this._host.pX[cyc] > 55 || this._host.arenaShape != -1)
            {
               while (Math.abs(this._host.pLandX[cyc]) >= this._host.arenaWidth || Math.abs(this._host.pLandZ[cyc]) >= this._host.arenaDepth)
               {
                  this._host.angle = this._host.LookAngle(this._host.pLandX[cyc], this._host.pLandZ[cyc], 0, 0);
                  this._host.pLandX[cyc] += this._host.AdvanceX(this._host.angle, 5);
                  this._host.pLandZ[cyc] += this._host.AdvanceZ(this._host.angle, 5);
                  trace("Changing LandX=" + this._host.pLandX[cyc] + " and LandZ=" + this._host.pLandZ[cyc] + " to stay inside area");
               }
            }
         }
         if (this._host.InsideRing(this._host.pLandX[cyc], this._host.pLandZ[cyc], 0))
         {
            this._host.pLandY[cyc] = this._host.ringGround;
         }
         else
         {
            this._host.pLandY[cyc] = this._host.arenaGround;
         }
         if (this._host.arenaShape == -1 && this._host.pLandZ[cyc] > 110)
         {
            this._host.pLandY[cyc] = -100;
         }
         this._host.pPlatformX[cyc] = this._host.pX[cyc];
         this._host.pPlatformZ[cyc] = this._host.pZ[cyc];
      }

      public function ClearLanding(cyc:int, checkX:Number, checkZ:Number, offset:Number):int
      {
         var land:int = 0;
         var v:int = 0;
         land = 1;
         if (this._host.BetweenRings(checkX, checkZ) == 0)
         {
            if (this._host.pPlatform[cyc] == 0 || this._host.pPlatform[cyc] > 8)
            {
               if (this._host.InsideRing(checkX, checkZ, 0))
               {
                  if (this._host.InsideRing(checkX, checkZ, -23) == 0)
                  {
                     land = 0;
                     trace("No clear landing because within ropes");
                  }
               }
            }
            if (land > 0 && this._host.pGround[cyc] == this._host.arenaGround && this._host.no_blocks > 0)
            {
               for (v = 1; v <= this._host.no_blocks; v++)
               {
                  if (this._host.blockSquare[v] > 0 && (this._host.blockClimb[v] == 0 || this._host.blockClimb[v] > 8))
                  {
                     if (this._host.InsideBlock(v, checkX, checkZ, offset))
                     {
                        land = 0;
                     }
                  }
               }
            }
         }
         return land;
      }

      public function RedirectFlight(cyc:int):void
      {
         var aimInside:int = 0;
         if (this._host.pGravity[cyc] < -1)
         {
            this._host.pGravity[cyc] = -1;
         }
         if (this._host.arenaShape > 0)
         {
            aimInside = 0;
            this._host.offsetX = 0;
            if (this._host.ringShape == 4)
            {
               if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 10) == 1)
               {
                  this._host.offsetX = -77;
               }
               else
               {
                  this._host.offsetX = 77;
               }
            }
            if (this._host.InsideRing(this._host.pLandX[cyc], this._host.pLandZ[cyc], -10))
            {
               aimInside = 1;
            }
            if (this._host.InsideBarriers(this._host.pX[cyc], this._host.pZ[cyc], 0) == 0)
            {
               if (this._host.InsideBarriers(this._host.pLandX[cyc], this._host.pLandZ[cyc], 5))
               {
                  aimInside = 1;
               }
               else
               {
                  aimInside = 0;
               }
               this._host.offsetX = 0;
               if (this._host.pZ[cyc] > 114)
               {
                  this._host.offsetX = -this._host.pX[cyc] * 3;
               }
            }
            if (aimInside > 0)
            {
               this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.offsetX, 0);
            }
            else
            {
               this._host.tA = this._host.LookAngle(0, 0, this._host.pX[cyc], this._host.pZ[cyc]);
            }
            trace("Redirecting flight from " + this._host.pTravelA[cyc] + " to " + this._host.tA);
            this._host.pTravelA[cyc] = this._host.PursueAngle(this._host.pTravelA[cyc], this._host.tA, 2);
         }
         if (this._host.arenaShape <= 0)
         {
            if (this._host.pZ[cyc] <= 110 || this._host.arenaShape != -1 || this._host.ringShape > 0)
            {
               if (this._host.ringShape > 0 || this._host.arenaShape == -1 && this._host.pX[cyc] > -50 && this._host.pX[cyc] < 50 && this._host.pZ[cyc] > 0 && this._host.pZ[cyc] < 70)
               {
                  this._host.tA = this._host.LookAngle(0, 0, this._host.pX[cyc], this._host.pZ[cyc]);
               }
               else
               {
                  this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], 0, 0);
               }
               trace("Redirecting flight from " + this._host.pTravelA[cyc] + " to " + this._host.tA);
               this._host.pTravelA[cyc] = this._host.PursueAngle(this._host.pTravelA[cyc], this._host.tA, 2);
            }
         }
         if (this._host.arenaShape > 0 && this._host.pZ[cyc] >= 155)
         {
            if (this._host.pX[cyc] <= -20)
            {
               this._host.pX[cyc] += 1;
            }
            if (this._host.pX[cyc] >= 20)
            {
               this._host.pX[cyc] = this._host.pX[cyc] - 1;
            }
         }
      }

      public function FlightPhysics(cyc:int):void
      {
         var landed:int = 0;
         if (this._host.pAnim[cyc] > 1300 && this._host.pAnim[cyc] < 1400)
         {
            if (this._host.pFoc[cyc] == 0)
            {
               this._host.pTA[cyc] = this._host.pTravelA[cyc];
            }
            if (this._host.pAnim[cyc] == 1352 && this._host.screen != 60)
            {
               this._host.pTA[cyc] += 180;
            }
            if (this._host.pAnim[cyc] >= 1301 && this._host.pAnim[cyc] <= 1303)
            {
               this._host.pTurnSpeed[cyc] = 3;
            }
            else
            {
               this._host.pTurnSpeed[cyc] = 5;
            }
         }
         else
         {
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pFallA[cyc], 5);
         }
         if (this._host.pAnimTim[cyc] < 1000 && this._host.screen != 60)
         {
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -10))
            {
               this._host.pGround[cyc] = this._host.ringGround;
            }
            else
            {
               this._host.pGround[cyc] = this._host.GetSmartAI().getEliminationChamberGround(this._host.pX[cyc], this._host.pZ[cyc]);
            }
            if (this._host.ringShape == 4)
            {
               if (this._host.pZ[cyc] > -80 * this._host.ringSize && this._host.pZ[cyc] < 80 * this._host.ringSize)
               {
                  if (this._host.pX[cyc] > -60 * this._host.ringSize && this._host.pX[cyc] < 60 * this._host.ringSize)
                  {
                     this._host.pGround[cyc] = this._host.ringGround;
                  }
               }
            }
            if (this._host.arenaShape == -1 && this._host.pLandZ[cyc] > 110)
            {
               this._host.pGround[cyc] = -100;
            }
            if (this._host.pOldPlatform[cyc] == 0 || this._host.pAnimFrame[cyc] == this._host.animID[9] + 94)
            {
               this._host.tim = 1;
            }
            else
            {
               this._host.tim = 2;
            }
            if (this._host.pAnimTim[cyc] >= this._host.tim)
            {
               this._host.pY[cyc] += this._host.pGravity[cyc];
               if (this._host.pAnim[cyc] == 1311 && this._host.pAnimTim[cyc] <= 4)
               {
                  this._host.pGravity[cyc] -= 0.5;
               }
               else
               {
                  this._host.pGravity[cyc] = this._host.pGravity[cyc] - 1;
               }
            }
            if (this._host.pGravity[cyc] < 0 && this._host.pY[cyc] <= this._host.pGround[cyc])
            {
               landed = 1;
               this._host.pY[cyc] = this._host.pGround[cyc];
               if (this._host.ClearLanding(cyc, this._host.pX[cyc], this._host.pZ[cyc], 0) == 0)
               {
                  landed = 0;
                  this._host.RedirectFlight(cyc);
               }
               if (landed > 0)
               {
                  trace("Hitting ground at animTim=" + this._host.pAnimTim[cyc] + " with gravity of " + this._host.pGravity[cyc]);
                  this._host.ProduceSound(this._host.sHardFall, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.ShakeRing(cyc, 3);
                  if (this._host.pGravity[cyc] < -10)
                  {
                     this._host.pGravity[cyc] = -10;
                  }
                  this._host.pTravel[cyc] /= 2;
                  this._host.pBounceTY[cyc] = Math.abs(this._host.pGravity[cyc]) / 2;
                  this._host.pAnimTim[cyc] = 1000;
                  this._host.animTim = this._host.pAnimTim[cyc];
                  this._host.RiskInjury(cyc, 0, -1);
                  if (this._host.pSting[cyc] > 0)
                  {
                     this._host.PainSound(cyc, 1);
                     this._host.Pop(cyc, -1, 1);
                     this._host.pain = Math.abs(this._host.pGravity[cyc]);
                     this._host.pain = this._host.Rnd(4, this._host.pain);
                     this._host.pain = this._host.pain * this._host.pain * this._host.pain;
                     this._host.pHealth[cyc] -= this._host.pain;
                     this._host.pDT[cyc] += this._host.GetDT(cyc, this._host.pain);
                     this._host.pHP[cyc] = 0;
                     this._host.pHeat[cyc] -= 50;
                     this._host.entScore += this._host.pain / 2;
                     this._host.RiskInjury(cyc, 0, 0);
                  }
                  if (this._host.pSting[cyc] > 0 || this._host.pAnim[cyc] < 1350)
                  {
                     this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
                  }
                  if (this._host.no_ropes > 0 && Boolean(this._host.BetweenRings(this._host.pX[cyc], this._host.pZ[cyc])))
                  {
                     if (this._host.pX[cyc] <= 0)
                     {
                        this._host.pPlatform[cyc] = 2;
                     }
                     else
                     {
                        this._host.pPlatform[cyc] = 8;
                     }
                  }
               }
            }
         }
         if (this._host.pAnim[cyc] == 1311)
         {
            this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
         }
         else if (this._host.pOldPlatform[cyc] == 0 && this._host.pAnimTim[cyc] <= 5)
         {
            this._host.pAccel[cyc] = (this._host.pAnimTim[cyc] + 3) / 8;
            this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc] * this._host.pAccel[cyc]);
         }
         else if (this._host.pAnimTim[cyc] >= 1)
         {
            this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
         }
         if (this._host.screen == 60 && this._host.pAnimTim[cyc] > 10 && this._host.pAnimTim[cyc] < 1000)
         {
            this._host.pAnimTim[cyc] = 1000;
            this._host.animTim = this._host.pAnimTim[cyc];
         }
      }

      public function FindFlyingImpacts(cyc:int, range:Number, impactY:Number, pain:Number, weapon:Number):void
      {
         var angleRange:int = 0;
         var impactX:Number = NaN;
         var impactZ:Number = NaN;
         var oldPlatform:int = 0;
         range *= this._host.pScale[cyc] * 0.9;
         impactY = this._host.pY[cyc] + impactY * this._host.pScale[cyc];
         pain = Math.round(this._host.pStat[cyc][2] * pain);
         if (this._host.pSpecial[cyc] > 0)
         {
            pain *= 2.0; // MODDED: Increased from 1.25 to 2.0 - Flying moves are now MUCH more devastating in special/finisher mode
         }
         var tempX:Number = Number(this._host.pX[cyc]);
         var tempZ:Number = Number(this._host.pX[cyc]);
         var tempY:Number = Number(this._host.pY[cyc]);
         var groundY:Number = Number(this._host.pGround[cyc]);
         angleRange = 0;
         for (this._host.v = 1; this._host.v <= this._host.no_plays; ++this._host.v)
         {
            if (cyc != this._host.v && this._host.pActive[this._host.v] > 0 && this._host.pMultiSting[cyc][this._host.v] > 0 && this._host.pAnim[cyc] != -1)
            {
               this._host.contact = 0;
               if (this._host.pAnim[cyc] == 1301)
               {
                  this._host.viable = this._host.GrabViable(this._host.v);
                  if (this._host.pAnim[this._host.v] >= 20 && this._host.pAnim[this._host.v] <= 23 || this._host.pAnim[this._host.v] == 37 || this._host.pAnim[this._host.v] == 38)
                  {
                     this._host.viable = 0;
                  }
                  if (this._host.pPlatform[this._host.v] >= 31 && this._host.pPlatform[this._host.v] <= 58)
                  {
                     this._host.viable = 0;
                  }
               }
               else
               {
                  this._host.viable = this._host.AttackViable(this._host.v);
               }
               trace("impactY=" + impactY + " Vs pY=" + this._host.pY[this._host.v]);
               if (this._host.viable > 0 && impactY >= this._host.pY[this._host.v])
               {
                  this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
                  if (this._host.viable == 1 && impactY < this._host.pY[this._host.v] + 40 * this._host.pScale[this._host.v] || this._host.viable == 2 && impactY < this._host.pY[this._host.v] + 30 * this._host.pScale[this._host.v])
                  {
                     if (this._host.distance < range)
                     {
                        this._host.angle = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
                        angleRange = 40 * (range / this._host.distance);
                        trace("Hit angle = " + this._host.angle + " current angle = " + this._host.pA[cyc] + " range=" + angleRange + " distance=" + this._host.distance);
                        if (this._host.AngleDistance(this._host.angle, this._host.pTravelA[cyc]) <= angleRange || this._host.distance <= 10)
                        {
                           if (this._host.pAnim[cyc] == 1301)
                           {
                              if (this._host.pSting[cyc] > 0 && (this._host.pTeam[this._host.v] != this._host.pTeam[cyc] || this._host.v == this._host.pFoc[cyc]))
                              {
                                 if (this._host.ClearLanding(cyc, this._host.pX[cyc], this._host.pZ[cyc], 0))
                                 {
                                    this._host.contact = 20;
                                 }
                              }
                           }
                           else
                           {
                              this._host.contact = 11;
                           }
                        }
                     }
                  }
                  if (this._host.pAnim[cyc] == 1311 && this._host.contact == 0)
                  {
                     impactY = Number(this._host.pY[cyc]);
                  }
                  if (this._host.viable >= 3 && impactY <= this._host.pY[this._host.v] + 10 * this._host.pScale[this._host.v])
                  {
                     impactX = this._host.pX[cyc] + this._host.AdvanceX(this._host.pTravelA[cyc], range / 2);
                     impactZ = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.pTravelA[cyc], range / 2);
                     this._host.contact = this._host.LyingContact(this._host.v, impactX, impactZ, 10);
                     if (this._host.contact == 0 && this._host.distance < range)
                     {
                        this._host.contact = 2;
                     }
                  }
                  if ((this._host.contact == 11 || this._host.contact == 20) && (this._host.pTeam[this._host.v] != this._host.pTeam[cyc] || this._host.v == this._host.pFoc[cyc]))
                  {
                     if (this._host.ScalingItem(cyc) == 0 && (this._host.pPlatform[this._host.v] <= 8 || this._host.pPlatform[this._host.v] > 100))
                     {
                        if (this._host.pY[cyc] > this._host.pY[this._host.v] && this._host.LimbY(cyc, 1) > this._host.LimbY(this._host.v, 1))
                        {
                           if (this._host.pSpecial[cyc] <= 0 || this._host.pSpecial[this._host.v] > 0)
                           {
                              this._host.chance = (150 - this._host.pStat[this._host.v][3]) / 10;
                              if (this._host.gamTutorial == 99 && this._host.charMove[this._host.pChar[this._host.v]][17] > 0 || this._host.optRecord > 0)
                              {
                                 this._host.chance = 1;
                              }
                              this._host.chance *= this._host.SizeDifference(cyc, this._host.v);
                              if (this._host.pAnim[this._host.v] == 200)
                              {
                                 this._host.chance /= 2;
                              }
                              if (this._host.pFoc[this._host.v] != cyc)
                              {
                                 this._host.chance *= 10;
                              }
                              if (this._host.chance < 1)
                              {
                                 this._host.chance = 1;
                              }
                              if (this._host.pSpecial[this._host.v] > 0 && this._host.pSpecial[cyc] <= 0)
                              {
                                 this._host.chance = 0;
                              }
                              var activeMidAir:int = this._host.GetSmartAI().evaluateMidAirCounter(cyc, this._host.v, this._host.pAnim[cyc], this._host.pAttack[this._host.v], this._host.pGrapple[this._host.v]);
                              if (activeMidAir == 1 && Math.random() < 0.82)
                              {
                                 // Active Big Attack Mid-Air Strike Counter (e.g., Superman Punch vs Flying Clothesline)
                                 this._host.contact = 23;
                                 this._host.pHP[cyc] = 0;
                              }
                              else if (activeMidAir == 2 && Math.random() < 0.82)
                              {
                                 // Active Grapple Mid-Air Catch Counter (e.g., Spear / RKO / Catch Slam; blocked on dropkicks)
                                 this._host.contact = 22;
                              }
                              else if (this._host.Rnd(0, this._host.chance) == 0)
                              {
                                 this._host.contact = 22;
                                 this._host.anim = this._host.pAnim[cyc];
                                 if (this._host.anim == 1306 || this._host.anim == 1307 || this._host.anim == 1321 || this._host.anim == 1322 || this._host.anim == 1350 || this._host.anim == 1353 || this._host.anim >= 1358 && this._host.anim <= 1360)
                                 {
                                    this._host.contact = 21;
                                 }
                                 if (this._host.anim == 1304 || this._host.anim == 1305 || this._host.anim == 1311 || this._host.anim == 1351 || this._host.anim == 1352 || this._host.anim >= 1354 && this._host.anim <= 1357)
                                 {
                                    this._host.contact = 23;
                                 }
                              }
                           }
                        }
                     }
                  }
               }
               if (this._host.contact > 0)
               {
                  this._host.PainSound(this._host.v, 1);
                  this._host.Pop(cyc, -1, 0.5);
                  this._host.ImpactChecks(cyc, this._host.v);
                  this._host.pSting[cyc] = 0;
                  this._host.pMultiSting[cyc][this._host.v] = 0;
                  if (this._host.BetweenRings(this._host.pX[cyc], this._host.pZ[cyc]))
                  {
                     if (this._host.pX[cyc] <= 0)
                     {
                        this._host.pPlatform[cyc] = 2;
                     }
                     else
                     {
                        this._host.pPlatform[cyc] = 8;
                     }
                  }
               }
               if (this._host.contact >= 1 && this._host.contact <= 3)
               {
                  this._host.ProduceSound(this._host.sLowImpact[3 + Math.round(Math.random())], this._host.pX[this._host.v], this._host.pZ[this._host.v], 1);
                  this._host.ProduceSound(this._host.sHardFall, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  if (this._host.pAnim[cyc] < 1350)
                  {
                     pain /= 2;
                  }
                  // Tall & heavy wrestlers deal massive bonus damage on top-rope diving attacks
                  pain *= this._host.GetWeightPhysics().getAerialDamageMultiplier(cyc);
                  this._host.pHealth[this._host.v] -= pain;
                  this._host.ApplyLimbDamageByContact(this._host.v, this._host.contact, pain, false);
                  if (Math.random() < this._host.GetWeightPhysics().getStrikeKnockdownChance(cyc, this._host.v, this._host.pAnim[cyc], true))
                  {
                     this._host.pHP[this._host.v] = 0;
                  }
                  this._host.pDT[this._host.v] = this._host.GetDT(this._host.v, pain);
                  this._host.pHeat[cyc] += pain / 10;
                  this._host.pHeat[this._host.v] -= pain / 10;
                  this._host.entScore += pain;
                  if (weapon > 0)
                  {
                     this._host.WeaponImpact(cyc, this._host.v, this._host.contact, weapon);
                  }
                  this._host.ShakePlatform(this._host.v, 1);
                  this._host.FindSmashes(this._host.v, this._host.pY[this._host.v], -1, 0);
                  this._host.RiskInjury(this._host.v, 0, 1);
                  this._host.GroundReaction(this._host.v, this._host.contact);
                  this._host.pTravelA[this._host.v] = this._host.pA[cyc];
                  this._host.pTravel[this._host.v] = 0;
                  this._host.pBounceTY[this._host.v] = -this._host.Rnd(1, 2);
                  if (this._host.pAnim[cyc] != 1350 && this._host.pAnim[cyc] != 1352 && this._host.pAnim[cyc] != 1358 && this._host.pAnim[cyc] != 1360)
                  {
                     this._host.pTravel[cyc] /= 2;
                  }
                  if (this._host.pAnim[cyc] != 1360)
                  {
                     this._host.RideVictim(cyc, this._host.v, 5);
                  }
                  if (this._host.matchPromo == 0 && cyc == this._host.matchPlayer && this._host.gamTutorial == 9)
                  {
                     this._host.TriggerPromo(100 + this._host.gamTutorial);
                  }
               }
               if (this._host.contact == 11)
               {
                  this._host.ProduceSound(this._host.sHighImpact[3 + Math.round(Math.random())], this._host.pX[this._host.v], this._host.pZ[this._host.v], 1);
                  if (this._host.pAnim[cyc] >= 1350)
                  {
                     pain /= 2;
                  }
                  this._host.pHealth[this._host.v] -= pain;
                  this._host.pHP[this._host.v] = 0;
                  this._host.pDT[this._host.v] = this._host.GetDT(this._host.v, pain);
                  this._host.pHeat[cyc] += pain / 10;
                  this._host.pHeat[this._host.v] -= pain / 10;
                  this._host.entScore += pain;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  if (this._host.pAnim[cyc] != 1311)
                  {
                     this._host.pTravel[cyc] /= 2;
                  }
                  this._host.HitReaction(this._host.v, this._host.contact);
                  if (weapon > 0)
                  {
                     this._host.WeaponImpact(cyc, this._host.v, this._host.contact, weapon);
                  }
                  this._host.pTravelA[this._host.v] = this._host.pTravelA[cyc];
                  this._host.pTravel[this._host.v] = this._host.pTravel[cyc] / 2;
                  this._host.TriggerAttackMoves(cyc, this._host.v);
                  if (this._host.matchPromo == 0 && cyc == this._host.matchPlayer && this._host.gamTutorial == 9)
                  {
                     this._host.TriggerPromo(100 + this._host.gamTutorial);
                  }
               }
               if (this._host.contact == 20)
               {
                  this._host.ProduceSound(this._host.sLowImpact[this._host.Rnd(3, 5)], this._host.pX[this._host.v], this._host.pZ[this._host.v], 0.5);
                  this._host.w = this._host.pHolding[cyc];
                  if (this._host.w > 0 && this._host.weapWear[this._host.w] == 0)
                  {
                     this._host.ProduceSound(this._host.weapSound[this._host.weapType[this._host.w]], this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
                  }
                  this._host.pHeat[cyc] += 50;
                  this._host.pHeat[this._host.v] -= 50;
                  this._host.entScore += this._host.pPop[cyc];
                  oldPlatform = int(this._host.pPlatform[this._host.v]);
                  if (this._host.pPlatform[this._host.v] >= 11 && this._host.pPlatform[this._host.v] <= 38 || this._host.pPlatform[this._host.v] >= 51 && this._host.pPlatform[this._host.v] <= 58 || Boolean(this._host.ScalingItem(this._host.v)))
                  {
                     this._host.pPlatform[cyc] = 0;
                     if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 0))
                     {
                        this._host.pGround[cyc] = this._host.ringGround;
                     }
                     else
                     {
                        this._host.pGround[cyc] = this._host.GetSmartAI().getEliminationChamberGround(this._host.pX[cyc], this._host.pZ[cyc]);
                     }
                  }
                  else
                  {
                     this._host.pPlatform[cyc] = this._host.pPlatform[this._host.v];
                     this._host.pGround[cyc] = this._host.pGround[this._host.v];
                  }
                  if (this._host.pPlatform[cyc] <= 8)
                  {
                     if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -23))
                     {
                        this._host.pPlatform[cyc] = 0;
                        this._host.pPlatform[this._host.v] = 0;
                     }
                  }
                  this._host.char = this._host.pChar[cyc];
                  if (this._host.charMove[this._host.char][16] > 0)
                  {
                     this._host.anim = this._host.charMove[this._host.char][16];
                  }
                  else
                  {
                     this._host.anim = this._host.libFlyMove[this._host.Rnd(1, this._host.libFlyMove.length - 1)];
                  }
                  if (this._host.pSpecial[cyc] > 0 && this._host.charMove[this._host.char][15] > 0)
                  {
                     if (this._host.FindInArray(this._host.libFlyMove, this._host.charMove[this._host.char][15]))
                     {
                        this._host.anim = this._host.charMove[this._host.char][15];
                     }
                  }
                  this._host.ExecuteMove(cyc, this._host.v, this._host.anim, 0);
                  this._host.pRunUp[cyc] = 5;
                  this._host.pRunUp[this._host.v] = 5;
                  if (this._host.anim == 244)
                  {
                     this._host.pAnimTim[cyc] = 6;
                     this._host.pMoveA[cyc] = this._host.pA[this._host.v] + 180;
                  }
                  if (this._host.anim == 245)
                  {
                     this._host.pAnimTim[cyc] = 8;
                     this._host.pMoveA[cyc] = this._host.pA[this._host.v] + 180;
                  }
                  if (this._host.anim == 253)
                  {
                     this._host.pAnimTim[cyc] = this._host.Rnd(8, 11);
                     this._host.pMoveA[cyc] = this._host.pA[this._host.v] + 180;
                  }
                  if (this._host.anim == 257)
                  {
                     this._host.pAnimTim[cyc] = 6;
                     this._host.pMoveA[cyc] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 258)
                  {
                     this._host.pAnimTim[cyc] = 6;
                     this._host.pMoveA[cyc] = this._host.pA[this._host.v];
                  }
                  if (this._host.anim == 259)
                  {
                     this._host.pAnimTim[cyc] = 8;
                     this._host.pMoveA[cyc] = this._host.pA[this._host.v];
                  }
                  if (this._host.anim == 260)
                  {
                     this._host.pAnimTim[cyc] = this._host.Rnd(9, 11);
                     this._host.pMoveA[cyc] = this._host.pA[cyc];
                     this._host.pSell[cyc] = this._host.Rnd(1, 2);
                  }
                  if (this._host.anim == 261 || this._host.anim == 262)
                  {
                     this._host.pAnimTim[cyc] = 10;
                     this._host.pMoveA[cyc] = this._host.pA[cyc];
                  }
                  if (this._host.anim == 263)
                  {
                     this._host.pAnimTim[cyc] = 7;
                     this._host.pMoveA[cyc] = this._host.pA[cyc];
                  }
                  if (this._host.anim == 264)
                  {
                     this._host.pAnimTim[cyc] = this._host.Rnd(0, 4);
                     this._host.pMoveA[cyc] = this._host.pA[cyc];
                  }
                  if (this._host.anim == 280)
                  {
                     this._host.pAnimTim[cyc] = 11;
                     this._host.pMoveA[cyc] = this._host.pA[this._host.v] + 180;
                  }
                  if (this._host.anim == 281)
                  {
                     this._host.pAnimTim[cyc] = 7;
                     this._host.pMoveA[cyc] = this._host.pA[this._host.v] + 180;
                  }
                  if (this._host.anim == 282)
                  {
                     this._host.pAnimTim[cyc] = this._host.Rnd(12, 14);
                     this._host.pMoveA[cyc] = this._host.pA[cyc];
                  }
                  if (this._host.anim == 283 || this._host.anim == 284)
                  {
                     this._host.pAnimTim[cyc] = 7;
                     this._host.pMoveA[cyc] = this._host.pA[cyc];
                  }
                  if (this._host.anim == 285)
                  {
                     this._host.pAnimTim[cyc] = this._host.Rnd(10, 11);
                     this._host.pMoveA[cyc] = this._host.pA[this._host.v] + 180;
                     this._host.pOffsetTY[cyc] += 10;
                  }
                  if (this._host.anim == 286)
                  {
                     this._host.pAnimTim[cyc] = 11;
                     this._host.pMoveA[cyc] = this._host.pA[this._host.v] + 180;
                  }
                  if (this._host.anim == 287)
                  {
                     this._host.pAnimTim[cyc] = this._host.Rnd(2, 5);
                     this._host.pMoveA[cyc] = this._host.pA[cyc];
                  }
                  if (this._host.anim == 288 || this._host.anim == 289)
                  {
                     this._host.pAnimTim[cyc] = this._host.Rnd(10, 11);
                     this._host.pMoveA[cyc] = this._host.pA[this._host.v] + 180;
                  }
                  if (this._host.anim == 290)
                  {
                     this._host.pAnimTim[cyc] = this._host.Rnd(4, 8);
                     this._host.pMoveA[cyc] = this._host.pA[cyc];
                  }
                  if (this._host.anim == 291)
                  {
                     this._host.pAnimTim[cyc] = this._host.Rnd(0, 4);
                     this._host.pMoveA[cyc] = this._host.pA[cyc];
                  }
                  if (this._host.anim == 314)
                  {
                     this._host.pAnimTim[cyc] = 13;
                     this._host.pMoveA[cyc] = this._host.pA[cyc];
                  }
                  if (this._host.anim == 318)
                  {
                     this._host.pAnimTim[cyc] = 12;
                     this._host.pMoveA[cyc] = this._host.pA[this._host.v];
                  }
                  if (this._host.anim == 910)
                  {
                     this._host.pAnimTim[cyc] = 2;
                     this._host.pMoveA[cyc] = this._host.pA[this._host.v] + 180;
                  }
                  if (this._host.anim == 319)
                  {
                     this._host.pAnimTim[cyc] = this._host.Rnd(7, 11);
                     this._host.pMoveA[cyc] = this._host.pA[this._host.v];
                  }
                  if (this._host.anim == 320)
                  {
                     this._host.pAnimTim[cyc] = 6;
                     this._host.pMoveA[cyc] = this._host.pA[this._host.v];
                  }
                  if (this._host.anim == 328)
                  {
                     this._host.pAnimTim[cyc] = this._host.Rnd(7, 10);
                     this._host.pMoveA[cyc] = this._host.pA[cyc];
                  }
                  if (this._host.anim == 834)
                  {
                     this._host.pAnimTim[cyc] = 3;
                     this._host.pMoveA[cyc] = this._host.pA[cyc];
                  }
                  trace("Triggering flying move at " + this._host.pAnimTim[cyc]);
                  this._host.pMoveY[cyc] = this._host.pY[this._host.v];
                  this._host.animTim = this._host.pAnimTim[cyc];
                  if (this._host.pY[cyc] > this._host.pY[this._host.v] && this._host.anim != 285)
                  {
                     this._host.pY[cyc] = (this._host.pY[cyc] + this._host.pY[this._host.v]) / 2;
                  }
                  if (this._host.pY[cyc] < this._host.pGround[cyc])
                  {
                     this._host.pY[cyc] = this._host.pGround[cyc];
                  }
                  if (this._host.pY[this._host.v] == this._host.pGround[cyc] && this._host.pY[cyc] <= this._host.pY[this._host.v] + 1)
                  {
                     this._host.pAnimTim[cyc] = 0;
                     trace("Executing flying move from the ground");
                  }
                  if (oldPlatform >= 11 && oldPlatform < 100)
                  {
                     this._host.pRunUp[this._host.v] = -1;
                     trace("Mid-air move from a height");
                     if (oldPlatform >= 11 && oldPlatform <= 28)
                     {
                        this._host.pPlatform[this._host.v] = oldPlatform;
                        if (this._host.pPlatform[this._host.v] >= 21 && this._host.pPlatform[this._host.v] <= 28)
                        {
                           this._host.pPlatform[this._host.v] -= 10;
                        }
                        this._host.pAnim[cyc] = 511;
                        this._host.pAnimTim[cyc] = 200;
                        if (this._host.charStat[this._host.char][4] >= 75)
                        {
                           this._host.pAnim[cyc] = this._host.Rnd(511, 512);
                        }
                        if (this._host.charMove[this._host.char][20] >= 511 && this._host.charMove[this._host.char][20] <= 512)
                        {
                           this._host.pAnim[cyc] = this._host.charMove[this._host.char][20];
                        }
                        if (this._host.pAnim[cyc] == 511)
                        {
                           this._host.pAnimTim[cyc] = this._host.Rnd(200, 210);
                        }
                        if (this._host.pAnim[cyc] == 512)
                        {
                           this._host.pAnimTim[cyc] = this._host.Rnd(210, 218);
                        }
                        this._host.pRunUp[this._host.v] = 0;
                     }
                  }
                  if (this._host.matchPromo == 0 && cyc == this._host.matchPlayer && this._host.gamTutorial == 17)
                  {
                     this._host.TriggerPromo(100 + this._host.gamTutorial);
                  }
               }
               if (this._host.contact >= 21 && this._host.contact <= 23)
               {
                  this._host.ProduceSound(this._host.sLowImpact[this._host.Rnd(3, 5)], this._host.pX[this._host.v], this._host.pZ[this._host.v], 0.5);
                  this._host.pHeat[cyc] -= 50;
                  this._host.pHeat[this._host.v] += 50;
                  this._host.entScore += this._host.pPop[cyc] + this._host.pPop[this._host.v];
                  this._host.pPlatform[cyc] = this._host.pPlatform[this._host.v];
                  this._host.pGround[cyc] = this._host.pGround[this._host.v];
                  this._host.pRunUp[cyc] = 5;
                  this._host.char = this._host.pChar[this._host.v];
                  if (this._host.charMove[this._host.char][17] > 0)
                  {
                     this._host.anim = this._host.charMove[this._host.char][17];
                  }
                  else
                  {
                     this._host.anim = this._host.RndArray(this._host.libFlyCounter, 1);
                  }
                  if ((this._host.pSpecial[this._host.v] > 0 || this._host.optRecord > 0) && this._host.charMove[this._host.char][15] > 0)
                  {
                     if (this._host.FindInArray(this._host.libFlyCounter, this._host.charMove[this._host.char][15]))
                     {
                        this._host.anim = this._host.charMove[this._host.char][15];
                     }
                  }
                  if (this._host.contact == 21)
                  {
                     if (this._host.FindInArray(this._host.libBackwardLean, this._host.anim) == 0)
                     {
                        trace("Changing counter " + this._host.anim + " to backward lean");
                        this._host.anim = this._host.RndArray(this._host.libBackwardLean, 1);
                     }
                  }
                  if (this._host.contact == 23)
                  {
                     while (this._host.FindInArray(this._host.libBackwardLean, this._host.anim))
                     {
                        trace("Changing counter " + this._host.anim + " from backward lean");
                        this._host.anim = this._host.RndArray(this._host.libFlyCounter, 1);
                     }
                  }
                  this._host.ExecuteMove(this._host.v, cyc, this._host.anim, 0);
                  if (this._host.anim >= 211 && this._host.anim <= 213 || this._host.anim >= 219 && this._host.anim <= 228)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(12, 16);
                  }
                  if (this._host.anim >= 212 && this._host.anim <= 213 && this._host.Rnd(0, 1) == 0)
                  {
                     this._host.pAnimTim[this._host.v] = 21;
                  }
                  if (this._host.anim >= 222 && this._host.anim <= 228 && this._host.Rnd(0, 1) == 0)
                  {
                     this._host.pAnimTim[this._host.v] = 25;
                  }
                  if (this._host.anim == 214)
                  {
                     this._host.pAnimTim[this._host.v] = 24;
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 215 || this._host.anim == 216)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(28, 37);
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 218)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(16, 19);
                     this._host.pSell[this._host.v] = 1;
                  }
                  if (this._host.anim >= 229 && this._host.anim <= 235)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(12, 15);
                  }
                  if (this._host.anim == 236)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(8, 9);
                  }
                  if (this._host.anim == 237)
                  {
                     this._host.pAnimTim[this._host.v] = 32;
                     this._host.pMoveA[this._host.v] = this._host.pA[this._host.v];
                  }
                  if (this._host.anim == 238)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(7, 11);
                     this._host.pMoveA[this._host.v] = this._host.pA[this._host.v];
                  }
                  if (this._host.anim == 239)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(10, 14);
                     this._host.pMoveA[this._host.v] = this._host.pA[this._host.v];
                  }
                  if (this._host.anim >= 240 && this._host.anim <= 243)
                  {
                     this._host.pAnimTim[this._host.v] = 16;
                     this._host.pSell[this._host.v] = 2;
                  }
                  if (this._host.anim == 244)
                  {
                     this._host.pAnimTim[this._host.v] = 4;
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 245)
                  {
                     this._host.pAnimTim[this._host.v] = 7;
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim >= 246 && this._host.anim <= 250)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(9, 23);
                  }
                  if (this._host.anim >= 247 && this._host.anim <= 250 && this._host.Rnd(0, 1) == 0)
                  {
                     this._host.pAnimTim[this._host.v] = 30;
                  }
                  if (this._host.anim == 251 || this._host.anim == 252)
                  {
                     this._host.pAnimTim[this._host.v] = 17;
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 253)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(8, 11);
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 255)
                  {
                     this._host.pAnimTim[this._host.v] = 15;
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 256)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(16, 20);
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 257)
                  {
                     this._host.pAnimTim[this._host.v] = 9;
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 258 || this._host.anim == 259)
                  {
                     this._host.pAnimTim[this._host.v] = 8;
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc];
                  }
                  if (this._host.anim == 260)
                  {
                     this._host.pAnimTim[this._host.v] = 11;
                     this._host.pMoveA[this._host.v] = this._host.pA[this._host.v];
                     this._host.pSell[this._host.v] = this._host.Rnd(1, 2);
                  }
                  if (this._host.anim == 263)
                  {
                     this._host.pAnimTim[this._host.v] = 8;
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 265)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(5, 6);
                     this._host.pMoveA[this._host.v] = this._host.pA[this._host.v];
                  }
                  if (this._host.anim == 271)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(12, 16);
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 272)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(12, 15);
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 273)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(7, 9);
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 274)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(28, 32);
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 275)
                  {
                     this._host.pAnimTim[this._host.v] = 12;
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 276)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(8, 12);
                     this._host.pMoveA[this._host.v] = this._host.pA[this._host.v];
                  }
                  if (this._host.anim == 278)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(11, 15);
                  }
                  if (this._host.anim == 280)
                  {
                     this._host.pAnimTim[this._host.v] = 19;
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 281)
                  {
                     this._host.pAnimTim[this._host.v] = 13;
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 285)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(10, 12);
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 286)
                  {
                     this._host.pAnimTim[this._host.v] = 11;
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 288 || this._host.anim == 289)
                  {
                     this._host.pAnimTim[this._host.v] = 11;
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 293 || this._host.anim >= 939 && this._host.anim <= 945)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(4, 8);
                  }
                  if (this._host.anim == 314)
                  {
                     this._host.pAnimTim[this._host.v] = 13;
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc];
                  }
                  if (this._host.anim == 315 || this._host.anim == 316)
                  {
                     this._host.pAnimTim[this._host.v] = this._host.Rnd(8, 16);
                     this._host.pMoveA[this._host.v] = this._host.pA[cyc];
                  }
                  trace("Triggering counter at " + this._host.pAnimTim[this._host.v]);
                  this._host.animTim = this._host.pAnimTim[cyc];
                  if (cyc > this._host.v)
                  {
                     this._host.FrontMoves(this._host.v);
                  }
               }
            }
         }
      }
   }
}
