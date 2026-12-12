package flare.flsl
{
   import flash.utils.*;
   
   public class FLSL
   {
      
      public static var agalVersion:int = 1;
      
      static const OPS:Dictionary = new Dictionary();
      
      static const VOID:int = 0;
      
      static const TEMPORAL:int = 1;
      
      static const PARAM:int = 2;
      
      static const CONST:int = 3;
      
      static const MATRIX:int = 4;
      
      static const SAMPLER2D:int = 5;
      
      static const SAMPLERCUBE:int = 6;
      
      static const INPUT:int = 7;
      
      static const INTERPOLATED:int = 8;
      
      static const OUTPUT:int = 9;
      
      static const NAMESPACE:int = 10;
      
      static const FUNCTION:int = 11;
      
      static const TECHNIQUE:int = 12;
      
      static const PASS:int = 13;
      
      static const STRING:int = 14;
      
      static const SURFACE:int = 15;
      
      static const R_INPUT:int = 0;
      
      static const R_CONSTANT:int = 1;
      
      static const R_TEMPORAL:int = 2;
      
      static const R_OUTPUT:int = 3;
      
      static const R_INTERPOLATED:int = 4;
      
      static const R_SAMPLER:int = 5;
      
      static const R_DEPTH:int = 6;
      
      static const GET:int = 160;
      
      static const GET_NS:int = 161;
      
      static const PARENT:int = 162;
      
      static const PARENT_N:int = 163;
      
      static const CALL:int = 164;
      
      static const AGAL:int = 165;
      
      static const NULL:int = 166;
      
      static const RET:int = 167;
      
      static const PROP:int = 176;
      
      static const INDEX:int = 177;
      
      static const META:int = 178;
      
      static const DUP:int = 192;
      
      static const SWAP:int = 193;
      
      static const OR:int = 208;
      
      static const AND:int = 209;
      
      static const NOT:int = 210;
      
      static const IF:int = 224;
      
      static const JUMP:int = 225;
      
      static const SGE:int = 226;
      
      static const SLT:int = 227;
      
      static const SEQ:int = 228;
      
      static const SNE:int = 229;
      
      static const DEBUG_D:int = 240;
      
      static const DEBUG:int = 241;
      
      static const OP_MOV:int = 0;
      
      static const OP_ADD:int = 1;
      
      static const OP_SUB:int = 2;
      
      static const OP_MUL:int = 3;
      
      static const OP_DIV:int = 4;
      
      static const OP_RCP:int = 5;
      
      static const OP_MIN:int = 6;
      
      static const OP_MAX:int = 7;
      
      static const OP_FRC:int = 8;
      
      static const OP_SQRT:int = 9;
      
      static const OP_RSQ:int = 10;
      
      static const OP_POW:int = 11;
      
      static const OP_LOG:int = 12;
      
      static const OP_EXP:int = 13;
      
      static const OP_NRM:int = 14;
      
      static const OP_SIN:int = 15;
      
      static const OP_COS:int = 16;
      
      static const OP_CROSS:int = 17;
      
      static const OP_DP3:int = 18;
      
      static const OP_DP4:int = 19;
      
      static const OP_ABS:int = 20;
      
      static const OP_NEG:int = 21;
      
      static const OP_SAT:int = 22;
      
      static const OP_M33:int = 23;
      
      static const OP_M44:int = 24;
      
      static const OP_M34:int = 25;
      
      static const OP_DDX:int = 26;
      
      static const OP_DDY:int = 27;
      
      static const OP_IFE:int = 28;
      
      static const OP_INE:int = 29;
      
      static const OP_IFG:int = 30;
      
      static const OP_ILT:int = 31;
      
      static const OP_ELS:int = 32;
      
      static const OP_EIF:int = 33;
      
      static const OP_TED:int = 38;
      
      static const OP_KILL:int = 39;
      
      static const OP_TEX:int = 40;
      
      static const OP_SGE:int = 41;
      
      static const OP_SLT:int = 42;
      
      static const OP_SEQ:int = 44;
      
      static const OP_SNE:int = 45;
      
      static const STATE_UNDEFINED:int = 0;
      
      static const STATE_INIT:int = 1;
      
      static const STATE_USER_DEFINED:int = 2;
      
      {
         OPS[0] = "mov";
         OPS[1] = "add";
         OPS[2] = "sub";
         OPS[3] = "mul";
         OPS[4] = "div";
         OPS[5] = "rcp";
         OPS[6] = "min";
         OPS[7] = "max";
         OPS[8] = "frc";
         OPS[9] = "sqr";
         OPS[10] = "rsq";
         OPS[11] = "pow";
         OPS[12] = "log";
         OPS[13] = "exp";
         OPS[14] = "nrm";
         OPS[15] = "sin";
         OPS[16] = "cos";
         OPS[17] = "crs";
         OPS[18] = "dp3";
         OPS[19] = "dp4";
         OPS[20] = "abs";
         OPS[21] = "neg";
         OPS[22] = "sat";
         OPS[23] = "m33";
         OPS[24] = "m44";
         OPS[25] = "m34";
         OPS[26] = "ddx";
         OPS[27] = "ddy";
         OPS[28] = "ife";
         OPS[29] = "ine";
         OPS[30] = "ifg";
         OPS[31] = "ilt";
         OPS[32] = "els";
         OPS[33] = "eif";
         OPS[38] = "ted";
         OPS[39] = "kill";
         OPS[40] = "tex";
         OPS[41] = "sge";
         OPS[42] = "slt";
         OPS[44] = "seq";
         OPS[45] = "sne";
         OPS[160] = "#get";
         OPS[161] = "#get_ns";
         OPS[162] = "#parent";
         OPS[163] = "#parent_n";
         OPS[164] = "#call";
         OPS[165] = "#agal";
         OPS[166] = "#null";
         OPS[167] = "#ret";
         OPS[176] = "#prop";
         OPS[177] = "#index";
         OPS[178] = "#meta";
         OPS[192] = "#dup";
         OPS[193] = "#swap";
         OPS[208] = "#or";
         OPS[209] = "#and";
         OPS[210] = "#not";
         OPS[224] = "#if";
         OPS[225] = "#jump";
         OPS[226] = "#sge";
         OPS[227] = "#slt";
         OPS[228] = "#seq";
         OPS[229] = "#sne";
         OPS[240] = "#debug_d";
         OPS[241] = "#debug";
      }
      
      var state:int = 0;
      
      var varType:int = 0;
      
      public var name:String;
      
      public var semantic:String;
      
      public function FLSL()
      {
         super();
      }
      
      static function strToMask(str:String) : int
      {
         var mask:* = 0;
         for(var i:int = 0; i < str.length; i++)
         {
            switch(str.charAt(i))
            {
               case "y":
               case "r":
                  mask |= 1 << (i << 1);
                  break;
               case "z":
               case "g":
                  mask |= 2 << (i << 1);
                  break;
               case "w":
               case "b":
                  mask |= 3 << (i << 1);
                  break;
            }
         }
         return mask;
      }
      
      static function typeToStr(t:int) : String
      {
         switch(t)
         {
            case VOID:
               return "void";
            case TEMPORAL:
               return "float";
            case PARAM:
               return "param";
            case CONST:
               return "const";
            case MATRIX:
               return "matrix";
            case SAMPLER2D:
               return "sampler2D";
            case SAMPLERCUBE:
               return "samplerCube";
            case INPUT:
               return "input";
            case INTERPOLATED:
               return "interpolated";
            case OUTPUT:
               return "output";
            case NAMESPACE:
               return "namespace";
            case FUNCTION:
               return "function";
            case TECHNIQUE:
               return "technique";
            case PASS:
               return "pass";
            case STRING:
               return "string";
            case SURFACE:
               return "surface";
            default:
               return null;
         }
      }
      
      static function registerToStr(register:uint, mask:int = -1, size:int = -1) : String
      {
         if(register == 0)
         {
            return "";
         }
         if(mask == -1)
         {
            mask = register >> 16 & 0xFF;
         }
         if(size == -1)
         {
            size = (register >> 24 & 3) + 1;
         }
         var index:* = register & 0xFFFF;
         var indirectReg:uint = FLSLEngine.indirect[register >> 26];
         var type:String = typeToStr(FLSLEngine.getRegisterType(register));
         return FLSLEngine.names[index] + (FLSLEngine.isFloat(register) > 0 ? "." + maskToStr(mask,size) : "");
      }
      
      static function maskToStr(mask:int, size:int) : String
      {
         var i:int = 0;
         var idx:* = 0;
         for(var r:* = ""; i < size; )
         {
            idx = mask >> i * 2 & 3;
            if(idx == 0)
            {
               r += "x";
            }
            else if(idx == 1)
            {
               r += "y";
            }
            else if(idx == 2)
            {
               r += "z";
            }
            else if(idx == 3)
            {
               r += "w";
            }
            i++;
         }
         return r;
      }
      
      static function isScope(type:int) : int
      {
         if(type == NAMESPACE)
         {
            return type;
         }
         if(type == FUNCTION)
         {
            return type;
         }
         if(type == TECHNIQUE)
         {
            return type;
         }
         if(type == PASS)
         {
            return type;
         }
         return 0;
      }
      
      public function toString() : String
      {
         var mask:String = "xyzw";
         if(this.varType >= TEMPORAL && this.varType <= MATRIX || this.varType >= INPUT && this.varType <= OUTPUT)
         {
            return "(" + typeToStr(this.varType) + ") " + this.name;
         }
         return "(" + typeToStr(this.varType) + ") " + this.name;
      }
   }
}
