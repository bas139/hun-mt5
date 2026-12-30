//+------------------------------------------------------------------+
//|                                      AuraQuant_TrainedAI.mqh     |
//|  Auto-generated 5-Seed Bagged LightGBM v5.0 trained on MT5 bars  |
//+------------------------------------------------------------------+
#ifndef __AURAQUANT_TRAINED_AI_MQH__
#define __AURAQUANT_TRAINED_AI_MQH__

#define AQ_AI_TRAINED_AT      "2026-12-30 12:00 UTC"
#define AQ_AI_CUTOFF_DATE     "2025-11-30"
#define AQ_AI_LABEL_TP_R      1.50
#define AQ_AI_TRAIN_SAMPLES   15680
#define AQ_AI_OOS_SAMPLES     11154
#define AQ_AI_OOS_RAW_WR      0.3938
#define AQ_AI_OOS_AI_WR       0.4811
#define AQ_AI_OOS_AI_PF       1.3750
#define AQ_AI_THR_GRADE_B     0.514386
#define AQ_AI_THR_GRADE_A     0.576859
#define AQ_AI_THR_GRADE_AP    0.638641
#define AQ_AI_NUM_MODELS      5
#define AQ_AI_NUM_TREES       550
#define AQ_AI_NUM_FEATURES    39

#define AQ_AI_RAW_BIAS_0      0.0000000000
#define AQ_AI_RAW_BIAS_1      0.0000000000
#define AQ_AI_RAW_BIAS_2      0.0000000000
#define AQ_AI_RAW_BIAS_3      0.0000000000
#define AQ_AI_RAW_BIAS_4      0.0000000000

double AQ_Tree_0(const double &f[])
{
   if(f[7] <= 0.86894053)
   {
      if(f[10] <= 0.70823600)
      {
         if(f[36] <= 0.02239964)
         {
            if(f[17] <= 0.24281775)
            {
               return -0.39114766;
            }
            else
            {
               return -0.41034589;
            }
         }
         else
         {
            return -0.40949369;
         }
      }
      else
      {
         if(f[9] <= 25.44083442)
         {
            if(f[9] <= 20.08903979)
            {
               return -0.39957719;
            }
            else
            {
               return -0.41479844;
            }
         }
         else
         {
            if(f[6] <= 43.14554370)
            {
               return -0.39379345;
            }
            else
            {
               return -0.41228833;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.80687107)
      {
         if(f[11] <= 0.00000000)
         {
            return -0.40330131;
         }
         else
         {
            return -0.38678934;
         }
      }
      else
      {
         if(f[36] <= 0.06213041)
         {
            if(f[7] <= 2.04079135)
            {
               return -0.39460781;
            }
            else
            {
               return -0.40781478;
            }
         }
         else
         {
            return -0.40891298;
         }
      }
   }
}

double AQ_Tree_1(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 20.34348430)
      {
         if(f[16] <= -0.96668934)
         {
            return -0.00705744;
         }
         else
         {
            if(f[16] <= 5.96284479)
            {
               return 0.01262289;
            }
            else
            {
               return -0.01045200;
            }
         }
      }
      else
      {
         if(f[12] <= 73.37257170)
         {
            if(f[14] <= 0.42392188)
            {
               return -0.00200462;
            }
            else
            {
               return -0.00831061;
            }
         }
         else
         {
            return 0.02162639;
         }
      }
   }
   else
   {
      if(f[9] <= 21.29045574)
      {
         if(f[13] <= 1.07400489)
         {
            return 0.00863071;
         }
         else
         {
            if(f[17] <= -0.34688711)
            {
               return 0.00884187;
            }
            else
            {
               return -0.01452827;
            }
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            return 0.01534832;
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.00623501;
            }
            else
            {
               return -0.00903748;
            }
         }
      }
   }
}

double AQ_Tree_2(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[37] <= -0.72947329)
      {
         return -0.00919113;
      }
      else
      {
         if(f[36] <= 0.07969829)
         {
            if(f[13] <= 0.45800585)
            {
               return 0.00041700;
            }
            else
            {
               return -0.01789546;
            }
         }
         else
         {
            if(f[12] <= 28.91827444)
            {
               return -0.01062297;
            }
            else
            {
               return -0.00069278;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[18] <= 0.00974669)
         {
            return 0.00447691;
         }
         else
         {
            if(f[13] <= 1.07400489)
            {
               return 0.00312546;
            }
            else
            {
               return -0.01311397;
            }
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            if(f[26] <= 0.12722433)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01782501;
            }
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.00693397;
            }
            else
            {
               return -0.00829835;
            }
         }
      }
   }
}

double AQ_Tree_3(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[7] <= -0.32328881)
      {
         if(f[37] <= 0.00000000)
         {
            if(f[10] <= -1.98572393)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01400403;
            }
         }
         else
         {
            if(f[10] <= 0.11829572)
            {
               return 0.00021808;
            }
            else
            {
               return -0.01467440;
            }
         }
      }
      else
      {
         if(f[16] <= 6.96226126)
         {
            return 0.00121541;
         }
         else
         {
            if(f[6] <= 39.44921950)
            {
               return -0.02041469;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 0.68360494)
      {
         return 0.00085580;
      }
      else
      {
         if(f[10] <= 1.96170853)
         {
            if(f[13] <= 2.61565340)
            {
               return 0.01180954;
            }
            else
            {
               return 0.03863151;
            }
         }
         else
         {
            if(f[13] <= 1.58423231)
            {
               return 0.01429636;
            }
            else
            {
               return -0.00320117;
            }
         }
      }
   }
}

double AQ_Tree_4(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[6] <= 24.40449469)
         {
            return 0.01101587;
         }
         else
         {
            if(f[9] <= 16.60715592)
            {
               return -0.01941824;
            }
            else
            {
               return 0.00373592;
            }
         }
      }
      else
      {
         if(f[10] <= -1.52130332)
         {
            if(f[15] <= -2.06872173)
            {
               return -0.00804597;
            }
            else
            {
               return 0.00414383;
            }
         }
         else
         {
            if(f[7] <= -0.32328881)
            {
               return -0.00917572;
            }
            else
            {
               return -0.00184720;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[18] <= -0.14863752)
         {
            return 0.00697491;
         }
         else
         {
            return -0.00997136;
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            return 0.01592424;
         }
         else
         {
            if(f[13] <= 2.72003744)
            {
               return 0.00367488;
            }
            else
            {
               return 0.02661992;
            }
         }
      }
   }
}

double AQ_Tree_5(const double &f[])
{
   if(f[10] <= 0.70823600)
   {
      if(f[23] <= 0.72542932)
      {
         if(f[22] <= 0.35920827)
         {
            return -0.00980231;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[23] <= 0.98617891)
         {
            if(f[36] <= 0.06328256)
            {
               return 0.00552455;
            }
            else
            {
               return -0.00124215;
            }
         }
         else
         {
            if(f[16] <= -3.56592488)
            {
               return -0.00881020;
            }
            else
            {
               return -0.00022990;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 39.03742381)
      {
         if(f[6] <= 49.88618506)
         {
            if(f[16] <= 11.74853531)
            {
               return 0.00623974;
            }
            else
            {
               return 0.03353349;
            }
         }
         else
         {
            return -0.00439970;
         }
      }
      else
      {
         if(f[25] <= 0.91178315)
         {
            if(f[10] <= 1.73734359)
            {
               return -0.01040465;
            }
            else
            {
               return 0.00196346;
            }
         }
         else
         {
            return 0.00807381;
         }
      }
   }
}

double AQ_Tree_6(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[9] <= 18.31033523)
         {
            if(f[6] <= 24.30951687)
            {
               return 0.01214200;
            }
            else
            {
               return -0.00572000;
            }
         }
         else
         {
            if(f[7] <= -0.32328881)
            {
               return -0.00637217;
            }
            else
            {
               return -0.00123248;
            }
         }
      }
      else
      {
         return 0.02300475;
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[13] <= 1.07400489)
         {
            if(f[19] <= 0.05847185)
            {
               return -0.00273299;
            }
            else
            {
               return 0.01881939;
            }
         }
         else
         {
            if(f[19] <= -0.18803137)
            {
               return 0.00784036;
            }
            else
            {
               return -0.01104075;
            }
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            return 0.01537034;
         }
         else
         {
            if(f[7] <= -0.39896918)
            {
               return -0.00395077;
            }
            else
            {
               return 0.00866940;
            }
         }
      }
   }
}

double AQ_Tree_7(const double &f[])
{
   if(f[11] <= 0.00000000)
   {
      if(f[37] <= -0.58216583)
      {
         if(f[6] <= 23.97994636)
         {
            return 0.00000000;
         }
         else
         {
            if(f[22] <= 0.03950490)
            {
               return 0.00189203;
            }
            else
            {
               return -0.01273774;
            }
         }
      }
      else
      {
         if(f[18] <= 0.19240144)
         {
            if(f[36] <= 0.07969829)
            {
               return 0.00286306;
            }
            else
            {
               return -0.00671996;
            }
         }
         else
         {
            if(f[22] <= 0.46827517)
            {
               return -0.01017972;
            }
            else
            {
               return 0.00258774;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[38] <= 0.97335555)
         {
            return -0.00049079;
         }
         else
         {
            return -0.02015776;
         }
      }
      else
      {
         if(f[24] <= 0.92214589)
         {
            return 0.01158458;
         }
         else
         {
            if(f[16] <= -3.48761436)
            {
               return -0.00807370;
            }
            else
            {
               return 0.00363930;
            }
         }
      }
   }
}

double AQ_Tree_8(const double &f[])
{
   if(f[5] <= -0.00000000)
   {
      if(f[33] <= 1.75215348)
      {
         if(f[36] <= 0.02276728)
         {
            return 0.01016931;
         }
         else
         {
            return -0.00274872;
         }
      }
      else
      {
         if(f[10] <= 1.14705826)
         {
            return -0.01150232;
         }
         else
         {
            if(f[6] <= 38.27106928)
            {
               return 0.02472807;
            }
            else
            {
               return -0.01185581;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.06086361)
      {
         if(f[12] <= 58.40211107)
         {
            if(f[6] <= 40.10154935)
            {
               return 0.00169111;
            }
            else
            {
               return 0.01031847;
            }
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.01921015;
            }
            else
            {
               return -0.00515335;
            }
         }
      }
      else
      {
         if(f[6] <= 24.61068926)
         {
            return 0.00298308;
         }
         else
         {
            if(f[9] <= 36.53388464)
            {
               return -0.00937743;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_Tree_9(const double &f[])
{
   if(f[7] <= -0.32328881)
   {
      if(f[33] <= 4.04214774)
      {
         if(f[23] <= 0.72950038)
         {
            if(f[18] <= 0.29733057)
            {
               return -0.01282301;
            }
            else
            {
               return 0.00232854;
            }
         }
         else
         {
            if(f[23] <= 0.99676233)
            {
               return 0.00433329;
            }
            else
            {
               return -0.00359038;
            }
         }
      }
      else
      {
         return -0.01283302;
      }
   }
   else
   {
      if(f[36] <= 0.05610267)
      {
         if(f[35] <= 1.32150348)
         {
            if(f[9] <= 27.50234534)
            {
               return -0.00522492;
            }
            else
            {
               return 0.00514262;
            }
         }
         else
         {
            if(f[10] <= -1.20618822)
            {
               return -0.00578727;
            }
            else
            {
               return 0.00928616;
            }
         }
      }
      else
      {
         if(f[20] <= 38.84498066)
         {
            if(f[10] <= -1.54879528)
            {
               return 0.02422860;
            }
            else
            {
               return 0.00085655;
            }
         }
         else
         {
            return -0.00769369;
         }
      }
   }
}

double AQ_Tree_10(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[33] <= 1.75215348)
      {
         if(f[16] <= 6.96226126)
         {
            if(f[31] <= -0.23295689)
            {
               return 0.00479905;
            }
            else
            {
               return -0.00155512;
            }
         }
         else
         {
            return -0.01702186;
         }
      }
      else
      {
         if(f[7] <= -0.21702335)
         {
            if(f[7] <= -2.11158818)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01413441;
            }
         }
         else
         {
            if(f[6] <= 42.09281270)
            {
               return -0.00619341;
            }
            else
            {
               return 0.00735569;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.58216583)
      {
         if(f[34] <= 0.98291508)
         {
            return 0.00250173;
         }
         else
         {
            return 0.01998339;
         }
      }
      else
      {
         if(f[13] <= 0.75479854)
         {
            return 0.01679929;
         }
         else
         {
            if(f[13] <= 2.72003744)
            {
               return -0.00061774;
            }
            else
            {
               return 0.01913850;
            }
         }
      }
   }
}

double AQ_Tree_11(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[36] <= 0.08340159)
      {
         if(f[10] <= 1.09899867)
         {
            if(f[18] <= 0.12355941)
            {
               return 0.00122115;
            }
            else
            {
               return -0.00431588;
            }
         }
         else
         {
            if(f[18] <= 0.09736998)
            {
               return -0.01659012;
            }
            else
            {
               return 0.00043306;
            }
         }
      }
      else
      {
         if(f[10] <= 0.33439146)
         {
            if(f[13] <= -1.64204383)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01370835;
            }
         }
         else
         {
            return 0.00156127;
         }
      }
   }
   else
   {
      if(f[13] <= 2.61565340)
      {
         if(f[13] <= 0.75479854)
         {
            return 0.01763835;
         }
         else
         {
            if(f[10] <= 0.44344065)
            {
               return -0.00077214;
            }
            else
            {
               return 0.00470599;
            }
         }
      }
      else
      {
         if(f[10] <= 1.93044386)
         {
            return 0.03021764;
         }
         else
         {
            return -0.00026297;
         }
      }
   }
}

double AQ_Tree_12(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 16.13548509)
      {
         if(f[6] <= 24.50982142)
         {
            return 0.02413253;
         }
         else
         {
            return -0.01504445;
         }
      }
      else
      {
         if(f[22] <= 0.19332796)
         {
            if(f[18] <= 0.12111787)
            {
               return 0.00185240;
            }
            else
            {
               return -0.00577263;
            }
         }
         else
         {
            if(f[37] <= -0.19509032)
            {
               return -0.01002260;
            }
            else
            {
               return -0.00232984;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 24.10713981)
      {
         if(f[18] <= -0.11789327)
         {
            return 0.01043959;
         }
         else
         {
            if(f[16] <= 3.55484999)
            {
               return -0.00945135;
            }
            else
            {
               return 0.00478046;
            }
         }
      }
      else
      {
         if(f[9] <= 61.88055696)
         {
            if(f[16] <= 7.62305678)
            {
               return 0.00672629;
            }
            else
            {
               return 0.01772223;
            }
         }
         else
         {
            return -0.00298218;
         }
      }
   }
}

double AQ_Tree_13(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[24] <= 1.32275331)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01929403;
         }
      }
      else
      {
         if(f[10] <= 1.41183723)
         {
            if(f[15] <= 0.18638533)
            {
               return -0.00038410;
            }
            else
            {
               return -0.00626385;
            }
         }
         else
         {
            if(f[15] <= 1.71089083)
            {
               return -0.02555119;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[15] <= 0.96364850)
         {
            return -0.01121331;
         }
         else
         {
            if(f[30] <= 0.93134855)
            {
               return 0.01646209;
            }
            else
            {
               return -0.00639434;
            }
         }
      }
      else
      {
         if(f[9] <= 61.88055696)
         {
            if(f[13] <= 2.64696899)
            {
               return 0.00709918;
            }
            else
            {
               return 0.02611126;
            }
         }
         else
         {
            return -0.00460393;
         }
      }
   }
}

double AQ_Tree_14(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[33] <= 1.68567721)
         {
            if(f[17] <= 0.03748895)
            {
               return 0.00173630;
            }
            else
            {
               return -0.00456512;
            }
         }
         else
         {
            if(f[12] <= 58.02596662)
            {
               return -0.00486062;
            }
            else
            {
               return -0.01876107;
            }
         }
      }
      else
      {
         return 0.02009757;
      }
   }
   else
   {
      if(f[13] <= 0.81573189)
      {
         if(f[35] <= 1.18327724)
         {
            return 0.00000000;
         }
         else
         {
            if(f[26] <= 0.85004697)
            {
               return 0.02830463;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[16] <= 5.85522241)
         {
            if(f[10] <= 0.66587989)
            {
               return -0.00306234;
            }
            else
            {
               return 0.00420299;
            }
         }
         else
         {
            if(f[38] <= -0.50000000)
            {
               return 0.00059624;
            }
            else
            {
               return 0.01293430;
            }
         }
      }
   }
}

double AQ_Tree_15(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[7] <= -0.32328881)
         {
            if(f[37] <= -0.16280826)
            {
               return -0.01047599;
            }
            else
            {
               return -0.00239197;
            }
         }
         else
         {
            if(f[16] <= 6.24187451)
            {
               return 0.00059442;
            }
            else
            {
               return -0.00756670;
            }
         }
      }
      else
      {
         return 0.02030864;
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[16] <= 2.96859651)
         {
            if(f[32] <= -0.69204196)
            {
               return 0.00382647;
            }
            else
            {
               return -0.01211120;
            }
         }
         else
         {
            return 0.00759792;
         }
      }
      else
      {
         if(f[20] <= 49.67721911)
         {
            if(f[37] <= -0.72947329)
            {
               return 0.01556297;
            }
            else
            {
               return 0.00478234;
            }
         }
         else
         {
            if(f[35] <= 1.71838672)
            {
               return -0.01424842;
            }
            else
            {
               return 0.00207027;
            }
         }
      }
   }
}

double AQ_Tree_16(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 16.13548509)
      {
         if(f[6] <= 24.50982142)
         {
            return 0.02242405;
         }
         else
         {
            return -0.01356830;
         }
      }
      else
      {
         if(f[9] <= 57.73423259)
         {
            if(f[13] <= -2.58273182)
            {
               return -0.01672649;
            }
            else
            {
               return -0.00301759;
            }
         }
         else
         {
            if(f[6] <= 46.00628087)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01351273;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[18] <= -0.03110846)
         {
            return 0.00388902;
         }
         else
         {
            if(f[10] <= 1.33121814)
            {
               return -0.01520583;
            }
            else
            {
               return 0.00209092;
            }
         }
      }
      else
      {
         if(f[37] <= -0.72947329)
         {
            return 0.01473975;
         }
         else
         {
            if(f[13] <= 0.75479854)
            {
               return 0.01679982;
            }
            else
            {
               return 0.00285099;
            }
         }
      }
   }
}

double AQ_Tree_17(const double &f[])
{
   if(f[7] <= -0.84156959)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[37] <= -0.22695468)
         {
            if(f[10] <= -1.98572393)
            {
               return 0.00272761;
            }
            else
            {
               return -0.01025996;
            }
         }
         else
         {
            if(f[7] <= -1.22168543)
            {
               return 0.00456265;
            }
            else
            {
               return -0.00538881;
            }
         }
      }
      else
      {
         return -0.01351468;
      }
   }
   else
   {
      if(f[9] <= 50.25952875)
      {
         if(f[10] <= -1.54879528)
         {
            return 0.01065171;
         }
         else
         {
            if(f[10] <= -1.22026029)
            {
               return -0.01314903;
            }
            else
            {
               return 0.00096371;
            }
         }
      }
      else
      {
         if(f[9] <= 59.18788616)
         {
            if(f[22] <= 0.11631855)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01852978;
            }
         }
         else
         {
            if(f[16] <= 7.06121130)
            {
               return 0.01011796;
            }
            else
            {
               return -0.01004914;
            }
         }
      }
   }
}

double AQ_Tree_18(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[37] <= -0.68322630)
      {
         if(f[22] <= 0.17816420)
         {
            if(f[9] <= 21.41041745)
            {
               return 0.01544471;
            }
            else
            {
               return -0.00240048;
            }
         }
         else
         {
            if(f[22] <= 0.57663553)
            {
               return -0.01405560;
            }
            else
            {
               return 0.00262707;
            }
         }
      }
      else
      {
         if(f[9] <= 16.13548509)
         {
            return 0.01320958;
         }
         else
         {
            return -0.00153047;
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[12] <= 23.88230801)
         {
            return 0.00609734;
         }
         else
         {
            if(f[10] <= 0.69558161)
            {
               return -0.01613685;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[20] <= 51.95418996)
         {
            if(f[7] <= -1.02214954)
            {
               return -0.00143548;
            }
            else
            {
               return 0.00794244;
            }
         }
         else
         {
            return -0.00757438;
         }
      }
   }
}

double AQ_Tree_19(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[7] <= 2.28909368)
      {
         if(f[9] <= 67.77710891)
         {
            if(f[13] <= -2.67362763)
            {
               return -0.01884768;
            }
            else
            {
               return -0.00229050;
            }
         }
         else
         {
            if(f[12] <= 47.20062046)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02805722;
            }
         }
      }
      else
      {
         return -0.01621204;
      }
   }
   else
   {
      if(f[9] <= 24.10713981)
      {
         if(f[7] <= 0.66293770)
         {
            if(f[10] <= 0.12874802)
            {
               return 0.00058947;
            }
            else
            {
               return -0.01043283;
            }
         }
         else
         {
            return 0.01373091;
         }
      }
      else
      {
         if(f[9] <= 59.18788616)
         {
            if(f[13] <= 2.64696899)
            {
               return 0.00780248;
            }
            else
            {
               return 0.02457255;
            }
         }
         else
         {
            if(f[16] <= 6.75289459)
            {
               return 0.00570092;
            }
            else
            {
               return -0.01294303;
            }
         }
      }
   }
}

double AQ_Tree_20(const double &f[])
{
   if(f[7] <= -0.33613617)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[33] <= 0.40849858)
         {
            if(f[37] <= 0.81241148)
            {
               return -0.00836813;
            }
            else
            {
               return 0.00250101;
            }
         }
         else
         {
            if(f[21] <= -0.04735944)
            {
               return -0.00317302;
            }
            else
            {
               return 0.00412995;
            }
         }
      }
      else
      {
         return -0.00990153;
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[36] <= 0.06152156)
         {
            if(f[7] <= 0.13882896)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00845177;
            }
         }
         else
         {
            if(f[5] <= 0.00000000)
            {
               return 0.00598559;
            }
            else
            {
               return -0.00301277;
            }
         }
      }
      else
      {
         if(f[16] <= -3.63288083)
         {
            return 0.01022029;
         }
         else
         {
            if(f[18] <= 0.26073302)
            {
               return -0.01674404;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_Tree_21(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[7] <= -0.32328881)
      {
         if(f[37] <= -0.16280826)
         {
            return -0.01095474;
         }
         else
         {
            return -0.00197865;
         }
      }
      else
      {
         if(f[20] <= 40.74057516)
         {
            return 0.00153822;
         }
         else
         {
            return -0.00756625;
         }
      }
   }
   else
   {
      if(f[7] <= 0.85185381)
      {
         if(f[6] <= 46.99450044)
         {
            if(f[13] <= 0.81573189)
            {
               return 0.01534423;
            }
            else
            {
               return 0.00016319;
            }
         }
         else
         {
            if(f[7] <= -1.74926293)
            {
               return 0.00324371;
            }
            else
            {
               return -0.02225364;
            }
         }
      }
      else
      {
         if(f[10] <= 1.96170853)
         {
            if(f[7] <= 2.06748549)
            {
               return 0.01552690;
            }
            else
            {
               return -0.00077712;
            }
         }
         else
         {
            if(f[10] <= 2.18413799)
            {
               return -0.01288108;
            }
            else
            {
               return 0.00676702;
            }
         }
      }
   }
}

double AQ_Tree_22(const double &f[])
{
   if(f[7] <= -0.32328881)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[7] <= -2.19452693)
         {
            if(f[33] <= 0.85457718)
            {
               return -0.00146330;
            }
            else
            {
               return 0.01731884;
            }
         }
         else
         {
            if(f[6] <= 42.30941488)
            {
               return -0.00096482;
            }
            else
            {
               return -0.01044150;
            }
         }
      }
      else
      {
         if(f[31] <= -0.25646578)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01442386;
         }
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[6] <= 40.10154935)
         {
            if(f[13] <= 2.64696899)
            {
               return 0.00030698;
            }
            else
            {
               return 0.01745568;
            }
         }
         else
         {
            if(f[7] <= 2.09475919)
            {
               return 0.01205713;
            }
            else
            {
               return -0.00201674;
            }
         }
      }
      else
      {
         if(f[16] <= -3.35188183)
         {
            return 0.00670436;
         }
         else
         {
            return -0.01246637;
         }
      }
   }
}

double AQ_Tree_23(const double &f[])
{
   if(f[7] <= 0.83647514)
   {
      if(f[33] <= 1.43653133)
      {
         if(f[33] <= 0.42089974)
         {
            if(f[17] <= 0.03748895)
            {
               return 0.00100318;
            }
            else
            {
               return -0.00578652;
            }
         }
         else
         {
            if(f[10] <= 1.69983156)
            {
               return 0.00388422;
            }
            else
            {
               return -0.01196094;
            }
         }
      }
      else
      {
         if(f[10] <= 1.14705826)
         {
            if(f[23] <= 0.62562570)
            {
               return -0.02009180;
            }
            else
            {
               return -0.00463399;
            }
         }
         else
         {
            return 0.00465242;
         }
      }
   }
   else
   {
      if(f[20] <= 49.12487442)
      {
         if(f[6] <= 40.10154935)
         {
            if(f[11] <= 0.00000000)
            {
               return -0.00286587;
            }
            else
            {
               return 0.00620793;
            }
         }
         else
         {
            if(f[7] <= 2.16286926)
            {
               return 0.01907611;
            }
            else
            {
               return -0.00108293;
            }
         }
      }
      else
      {
         return -0.01126072;
      }
   }
}

double AQ_Tree_24(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[7] <= 2.58543113)
      {
         if(f[37] <= -0.77259657)
         {
            if(f[22] <= 0.17816420)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01135712;
            }
         }
         else
         {
            if(f[36] <= 0.09224484)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00735343;
            }
         }
      }
      else
      {
         return -0.02169113;
      }
   }
   else
   {
      if(f[13] <= 2.54694119)
      {
         if(f[24] <= 0.92590603)
         {
            if(f[13] <= 1.61245032)
            {
               return 0.00978941;
            }
            else
            {
               return -0.00047312;
            }
         }
         else
         {
            if(f[13] <= 0.91910196)
            {
               return 0.00785527;
            }
            else
            {
               return -0.00245987;
            }
         }
      }
      else
      {
         if(f[7] <= 2.20564594)
         {
            if(f[6] <= 21.44743903)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02277316;
            }
         }
         else
         {
            return -0.00654803;
         }
      }
   }
}

double AQ_Tree_25(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[22] <= 0.19332796)
         {
            if(f[17] <= -0.00476212)
            {
               return 0.00384407;
            }
            else
            {
               return -0.00494585;
            }
         }
         else
         {
            if(f[37] <= -0.68322630)
            {
               return -0.01168466;
            }
            else
            {
               return -0.00172190;
            }
         }
      }
      else
      {
         return 0.02044447;
      }
   }
   else
   {
      if(f[37] <= -0.52778512)
      {
         if(f[34] <= 0.33915506)
         {
            if(f[13] <= 1.36338339)
            {
               return 0.01040206;
            }
            else
            {
               return -0.00400543;
            }
         }
         else
         {
            if(f[18] <= -0.22944570)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01587786;
            }
         }
      }
      else
      {
         if(f[13] <= 2.72003744)
         {
            if(f[12] <= 43.13305973)
            {
               return 0.00296871;
            }
            else
            {
               return -0.00446912;
            }
         }
         else
         {
            return 0.01838846;
         }
      }
   }
}

double AQ_Tree_26(const double &f[])
{
   if(f[13] <= 2.54694119)
   {
      if(f[13] <= -0.41739710)
      {
         if(f[36] <= 0.07784698)
         {
            if(f[22] <= 0.35164228)
            {
               return 0.00166531;
            }
            else
            {
               return -0.00628333;
            }
         }
         else
         {
            if(f[22] <= 0.52821302)
            {
               return -0.01314499;
            }
            else
            {
               return 0.00410412;
            }
         }
      }
      else
      {
         if(f[12] <= 49.05841567)
         {
            if(f[16] <= 7.06121130)
            {
               return 0.00318716;
            }
            else
            {
               return -0.00448922;
            }
         }
         else
         {
            if(f[16] <= 5.96284479)
            {
               return -0.01040528;
            }
            else
            {
               return 0.01488109;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.96170853)
      {
         return 0.02338785;
      }
      else
      {
         if(f[38] <= -0.50000000)
         {
            return -0.01525932;
         }
         else
         {
            if(f[18] <= 0.02197242)
            {
               return 0.01236596;
            }
            else
            {
               return -0.00481595;
            }
         }
      }
   }
}

double AQ_Tree_27(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[30] <= 0.28745513)
         {
            return -0.00425963;
         }
         else
         {
            return 0.00970374;
         }
      }
      else
      {
         if(f[12] <= 35.88645144)
         {
            if(f[15] <= -0.03696358)
            {
               return -0.00091051;
            }
            else
            {
               return -0.00898372;
            }
         }
         else
         {
            if(f[7] <= -0.92901021)
            {
               return -0.00472258;
            }
            else
            {
               return 0.00484910;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.52778512)
      {
         if(f[9] <= 21.49525945)
         {
            return -0.00390984;
         }
         else
         {
            if(f[31] <= -0.09060414)
            {
               return 0.00039996;
            }
            else
            {
               return 0.01564806;
            }
         }
      }
      else
      {
         if(f[33] <= 0.45910523)
         {
            return 0.00756975;
         }
         else
         {
            if(f[15] <= -2.96404102)
            {
               return -0.01560351;
            }
            else
            {
               return -0.00017100;
            }
         }
      }
   }
}

double AQ_Tree_28(const double &f[])
{
   if(f[7] <= -0.98046775)
   {
      if(f[33] <= 4.04214774)
      {
         if(f[7] <= -1.22168543)
         {
            if(f[23] <= 0.99432556)
            {
               return 0.00433490;
            }
            else
            {
               return -0.00296471;
            }
         }
         else
         {
            if(f[13] <= 0.47531223)
            {
               return -0.01705637;
            }
            else
            {
               return 0.00005371;
            }
         }
      }
      else
      {
         if(f[25] <= 0.94521194)
         {
            return -0.01802839;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[13] <= 2.61565340)
         {
            if(f[36] <= 0.06086361)
            {
               return 0.00317909;
            }
            else
            {
               return -0.00103512;
            }
         }
         else
         {
            if(f[10] <= 1.93044386)
            {
               return 0.02469435;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[25] <= 0.93827514)
         {
            return -0.01254166;
         }
         else
         {
            return 0.00284231;
         }
      }
   }
}

double AQ_Tree_29(const double &f[])
{
   if(f[7] <= -0.39896918)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[9] <= 18.31033523)
         {
            return 0.01117409;
         }
         else
         {
            if(f[9] <= 21.18067481)
            {
               return -0.01940009;
            }
            else
            {
               return -0.00009908;
            }
         }
      }
      else
      {
         if(f[9] <= 37.14291941)
         {
            if(f[37] <= 0.95642798)
            {
               return -0.01753736;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00274114;
         }
      }
   }
   else
   {
      if(f[20] <= 50.71390621)
      {
         if(f[36] <= 0.05430303)
         {
            if(f[18] <= 0.38673106)
            {
               return 0.00613083;
            }
            else
            {
               return -0.00900045;
            }
         }
         else
         {
            if(f[23] <= 0.76125158)
            {
               return 0.00488827;
            }
            else
            {
               return -0.00271963;
            }
         }
      }
      else
      {
         if(f[30] <= 0.16385580)
         {
            return 0.00178695;
         }
         else
         {
            return -0.01255238;
         }
      }
   }
}

double AQ_Tree_30(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[12] <= 45.96280302)
      {
         if(f[9] <= 21.29045574)
         {
            if(f[13] <= -1.08302915)
            {
               return 0.01392923;
            }
            else
            {
               return -0.00849752;
            }
         }
         else
         {
            if(f[34] <= 1.43018791)
            {
               return -0.01228064;
            }
            else
            {
               return -0.00151416;
            }
         }
      }
      else
      {
         if(f[12] <= 55.37256798)
         {
            if(f[13] <= -1.96383136)
            {
               return 0.01978931;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00228772;
         }
      }
   }
   else
   {
      if(f[9] <= 23.51047300)
      {
         return -0.00219319;
      }
      else
      {
         if(f[7] <= 2.28909368)
         {
            if(f[13] <= 2.72003744)
            {
               return 0.00373129;
            }
            else
            {
               return 0.01853811;
            }
         }
         else
         {
            if(f[30] <= 0.40872279)
            {
               return 0.00984366;
            }
            else
            {
               return -0.00944350;
            }
         }
      }
   }
}

double AQ_Tree_31(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[16] <= -0.96668934)
      {
         if(f[13] <= -0.72026804)
         {
            if(f[9] <= 58.35223853)
            {
               return -0.00673522;
            }
            else
            {
               return 0.00414775;
            }
         }
         else
         {
            return -0.02202010;
         }
      }
      else
      {
         if(f[6] <= 43.37198201)
         {
            if(f[9] <= 21.18067481)
            {
               return 0.00819849;
            }
            else
            {
               return -0.00623374;
            }
         }
         else
         {
            return 0.01692262;
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[29] <= -1.19125083)
         {
            return 0.00893259;
         }
         else
         {
            return -0.00342099;
         }
      }
      else
      {
         if(f[27] <= 0.45159821)
         {
            if(f[19] <= -0.04935836)
            {
               return 0.01117844;
            }
            else
            {
               return 0.00343044;
            }
         }
         else
         {
            if(f[6] <= 25.35939773)
            {
               return 0.00725322;
            }
            else
            {
               return -0.00432619;
            }
         }
      }
   }
}

double AQ_Tree_32(const double &f[])
{
   if(f[33] <= 1.45643884)
   {
      if(f[30] <= 0.83608652)
      {
         if(f[23] <= 1.61500989)
         {
            if(f[21] <= -0.25182776)
            {
               return -0.00352986;
            }
            else
            {
               return 0.00278903;
            }
         }
         else
         {
            return 0.01950921;
         }
      }
      else
      {
         if(f[23] <= 1.15582990)
         {
            if(f[21] <= 0.09360124)
            {
               return -0.01186936;
            }
            else
            {
               return 0.00164789;
            }
         }
         else
         {
            return -0.01185223;
         }
      }
   }
   else
   {
      if(f[36] <= 0.06213041)
      {
         if(f[7] <= 0.39757188)
         {
            if(f[7] <= -2.55772800)
            {
               return 0.01141444;
            }
            else
            {
               return -0.00738535;
            }
         }
         else
         {
            if(f[9] <= 66.44144662)
            {
               return 0.00727223;
            }
            else
            {
               return -0.01763925;
            }
         }
      }
      else
      {
         if(f[34] <= 1.99645929)
         {
            return -0.01193895;
         }
         else
         {
            return -0.00215970;
         }
      }
   }
}

double AQ_Tree_33(const double &f[])
{
   if(f[10] <= 0.47013028)
   {
      if(f[23] <= 0.66003457)
      {
         if(f[27] <= 0.22954132)
         {
            return -0.00217777;
         }
         else
         {
            return -0.01583411;
         }
      }
      else
      {
         if(f[10] <= 0.19089946)
         {
            if(f[18] <= 0.12111787)
            {
               return 0.00277794;
            }
            else
            {
               return -0.00271378;
            }
         }
         else
         {
            if(f[9] <= 38.21846656)
            {
               return -0.01031978;
            }
            else
            {
               return 0.00973091;
            }
         }
      }
   }
   else
   {
      if(f[11] <= 0.00000000)
      {
         if(f[18] <= -0.08759311)
         {
            return -0.00963247;
         }
         else
         {
            return 0.00203141;
         }
      }
      else
      {
         if(f[15] <= -1.40952124)
         {
            if(f[21] <= -0.22853577)
            {
               return 0.00176514;
            }
            else
            {
               return 0.02323378;
            }
         }
         else
         {
            if(f[15] <= 1.23279198)
            {
               return -0.00121281;
            }
            else
            {
               return 0.00643234;
            }
         }
      }
   }
}

double AQ_Tree_34(const double &f[])
{
   if(f[13] <= 0.50667113)
   {
      if(f[32] <= 1.75507630)
      {
         if(f[36] <= 0.09005822)
         {
            if(f[10] <= 1.09899867)
            {
               return 0.00114960;
            }
            else
            {
               return -0.01036420;
            }
         }
         else
         {
            if(f[10] <= 0.28732018)
            {
               return -0.01116693;
            }
            else
            {
               return 0.00401377;
            }
         }
      }
      else
      {
         return -0.00786430;
      }
   }
   else
   {
      if(f[13] <= 2.68985174)
      {
         if(f[13] <= 0.91910196)
         {
            if(f[38] <= -0.22695468)
            {
               return 0.01580078;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[9] <= 37.53284713)
            {
               return -0.00200843;
            }
            else
            {
               return 0.00424299;
            }
         }
      }
      else
      {
         if(f[7] <= 2.06748549)
         {
            if(f[16] <= 4.32692624)
            {
               return 0.00237033;
            }
            else
            {
               return 0.03273763;
            }
         }
         else
         {
            return -0.00545711;
         }
      }
   }
}

double AQ_Tree_35(const double &f[])
{
   if(f[7] <= 0.86894053)
   {
      if(f[37] <= 0.25881905)
      {
         if(f[10] <= 0.67696049)
         {
            if(f[27] <= 0.54634381)
            {
               return -0.00309285;
            }
            else
            {
               return -0.01243636;
            }
         }
         else
         {
            if(f[10] <= 0.93147456)
            {
               return 0.01314613;
            }
            else
            {
               return -0.00086336;
            }
         }
      }
      else
      {
         if(f[12] <= 22.13173355)
         {
            if(f[10] <= 0.31998888)
            {
               return -0.00949688;
            }
            else
            {
               return 0.00729296;
            }
         }
         else
         {
            if(f[23] <= 0.96386185)
            {
               return 0.00667352;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.80687107)
      {
         if(f[13] <= -1.03021042)
         {
            return -0.00430032;
         }
         else
         {
            if(f[9] <= 65.76934710)
            {
               return 0.01407019;
            }
            else
            {
               return -0.00291483;
            }
         }
      }
      else
      {
         return 0.00100131;
      }
   }
}

double AQ_Tree_36(const double &f[])
{
   if(f[7] <= -0.41497762)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[9] <= 18.39029615)
         {
            if(f[24] <= 0.87694165)
            {
               return -0.00243333;
            }
            else
            {
               return 0.01901032;
            }
         }
         else
         {
            if(f[9] <= 21.08077652)
            {
               return -0.02025578;
            }
            else
            {
               return -0.00010337;
            }
         }
      }
      else
      {
         if(f[28] <= 3.34428985)
         {
            if(f[37] <= 0.97335555)
            {
               return -0.01321003;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00147570;
         }
      }
   }
   else
   {
      if(f[27] <= 0.67948977)
      {
         if(f[6] <= 40.10154935)
         {
            if(f[15] <= -1.40952124)
            {
               return 0.00812165;
            }
            else
            {
               return -0.00016552;
            }
         }
         else
         {
            if(f[9] <= 27.50234534)
            {
               return -0.00354504;
            }
            else
            {
               return 0.01103954;
            }
         }
      }
      else
      {
         return -0.00531119;
      }
   }
}

double AQ_Tree_37(const double &f[])
{
   if(f[13] <= 2.54694119)
   {
      if(f[27] <= 0.67483016)
      {
         if(f[7] <= -0.31317642)
         {
            if(f[37] <= -0.00000000)
            {
               return -0.00495676;
            }
            else
            {
               return 0.00037229;
            }
         }
         else
         {
            if(f[9] <= 47.28351632)
            {
               return 0.00063460;
            }
            else
            {
               return 0.00722657;
            }
         }
      }
      else
      {
         if(f[14] <= 1.50262450)
         {
            if(f[4] <= 4.50000000)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01005802;
            }
         }
         else
         {
            if(f[10] <= 0.42023343)
            {
               return -0.00317918;
            }
            else
            {
               return 0.01280217;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.90545989)
      {
         if(f[12] <= 58.02596662)
         {
            return 0.00162408;
         }
         else
         {
            return 0.02494761;
         }
      }
      else
      {
         if(f[9] <= 64.57021734)
         {
            return 0.00077555;
         }
         else
         {
            return -0.01367695;
         }
      }
   }
}

double AQ_Tree_38(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[37] <= -0.68322630)
      {
         if(f[16] <= -7.99865191)
         {
            return -0.02041150;
         }
         else
         {
            if(f[19] <= 0.06066225)
            {
               return 0.00079913;
            }
            else
            {
               return -0.01060167;
            }
         }
      }
      else
      {
         if(f[13] <= -2.72601817)
         {
            return -0.01374493;
         }
         else
         {
            if(f[13] <= -2.18241500)
            {
               return 0.00830575;
            }
            else
            {
               return -0.00109048;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.52778512)
      {
         if(f[34] <= 0.97321575)
         {
            return 0.00145625;
         }
         else
         {
            return 0.01550760;
         }
      }
      else
      {
         if(f[16] <= 9.00373820)
         {
            if(f[13] <= 2.61565340)
            {
               return -0.00144458;
            }
            else
            {
               return 0.01267943;
            }
         }
         else
         {
            if(f[14] <= 2.11673729)
            {
               return 0.01759105;
            }
            else
            {
               return -0.00188685;
            }
         }
      }
   }
}

double AQ_Tree_39(const double &f[])
{
   if(f[16] <= -7.99865191)
   {
      if(f[7] <= -2.14814391)
      {
         if(f[6] <= 46.00628087)
         {
            return -0.00753646;
         }
         else
         {
            if(f[20] <= 27.98557696)
            {
               return -0.00158578;
            }
            else
            {
               return 0.01541853;
            }
         }
      }
      else
      {
         return -0.01201589;
      }
   }
   else
   {
      if(f[36] <= 0.05610267)
      {
         if(f[35] <= 1.46428718)
         {
            if(f[7] <= -0.28287161)
            {
               return -0.00559478;
            }
            else
            {
               return 0.00074387;
            }
         }
         else
         {
            if(f[31] <= -0.48291892)
            {
               return -0.00612531;
            }
            else
            {
               return 0.00539853;
            }
         }
      }
      else
      {
         if(f[6] <= 26.30506645)
         {
            if(f[16] <= 6.44684897)
            {
               return 0.00360001;
            }
            else
            {
               return -0.01343130;
            }
         }
         else
         {
            if(f[15] <= -0.43417037)
            {
               return 0.00114905;
            }
            else
            {
               return -0.00727066;
            }
         }
      }
   }
}

double AQ_Tree_40(const double &f[])
{
   if(f[13] <= 2.61565340)
   {
      if(f[13] <= -0.63214302)
      {
         if(f[13] <= -0.72026804)
         {
            if(f[12] <= 73.37257170)
            {
               return -0.00243851;
            }
            else
            {
               return 0.01817840;
            }
         }
         else
         {
            return -0.02290594;
         }
      }
      else
      {
         if(f[10] <= -1.11269069)
         {
            if(f[37] <= 0.41248606)
            {
               return 0.01571770;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[12] <= 40.92635823)
            {
               return 0.00131916;
            }
            else
            {
               return -0.00294409;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.93044386)
      {
         if(f[22] <= 0.29558740)
         {
            return 0.03190841;
         }
         else
         {
            return 0.00768236;
         }
      }
      else
      {
         if(f[34] <= 0.79481806)
         {
            return 0.00746216;
         }
         else
         {
            return -0.01060402;
         }
      }
   }
}

double AQ_Tree_41(const double &f[])
{
   if(f[7] <= 0.86894053)
   {
      if(f[37] <= 0.25881905)
      {
         if(f[35] <= 1.36787099)
         {
            return -0.00823961;
         }
         else
         {
            if(f[12] <= 35.47079196)
            {
               return -0.00412722;
            }
            else
            {
               return 0.00262860;
            }
         }
      }
      else
      {
         if(f[12] <= 22.13173355)
         {
            if(f[35] <= 1.71121419)
            {
               return 0.00299514;
            }
            else
            {
               return -0.01112469;
            }
         }
         else
         {
            if(f[20] <= 24.72498726)
            {
               return 0.00836498;
            }
            else
            {
               return 0.00008935;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 40.54711289)
      {
         if(f[6] <= 35.42753672)
         {
            if(f[7] <= 1.28782176)
            {
               return 0.00852360;
            }
            else
            {
               return -0.00138897;
            }
         }
         else
         {
            return -0.00754211;
         }
      }
      else
      {
         if(f[7] <= 2.28909368)
         {
            return 0.01521978;
         }
         else
         {
            return -0.00483740;
         }
      }
   }
}

double AQ_Tree_42(const double &f[])
{
   if(f[13] <= 2.54694119)
   {
      if(f[7] <= -0.32328881)
      {
         if(f[37] <= 0.47114435)
         {
            if(f[33] <= 4.40142669)
            {
               return -0.00314387;
            }
            else
            {
               return -0.01520046;
            }
         }
         else
         {
            if(f[23] <= 0.99676233)
            {
               return 0.00901604;
            }
            else
            {
               return -0.00329584;
            }
         }
      }
      else
      {
         if(f[9] <= 50.25952875)
         {
            if(f[7] <= 2.04079135)
            {
               return 0.00119913;
            }
            else
            {
               return -0.00851756;
            }
         }
         else
         {
            if(f[16] <= 5.28464027)
            {
               return 0.01386814;
            }
            else
            {
               return 0.00109715;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 61.02563165)
      {
         if(f[35] <= 1.20635859)
         {
            return 0.00000000;
         }
         else
         {
            if(f[16] <= 2.36380727)
            {
               return 0.00327687;
            }
            else
            {
               return 0.02314790;
            }
         }
      }
      else
      {
         return -0.00877472;
      }
   }
}

double AQ_Tree_43(const double &f[])
{
   if(f[12] <= 35.14599313)
   {
      if(f[6] <= 24.22130000)
      {
         if(f[31] <= 1.22034896)
         {
            if(f[31] <= -0.36258598)
            {
               return 0.00799099;
            }
            else
            {
               return -0.00307667;
            }
         }
         else
         {
            return 0.00819445;
         }
      }
      else
      {
         if(f[19] <= 0.03457901)
         {
            if(f[9] <= 23.11685932)
            {
               return -0.00892127;
            }
            else
            {
               return 0.00270604;
            }
         }
         else
         {
            return -0.00568901;
         }
      }
   }
   else
   {
      if(f[16] <= 3.02829071)
      {
         if(f[6] <= 48.90291977)
         {
            return 0.00158475;
         }
         else
         {
            if(f[9] <= 43.55526154)
            {
               return -0.01686069;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[9] <= 59.18788616)
         {
            if(f[23] <= 1.23674827)
            {
               return 0.01135214;
            }
            else
            {
               return -0.00177730;
            }
         }
         else
         {
            return -0.00604897;
         }
      }
   }
}

double AQ_Tree_44(const double &f[])
{
   if(f[13] <= -0.41739710)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[23] <= 0.94857462)
         {
            return 0.01669278;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[36] <= 0.05430303)
         {
            if(f[9] <= 67.14154352)
            {
               return -0.00125502;
            }
            else
            {
               return 0.01835437;
            }
         }
         else
         {
            if(f[7] <= 1.60842852)
            {
               return -0.00811492;
            }
            else
            {
               return 0.00471871;
            }
         }
      }
   }
   else
   {
      if(f[10] <= -1.11269069)
      {
         if(f[15] <= -2.45853768)
         {
            return -0.00295086;
         }
         else
         {
            if(f[36] <= 0.07626415)
            {
               return 0.02090165;
            }
            else
            {
               return -0.00105892;
            }
         }
      }
      else
      {
         if(f[9] <= 65.76934710)
         {
            if(f[13] <= 2.61565340)
            {
               return 0.00130276;
            }
            else
            {
               return 0.01331136;
            }
         }
         else
         {
            return -0.00796915;
         }
      }
   }
}

double AQ_Tree_45(const double &f[])
{
   if(f[33] <= 1.43653133)
   {
      if(f[13] <= -0.31818680)
      {
         if(f[14] <= 0.46813187)
         {
            if(f[30] <= 0.43857826)
            {
               return -0.00172114;
            }
            else
            {
               return 0.00712093;
            }
         }
         else
         {
            if(f[24] <= 1.45601340)
            {
               return -0.00989613;
            }
            else
            {
               return 0.00253982;
            }
         }
      }
      else
      {
         if(f[9] <= 23.89030501)
         {
            if(f[24] <= 1.32275331)
            {
               return -0.00454788;
            }
            else
            {
               return 0.01042976;
            }
         }
         else
         {
            return 0.00504793;
         }
      }
   }
   else
   {
      if(f[14] <= 1.52155559)
      {
         if(f[7] <= -2.19452693)
         {
            if(f[33] <= 4.20852607)
            {
               return 0.01604659;
            }
            else
            {
               return -0.00569344;
            }
         }
         else
         {
            if(f[22] <= 0.59085220)
            {
               return -0.00639004;
            }
            else
            {
               return 0.00566352;
            }
         }
      }
      else
      {
         return 0.00139934;
      }
   }
}

double AQ_Tree_46(const double &f[])
{
   if(f[13] <= 2.72003744)
   {
      if(f[16] <= -8.17138666)
      {
         if(f[33] <= 1.06042744)
         {
            if(f[33] <= 0.63277292)
            {
               return -0.00106290;
            }
            else
            {
               return 0.01603561;
            }
         }
         else
         {
            if(f[10] <= -2.54940411)
            {
               return 0.00304559;
            }
            else
            {
               return -0.01312621;
            }
         }
      }
      else
      {
         if(f[16] <= 11.31588819)
         {
            if(f[18] <= -0.21222426)
            {
               return -0.00394798;
            }
            else
            {
               return 0.00066432;
            }
         }
         else
         {
            if(f[38] <= 0.58216583)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01612465;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.93044386)
      {
         return 0.02404700;
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_Tree_47(const double &f[])
{
   if(f[13] <= -0.61679164)
   {
      if(f[13] <= -0.72026804)
      {
         if(f[9] <= 21.29045574)
         {
            if(f[13] <= -2.35382236)
            {
               return -0.01101153;
            }
            else
            {
               return 0.00747425;
            }
         }
         else
         {
            if(f[22] <= 0.66662103)
            {
               return -0.00438556;
            }
            else
            {
               return 0.01251877;
            }
         }
      }
      else
      {
         return -0.01909378;
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[9] <= 22.52455812)
         {
            if(f[33] <= 0.78541092)
            {
               return 0.00258925;
            }
            else
            {
               return -0.00391428;
            }
         }
         else
         {
            return -0.01121904;
         }
      }
      else
      {
         if(f[6] <= 19.92889237)
         {
            if(f[7] <= -0.17897938)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01517306;
            }
         }
         else
         {
            if(f[13] <= 0.62691085)
            {
               return -0.00040919;
            }
            else
            {
               return 0.00413552;
            }
         }
      }
   }
}

double AQ_Tree_48(const double &f[])
{
   if(f[13] <= 2.68985174)
   {
      if(f[13] <= -2.58273182)
      {
         if(f[9] <= 65.76934710)
         {
            if(f[14] <= -0.92812840)
            {
               return 0.00030029;
            }
            else
            {
               return -0.02057064;
            }
         }
         else
         {
            return 0.01100053;
         }
      }
      else
      {
         if(f[36] <= 0.05430303)
         {
            if(f[31] <= 1.01984984)
            {
               return 0.00021233;
            }
            else
            {
               return 0.00640204;
            }
         }
         else
         {
            if(f[6] <= 26.30506645)
            {
               return 0.00169060;
            }
            else
            {
               return -0.00398961;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.93044386)
      {
         return 0.02444994;
      }
      else
      {
         if(f[34] <= 1.41484032)
         {
            return 0.00469379;
         }
         else
         {
            return -0.00241815;
         }
      }
   }
}

double AQ_Tree_49(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[15] <= 5.02507484)
      {
         if(f[16] <= -10.51823159)
         {
            if(f[14] <= -0.17168190)
            {
               return -0.01642606;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[9] <= 26.15275700)
            {
               return -0.00123290;
            }
            else
            {
               return 0.00184249;
            }
         }
      }
      else
      {
         return 0.01650984;
      }
   }
   else
   {
      if(f[9] <= 27.06852681)
      {
         if(f[31] <= -0.38861993)
         {
            return 0.00000000;
         }
         else
         {
            if(f[31] <= 0.82280150)
            {
               return -0.02308681;
            }
            else
            {
               return -0.00261132;
            }
         }
      }
      else
      {
         if(f[19] <= -0.31542179)
         {
            if(f[10] <= -1.34113978)
            {
               return -0.00337907;
            }
            else
            {
               return 0.01193139;
            }
         }
         else
         {
            if(f[24] <= 1.36403334)
            {
               return -0.01018211;
            }
            else
            {
               return 0.00552924;
            }
         }
      }
   }
}

double AQ_Tree_50(const double &f[])
{
   if(f[7] <= 2.28909368)
   {
      if(f[7] <= 0.86894053)
      {
         if(f[23] <= 0.72950038)
         {
            if(f[7] <= -0.56663056)
            {
               return -0.01087959;
            }
            else
            {
               return -0.00052783;
            }
         }
         else
         {
            if(f[23] <= 0.97292009)
            {
               return 0.00255069;
            }
            else
            {
               return -0.00205775;
            }
         }
      }
      else
      {
         if(f[16] <= 11.74853531)
         {
            if(f[36] <= 0.06026690)
            {
               return 0.00626918;
            }
            else
            {
               return -0.00270376;
            }
         }
         else
         {
            if(f[28] <= 2.46354065)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02762852;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.27450131)
      {
         return 0.00943873;
      }
      else
      {
         if(f[25] <= 0.91766470)
         {
            if(f[29] <= 0.31637568)
            {
               return -0.00255627;
            }
            else
            {
               return -0.01944862;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_Tree_51(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[10] <= 1.17942636)
      {
         if(f[36] <= 0.02239964)
         {
            if(f[13] <= -1.38268997)
            {
               return 0.01603107;
            }
            else
            {
               return -0.00692678;
            }
         }
         else
         {
            if(f[13] <= -0.41739710)
            {
               return -0.00385925;
            }
            else
            {
               return 0.00081751;
            }
         }
      }
      else
      {
         if(f[18] <= 0.13576434)
         {
            if(f[13] <= -0.69869054)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01970881;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[13] <= 0.72767041)
      {
         return 0.01505985;
      }
      else
      {
         if(f[18] <= 0.01960852)
         {
            if(f[15] <= 0.36063050)
            {
               return -0.00026295;
            }
            else
            {
               return 0.00801829;
            }
         }
         else
         {
            if(f[38] <= -0.58216583)
            {
               return -0.00713211;
            }
            else
            {
               return 0.00068730;
            }
         }
      }
   }
}

double AQ_Tree_52(const double &f[])
{
   if(f[7] <= -0.39896918)
   {
      if(f[23] <= 0.72950038)
      {
         if(f[12] <= 26.80310031)
         {
            return -0.01644861;
         }
         else
         {
            return -0.00233078;
         }
      }
      else
      {
         if(f[23] <= 1.00472040)
         {
            if(f[21] <= 0.08596430)
            {
               return -0.00012681;
            }
            else
            {
               return 0.00999534;
            }
         }
         else
         {
            return -0.00442663;
         }
      }
   }
   else
   {
      if(f[36] <= 0.06086361)
      {
         if(f[9] <= 17.07223400)
         {
            if(f[13] <= -0.04386166)
            {
               return 0.00300545;
            }
            else
            {
               return -0.01783325;
            }
         }
         else
         {
            if(f[27] <= 0.70026056)
            {
               return 0.00567000;
            }
            else
            {
               return -0.00332889;
            }
         }
      }
      else
      {
         if(f[20] <= 42.81920153)
         {
            if(f[23] <= 0.76926657)
            {
               return 0.00584013;
            }
            else
            {
               return -0.00311230;
            }
         }
         else
         {
            return -0.01557086;
         }
      }
   }
}

double AQ_Tree_53(const double &f[])
{
   if(f[33] <= 1.68567721)
   {
      if(f[30] <= 0.83608652)
      {
         if(f[6] <= 31.54616933)
         {
            if(f[18] <= 0.20636088)
            {
               return 0.00184568;
            }
            else
            {
               return -0.00747674;
            }
         }
         else
         {
            if(f[21] <= -0.25799032)
            {
               return -0.00229936;
            }
            else
            {
               return 0.00792862;
            }
         }
      }
      else
      {
         if(f[21] <= 0.09640864)
         {
            return -0.01588295;
         }
         else
         {
            if(f[23] <= 1.15360414)
            {
               return 0.00284823;
            }
            else
            {
               return -0.00932150;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -0.20230376)
      {
         return -0.00730581;
      }
      else
      {
         if(f[36] <= 0.06187162)
         {
            if(f[9] <= 66.44144662)
            {
               return 0.00495332;
            }
            else
            {
               return -0.01333500;
            }
         }
         else
         {
            if(f[18] <= 0.34294538)
            {
               return -0.00740231;
            }
            else
            {
               return 0.00805716;
            }
         }
      }
   }
}

double AQ_Tree_54(const double &f[])
{
   if(f[7] <= 0.66293770)
   {
      if(f[37] <= 0.88144907)
      {
         if(f[33] <= 4.40142669)
         {
            if(f[36] <= 0.08955415)
            {
               return -0.00006358;
            }
            else
            {
               return -0.00822688;
            }
         }
         else
         {
            if(f[21] <= 0.12877044)
            {
               return -0.01583520;
            }
            else
            {
               return -0.00143664;
            }
         }
      }
      else
      {
         if(f[20] <= 24.55025022)
         {
            if(f[34] <= 2.39442070)
            {
               return 0.00405793;
            }
            else
            {
               return 0.02837045;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[37] <= 0.72947329)
      {
         if(f[7] <= 2.28909368)
         {
            if(f[13] <= 2.28086981)
            {
               return 0.00436924;
            }
            else
            {
               return 0.01590426;
            }
         }
         else
         {
            return -0.00469603;
         }
      }
      else
      {
         if(f[25] <= 0.55588815)
         {
            return 0.00808690;
         }
         else
         {
            return -0.00618559;
         }
      }
   }
}

double AQ_Tree_55(const double &f[])
{
   if(f[20] <= 49.67721911)
   {
      if(f[16] <= -7.99865191)
      {
         if(f[27] <= 0.52216741)
         {
            if(f[33] <= 1.06042744)
            {
               return 0.00694699;
            }
            else
            {
               return -0.00627807;
            }
         }
         else
         {
            return -0.01843384;
         }
      }
      else
      {
         if(f[15] <= -1.09348678)
         {
            if(f[10] <= 0.54813933)
            {
               return 0.00137503;
            }
            else
            {
               return 0.01274098;
            }
         }
         else
         {
            if(f[15] <= 3.43089745)
            {
               return -0.00043030;
            }
            else
            {
               return 0.00702305;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 36.53388464)
      {
         if(f[25] <= 0.94121112)
         {
            return -0.01560450;
         }
         else
         {
            return 0.00247255;
         }
      }
      else
      {
         if(f[16] <= -2.21986882)
         {
            if(f[10] <= -1.26779979)
            {
               return -0.00030254;
            }
            else
            {
               return 0.01905237;
            }
         }
         else
         {
            return -0.00567618;
         }
      }
   }
}

double AQ_Tree_56(const double &f[])
{
   if(f[18] <= -0.21222426)
   {
      if(f[0] <= 0.72350000)
      {
         return -0.00030549;
      }
      else
      {
         if(f[6] <= 17.70387560)
         {
            return 0.00344151;
         }
         else
         {
            if(f[23] <= 1.16236303)
            {
               return -0.01497787;
            }
            else
            {
               return -0.00091672;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -0.84156959)
      {
         if(f[37] <= 0.09796466)
         {
            if(f[26] <= 0.65999455)
            {
               return -0.01053985;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[23] <= 1.23280854)
            {
               return 0.00286673;
            }
            else
            {
               return -0.00940546;
            }
         }
      }
      else
      {
         if(f[6] <= 40.32170973)
         {
            if(f[6] <= 25.56850971)
            {
               return 0.00306343;
            }
            else
            {
               return -0.00131774;
            }
         }
         else
         {
            if(f[7] <= 2.39059032)
            {
               return 0.00978357;
            }
            else
            {
               return -0.00412524;
            }
         }
      }
   }
}

double AQ_Tree_57(const double &f[])
{
   if(f[16] <= -7.99865191)
   {
      if(f[20] <= 29.89894461)
      {
         return -0.01515400;
      }
      else
      {
         if(f[33] <= 4.20852607)
         {
            if(f[18] <= 0.01505856)
            {
               return 0.01451677;
            }
            else
            {
               return -0.00008247;
            }
         }
         else
         {
            return -0.00941098;
         }
      }
   }
   else
   {
      if(f[20] <= 49.12487442)
      {
         if(f[26] <= 0.89420720)
         {
            if(f[14] <= 1.61079459)
            {
               return 0.00124435;
            }
            else
            {
               return 0.00868074;
            }
         }
         else
         {
            if(f[26] <= 0.95471947)
            {
               return -0.01176673;
            }
            else
            {
               return -0.00099954;
            }
         }
      }
      else
      {
         if(f[22] <= 0.67754369)
         {
            if(f[16] <= -2.21986882)
            {
               return -0.00050957;
            }
            else
            {
               return -0.01467689;
            }
         }
         else
         {
            if(f[34] <= 2.91371708)
            {
               return 0.01583062;
            }
            else
            {
               return -0.00344276;
            }
         }
      }
   }
}

double AQ_Tree_58(const double &f[])
{
   if(f[13] <= 2.64696899)
   {
      if(f[13] <= 0.62691085)
      {
         if(f[7] <= 2.58543113)
         {
            if(f[12] <= 30.93211161)
            {
               return -0.00277447;
            }
            else
            {
               return 0.00175604;
            }
         }
         else
         {
            return -0.01985939;
         }
      }
      else
      {
         if(f[24] <= 0.92590603)
         {
            if(f[12] <= 49.29462752)
            {
               return 0.00733884;
            }
            else
            {
               return -0.00247311;
            }
         }
         else
         {
            if(f[36] <= 0.08117824)
            {
               return -0.00228566;
            }
            else
            {
               return 0.00840550;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.93044386)
      {
         if(f[32] <= 1.29436981)
         {
            return 0.02702259;
         }
         else
         {
            return 0.00470246;
         }
      }
      else
      {
         if(f[25] <= 0.81589744)
         {
            return 0.00645935;
         }
         else
         {
            return -0.00778780;
         }
      }
   }
}

double AQ_Tree_59(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 15.45262406)
      {
         if(f[24] <= 1.10414276)
         {
            return 0.00065308;
         }
         else
         {
            return 0.01716165;
         }
      }
      else
      {
         if(f[18] <= 0.19559339)
         {
            if(f[22] <= 0.19332796)
            {
               return 0.00258534;
            }
            else
            {
               return -0.00320891;
            }
         }
         else
         {
            if(f[38] <= -0.06540313)
            {
               return -0.00929520;
            }
            else
            {
               return -0.00136385;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.72767041)
      {
         if(f[12] <= 22.85248055)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02100059;
         }
      }
      else
      {
         if(f[18] <= 0.01960852)
         {
            if(f[6] <= 48.45312363)
            {
               return 0.00550308;
            }
            else
            {
               return -0.00315587;
            }
         }
         else
         {
            if(f[18] <= 0.07097172)
            {
               return -0.00942087;
            }
            else
            {
               return 0.00018060;
            }
         }
      }
   }
}

double AQ_Tree_60(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[16] <= 6.44684897)
      {
         if(f[10] <= 1.41183723)
         {
            if(f[7] <= 0.12470959)
            {
               return -0.00167973;
            }
            else
            {
               return 0.00363631;
            }
         }
         else
         {
            return -0.01758153;
         }
      }
      else
      {
         if(f[9] <= 36.53388464)
         {
            return -0.01534016;
         }
         else
         {
            return -0.00042685;
         }
      }
   }
   else
   {
      if(f[37] <= -0.52778512)
      {
         if(f[10] <= 1.99173423)
         {
            if(f[9] <= 21.67832654)
            {
               return -0.00087657;
            }
            else
            {
               return 0.01415694;
            }
         }
         else
         {
            return -0.00225757;
         }
      }
      else
      {
         if(f[33] <= 0.58270508)
         {
            if(f[21] <= -0.00869927)
            {
               return 0.01185837;
            }
            else
            {
               return 0.00119472;
            }
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return -0.00020610;
            }
            else
            {
               return -0.01741156;
            }
         }
      }
   }
}

double AQ_Tree_61(const double &f[])
{
   if(f[7] <= -0.39896918)
   {
      if(f[7] <= -2.14814391)
      {
         if(f[36] <= 0.04806166)
         {
            if(f[6] <= 57.84732201)
            {
               return 0.01870831;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00159160;
         }
      }
      else
      {
         if(f[6] <= 42.30941488)
         {
            if(f[24] <= 0.71477917)
            {
               return -0.00860629;
            }
            else
            {
               return -0.00003837;
            }
         }
         else
         {
            return -0.01057816;
         }
      }
   }
   else
   {
      if(f[20] <= 50.71390621)
      {
         if(f[6] <= 40.10154935)
         {
            if(f[16] <= 0.46878009)
            {
               return 0.00528174;
            }
            else
            {
               return -0.00008154;
            }
         }
         else
         {
            if(f[7] <= 2.28909368)
            {
               return 0.01009592;
            }
            else
            {
               return -0.00282500;
            }
         }
      }
      else
      {
         if(f[34] <= 2.39442070)
         {
            return -0.01551233;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_Tree_62(const double &f[])
{
   if(f[36] <= 0.05610267)
   {
      if(f[35] <= 1.32994090)
      {
         return -0.00241960;
      }
      else
      {
         if(f[7] <= 0.11147289)
         {
            if(f[33] <= 4.75408165)
            {
               return 0.00215880;
            }
            else
            {
               return -0.00968954;
            }
         }
         else
         {
            if(f[6] <= 43.37198201)
            {
               return 0.00473677;
            }
            else
            {
               return 0.01407992;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 0.09746425)
      {
         if(f[18] <= 0.11666222)
         {
            return 0.00353820;
         }
         else
         {
            if(f[13] <= -0.49184557)
            {
               return -0.01195365;
            }
            else
            {
               return 0.00106682;
            }
         }
      }
      else
      {
         if(f[6] <= 24.61068926)
         {
            if(f[12] <= 18.53745214)
            {
               return 0.01674321;
            }
            else
            {
               return -0.00091234;
            }
         }
         else
         {
            if(f[12] <= 30.80184881)
            {
               return -0.01180995;
            }
            else
            {
               return -0.00184884;
            }
         }
      }
   }
}

double AQ_Tree_63(const double &f[])
{
   if(f[31] <= 1.16004536)
   {
      if(f[6] <= 31.27687629)
      {
         if(f[36] <= 0.03324231)
         {
            if(f[13] <= 1.36338339)
            {
               return 0.00617850;
            }
            else
            {
               return -0.00651173;
            }
         }
         else
         {
            if(f[10] <= 0.47013028)
            {
               return -0.00594379;
            }
            else
            {
               return -0.00033749;
            }
         }
      }
      else
      {
         if(f[9] <= 16.88373209)
         {
            return -0.02148727;
         }
         else
         {
            if(f[0] <= 0.70650000)
            {
               return -0.00174173;
            }
            else
            {
               return 0.00327632;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 21.00533828)
      {
         if(f[13] <= -0.51644608)
         {
            return 0.00000000;
         }
         else
         {
            if(f[36] <= 0.04454060)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01937411;
            }
         }
      }
      else
      {
         if(f[36] <= 0.06242128)
         {
            return 0.00287102;
         }
         else
         {
            return -0.00403361;
         }
      }
   }
}

double AQ_Tree_64(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[10] <= -0.00825232)
      {
         if(f[9] <= 18.31033523)
         {
            return 0.00980415;
         }
         else
         {
            if(f[15] <= 0.22910327)
            {
               return 0.00204357;
            }
            else
            {
               return -0.00393896;
            }
         }
      }
      else
      {
         if(f[12] <= 29.21473825)
         {
            if(f[12] <= 23.57803944)
            {
               return -0.00365681;
            }
            else
            {
               return -0.01441180;
            }
         }
         else
         {
            if(f[9] <= 20.18774449)
            {
               return 0.02208176;
            }
            else
            {
               return -0.00083962;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.29045574)
      {
         if(f[18] <= -0.14863752)
         {
            return 0.00706569;
         }
         else
         {
            return -0.00888308;
         }
      }
      else
      {
         if(f[24] <= 0.92590603)
         {
            return 0.00705869;
         }
         else
         {
            if(f[36] <= 0.07863843)
            {
               return -0.00164204;
            }
            else
            {
               return 0.01156825;
            }
         }
      }
   }
}

double AQ_Tree_65(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[37] <= -0.63405362)
      {
         if(f[34] <= 0.98291508)
         {
            if(f[21] <= -0.12141461)
            {
               return -0.01222998;
            }
            else
            {
               return 0.00192866;
            }
         }
         else
         {
            return -0.01124415;
         }
      }
      else
      {
         if(f[16] <= 6.96226126)
         {
            if(f[18] <= 0.19559339)
            {
               return 0.00207997;
            }
            else
            {
               return -0.00328706;
            }
         }
         else
         {
            if(f[13] <= -0.56335158)
            {
               return 0.00145129;
            }
            else
            {
               return -0.01720861;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.75479854)
      {
         return 0.01518355;
      }
      else
      {
         if(f[37] <= -0.47114435)
         {
            if(f[34] <= 0.98291508)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01421952;
            }
         }
         else
         {
            if(f[33] <= 0.71794785)
            {
               return 0.00399246;
            }
            else
            {
               return -0.00230050;
            }
         }
      }
   }
}

double AQ_Tree_66(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[21] <= 0.05190723)
      {
         if(f[33] <= 1.98171257)
         {
            if(f[15] <= -1.06558828)
            {
               return 0.00337632;
            }
            else
            {
               return -0.00208327;
            }
         }
         else
         {
            if(f[27] <= 0.66580605)
            {
               return -0.00335966;
            }
            else
            {
               return -0.01605727;
            }
         }
      }
      else
      {
         if(f[13] <= 2.68985174)
         {
            if(f[23] <= 1.15022818)
            {
               return 0.00300467;
            }
            else
            {
               return -0.00283342;
            }
         }
         else
         {
            return 0.01594566;
         }
      }
   }
   else
   {
      if(f[9] <= 36.53388464)
      {
         if(f[31] <= 1.37919247)
         {
            if(f[13] <= 1.26335190)
            {
               return -0.01812459;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00202489;
         }
      }
      else
      {
         if(f[19] <= -0.40997480)
         {
            return 0.01568113;
         }
         else
         {
            return -0.00209861;
         }
      }
   }
}

double AQ_Tree_67(const double &f[])
{
   if(f[16] <= 11.74853531)
   {
      if(f[18] <= -0.21222426)
      {
         if(f[23] <= 1.18238842)
         {
            if(f[9] <= 18.39029615)
            {
               return 0.00355473;
            }
            else
            {
               return -0.00785271;
            }
         }
         else
         {
            if(f[26] <= 0.63037605)
            {
               return 0.00740198;
            }
            else
            {
               return -0.00417289;
            }
         }
      }
      else
      {
         if(f[31] <= 2.52599097)
         {
            if(f[23] <= 0.55440253)
            {
               return -0.00532743;
            }
            else
            {
               return 0.00140855;
            }
         }
         else
         {
            if(f[0] <= 0.75950000)
            {
               return -0.01264735;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 38.84498066)
      {
         if(f[31] <= 0.91396108)
         {
            return 0.02599210;
         }
         else
         {
            return 0.00032227;
         }
      }
      else
      {
         return -0.00198490;
      }
   }
}

double AQ_Tree_68(const double &f[])
{
   if(f[10] <= -1.52130332)
   {
      if(f[7] <= -0.87415838)
      {
         if(f[38] <= 0.06540313)
         {
            if(f[23] <= 0.99129899)
            {
               return 0.01673987;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00337073;
         }
      }
      else
      {
         if(f[12] <= 55.22938539)
         {
            if(f[35] <= 1.30276424)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02551484;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[10] <= -1.22026029)
      {
         if(f[12] <= 29.93115556)
         {
            return 0.00004977;
         }
         else
         {
            return -0.01597277;
         }
      }
      else
      {
         if(f[12] <= 58.48787269)
         {
            if(f[19] <= 0.23033082)
            {
               return 0.00079338;
            }
            else
            {
               return -0.00355088;
            }
         }
         else
         {
            if(f[10] <= 1.90545989)
            {
               return 0.01323389;
            }
            else
            {
               return -0.00256192;
            }
         }
      }
   }
}

double AQ_Tree_69(const double &f[])
{
   if(f[27] <= 0.67483016)
   {
      if(f[31] <= 2.86820322)
      {
         if(f[9] <= 27.26917504)
         {
            if(f[30] <= 0.87027865)
            {
               return 0.00071508;
            }
            else
            {
               return -0.00579806;
            }
         }
         else
         {
            if(f[21] <= 0.20086053)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00618696;
            }
         }
      }
      else
      {
         if(f[26] <= 2.07149908)
         {
            return -0.01660241;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[36] <= 0.05351580)
      {
         if(f[31] <= 0.00000000)
         {
            return -0.01597857;
         }
         else
         {
            if(f[15] <= -0.85298180)
            {
               return 0.00676086;
            }
            else
            {
               return -0.00608054;
            }
         }
      }
      else
      {
         if(f[0] <= 0.64850000)
         {
            return -0.01527104;
         }
         else
         {
            if(f[12] <= 45.77082913)
            {
               return 0.00008034;
            }
            else
            {
               return 0.01342236;
            }
         }
      }
   }
}

double AQ_Tree_70(const double &f[])
{
   if(f[24] <= 1.15870875)
   {
      if(f[13] <= 0.56335158)
      {
         if(f[6] <= 47.22609540)
         {
            if(f[22] <= 0.18960458)
            {
               return -0.00078004;
            }
            else
            {
               return -0.00634827;
            }
         }
         else
         {
            return 0.00406984;
         }
      }
      else
      {
         if(f[9] <= 21.29045574)
         {
            if(f[15] <= 0.80044891)
            {
               return -0.01511887;
            }
            else
            {
               return 0.00524945;
            }
         }
         else
         {
            if(f[6] <= 46.65419617)
            {
               return 0.00504063;
            }
            else
            {
               return -0.00541112;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 18.39029615)
      {
         return 0.01017298;
      }
      else
      {
         if(f[18] <= 0.18158269)
         {
            if(f[24] <= 1.30879657)
            {
               return 0.00793902;
            }
            else
            {
               return 0.00059626;
            }
         }
         else
         {
            if(f[20] <= 30.76357963)
            {
               return -0.00976384;
            }
            else
            {
               return 0.00208964;
            }
         }
      }
   }
}

double AQ_Tree_71(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[16] <= -10.51823159)
      {
         if(f[15] <= -2.89033457)
         {
            return -0.01645268;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[10] <= -1.47191956)
         {
            if(f[13] <= -0.63214302)
            {
               return 0.00242710;
            }
            else
            {
               return 0.01753342;
            }
         }
         else
         {
            if(f[10] <= -1.20618822)
            {
               return -0.01016467;
            }
            else
            {
               return 0.00042894;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -2.21986882)
      {
         if(f[10] <= 0.00953852)
         {
            if(f[20] <= 56.61992912)
            {
               return -0.01173233;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00578106;
         }
      }
      else
      {
         if(f[32] <= 2.75055027)
         {
            if(f[10] <= -0.09709066)
            {
               return -0.00258695;
            }
            else
            {
               return -0.02036941;
            }
         }
         else
         {
            return 0.00006405;
         }
      }
   }
}

double AQ_Tree_72(const double &f[])
{
   if(f[0] <= 0.87950000)
   {
      if(f[33] <= 0.02253351)
      {
         if(f[6] <= 23.06491722)
         {
            if(f[23] <= 1.04388874)
            {
               return -0.00530563;
            }
            else
            {
               return 0.00446702;
            }
         }
         else
         {
            if(f[36] <= 0.04570981)
            {
               return -0.00236800;
            }
            else
            {
               return -0.02018412;
            }
         }
      }
      else
      {
         if(f[20] <= 49.67721911)
         {
            if(f[20] <= 34.03724661)
            {
               return -0.00015008;
            }
            else
            {
               return 0.00326869;
            }
         }
         else
         {
            if(f[16] <= -10.05248347)
            {
               return 0.01119766;
            }
            else
            {
               return -0.00655956;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 37.35944697)
      {
         if(f[6] <= 23.53445038)
         {
            if(f[29] <= 1.36603650)
            {
               return -0.00287174;
            }
            else
            {
               return 0.00960015;
            }
         }
         else
         {
            return 0.01816025;
         }
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_Tree_73(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[15] <= -3.35866982)
      {
         if(f[16] <= -7.82452591)
         {
            if(f[38] <= -0.03270156)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01730730;
            }
         }
         else
         {
            if(f[6] <= 38.46161287)
            {
               return -0.00501564;
            }
            else
            {
               return 0.01011980;
            }
         }
      }
      else
      {
         if(f[33] <= 0.20664133)
         {
            if(f[32] <= 1.85896303)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01180289;
            }
         }
         else
         {
            if(f[20] <= 46.45401246)
            {
               return 0.00108689;
            }
            else
            {
               return 0.01011489;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -10.05248347)
      {
         return 0.01381407;
      }
      else
      {
         if(f[22] <= 0.52821302)
         {
            if(f[26] <= 1.05574130)
            {
               return -0.01504809;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00146509;
         }
      }
   }
}

double AQ_Tree_74(const double &f[])
{
   if(f[13] <= 2.68985174)
   {
      if(f[22] <= 0.52821302)
      {
         if(f[20] <= 49.12487442)
         {
            if(f[7] <= -0.84156959)
            {
               return -0.00275429;
            }
            else
            {
               return 0.00066718;
            }
         }
         else
         {
            if(f[7] <= -1.39783115)
            {
               return 0.00525837;
            }
            else
            {
               return -0.01290869;
            }
         }
      }
      else
      {
         if(f[18] <= -0.15801697)
         {
            if(f[29] <= -1.69037710)
            {
               return 0.00110911;
            }
            else
            {
               return -0.00760249;
            }
         }
         else
         {
            if(f[28] <= 2.26838109)
            {
               return -0.00083493;
            }
            else
            {
               return 0.01341602;
            }
         }
      }
   }
   else
   {
      if(f[35] <= 1.58723817)
      {
         return -0.00260434;
      }
      else
      {
         if(f[30] <= 0.87717812)
         {
            return 0.01951870;
         }
         else
         {
            return 0.00222626;
         }
      }
   }
}

double AQ_Tree_75(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[12] <= 40.92635823)
      {
         if(f[33] <= 1.98171257)
         {
            return -0.00103401;
         }
         else
         {
            return -0.00679342;
         }
      }
      else
      {
         if(f[12] <= 55.37256798)
         {
            if(f[13] <= -1.96383136)
            {
               return 0.01967585;
            }
            else
            {
               return 0.00023949;
            }
         }
         else
         {
            if(f[12] <= 73.37257170)
            {
               return -0.00533258;
            }
            else
            {
               return 0.02055258;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 0.68360494)
      {
         if(f[12] <= 43.13305973)
         {
            if(f[6] <= 42.80071628)
            {
               return 0.00430129;
            }
            else
            {
               return -0.00880219;
            }
         }
         else
         {
            if(f[20] <= 17.70997226)
            {
               return 0.01043357;
            }
            else
            {
               return -0.00837799;
            }
         }
      }
      else
      {
         if(f[36] <= 0.06056149)
         {
            return 0.00806194;
         }
         else
         {
            return -0.00022869;
         }
      }
   }
}

double AQ_Tree_76(const double &f[])
{
   if(f[26] <= 0.88508312)
   {
      if(f[31] <= 1.20766609)
      {
         if(f[12] <= 64.07065243)
         {
            if(f[37] <= -0.99465189)
            {
               return 0.00828341;
            }
            else
            {
               return -0.00067862;
            }
         }
         else
         {
            if(f[14] <= 0.26771777)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01381212;
            }
         }
      }
      else
      {
         if(f[26] <= 0.56688690)
         {
            if(f[26] <= 0.15711961)
            {
               return 0.01089875;
            }
            else
            {
               return -0.00271266;
            }
         }
         else
         {
            return 0.00940924;
         }
      }
   }
   else
   {
      if(f[9] <= 20.82334431)
      {
         if(f[25] <= 0.94984692)
         {
            if(f[25] <= 0.83096701)
            {
               return 0.01096401;
            }
            else
            {
               return -0.00829631;
            }
         }
         else
         {
            return 0.01353204;
         }
      }
      else
      {
         if(f[9] <= 22.70727447)
         {
            return -0.01452906;
         }
         else
         {
            return -0.00278469;
         }
      }
   }
}

double AQ_Tree_77(const double &f[])
{
   if(f[0] <= 0.87950000)
   {
      if(f[13] <= -2.58273182)
      {
         if(f[10] <= -1.98572393)
         {
            return 0.00735274;
         }
         else
         {
            if(f[17] <= -0.36758427)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02362255;
            }
         }
      }
      else
      {
         if(f[27] <= 0.67483016)
         {
            if(f[37] <= -0.47114435)
            {
               return 0.00269896;
            }
            else
            {
               return -0.00049635;
            }
         }
         else
         {
            if(f[38] <= -0.77259657)
            {
               return 0.00059057;
            }
            else
            {
               return -0.00660578;
            }
         }
      }
   }
   else
   {
      if(f[17] <= 0.29526963)
      {
         if(f[15] <= 0.52977340)
         {
            if(f[25] <= 0.84741540)
            {
               return 0.01277294;
            }
            else
            {
               return -0.00806250;
            }
         }
         else
         {
            if(f[24] <= 1.12974795)
            {
               return 0.00132408;
            }
            else
            {
               return 0.02584909;
            }
         }
      }
      else
      {
         return -0.00391889;
      }
   }
}

double AQ_Tree_78(const double &f[])
{
   if(f[36] <= 0.02493099)
   {
      if(f[31] <= 0.79266970)
      {
         return 0.00818834;
      }
      else
      {
         if(f[27] <= 0.37673856)
         {
            if(f[24] <= 0.94886868)
            {
               return -0.00627354;
            }
            else
            {
               return 0.00882897;
            }
         }
         else
         {
            return -0.01377564;
         }
      }
   }
   else
   {
      if(f[10] <= 0.69558161)
      {
         if(f[36] <= 0.09455946)
         {
            if(f[10] <= 0.00953852)
            {
               return -0.00012432;
            }
            else
            {
               return -0.00453931;
            }
         }
         else
         {
            if(f[12] <= 17.44364510)
            {
               return 0.00517032;
            }
            else
            {
               return -0.00925364;
            }
         }
      }
      else
      {
         if(f[24] <= 0.80368837)
         {
            if(f[38] <= 0.77259657)
            {
               return 0.00879310;
            }
            else
            {
               return -0.00354941;
            }
         }
         else
         {
            if(f[6] <= 20.37396784)
            {
               return 0.00755346;
            }
            else
            {
               return -0.00214370;
            }
         }
      }
   }
}

double AQ_Tree_79(const double &f[])
{
   if(f[6] <= 50.48612528)
   {
      if(f[6] <= 43.98955266)
      {
         if(f[13] <= -0.50914435)
         {
            if(f[13] <= -1.08302915)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00782671;
            }
         }
         else
         {
            if(f[9] <= 23.22948136)
            {
               return -0.00291417;
            }
            else
            {
               return 0.00284930;
            }
         }
      }
      else
      {
         if(f[7] <= -0.43001929)
         {
            if(f[10] <= -1.62357136)
            {
               return 0.01282940;
            }
            else
            {
               return -0.00697748;
            }
         }
         else
         {
            if(f[34] <= 3.84411339)
            {
               return 0.01745028;
            }
            else
            {
               return -0.00056069;
            }
         }
      }
   }
   else
   {
      if(f[27] <= 0.01904597)
      {
         return 0.01108022;
      }
      else
      {
         if(f[7] <= -2.19452693)
         {
            return 0.00277485;
         }
         else
         {
            if(f[38] <= -0.70710678)
            {
               return -0.01748205;
            }
            else
            {
               return -0.00436993;
            }
         }
      }
   }
}

double AQ_Tree_80(const double &f[])
{
   if(f[7] <= -0.33613617)
   {
      if(f[37] <= 0.47114435)
      {
         if(f[10] <= -1.13545571)
         {
            if(f[7] <= -0.89712640)
            {
               return -0.00253614;
            }
            else
            {
               return 0.00975410;
            }
         }
         else
         {
            if(f[17] <= 0.18819606)
            {
               return -0.00382982;
            }
            else
            {
               return -0.01422608;
            }
         }
      }
      else
      {
         if(f[20] <= 25.44841887)
         {
            if(f[12] <= 22.31385493)
            {
               return -0.00561578;
            }
            else
            {
               return 0.01139699;
            }
         }
         else
         {
            if(f[20] <= 31.63218490)
            {
               return -0.00889088;
            }
            else
            {
               return 0.00192650;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 50.71390621)
      {
         if(f[34] <= 0.79481806)
         {
            return 0.00000000;
         }
         else
         {
            if(f[7] <= 2.04079135)
            {
               return 0.00517342;
            }
            else
            {
               return -0.00323535;
            }
         }
      }
      else
      {
         return -0.00733582;
      }
   }
}

double AQ_Tree_81(const double &f[])
{
   if(f[13] <= 2.38970560)
   {
      if(f[7] <= -2.19452693)
      {
         if(f[6] <= 45.71201474)
         {
            return -0.00026715;
         }
         else
         {
            if(f[32] <= 0.62681062)
            {
               return 0.02081619;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[17] <= 0.67353914)
         {
            if(f[7] <= -0.87415838)
            {
               return -0.00455291;
            }
            else
            {
               return -0.00054207;
            }
         }
         else
         {
            if(f[34] <= 3.27117794)
            {
               return 0.01511173;
            }
            else
            {
               return -0.00210919;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.90545989)
      {
         if(f[13] <= 2.57924081)
         {
            if(f[13] <= 2.42108901)
            {
               return 0.01333347;
            }
            else
            {
               return -0.00510788;
            }
         }
         else
         {
            if(f[38] <= -0.52778512)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02978626;
            }
         }
      }
      else
      {
         return -0.00394208;
      }
   }
}

double AQ_Tree_82(const double &f[])
{
   if(f[13] <= -2.72601817)
   {
      return -0.01350133;
   }
   else
   {
      if(f[12] <= 32.64842643)
      {
         if(f[13] <= -0.61679164)
         {
            if(f[13] <= -0.72026804)
            {
               return -0.00336980;
            }
            else
            {
               return -0.01917647;
            }
         }
         else
         {
            if(f[25] <= 0.67601628)
            {
               return 0.00411945;
            }
            else
            {
               return -0.00206584;
            }
         }
      }
      else
      {
         if(f[21] <= 0.13099033)
         {
            if(f[6] <= 49.43887376)
            {
               return 0.00043823;
            }
            else
            {
               return -0.00851539;
            }
         }
         else
         {
            if(f[23] <= 1.17219816)
            {
               return 0.00852346;
            }
            else
            {
               return -0.00414062;
            }
         }
      }
   }
}

double AQ_Tree_83(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[18] <= 0.12111787)
      {
         if(f[29] <= 0.72749178)
         {
            if(f[0] <= 0.69050000)
            {
               return 0.00215422;
            }
            else
            {
               return -0.00549483;
            }
         }
         else
         {
            return 0.00685751;
         }
      }
      else
      {
         if(f[38] <= -0.09796466)
         {
            if(f[17] <= 0.65890667)
            {
               return -0.01368354;
            }
            else
            {
               return 0.00609340;
            }
         }
         else
         {
            if(f[7] <= -0.80479377)
            {
               return -0.00858899;
            }
            else
            {
               return 0.00473054;
            }
         }
      }
   }
   else
   {
      if(f[10] <= -1.11269069)
      {
         if(f[6] <= 22.02272514)
         {
            return 0.02516100;
         }
         else
         {
            return 0.00484739;
         }
      }
      else
      {
         if(f[17] <= -0.22949988)
         {
            if(f[21] <= -0.18622735)
            {
               return 0.00032155;
            }
            else
            {
               return 0.00971039;
            }
         }
         else
         {
            return -0.00029115;
         }
      }
   }
}

double AQ_Tree_84(const double &f[])
{
   if(f[13] <= -2.72601817)
   {
      if(f[7] <= -1.85825756)
      {
         return 0.00000000;
      }
      else
      {
         return -0.02062325;
      }
   }
   else
   {
      if(f[25] <= 0.78943811)
      {
         if(f[32] <= 2.64998544)
         {
            if(f[12] <= 32.64842643)
            {
               return 0.00077021;
            }
            else
            {
               return 0.00483713;
            }
         }
         else
         {
            if(f[12] <= 47.50462952)
            {
               return -0.01299785;
            }
            else
            {
               return 0.00403449;
            }
         }
      }
      else
      {
         if(f[20] <= 50.14344061)
         {
            if(f[20] <= 33.90888225)
            {
               return -0.00203329;
            }
            else
            {
               return 0.00416941;
            }
         }
         else
         {
            if(f[25] <= 0.94121112)
            {
               return -0.01281086;
            }
            else
            {
               return 0.00144568;
            }
         }
      }
   }
}

double AQ_Tree_85(const double &f[])
{
   if(f[34] <= 0.06230786)
   {
      if(f[34] <= 0.00734141)
      {
         if(f[15] <= 0.44751243)
         {
            return 0.00083593;
         }
         else
         {
            return -0.01139206;
         }
      }
      else
      {
         if(f[38] <= -0.93540483)
         {
            if(f[24] <= 1.10986141)
            {
               return 0.00299027;
            }
            else
            {
               return -0.00807233;
            }
         }
         else
         {
            if(f[9] <= 17.34849448)
            {
               return -0.00416379;
            }
            else
            {
               return 0.01216158;
            }
         }
      }
   }
   else
   {
      if(f[22] <= 0.72140268)
      {
         if(f[13] <= -2.72601817)
         {
            if(f[9] <= 58.35223853)
            {
               return -0.02089868;
            }
            else
            {
               return 0.00078625;
            }
         }
         else
         {
            if(f[36] <= 0.06086361)
            {
               return 0.00110134;
            }
            else
            {
               return -0.00168542;
            }
         }
      }
      else
      {
         if(f[34] <= 3.59793117)
         {
            return 0.01716560;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_Tree_86(const double &f[])
{
   if(f[31] <= 2.52599097)
   {
      if(f[13] <= -2.72601817)
      {
         if(f[7] <= -1.88878327)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01955604;
         }
      }
      else
      {
         if(f[36] <= 0.06086361)
         {
            if(f[15] <= 2.62151216)
            {
               return 0.00071400;
            }
            else
            {
               return 0.00735729;
            }
         }
         else
         {
            if(f[10] <= -2.34613260)
            {
               return 0.01395544;
            }
            else
            {
               return -0.00226200;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 0.72542932)
      {
         return 0.00019364;
      }
      else
      {
         if(f[10] <= 0.91431556)
         {
            if(f[20] <= 33.25200208)
            {
               return -0.01868759;
            }
            else
            {
               return -0.00206005;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_Tree_87(const double &f[])
{
   if(f[31] <= 2.86820322)
   {
      if(f[9] <= 50.25952875)
      {
         if(f[7] <= 2.04079135)
         {
            if(f[9] <= 46.10022337)
            {
               return 0.00064894;
            }
            else
            {
               return -0.00685697;
            }
         }
         else
         {
            if(f[9] <= 38.67314777)
            {
               return -0.01579573;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[6] <= 28.51506810)
         {
            if(f[7] <= 1.82253221)
            {
               return 0.00239565;
            }
            else
            {
               return -0.01313046;
            }
         }
         else
         {
            if(f[27] <= 0.69128682)
            {
               return 0.00801992;
            }
            else
            {
               return -0.00414453;
            }
         }
      }
   }
   else
   {
      if(f[22] <= 0.35665122)
      {
         return 0.00000000;
      }
      else
      {
         return -0.01709220;
      }
   }
}

double AQ_Tree_88(const double &f[])
{
   if(f[9] <= 69.57117917)
   {
      if(f[34] <= 0.06230786)
      {
         if(f[12] <= 46.95496622)
         {
            if(f[12] <= 36.28622428)
            {
               return 0.00254024;
            }
            else
            {
               return 0.02503248;
            }
         }
         else
         {
            if(f[38] <= -0.22695468)
            {
               return -0.01527444;
            }
            else
            {
               return 0.00172951;
            }
         }
      }
      else
      {
         if(f[15] <= 3.13020106)
         {
            if(f[19] <= 0.23735789)
            {
               return -0.00013980;
            }
            else
            {
               return -0.00531923;
            }
         }
         else
         {
            if(f[20] <= 49.12487442)
            {
               return 0.00629219;
            }
            else
            {
               return -0.00475946;
            }
         }
      }
   }
   else
   {
      if(f[33] <= 2.84390927)
      {
         if(f[28] <= 2.50347675)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02294672;
         }
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_Tree_89(const double &f[])
{
   if(f[12] <= 32.64842643)
   {
      if(f[13] <= -0.61679164)
      {
         if(f[9] <= 21.29045574)
         {
            if(f[7] <= 0.48127295)
            {
               return -0.00111569;
            }
            else
            {
               return 0.01858443;
            }
         }
         else
         {
            if(f[37] <= -0.25881905)
            {
               return -0.01691179;
            }
            else
            {
               return -0.00281893;
            }
         }
      }
      else
      {
         if(f[13] <= -0.11796871)
         {
            return 0.00455637;
         }
         else
         {
            return -0.00094148;
         }
      }
   }
   else
   {
      if(f[38] <= -0.44228869)
      {
         if(f[13] <= -2.18241500)
         {
            return 0.00760267;
         }
         else
         {
            return -0.00316017;
         }
      }
      else
      {
         if(f[34] <= 4.99838852)
         {
            if(f[7] <= 1.69816784)
            {
               return 0.00387023;
            }
            else
            {
               return 0.01428333;
            }
         }
         else
         {
            if(f[37] <= 0.09796466)
            {
               return 0.00351439;
            }
            else
            {
               return -0.00906975;
            }
         }
      }
   }
}

double AQ_Tree_90(const double &f[])
{
   if(f[9] <= 27.26917504)
   {
      if(f[21] <= 0.24258662)
      {
         if(f[28] <= 2.81284879)
         {
            if(f[21] <= -0.25182776)
            {
               return -0.00443048;
            }
            else
            {
               return 0.00432560;
            }
         }
         else
         {
            if(f[6] <= 38.46161287)
            {
               return -0.00604025;
            }
            else
            {
               return 0.00647613;
            }
         }
      }
      else
      {
         return -0.00864696;
      }
   }
   else
   {
      if(f[21] <= 0.29378984)
      {
         if(f[15] <= -0.33579368)
         {
            if(f[12] <= 51.03305701)
            {
               return 0.00513676;
            }
            else
            {
               return -0.00566131;
            }
         }
         else
         {
            if(f[21] <= 0.08887448)
            {
               return -0.00573413;
            }
            else
            {
               return 0.00095303;
            }
         }
      }
      else
      {
         if(f[12] <= 47.26049864)
         {
            if(f[13] <= -1.47304156)
            {
               return -0.01824832;
            }
            else
            {
               return 0.00488935;
            }
         }
         else
         {
            return 0.01446043;
         }
      }
   }
}

double AQ_Tree_91(const double &f[])
{
   if(f[15] <= -3.35866982)
   {
      if(f[12] <= 22.85248055)
      {
         return 0.00231564;
      }
      else
      {
         if(f[9] <= 43.27527475)
         {
            if(f[22] <= 0.61621949)
            {
               return -0.01662266;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[31] <= -0.23295689)
      {
         if(f[18] <= -0.26567086)
         {
            if(f[27] <= 0.14446505)
            {
               return 0.00881914;
            }
            else
            {
               return -0.00406850;
            }
         }
         else
         {
            if(f[24] <= 0.77404898)
            {
               return -0.00055403;
            }
            else
            {
               return 0.00934581;
            }
         }
      }
      else
      {
         if(f[36] <= 0.06086361)
         {
            if(f[16] <= 5.42924001)
            {
               return -0.00015978;
            }
            else
            {
               return 0.00672950;
            }
         }
         else
         {
            if(f[16] <= -5.75271917)
            {
               return 0.00452248;
            }
            else
            {
               return -0.00385715;
            }
         }
      }
   }
}

double AQ_Tree_92(const double &f[])
{
   if(f[33] <= 1.43653133)
   {
      if(f[33] <= 0.40849858)
      {
         if(f[12] <= 28.91827444)
         {
            return -0.00391401;
         }
         else
         {
            return 0.00196524;
         }
      }
      else
      {
         if(f[12] <= 42.61362205)
         {
            if(f[32] <= -1.46063199)
            {
               return -0.00388261;
            }
            else
            {
               return 0.00613763;
            }
         }
         else
         {
            return -0.00192130;
         }
      }
   }
   else
   {
      if(f[12] <= 47.26049864)
      {
         if(f[34] <= 2.02797489)
         {
            if(f[13] <= -0.63214302)
            {
               return -0.01426935;
            }
            else
            {
               return -0.00322554;
            }
         }
         else
         {
            if(f[20] <= 23.04065678)
            {
               return 0.01241026;
            }
            else
            {
               return -0.00214838;
            }
         }
      }
      else
      {
         if(f[21] <= 0.07642989)
         {
            return -0.00452344;
         }
         else
         {
            if(f[9] <= 24.31672603)
            {
               return -0.00417219;
            }
            else
            {
               return 0.01143297;
            }
         }
      }
   }
}

double AQ_Tree_93(const double &f[])
{
   if(f[15] <= -1.09348678)
   {
      if(f[10] <= 0.69558161)
      {
         if(f[12] <= 15.45262406)
         {
            return 0.01710627;
         }
         else
         {
            if(f[16] <= -3.41564401)
            {
               return -0.00276183;
            }
            else
            {
               return 0.00570796;
            }
         }
      }
      else
      {
         if(f[21] <= -0.22853577)
         {
            return 0.00000000;
         }
         else
         {
            if(f[15] <= -1.34662644)
            {
               return 0.02400983;
            }
            else
            {
               return 0.00001308;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.06187162)
      {
         if(f[28] <= 2.00568305)
         {
            return -0.00561951;
         }
         else
         {
            return 0.00247651;
         }
      }
      else
      {
         if(f[16] <= 0.88430333)
         {
            if(f[13] <= -0.35057087)
            {
               return -0.00507806;
            }
            else
            {
               return 0.00420726;
            }
         }
         else
         {
            if(f[1] <= 0.00000000)
            {
               return 0.00003258;
            }
            else
            {
               return -0.00820136;
            }
         }
      }
   }
}

double AQ_Tree_94(const double &f[])
{
   if(f[36] <= 0.02314634)
   {
      if(f[18] <= 0.19240144)
      {
         if(f[35] <= 1.60508652)
         {
            if(f[9] <= 36.93191565)
            {
               return -0.00550209;
            }
            else
            {
               return 0.00790464;
            }
         }
         else
         {
            return 0.01687612;
         }
      }
      else
      {
         return -0.00621618;
      }
   }
   else
   {
      if(f[7] <= -0.85931369)
      {
         if(f[7] <= -1.24043214)
         {
            if(f[20] <= 24.03652292)
            {
               return 0.00360697;
            }
            else
            {
               return -0.00298208;
            }
         }
         else
         {
            if(f[20] <= 39.96262703)
            {
               return -0.01072340;
            }
            else
            {
               return 0.00112020;
            }
         }
      }
      else
      {
         if(f[10] <= -1.54879528)
         {
            if(f[36] <= 0.04974196)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01629293;
            }
         }
         else
         {
            if(f[10] <= -1.22026029)
            {
               return -0.01279858;
            }
            else
            {
               return 0.00055712;
            }
         }
      }
   }
}

double AQ_Tree_95(const double &f[])
{
   if(f[12] <= 35.47079196)
   {
      if(f[33] <= 1.98171257)
      {
         if(f[33] <= 0.56543030)
         {
            if(f[30] <= 0.84333470)
            {
               return -0.00002833;
            }
            else
            {
               return -0.00791731;
            }
         }
         else
         {
            if(f[20] <= 26.56053669)
            {
               return 0.00817944;
            }
            else
            {
               return 0.00041454;
            }
         }
      }
      else
      {
         if(f[12] <= 29.93115556)
         {
            return -0.00211391;
         }
         else
         {
            return -0.01172687;
         }
      }
   }
   else
   {
      if(f[21] <= 0.13099033)
      {
         if(f[20] <= 19.54184509)
         {
            return 0.00621717;
         }
         else
         {
            if(f[32] <= -2.75551924)
            {
               return 0.00969242;
            }
            else
            {
               return -0.00242387;
            }
         }
      }
      else
      {
         if(f[23] <= 1.17893444)
         {
            return 0.00800648;
         }
         else
         {
            if(f[16] <= 4.38777201)
            {
               return -0.00921969;
            }
            else
            {
               return 0.00462862;
            }
         }
      }
   }
}

double AQ_Tree_96(const double &f[])
{
   if(f[6] <= 50.18819487)
   {
      if(f[6] <= 40.10154935)
      {
         if(f[10] <= 2.57117822)
         {
            return 0.00007407;
         }
         else
         {
            return -0.01340864;
         }
      }
      else
      {
         if(f[12] <= 36.28622428)
         {
            if(f[10] <= -1.20618822)
            {
               return -0.01156136;
            }
            else
            {
               return 0.00306068;
            }
         }
         else
         {
            if(f[33] <= 0.15181016)
            {
               return -0.00527253;
            }
            else
            {
               return 0.01258610;
            }
         }
      }
   }
   else
   {
      if(f[25] <= 0.91023316)
      {
         if(f[10] <= 0.76544931)
         {
            if(f[18] <= 0.12606335)
            {
               return 0.00306391;
            }
            else
            {
               return -0.01248769;
            }
         }
         else
         {
            if(f[10] <= 2.18413799)
            {
               return -0.02090652;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[16] <= 5.03026684)
         {
            return -0.00220070;
         }
         else
         {
            return 0.01354005;
         }
      }
   }
}

double AQ_Tree_97(const double &f[])
{
   if(f[33] <= 1.45643884)
   {
      if(f[31] <= -0.25646578)
      {
         if(f[0] <= 0.70850000)
         {
            return 0.01165885;
         }
         else
         {
            return 0.00268314;
         }
      }
      else
      {
         if(f[31] <= 0.17598773)
         {
            if(f[32] <= 1.88973163)
            {
               return -0.00200377;
            }
            else
            {
               return -0.01682419;
            }
         }
         else
         {
            if(f[33] <= 0.85457718)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00622168;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.52572189)
      {
         if(f[16] <= 4.96694855)
         {
            if(f[13] <= -1.65632924)
            {
               return 0.00321230;
            }
            else
            {
               return -0.00532051;
            }
         }
         else
         {
            if(f[36] <= 0.06152156)
            {
               return 0.00753314;
            }
            else
            {
               return -0.00329001;
            }
         }
      }
      else
      {
         if(f[30] <= 0.65636440)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01877500;
         }
      }
   }
}

double AQ_Tree_98(const double &f[])
{
   if(f[9] <= 36.93191565)
   {
      if(f[30] <= 0.08948848)
      {
         return -0.00981557;
      }
      else
      {
         if(f[33] <= 0.37249445)
         {
            if(f[12] <= 15.45262406)
            {
               return 0.01035647;
            }
            else
            {
               return -0.00420845;
            }
         }
         else
         {
            if(f[33] <= 1.43653133)
            {
               return 0.00320403;
            }
            else
            {
               return -0.00241172;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.27450131)
      {
         if(f[21] <= -0.17250125)
         {
            if(f[32] <= -2.19810099)
            {
               return 0.01237596;
            }
            else
            {
               return -0.00042767;
            }
         }
         else
         {
            return 0.01887793;
         }
      }
      else
      {
         if(f[34] <= 0.19008708)
         {
            if(f[0] <= 0.66450000)
            {
               return -0.00412286;
            }
            else
            {
               return 0.01068637;
            }
         }
         else
         {
            if(f[21] <= -0.05644204)
            {
               return -0.00792977;
            }
            else
            {
               return 0.00053535;
            }
         }
      }
   }
}

double AQ_Tree_99(const double &f[])
{
   if(f[27] <= 0.67948977)
   {
      if(f[7] <= 0.83647514)
      {
         if(f[10] <= 1.69983156)
         {
            if(f[10] <= 1.16658667)
            {
               return -0.00061630;
            }
            else
            {
               return 0.00719321;
            }
         }
         else
         {
            if(f[31] <= 0.01911476)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01669226;
            }
         }
      }
      else
      {
         if(f[7] <= 2.20564594)
         {
            if(f[6] <= 41.26494586)
            {
               return 0.00075385;
            }
            else
            {
               return 0.01449685;
            }
         }
         else
         {
            if(f[30] <= 0.34427494)
            {
               return 0.00912755;
            }
            else
            {
               return -0.00816789;
            }
         }
      }
   }
   else
   {
      if(f[4] <= 2.50000000)
      {
         return 0.00443003;
      }
      else
      {
         if(f[12] <= 17.61865302)
         {
            return 0.00593311;
         }
         else
         {
            if(f[12] <= 45.77082913)
            {
               return -0.01010550;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_Tree_100(const double &f[])
{
   if(f[33] <= 1.68567721)
   {
      if(f[23] <= 1.56629160)
      {
         if(f[33] <= 0.85457718)
         {
            if(f[20] <= 15.35741515)
            {
               return 0.00702133;
            }
            else
            {
               return -0.00179968;
            }
         }
         else
         {
            if(f[24] <= 1.21379151)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01095260;
            }
         }
      }
      else
      {
         return 0.01326278;
      }
   }
   else
   {
      if(f[7] <= -0.20230376)
      {
         if(f[28] <= 2.50347675)
         {
            if(f[29] <= -1.24016821)
            {
               return -0.00127160;
            }
            else
            {
               return -0.01353859;
            }
         }
         else
         {
            if(f[7] <= -0.85931369)
            {
               return -0.00502941;
            }
            else
            {
               return 0.00320605;
            }
         }
      }
      else
      {
         if(f[37] <= -0.98611507)
         {
            return 0.01637114;
         }
         else
         {
            if(f[31] <= 0.98962039)
            {
               return -0.00440682;
            }
            else
            {
               return 0.00463946;
            }
         }
      }
   }
}

double AQ_Tree_101(const double &f[])
{
   if(f[13] <= 2.72003744)
   {
      if(f[12] <= 15.45262406)
      {
         if(f[13] <= 0.42295496)
         {
            if(f[28] <= 2.90336271)
            {
               return 0.01993517;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[5] <= 0.00000000)
            {
               return 0.00348198;
            }
            else
            {
               return -0.01253388;
            }
         }
      }
      else
      {
         if(f[0] <= 0.87950000)
         {
            if(f[0] <= 0.76550000)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00363377;
            }
         }
         else
         {
            if(f[20] <= 27.42694549)
            {
               return 0.01031586;
            }
            else
            {
               return -0.00208637;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 57.45244077)
      {
         if(f[34] <= 1.64854905)
         {
            return 0.02389319;
         }
         else
         {
            return 0.00172601;
         }
      }
      else
      {
         return -0.00196823;
      }
   }
}

double AQ_Tree_102(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[15] <= -3.35866982)
      {
         if(f[38] <= -0.84874751)
         {
            return 0.00299516;
         }
         else
         {
            if(f[7] <= -0.80479377)
            {
               return -0.01874644;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[13] <= -0.63214302)
         {
            if(f[13] <= -0.72026804)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02402552;
            }
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.00229287;
            }
            else
            {
               return -0.00525959;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 37.53284713)
      {
         if(f[35] <= 1.70605879)
         {
            if(f[36] <= 0.06934212)
            {
               return -0.01575974;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[7] <= 1.33896363)
         {
            return 0.00499147;
         }
         else
         {
            return -0.00727109;
         }
      }
   }
}

double AQ_Tree_103(const double &f[])
{
   if(f[7] <= 0.77413121)
   {
      if(f[16] <= -1.83489092)
      {
         if(f[36] <= 0.04153132)
         {
            if(f[19] <= 0.06066225)
            {
               return 0.00146832;
            }
            else
            {
               return 0.01684009;
            }
         }
         else
         {
            if(f[13] <= 2.38970560)
            {
               return -0.00197394;
            }
            else
            {
               return 0.02012421;
            }
         }
      }
      else
      {
         if(f[10] <= -0.18288994)
         {
            if(f[9] <= 25.44083442)
            {
               return 0.00475716;
            }
            else
            {
               return -0.00351395;
            }
         }
         else
         {
            if(f[36] <= 0.07082243)
            {
               return -0.00856623;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.91037614)
      {
         if(f[10] <= 1.90545989)
         {
            return 0.01501076;
         }
         else
         {
            return -0.00547342;
         }
      }
      else
      {
         if(f[13] <= -0.16483505)
         {
            return -0.00377556;
         }
         else
         {
            return 0.00228796;
         }
      }
   }
}

double AQ_Tree_104(const double &f[])
{
   if(f[33] <= 1.43653133)
   {
      if(f[26] <= 0.33930556)
      {
         if(f[15] <= -0.33579368)
         {
            if(f[18] <= -0.28111084)
            {
               return -0.00117889;
            }
            else
            {
               return 0.00915635;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         return -0.00018585;
      }
   }
   else
   {
      if(f[12] <= 46.55897038)
      {
         if(f[37] <= -0.25881905)
         {
            if(f[13] <= -0.90658901)
            {
               return -0.00975671;
            }
            else
            {
               return 0.00223171;
            }
         }
         else
         {
            if(f[31] <= 1.58067111)
            {
               return -0.00697622;
            }
            else
            {
               return 0.00172140;
            }
         }
      }
      else
      {
         if(f[21] <= 0.12877044)
         {
            if(f[27] <= 0.64287210)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01520969;
            }
         }
         else
         {
            if(f[37] <= 0.16280826)
            {
               return 0.00160886;
            }
            else
            {
               return 0.01600114;
            }
         }
      }
   }
}

double AQ_Tree_105(const double &f[])
{
   if(f[25] <= 0.58438025)
   {
      if(f[28] <= 2.60034734)
      {
         if(f[1] <= 0.00000000)
         {
            return 0.01871598;
         }
         else
         {
            if(f[17] <= -0.03581768)
            {
               return -0.00020710;
            }
            else
            {
               return 0.00800610;
            }
         }
      }
      else
      {
         if(f[10] <= -0.32972829)
         {
            return -0.00532468;
         }
         else
         {
            return 0.00262504;
         }
      }
   }
   else
   {
      if(f[34] <= 0.06230786)
      {
         if(f[12] <= 46.33575651)
         {
            if(f[12] <= 35.88645144)
            {
               return 0.00102149;
            }
            else
            {
               return 0.02315706;
            }
         }
         else
         {
            return -0.00281108;
         }
      }
      else
      {
         if(f[17] <= 0.67353914)
         {
            if(f[30] <= 0.87717812)
            {
               return -0.00063868;
            }
            else
            {
               return -0.00483774;
            }
         }
         else
         {
            if(f[25] <= 0.76354129)
            {
               return -0.00480019;
            }
            else
            {
               return 0.00978417;
            }
         }
      }
   }
}

double AQ_Tree_106(const double &f[])
{
   if(f[10] <= 1.99173423)
   {
      if(f[33] <= 1.75215348)
      {
         if(f[23] <= 1.39956061)
         {
            if(f[22] <= 0.52821302)
            {
               return 0.00027062;
            }
            else
            {
               return 0.00708225;
            }
         }
         else
         {
            if(f[18] <= 0.20636088)
            {
               return 0.01156379;
            }
            else
            {
               return -0.00591761;
            }
         }
      }
      else
      {
         if(f[30] <= 0.08294326)
         {
            return -0.01282557;
         }
         else
         {
            if(f[30] <= 0.11958306)
            {
               return 0.01679443;
            }
            else
            {
               return -0.00162585;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 3.43089745)
      {
         if(f[27] <= 0.10158035)
         {
            if(f[6] <= 28.18373253)
            {
               return -0.00650584;
            }
            else
            {
               return 0.00696639;
            }
         }
         else
         {
            if(f[23] <= 0.79661557)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01441104;
            }
         }
      }
      else
      {
         return 0.00685539;
      }
   }
}

double AQ_Tree_107(const double &f[])
{
   if(f[25] <= 0.76944739)
   {
      if(f[32] <= 2.96491989)
      {
         if(f[36] <= 0.05488905)
         {
            if(f[25] <= 0.74651289)
            {
               return 0.00284917;
            }
            else
            {
               return 0.01393611;
            }
         }
         else
         {
            if(f[15] <= 2.77764177)
            {
               return 0.00091205;
            }
            else
            {
               return -0.00975752;
            }
         }
      }
      else
      {
         return -0.00969083;
      }
   }
   else
   {
      if(f[21] <= 0.26856089)
      {
         if(f[18] <= 0.11443237)
         {
            if(f[36] <= 0.02821912)
            {
               return 0.00503843;
            }
            else
            {
               return -0.00238800;
            }
         }
         else
         {
            if(f[24] <= 0.50760170)
            {
               return 0.00699020;
            }
            else
            {
               return -0.00771513;
            }
         }
      }
      else
      {
         if(f[23] <= 1.15360414)
         {
            if(f[38] <= 0.81241148)
            {
               return 0.00933184;
            }
            else
            {
               return -0.00148234;
            }
         }
         else
         {
            return -0.00452988;
         }
      }
   }
}

double AQ_Tree_108(const double &f[])
{
   if(f[27] <= 0.67483016)
   {
      if(f[10] <= 1.99173423)
      {
         if(f[13] <= 2.57924081)
         {
            if(f[30] <= 0.83246234)
            {
               return 0.00178295;
            }
            else
            {
               return -0.00168259;
            }
         }
         else
         {
            return 0.01418790;
         }
      }
      else
      {
         if(f[15] <= 1.73314907)
         {
            if(f[34] <= 0.27900523)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01623586;
            }
         }
         else
         {
            if(f[13] <= 1.97030826)
            {
               return 0.01477367;
            }
            else
            {
               return -0.01074504;
            }
         }
      }
   }
   else
   {
      if(f[38] <= -0.77259657)
      {
         if(f[13] <= 0.98437816)
         {
            return 0.00764961;
         }
         else
         {
            return -0.00345209;
         }
      }
      else
      {
         if(f[14] <= 1.50262450)
         {
            if(f[20] <= 17.43766778)
            {
               return 0.00152097;
            }
            else
            {
               return -0.01060252;
            }
         }
         else
         {
            return 0.00315467;
         }
      }
   }
}

double AQ_Tree_109(const double &f[])
{
   if(f[20] <= 17.21098804)
   {
      if(f[30] <= 0.30704888)
      {
         return -0.00772793;
      }
      else
      {
         if(f[36] <= 0.05727201)
         {
            return 0.01126356;
         }
         else
         {
            if(f[23] <= 0.65375071)
            {
               return 0.01199819;
            }
            else
            {
               return -0.00264971;
            }
         }
      }
   }
   else
   {
      if(f[17] <= -0.13392892)
      {
         if(f[12] <= 51.40316988)
         {
            if(f[12] <= 30.93211161)
            {
               return 0.00013333;
            }
            else
            {
               return 0.00671770;
            }
         }
         else
         {
            if(f[6] <= 52.30463199)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01998293;
            }
         }
      }
      else
      {
         if(f[35] <= 1.21938136)
         {
            if(f[37] <= 0.88144907)
            {
               return -0.00999945;
            }
            else
            {
               return 0.00672718;
            }
         }
         else
         {
            if(f[33] <= 0.40849858)
            {
               return -0.00362130;
            }
            else
            {
               return 0.00073422;
            }
         }
      }
   }
}

double AQ_PredictModel_0(const double &f[])
{
   double raw = AQ_AI_RAW_BIAS_0;
   raw += AQ_Tree_0(f);
   raw += AQ_Tree_1(f);
   raw += AQ_Tree_2(f);
   raw += AQ_Tree_3(f);
   raw += AQ_Tree_4(f);
   raw += AQ_Tree_5(f);
   raw += AQ_Tree_6(f);
   raw += AQ_Tree_7(f);
   raw += AQ_Tree_8(f);
   raw += AQ_Tree_9(f);
   raw += AQ_Tree_10(f);
   raw += AQ_Tree_11(f);
   raw += AQ_Tree_12(f);
   raw += AQ_Tree_13(f);
   raw += AQ_Tree_14(f);
   raw += AQ_Tree_15(f);
   raw += AQ_Tree_16(f);
   raw += AQ_Tree_17(f);
   raw += AQ_Tree_18(f);
   raw += AQ_Tree_19(f);
   raw += AQ_Tree_20(f);
   raw += AQ_Tree_21(f);
   raw += AQ_Tree_22(f);
   raw += AQ_Tree_23(f);
   raw += AQ_Tree_24(f);
   raw += AQ_Tree_25(f);
   raw += AQ_Tree_26(f);
   raw += AQ_Tree_27(f);
   raw += AQ_Tree_28(f);
   raw += AQ_Tree_29(f);
   raw += AQ_Tree_30(f);
   raw += AQ_Tree_31(f);
   raw += AQ_Tree_32(f);
   raw += AQ_Tree_33(f);
   raw += AQ_Tree_34(f);
   raw += AQ_Tree_35(f);
   raw += AQ_Tree_36(f);
   raw += AQ_Tree_37(f);
   raw += AQ_Tree_38(f);
   raw += AQ_Tree_39(f);
   raw += AQ_Tree_40(f);
   raw += AQ_Tree_41(f);
   raw += AQ_Tree_42(f);
   raw += AQ_Tree_43(f);
   raw += AQ_Tree_44(f);
   raw += AQ_Tree_45(f);
   raw += AQ_Tree_46(f);
   raw += AQ_Tree_47(f);
   raw += AQ_Tree_48(f);
   raw += AQ_Tree_49(f);
   raw += AQ_Tree_50(f);
   raw += AQ_Tree_51(f);
   raw += AQ_Tree_52(f);
   raw += AQ_Tree_53(f);
   raw += AQ_Tree_54(f);
   raw += AQ_Tree_55(f);
   raw += AQ_Tree_56(f);
   raw += AQ_Tree_57(f);
   raw += AQ_Tree_58(f);
   raw += AQ_Tree_59(f);
   raw += AQ_Tree_60(f);
   raw += AQ_Tree_61(f);
   raw += AQ_Tree_62(f);
   raw += AQ_Tree_63(f);
   raw += AQ_Tree_64(f);
   raw += AQ_Tree_65(f);
   raw += AQ_Tree_66(f);
   raw += AQ_Tree_67(f);
   raw += AQ_Tree_68(f);
   raw += AQ_Tree_69(f);
   raw += AQ_Tree_70(f);
   raw += AQ_Tree_71(f);
   raw += AQ_Tree_72(f);
   raw += AQ_Tree_73(f);
   raw += AQ_Tree_74(f);
   raw += AQ_Tree_75(f);
   raw += AQ_Tree_76(f);
   raw += AQ_Tree_77(f);
   raw += AQ_Tree_78(f);
   raw += AQ_Tree_79(f);
   raw += AQ_Tree_80(f);
   raw += AQ_Tree_81(f);
   raw += AQ_Tree_82(f);
   raw += AQ_Tree_83(f);
   raw += AQ_Tree_84(f);
   raw += AQ_Tree_85(f);
   raw += AQ_Tree_86(f);
   raw += AQ_Tree_87(f);
   raw += AQ_Tree_88(f);
   raw += AQ_Tree_89(f);
   raw += AQ_Tree_90(f);
   raw += AQ_Tree_91(f);
   raw += AQ_Tree_92(f);
   raw += AQ_Tree_93(f);
   raw += AQ_Tree_94(f);
   raw += AQ_Tree_95(f);
   raw += AQ_Tree_96(f);
   raw += AQ_Tree_97(f);
   raw += AQ_Tree_98(f);
   raw += AQ_Tree_99(f);
   raw += AQ_Tree_100(f);
   raw += AQ_Tree_101(f);
   raw += AQ_Tree_102(f);
   raw += AQ_Tree_103(f);
   raw += AQ_Tree_104(f);
   raw += AQ_Tree_105(f);
   raw += AQ_Tree_106(f);
   raw += AQ_Tree_107(f);
   raw += AQ_Tree_108(f);
   raw += AQ_Tree_109(f);
   if(raw > 30.0) raw = 30.0;
   if(raw < -30.0) raw = -30.0;
   return 1.0 / (1.0 + MathExp(-raw));
}

double AQ_M1_Tree_0(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[37] <= -0.72947329)
      {
         if(f[22] <= 0.17816420)
         {
            if(f[7] <= -0.87415838)
            {
               return -0.42085925;
            }
            else
            {
               return -0.40114088;
            }
         }
         else
         {
            if(f[22] <= 0.59085220)
            {
               return -0.42196480;
            }
            else
            {
               return -0.40312461;
            }
         }
      }
      else
      {
         if(f[9] <= 16.13548509)
         {
            return -0.39219117;
         }
         else
         {
            if(f[12] <= 71.58767835)
            {
               return -0.40859148;
            }
            else
            {
               return -0.38419307;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[7] <= 0.66293770)
         {
            return -0.41115166;
         }
         else
         {
            return -0.39219034;
         }
      }
      else
      {
         if(f[13] <= 0.72767041)
         {
            return -0.37920045;
         }
         else
         {
            if(f[37] <= -0.52778512)
            {
               return -0.39061582;
            }
            else
            {
               return -0.39956585;
            }
         }
      }
   }
}

double AQ_M1_Tree_1(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[33] <= 1.75215348)
      {
         if(f[24] <= 1.15870875)
         {
            return -0.00321075;
         }
         else
         {
            return 0.00227650;
         }
      }
      else
      {
         if(f[7] <= -0.21702335)
         {
            if(f[37] <= 0.29012926)
            {
               return -0.01925206;
            }
            else
            {
               return -0.00660954;
            }
         }
         else
         {
            if(f[36] <= 0.05998543)
            {
               return 0.00175424;
            }
            else
            {
               return -0.00900520;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.72947329)
      {
         if(f[34] <= 0.98291508)
         {
            return 0.00617291;
         }
         else
         {
            return 0.02169938;
         }
      }
      else
      {
         if(f[7] <= 0.83647514)
         {
            if(f[6] <= 42.80071628)
            {
               return 0.00216338;
            }
            else
            {
               return -0.01430323;
            }
         }
         else
         {
            if(f[20] <= 43.12754338)
            {
               return 0.01046692;
            }
            else
            {
               return -0.00577833;
            }
         }
      }
   }
}

double AQ_M1_Tree_2(const double &f[])
{
   if(f[7] <= 0.86894053)
   {
      if(f[10] <= 0.44344065)
      {
         if(f[36] <= 0.02314634)
         {
            if(f[34] <= 4.75706029)
            {
               return 0.01310904;
            }
            else
            {
               return -0.00558210;
            }
         }
         else
         {
            if(f[36] <= 0.08568980)
            {
               return -0.00375345;
            }
            else
            {
               return -0.01221762;
            }
         }
      }
      else
      {
         if(f[6] <= 26.19385179)
         {
            return 0.00596169;
         }
         else
         {
            if(f[15] <= -0.98672171)
            {
               return 0.00392473;
            }
            else
            {
               return -0.00725001;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.80687107)
      {
         if(f[20] <= 49.12487442)
         {
            return 0.01424192;
         }
         else
         {
            return -0.00908230;
         }
      }
      else
      {
         if(f[36] <= 0.05933649)
         {
            if(f[29] <= -0.89915493)
            {
               return -0.00734524;
            }
            else
            {
               return 0.00779213;
            }
         }
         else
         {
            return -0.00296256;
         }
      }
   }
}

double AQ_M1_Tree_3(const double &f[])
{
   if(f[11] <= 0.00000000)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[6] <= 24.22130000)
         {
            return 0.01523372;
         }
         else
         {
            if(f[24] <= 1.02968992)
            {
               return -0.02185630;
            }
            else
            {
               return 0.00123348;
            }
         }
      }
      else
      {
         if(f[9] <= 67.14154352)
         {
            return -0.00477051;
         }
         else
         {
            if(f[36] <= 0.04896089)
            {
               return 0.02316036;
            }
            else
            {
               return -0.00632608;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[7] <= 0.72270376)
         {
            return -0.00537413;
         }
         else
         {
            return 0.00996582;
         }
      }
      else
      {
         if(f[24] <= 0.84964843)
         {
            if(f[7] <= 2.20564594)
            {
               return 0.01288388;
            }
            else
            {
               return -0.00325648;
            }
         }
         else
         {
            if(f[6] <= 24.61068926)
            {
               return 0.00962638;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M1_Tree_4(const double &f[])
{
   if(f[7] <= -0.39896918)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[23] <= 0.73427163)
         {
            if(f[36] <= 0.06896297)
            {
               return 0.00394216;
            }
            else
            {
               return -0.01529957;
            }
         }
         else
         {
            if(f[23] <= 0.99676233)
            {
               return 0.00610413;
            }
            else
            {
               return -0.00384243;
            }
         }
      }
      else
      {
         return -0.01289289;
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[36] <= 0.05610267)
         {
            if(f[15] <= 2.62151216)
            {
               return 0.00486105;
            }
            else
            {
               return 0.01535057;
            }
         }
         else
         {
            if(f[7] <= 0.09746425)
            {
               return 0.00773453;
            }
            else
            {
               return -0.00124972;
            }
         }
      }
      else
      {
         if(f[9] <= 26.60780310)
         {
            return -0.01878070;
         }
         else
         {
            if(f[36] <= 0.05457983)
            {
               return 0.00516118;
            }
            else
            {
               return -0.01048233;
            }
         }
      }
   }
}

double AQ_M1_Tree_5(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[10] <= -0.16654072)
         {
            if(f[10] <= -0.93751297)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02257644;
            }
         }
         else
         {
            return -0.00035869;
         }
      }
      else
      {
         if(f[33] <= 1.68567721)
         {
            if(f[33] <= 0.41406166)
            {
               return -0.00574881;
            }
            else
            {
               return 0.00103574;
            }
         }
         else
         {
            return -0.00817898;
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[10] <= 1.16658667)
         {
            return -0.00706667;
         }
         else
         {
            if(f[10] <= 1.56133948)
            {
               return 0.02151042;
            }
            else
            {
               return -0.01035783;
            }
         }
      }
      else
      {
         if(f[7] <= -0.71702418)
         {
            return 0.00000000;
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.01193237;
            }
            else
            {
               return -0.00231350;
            }
         }
      }
   }
}

double AQ_M1_Tree_6(const double &f[])
{
   if(f[5] <= 0.00000000)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[0] <= 0.76350000)
         {
            if(f[22] <= 0.31110474)
            {
               return 0.00267622;
            }
            else
            {
               return -0.00321120;
            }
         }
         else
         {
            return -0.00499306;
         }
      }
      else
      {
         return -0.00974551;
      }
   }
   else
   {
      if(f[12] <= 46.33575651)
      {
         if(f[9] <= 36.53388464)
         {
            if(f[38] <= -0.44228869)
            {
               return 0.00234459;
            }
            else
            {
               return -0.00527892;
            }
         }
         else
         {
            if(f[37] <= -0.32143947)
            {
               return 0.01217333;
            }
            else
            {
               return 0.00050872;
            }
         }
      }
      else
      {
         if(f[9] <= 61.88055696)
         {
            if(f[15] <= 1.32696095)
            {
               return 0.00278058;
            }
            else
            {
               return 0.01738848;
            }
         }
         else
         {
            if(f[38] <= -0.03270156)
            {
               return -0.02345934;
            }
            else
            {
               return 0.00118666;
            }
         }
      }
   }
}

double AQ_M1_Tree_7(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[33] <= 1.82133101)
      {
         if(f[16] <= 5.85522241)
         {
            if(f[22] <= 0.21266619)
            {
               return 0.00265628;
            }
            else
            {
               return -0.00316890;
            }
         }
         else
         {
            return -0.01557361;
         }
      }
      else
      {
         if(f[12] <= 40.92635823)
         {
            return -0.00916752;
         }
         else
         {
            if(f[12] <= 58.02596662)
            {
               return 0.00414828;
            }
            else
            {
               return -0.01044540;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 2.61565340)
      {
         if(f[37] <= -0.58216583)
         {
            if(f[33] <= 0.40849858)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01487902;
            }
         }
         else
         {
            if(f[16] <= 11.31588819)
            {
               return 0.00017704;
            }
            else
            {
               return 0.01963346;
            }
         }
      }
      else
      {
         if(f[10] <= 1.93044386)
         {
            return 0.03062197;
         }
         else
         {
            return 0.00208557;
         }
      }
   }
}

double AQ_M1_Tree_8(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[7] <= -0.32328881)
      {
         if(f[10] <= -0.49954353)
         {
            if(f[37] <= -0.25881905)
            {
               return -0.00935115;
            }
            else
            {
               return 0.00080101;
            }
         }
         else
         {
            return -0.01142766;
         }
      }
      else
      {
         if(f[6] <= 40.10154935)
         {
            if(f[9] <= 21.18067481)
            {
               return 0.00425409;
            }
            else
            {
               return -0.00517906;
            }
         }
         else
         {
            return 0.00884626;
         }
      }
   }
   else
   {
      if(f[9] <= 20.42581651)
      {
         if(f[18] <= -0.03568693)
         {
            return 0.00215821;
         }
         else
         {
            if(f[32] <= 1.54932338)
            {
               return -0.02182579;
            }
            else
            {
               return 0.00093895;
            }
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            return 0.01441329;
         }
         else
         {
            if(f[7] <= -0.47661427)
            {
               return -0.00240832;
            }
            else
            {
               return 0.00714419;
            }
         }
      }
   }
}

double AQ_M1_Tree_9(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[33] <= 1.82133101)
      {
         if(f[33] <= 0.85457718)
         {
            if(f[23] <= 1.56629160)
            {
               return -0.00379403;
            }
            else
            {
               return 0.01498701;
            }
         }
         else
         {
            if(f[23] <= 0.75092696)
            {
               return -0.00245726;
            }
            else
            {
               return 0.00768114;
            }
         }
      }
      else
      {
         if(f[26] <= 0.17403342)
         {
            return -0.01578588;
         }
         else
         {
            if(f[16] <= -1.78191877)
            {
               return -0.00871764;
            }
            else
            {
               return -0.00075632;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[16] <= 3.91110931)
         {
            return -0.00936611;
         }
         else
         {
            return 0.00467223;
         }
      }
      else
      {
         if(f[20] <= 48.25684468)
         {
            if(f[16] <= -6.74973161)
            {
               return -0.00431802;
            }
            else
            {
               return 0.00973546;
            }
         }
         else
         {
            return -0.00153456;
         }
      }
   }
}

double AQ_M1_Tree_10(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[7] <= -0.37034359)
      {
         if(f[37] <= -0.06540313)
         {
            if(f[10] <= -1.94414940)
            {
               return 0.00046611;
            }
            else
            {
               return -0.01339938;
            }
         }
         else
         {
            return -0.00224571;
         }
      }
      else
      {
         if(f[7] <= 2.28909368)
         {
            if(f[20] <= 39.03742381)
            {
               return 0.00192900;
            }
            else
            {
               return -0.00721924;
            }
         }
         else
         {
            return -0.01597459;
         }
      }
   }
   else
   {
      if(f[7] <= 0.77413121)
      {
         if(f[38] <= 0.91037614)
         {
            if(f[28] <= 1.83716559)
            {
               return 0.01432609;
            }
            else
            {
               return 0.00048871;
            }
         }
         else
         {
            return -0.00807032;
         }
      }
      else
      {
         if(f[10] <= 1.90545989)
         {
            if(f[13] <= 2.61565340)
            {
               return 0.00974903;
            }
            else
            {
               return 0.03431282;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M1_Tree_11(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 58.35223853)
      {
         if(f[6] <= 20.61972864)
         {
            if(f[9] <= 21.08077652)
            {
               return 0.00854776;
            }
            else
            {
               return -0.00155905;
            }
         }
         else
         {
            if(f[7] <= -0.33613617)
            {
               return -0.00737719;
            }
            else
            {
               return -0.00189995;
            }
         }
      }
      else
      {
         return 0.00505454;
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[18] <= -0.03568693)
         {
            return 0.00459506;
         }
         else
         {
            if(f[32] <= 1.54932338)
            {
               return -0.01771853;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[37] <= -0.72947329)
         {
            if(f[33] <= 0.33171434)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01847916;
            }
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.00568868;
            }
            else
            {
               return -0.00710527;
            }
         }
      }
   }
}

double AQ_M1_Tree_12(const double &f[])
{
   if(f[11] <= 0.00000000)
   {
      if(f[24] <= 1.01695129)
      {
         if(f[37] <= 0.93540483)
         {
            return -0.00730051;
         }
         else
         {
            if(f[18] <= -0.17774679)
            {
               return -0.01397845;
            }
            else
            {
               return 0.00950817;
            }
         }
      }
      else
      {
         if(f[8] <= 0.00000000)
         {
            if(f[7] <= -0.98046775)
            {
               return -0.00342147;
            }
            else
            {
               return 0.00557866;
            }
         }
         else
         {
            return -0.00689298;
         }
      }
   }
   else
   {
      if(f[7] <= 0.68360494)
      {
         if(f[9] <= 24.10713981)
         {
            return -0.00479888;
         }
         else
         {
            if(f[24] <= 1.18562178)
            {
               return 0.00562021;
            }
            else
            {
               return -0.00477805;
            }
         }
      }
      else
      {
         if(f[36] <= 0.05610267)
         {
            if(f[7] <= 2.12611933)
            {
               return 0.01502047;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00024174;
         }
      }
   }
}

double AQ_M1_Tree_13(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[37] <= -0.68322630)
      {
         if(f[22] <= 0.17816420)
         {
            return 0.00005286;
         }
         else
         {
            return -0.01287261;
         }
      }
      else
      {
         if(f[9] <= 18.39029615)
         {
            if(f[29] <= 0.95281770)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01704227;
            }
         }
         else
         {
            if(f[36] <= 0.05902877)
            {
               return 0.00084020;
            }
            else
            {
               return -0.00390850;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[18] <= -0.12917694)
         {
            return 0.00719764;
         }
         else
         {
            if(f[13] <= 1.07400489)
            {
               return 0.00619470;
            }
            else
            {
               return -0.01328175;
            }
         }
      }
      else
      {
         if(f[37] <= -0.68322630)
         {
            return 0.01408939;
         }
         else
         {
            if(f[6] <= 47.99529831)
            {
               return 0.00558991;
            }
            else
            {
               return -0.00635368;
            }
         }
      }
   }
}

double AQ_M1_Tree_14(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[37] <= 0.41248606)
      {
         if(f[7] <= -0.96380367)
         {
            if(f[9] <= 67.14154352)
            {
               return -0.01218725;
            }
            else
            {
               return 0.00377460;
            }
         }
         else
         {
            if(f[22] <= 0.18786139)
            {
               return 0.00499659;
            }
            else
            {
               return -0.00641928;
            }
         }
      }
      else
      {
         return 0.00030667;
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[13] <= 1.07400489)
         {
            if(f[16] <= -2.53389474)
            {
               return -0.01238342;
            }
            else
            {
               return 0.01328787;
            }
         }
         else
         {
            return -0.00627167;
         }
      }
      else
      {
         if(f[9] <= 61.88055696)
         {
            if(f[13] <= 2.64696899)
            {
               return 0.00727677;
            }
            else
            {
               return 0.02734073;
            }
         }
         else
         {
            if(f[6] <= 46.39039217)
            {
               return 0.00154708;
            }
            else
            {
               return -0.01967510;
            }
         }
      }
   }
}

double AQ_M1_Tree_15(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[6] <= 24.40449469)
         {
            return 0.01227290;
         }
         else
         {
            if(f[9] <= 16.60715592)
            {
               return -0.01892933;
            }
            else
            {
               return 0.00704865;
            }
         }
      }
      else
      {
         if(f[33] <= 1.82133101)
         {
            if(f[33] <= 0.42089974)
            {
               return -0.00497348;
            }
            else
            {
               return 0.00145867;
            }
         }
         else
         {
            return -0.00692624;
         }
      }
   }
   else
   {
      if(f[9] <= 24.10713981)
      {
         if(f[13] <= 1.41108038)
         {
            return 0.00358957;
         }
         else
         {
            if(f[13] <= 2.50008689)
            {
               return -0.01163418;
            }
            else
            {
               return 0.01467101;
            }
         }
      }
      else
      {
         if(f[13] <= 0.75479854)
         {
            return 0.01927436;
         }
         else
         {
            if(f[37] <= -0.72947329)
            {
               return 0.01197776;
            }
            else
            {
               return 0.00313729;
            }
         }
      }
   }
}

double AQ_M1_Tree_16(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[36] <= 0.08340159)
      {
         if(f[20] <= 26.31671900)
         {
            return 0.00188363;
         }
         else
         {
            if(f[38] <= 0.72947329)
            {
               return -0.00505021;
            }
            else
            {
               return 0.00478301;
            }
         }
      }
      else
      {
         if(f[12] <= 28.91827444)
         {
            if(f[10] <= 0.47013028)
            {
               return -0.01556822;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[21] <= 0.00780478)
            {
               return -0.00864116;
            }
            else
            {
               return 0.01046586;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -0.49263577)
      {
         return -0.00260628;
      }
      else
      {
         if(f[24] <= 0.81115557)
         {
            if(f[10] <= 1.69983156)
            {
               return 0.01611970;
            }
            else
            {
               return 0.00206532;
            }
         }
         else
         {
            if(f[20] <= 22.67225027)
            {
               return 0.00940411;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M1_Tree_17(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[9] <= 15.92198762)
         {
            if(f[37] <= -0.50000000)
            {
               return -0.00419486;
            }
            else
            {
               return 0.01464904;
            }
         }
         else
         {
            if(f[12] <= 15.45262406)
            {
               return 0.00711739;
            }
            else
            {
               return -0.00329885;
            }
         }
      }
      else
      {
         return 0.02130556;
      }
   }
   else
   {
      if(f[9] <= 21.18067481)
      {
         if(f[13] <= 1.07400489)
         {
            return 0.01206220;
         }
         else
         {
            if(f[29] <= -0.70747694)
            {
               return 0.00540028;
            }
            else
            {
               return -0.01481662;
            }
         }
      }
      else
      {
         if(f[13] <= 2.54694119)
         {
            if(f[24] <= 0.91705648)
            {
               return 0.00780027;
            }
            else
            {
               return 0.00110607;
            }
         }
         else
         {
            if(f[10] <= 1.90545989)
            {
               return 0.03041243;
            }
            else
            {
               return -0.00100177;
            }
         }
      }
   }
}

double AQ_M1_Tree_18(const double &f[])
{
   if(f[7] <= -0.41497762)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[23] <= 0.70790643)
         {
            if(f[19] <= -0.08496919)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01348258;
            }
         }
         else
         {
            if(f[31] <= 0.61846336)
            {
               return -0.00245279;
            }
            else
            {
               return 0.00497705;
            }
         }
      }
      else
      {
         return -0.01115896;
      }
   }
   else
   {
      if(f[9] <= 36.53388464)
      {
         if(f[7] <= 2.06748549)
         {
            if(f[6] <= 44.21193544)
            {
               return 0.00003304;
            }
            else
            {
               return 0.01091464;
            }
         }
         else
         {
            return -0.01566929;
         }
      }
      else
      {
         if(f[38] <= -0.93540483)
         {
            if(f[23] <= 0.94857462)
            {
               return 0.00231697;
            }
            else
            {
               return -0.01209001;
            }
         }
         else
         {
            if(f[16] <= -1.17484974)
            {
               return 0.02345709;
            }
            else
            {
               return 0.00673239;
            }
         }
      }
   }
}

double AQ_M1_Tree_19(const double &f[])
{
   if(f[7] <= -0.32328881)
   {
      if(f[9] <= 18.31033523)
      {
         return 0.01017626;
      }
      else
      {
         if(f[9] <= 21.82141254)
         {
            return -0.01544022;
         }
         else
         {
            if(f[18] <= 0.19240144)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00697887;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.05430303)
      {
         if(f[4] <= 2.50000000)
         {
            if(f[10] <= -1.20618822)
            {
               return -0.01158966;
            }
            else
            {
               return 0.01035286;
            }
         }
         else
         {
            if(f[27] <= 0.67948977)
            {
               return 0.00380555;
            }
            else
            {
               return -0.00746310;
            }
         }
      }
      else
      {
         if(f[6] <= 24.50982142)
         {
            if(f[16] <= 6.24187451)
            {
               return 0.00736637;
            }
            else
            {
               return -0.00817274;
            }
         }
         else
         {
            if(f[9] <= 36.17717570)
            {
               return -0.00760579;
            }
            else
            {
               return 0.00239042;
            }
         }
      }
   }
}

double AQ_M1_Tree_20(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 15.45262406)
      {
         return 0.00843295;
      }
      else
      {
         if(f[15] <= -2.89033457)
         {
            if(f[7] <= -0.24312299)
            {
               return -0.01336332;
            }
            else
            {
               return 0.00216128;
            }
         }
         else
         {
            if(f[15] <= -0.13084840)
            {
               return 0.00111659;
            }
            else
            {
               return -0.00382784;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 0.77413121)
      {
         if(f[13] <= 0.81573189)
         {
            return 0.01568915;
         }
         else
         {
            if(f[6] <= 46.65419617)
            {
               return 0.00135982;
            }
            else
            {
               return -0.01305185;
            }
         }
      }
      else
      {
         if(f[12] <= 26.80310031)
         {
            if(f[12] <= 24.45007325)
            {
               return 0.00769233;
            }
            else
            {
               return -0.01220371;
            }
         }
         else
         {
            if(f[37] <= -0.84874751)
            {
               return 0.02233176;
            }
            else
            {
               return 0.00786256;
            }
         }
      }
   }
}

double AQ_M1_Tree_21(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[16] <= 6.44684897)
      {
         if(f[10] <= 1.41183723)
         {
            if(f[7] <= -0.31317642)
            {
               return -0.00332580;
            }
            else
            {
               return 0.00281291;
            }
         }
         else
         {
            return -0.01928381;
         }
      }
      else
      {
         if(f[36] <= 0.06187162)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01821073;
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[13] <= 1.07400489)
         {
            return 0.00808847;
         }
         else
         {
            if(f[6] <= 21.86606599)
            {
               return -0.01749379;
            }
            else
            {
               return 0.00010537;
            }
         }
      }
      else
      {
         if(f[9] <= 61.88055696)
         {
            if(f[13] <= 2.61565340)
            {
               return 0.00569402;
            }
            else
            {
               return 0.02451578;
            }
         }
         else
         {
            if(f[16] <= 7.16682495)
            {
               return 0.00234443;
            }
            else
            {
               return -0.01778008;
            }
         }
      }
   }
}

double AQ_M1_Tree_22(const double &f[])
{
   if(f[13] <= 2.54694119)
   {
      if(f[7] <= -0.84156959)
      {
         if(f[33] <= 3.17344510)
         {
            if(f[7] <= -2.14814391)
            {
               return 0.00882848;
            }
            else
            {
               return -0.00382431;
            }
         }
         else
         {
            if(f[36] <= 0.02589380)
            {
               return 0.00127851;
            }
            else
            {
               return -0.01377645;
            }
         }
      }
      else
      {
         if(f[20] <= 50.14344061)
         {
            if(f[10] <= -1.54879528)
            {
               return 0.01467554;
            }
            else
            {
               return 0.00102390;
            }
         }
         else
         {
            if(f[12] <= 44.09509290)
            {
               return -0.01317909;
            }
            else
            {
               return 0.00172791;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.90545989)
      {
         if(f[16] <= 2.36380727)
         {
            return 0.00411384;
         }
         else
         {
            return 0.03068390;
         }
      }
      else
      {
         if(f[12] <= 64.99163512)
         {
            return -0.01448777;
         }
         else
         {
            return 0.00739582;
         }
      }
   }
}

double AQ_M1_Tree_23(const double &f[])
{
   if(f[13] <= 2.61565340)
   {
      if(f[12] <= 32.64842643)
      {
         if(f[13] <= 0.62691085)
         {
            if(f[9] <= 16.13548509)
            {
               return 0.01157140;
            }
            else
            {
               return -0.00446257;
            }
         }
         else
         {
            if(f[13] <= 0.72767041)
            {
               return 0.01712001;
            }
            else
            {
               return 0.00020108;
            }
         }
      }
      else
      {
         if(f[13] <= -2.72601817)
         {
            if(f[9] <= 57.45244077)
            {
               return -0.02155840;
            }
            else
            {
               return 0.00151318;
            }
         }
         else
         {
            if(f[13] <= 1.98824504)
            {
               return 0.00358213;
            }
            else
            {
               return -0.00229517;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 64.57021734)
      {
         if(f[7] <= 0.58136615)
         {
            return 0.00000000;
         }
         else
         {
            if(f[7] <= 1.98498717)
            {
               return 0.03604372;
            }
            else
            {
               return 0.00865100;
            }
         }
      }
      else
      {
         return -0.00537922;
      }
   }
}

double AQ_M1_Tree_24(const double &f[])
{
   if(f[13] <= 2.54694119)
   {
      if(f[16] <= -8.17138666)
      {
         if(f[24] <= 0.92214589)
         {
            if(f[19] <= -0.33669406)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01680257;
            }
         }
         else
         {
            if(f[13] <= -1.08302915)
            {
               return -0.00711942;
            }
            else
            {
               return 0.00380383;
            }
         }
      }
      else
      {
         if(f[12] <= 35.14599313)
         {
            if(f[13] <= -0.61679164)
            {
               return -0.00647803;
            }
            else
            {
               return -0.00009347;
            }
         }
         else
         {
            if(f[12] <= 51.85817561)
            {
               return 0.00577173;
            }
            else
            {
               return -0.00235128;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 64.57021734)
      {
         if(f[6] <= 21.44743903)
         {
            return 0.00000000;
         }
         else
         {
            if(f[16] <= 2.24889258)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02597236;
            }
         }
      }
      else
      {
         return -0.00917399;
      }
   }
}

double AQ_M1_Tree_25(const double &f[])
{
   if(f[13] <= 0.50667113)
   {
      if(f[33] <= 1.42044042)
      {
         if(f[33] <= 0.42089974)
         {
            return -0.00282329;
         }
         else
         {
            return 0.00302040;
         }
      }
      else
      {
         if(f[36] <= 0.05902877)
         {
            if(f[28] <= 3.26187786)
            {
               return -0.00380381;
            }
            else
            {
               return 0.01282568;
            }
         }
         else
         {
            return -0.00943198;
         }
      }
   }
   else
   {
      if(f[37] <= -0.47114435)
      {
         if(f[34] <= 0.98291508)
         {
            return 0.00170222;
         }
         else
         {
            if(f[19] <= 0.44585837)
            {
               return 0.01569639;
            }
            else
            {
               return -0.00354332;
            }
         }
      }
      else
      {
         if(f[12] <= 40.92635823)
         {
            if(f[37] <= 0.09796466)
            {
               return -0.00358539;
            }
            else
            {
               return 0.00694840;
            }
         }
         else
         {
            if(f[13] <= 2.61565340)
            {
               return -0.00619952;
            }
            else
            {
               return 0.01141126;
            }
         }
      }
   }
}

double AQ_M1_Tree_26(const double &f[])
{
   if(f[7] <= 0.86894053)
   {
      if(f[17] <= 0.67353914)
      {
         if(f[9] <= 67.77710891)
         {
            if(f[10] <= 0.74771129)
            {
               return -0.00317080;
            }
            else
            {
               return 0.00163463;
            }
         }
         else
         {
            if(f[36] <= 0.05457983)
            {
               return 0.02433322;
            }
            else
            {
               return -0.00376666;
            }
         }
      }
      else
      {
         return 0.01002167;
      }
   }
   else
   {
      if(f[36] <= 0.05430303)
      {
         if(f[7] <= 2.20564594)
         {
            if(f[34] <= 0.89163351)
            {
               return 0.00333313;
            }
            else
            {
               return 0.01352032;
            }
         }
         else
         {
            if(f[9] <= 50.25952875)
            {
               return -0.01214883;
            }
            else
            {
               return 0.00336340;
            }
         }
      }
      else
      {
         if(f[20] <= 44.11890402)
         {
            if(f[12] <= 20.38130204)
            {
               return 0.00911623;
            }
            else
            {
               return -0.00137200;
            }
         }
         else
         {
            return -0.01441429;
         }
      }
   }
}

double AQ_M1_Tree_27(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[0] <= 0.85750000)
      {
         if(f[31] <= 2.04818070)
         {
            if(f[33] <= 1.82133101)
            {
               return -0.00081529;
            }
            else
            {
               return -0.00553406;
            }
         }
         else
         {
            return -0.01231097;
         }
      }
      else
      {
         if(f[37] <= 0.03270156)
         {
            return -0.00031387;
         }
         else
         {
            return 0.01457052;
         }
      }
   }
   else
   {
      if(f[16] <= 5.96284479)
      {
         if(f[6] <= 46.65419617)
         {
            if(f[38] <= 0.91037614)
            {
               return 0.00434720;
            }
            else
            {
               return -0.00531905;
            }
         }
         else
         {
            return -0.01068186;
         }
      }
      else
      {
         if(f[28] <= 2.24477406)
         {
            if(f[19] <= 0.31057273)
            {
               return -0.00873488;
            }
            else
            {
               return 0.00668455;
            }
         }
         else
         {
            if(f[26] <= 0.05792300)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01363571;
            }
         }
      }
   }
}

double AQ_M1_Tree_28(const double &f[])
{
   if(f[7] <= -0.84156959)
   {
      if(f[33] <= 4.04214774)
      {
         if(f[13] <= -0.29762965)
         {
            if(f[7] <= -1.37756148)
            {
               return -0.00078588;
            }
            else
            {
               return -0.01318941;
            }
         }
         else
         {
            if(f[13] <= -0.05983603)
            {
               return 0.01260876;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[37] <= 0.95642798)
         {
            return -0.01744131;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[13] <= 2.61565340)
         {
            if(f[6] <= 41.51368578)
            {
               return 0.00025140;
            }
            else
            {
               return 0.00680294;
            }
         }
         else
         {
            if(f[10] <= 1.93044386)
            {
               return 0.02531534;
            }
            else
            {
               return -0.00087453;
            }
         }
      }
      else
      {
         if(f[31] <= 1.58067111)
         {
            return -0.01072464;
         }
         else
         {
            return 0.00444836;
         }
      }
   }
}

double AQ_M1_Tree_29(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[7] <= 0.86894053)
      {
         if(f[33] <= 1.75215348)
         {
            if(f[30] <= 0.79128204)
            {
               return 0.00247852;
            }
            else
            {
               return -0.00291203;
            }
         }
         else
         {
            if(f[10] <= 1.14705826)
            {
               return -0.00671330;
            }
            else
            {
               return 0.00967882;
            }
         }
      }
      else
      {
         if(f[7] <= 2.28909368)
         {
            if(f[6] <= 40.54711289)
            {
               return 0.00362883;
            }
            else
            {
               return 0.01478158;
            }
         }
         else
         {
            if(f[0] <= 0.71450000)
            {
               return -0.01536914;
            }
            else
            {
               return 0.00147662;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.97562896)
      {
         return 0.01097352;
      }
      else
      {
         if(f[25] <= 0.94259596)
         {
            if(f[32] <= -3.14677179)
            {
               return 0.00106535;
            }
            else
            {
               return -0.01371296;
            }
         }
         else
         {
            return 0.00073620;
         }
      }
   }
}

double AQ_M1_Tree_30(const double &f[])
{
   if(f[7] <= -0.31317642)
   {
      if(f[33] <= 1.42044042)
      {
         if(f[33] <= 0.41406166)
         {
            if(f[14] <= 0.41343862)
            {
               return 0.00158421;
            }
            else
            {
               return -0.00852806;
            }
         }
         else
         {
            if(f[9] <= 21.18067481)
            {
               return -0.00759127;
            }
            else
            {
               return 0.00681560;
            }
         }
      }
      else
      {
         if(f[7] <= -2.19452693)
         {
            return 0.00462011;
         }
         else
         {
            return -0.00810722;
         }
      }
   }
   else
   {
      if(f[12] <= 34.45174929)
      {
         if(f[16] <= 7.06121130)
         {
            if(f[9] <= 47.28351632)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01438830;
            }
         }
         else
         {
            if(f[16] <= 11.74853531)
            {
               return -0.01179164;
            }
            else
            {
               return 0.00529027;
            }
         }
      }
      else
      {
         if(f[38] <= -0.06540313)
         {
            return 0.00117966;
         }
         else
         {
            return 0.01039601;
         }
      }
   }
}

double AQ_M1_Tree_31(const double &f[])
{
   if(f[13] <= 2.68985174)
   {
      if(f[7] <= -0.39896918)
      {
         if(f[37] <= 0.47114435)
         {
            if(f[10] <= -1.11269069)
            {
               return 0.00082900;
            }
            else
            {
               return -0.00856255;
            }
         }
         else
         {
            if(f[38] <= -0.09796466)
            {
               return -0.00300076;
            }
            else
            {
               return 0.00518838;
            }
         }
      }
      else
      {
         if(f[6] <= 40.10154935)
         {
            if(f[20] <= 50.14344061)
            {
               return 0.00052468;
            }
            else
            {
               return -0.01102857;
            }
         }
         else
         {
            if(f[7] <= 2.28909368)
            {
               return 0.01028730;
            }
            else
            {
               return -0.00430687;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.93044386)
      {
         return 0.02884324;
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_M1_Tree_32(const double &f[])
{
   if(f[13] <= 2.54694119)
   {
      if(f[7] <= -0.32328881)
      {
         if(f[37] <= 0.47114435)
         {
            if(f[10] <= -0.90223678)
            {
               return -0.00071759;
            }
            else
            {
               return -0.00838571;
            }
         }
         else
         {
            if(f[23] <= 0.97292009)
            {
               return 0.00921301;
            }
            else
            {
               return -0.00265835;
            }
         }
      }
      else
      {
         if(f[9] <= 50.25952875)
         {
            if(f[34] <= 4.62514858)
            {
               return -0.00081983;
            }
            else
            {
               return 0.00675105;
            }
         }
         else
         {
            if(f[9] <= 59.18788616)
            {
               return 0.01398126;
            }
            else
            {
               return 0.00098008;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.90545989)
      {
         if(f[35] <= 1.50828149)
         {
            return 0.00386604;
         }
         else
         {
            return 0.02785553;
         }
      }
      else
      {
         if(f[12] <= 64.99163512)
         {
            return -0.01585080;
         }
         else
         {
            return 0.00177489;
         }
      }
   }
}

double AQ_M1_Tree_33(const double &f[])
{
   if(f[10] <= 0.47013028)
   {
      if(f[23] <= 0.71578937)
      {
         if(f[14] <= 1.02982139)
         {
            return -0.01054780;
         }
         else
         {
            return 0.00040940;
         }
      }
      else
      {
         if(f[18] <= 0.19240144)
         {
            if(f[22] <= 0.31110474)
            {
               return 0.00315833;
            }
            else
            {
               return -0.00316663;
            }
         }
         else
         {
            if(f[22] <= 0.66662103)
            {
               return -0.00656762;
            }
            else
            {
               return 0.01043926;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 58.48787269)
      {
         if(f[34] <= 0.14992863)
         {
            return 0.00806315;
         }
         else
         {
            if(f[6] <= 22.65082398)
            {
               return 0.00536552;
            }
            else
            {
               return -0.00166915;
            }
         }
      }
      else
      {
         if(f[19] <= 0.11297610)
         {
            return 0.00000000;
         }
         else
         {
            if(f[16] <= 2.77239971)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02149771;
            }
         }
      }
   }
}

double AQ_M1_Tree_34(const double &f[])
{
   if(f[7] <= -0.39896918)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[12] <= 69.91800780)
         {
            if(f[7] <= -2.14814391)
            {
               return 0.00540354;
            }
            else
            {
               return -0.00316297;
            }
         }
         else
         {
            return 0.01716304;
         }
      }
      else
      {
         if(f[28] <= 3.15073237)
         {
            return -0.01210019;
         }
         else
         {
            return 0.00062203;
         }
      }
   }
   else
   {
      if(f[36] <= 0.06086361)
      {
         if(f[35] <= 1.33143725)
         {
            return -0.00121945;
         }
         else
         {
            if(f[7] <= 0.12470959)
            {
               return -0.00034402;
            }
            else
            {
               return 0.00933419;
            }
         }
      }
      else
      {
         if(f[6] <= 24.22130000)
         {
            if(f[12] <= 24.72545357)
            {
               return 0.01066150;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[20] <= 43.12754338)
            {
               return -0.00301432;
            }
            else
            {
               return -0.01593045;
            }
         }
      }
   }
}

double AQ_M1_Tree_35(const double &f[])
{
   if(f[13] <= 0.51644608)
   {
      if(f[13] <= -2.72601817)
      {
         return -0.01732862;
      }
      else
      {
         if(f[37] <= -0.50000000)
         {
            if(f[15] <= 0.98464178)
            {
               return -0.00092821;
            }
            else
            {
               return -0.01381157;
            }
         }
         else
         {
            if(f[12] <= 63.17174540)
            {
               return -0.00031457;
            }
            else
            {
               return 0.01472233;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.52778512)
      {
         if(f[34] <= 0.98291508)
         {
            return 0.00111116;
         }
         else
         {
            if(f[27] <= 0.33938585)
            {
               return 0.02116090;
            }
            else
            {
               return 0.00454924;
            }
         }
      }
      else
      {
         if(f[33] <= 0.57213666)
         {
            if(f[12] <= 46.95496622)
            {
               return 0.00971159;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[37] <= 0.16280826)
            {
               return -0.00706133;
            }
            else
            {
               return 0.00132718;
            }
         }
      }
   }
}

double AQ_M1_Tree_36(const double &f[])
{
   if(f[18] <= 0.03381177)
   {
      if(f[31] <= 1.10119894)
      {
         if(f[0] <= 0.62350000)
         {
            return 0.00974577;
         }
         else
         {
            if(f[16] <= 11.31588819)
            {
               return -0.00014998;
            }
            else
            {
               return 0.01302912;
            }
         }
      }
      else
      {
         return 0.00781421;
      }
   }
   else
   {
      if(f[23] <= 0.98617891)
      {
         if(f[21] <= -0.04735944)
         {
            if(f[6] <= 22.31072276)
            {
               return 0.00918029;
            }
            else
            {
               return -0.01054696;
            }
         }
         else
         {
            if(f[29] <= 0.38925618)
            {
               return 0.01144673;
            }
            else
            {
               return 0.00085814;
            }
         }
      }
      else
      {
         if(f[7] <= 1.40127054)
         {
            if(f[6] <= 53.37298677)
            {
               return -0.00386180;
            }
            else
            {
               return -0.01719233;
            }
         }
         else
         {
            if(f[7] <= 2.06748549)
            {
               return 0.01082352;
            }
            else
            {
               return -0.00895221;
            }
         }
      }
   }
}

double AQ_M1_Tree_37(const double &f[])
{
   if(f[21] <= -0.18976191)
   {
      if(f[7] <= -2.55772800)
      {
         return 0.00949121;
      }
      else
      {
         if(f[28] <= 1.72009900)
         {
            return 0.00355741;
         }
         else
         {
            if(f[37] <= -0.22695468)
            {
               return -0.00943068;
            }
            else
            {
               return -0.00207027;
            }
         }
      }
   }
   else
   {
      if(f[17] <= -0.11093997)
      {
         if(f[7] <= -0.76858908)
         {
            if(f[33] <= 0.46626208)
            {
               return 0.00694241;
            }
            else
            {
               return -0.00633366;
            }
         }
         else
         {
            if(f[12] <= 51.03305701)
            {
               return 0.01066622;
            }
            else
            {
               return -0.00064145;
            }
         }
      }
      else
      {
         if(f[12] <= 35.14599313)
         {
            if(f[22] <= 0.52159270)
            {
               return -0.00318291;
            }
            else
            {
               return 0.00482200;
            }
         }
         else
         {
            if(f[14] <= 0.33976902)
            {
               return -0.00758735;
            }
            else
            {
               return 0.00488724;
            }
         }
      }
   }
}

double AQ_M1_Tree_38(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[12] <= 31.49941890)
      {
         if(f[31] <= -1.46983011)
         {
            return 0.01354100;
         }
         else
         {
            if(f[12] <= 14.53996301)
            {
               return 0.00911430;
            }
            else
            {
               return -0.00483006;
            }
         }
      }
      else
      {
         if(f[23] <= 1.04968381)
         {
            if(f[13] <= -0.03150791)
            {
               return 0.00153264;
            }
            else
            {
               return 0.01887171;
            }
         }
         else
         {
            return -0.00362280;
         }
      }
   }
   else
   {
      if(f[13] <= 0.91910196)
      {
         if(f[9] <= 46.43759625)
         {
            if(f[35] <= 1.35593268)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01704663;
            }
         }
         else
         {
            return -0.00742523;
         }
      }
      else
      {
         if(f[16] <= 5.85522241)
         {
            return -0.00050825;
         }
         else
         {
            if(f[9] <= 59.18788616)
            {
               return 0.01184834;
            }
            else
            {
               return -0.00989013;
            }
         }
      }
   }
}

double AQ_M1_Tree_39(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 20.42581651)
      {
         if(f[13] <= -1.08302915)
         {
            if(f[20] <= 24.47825328)
            {
               return 0.02453567;
            }
            else
            {
               return 0.00010479;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[19] <= 0.03895083)
         {
            if(f[33] <= 1.68567721)
            {
               return 0.00182843;
            }
            else
            {
               return -0.00732816;
            }
         }
         else
         {
            return -0.00553291;
         }
      }
   }
   else
   {
      if(f[9] <= 20.42581651)
      {
         if(f[14] <= -0.51348481)
         {
            return 0.00433201;
         }
         else
         {
            if(f[13] <= 1.07400489)
            {
               return 0.00345575;
            }
            else
            {
               return -0.01684445;
            }
         }
      }
      else
      {
         if(f[37] <= -0.72947329)
         {
            return 0.01174287;
         }
         else
         {
            if(f[13] <= 0.91910196)
            {
               return 0.01167010;
            }
            else
            {
               return 0.00064894;
            }
         }
      }
   }
}

double AQ_M1_Tree_40(const double &f[])
{
   if(f[13] <= 2.72003744)
   {
      if(f[13] <= -2.58273182)
      {
         if(f[10] <= -1.98572393)
         {
            return 0.00474046;
         }
         else
         {
            if(f[14] <= -0.92812840)
            {
               return 0.00396643;
            }
            else
            {
               return -0.02555459;
            }
         }
      }
      else
      {
         if(f[33] <= 0.02253351)
         {
            if(f[6] <= 24.61068926)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01798993;
            }
         }
         else
         {
            if(f[13] <= -2.18241500)
            {
               return 0.00860405;
            }
            else
            {
               return 0.00012632;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 1.87743819)
      {
         return 0.02321051;
      }
      else
      {
         return -0.00023830;
      }
   }
}

double AQ_M1_Tree_41(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[7] <= -0.84156959)
      {
         if(f[12] <= 63.89411401)
         {
            if(f[12] <= 51.69050978)
            {
               return -0.00215627;
            }
            else
            {
               return -0.01368897;
            }
         }
         else
         {
            if(f[7] <= -1.74926293)
            {
               return -0.00325596;
            }
            else
            {
               return 0.01960317;
            }
         }
      }
      else
      {
         if(f[15] <= -1.06558828)
         {
            if(f[10] <= 0.69558161)
            {
               return 0.00288361;
            }
            else
            {
               return 0.01481052;
            }
         }
         else
         {
            if(f[15] <= 4.04834877)
            {
               return -0.00021836;
            }
            else
            {
               return 0.00999824;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -10.05248347)
      {
         return 0.01010741;
      }
      else
      {
         if(f[31] <= 1.37919247)
         {
            if(f[36] <= 0.03063307)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01323305;
            }
         }
         else
         {
            return 0.00425484;
         }
      }
   }
}

double AQ_M1_Tree_42(const double &f[])
{
   if(f[10] <= 0.44344065)
   {
      if(f[23] <= 0.72950038)
      {
         if(f[36] <= 0.06120152)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01196491;
         }
      }
      else
      {
         if(f[18] <= 0.14557932)
         {
            if(f[36] <= 0.02239964)
            {
               return 0.01126370;
            }
            else
            {
               return 0.00056031;
            }
         }
         else
         {
            if(f[9] <= 42.47639614)
            {
               return -0.00732374;
            }
            else
            {
               return 0.00372785;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 49.88618506)
      {
         if(f[11] <= 0.00000000)
         {
            return -0.00363664;
         }
         else
         {
            if(f[10] <= 1.99173423)
            {
               return 0.00732176;
            }
            else
            {
               return -0.00118626;
            }
         }
      }
      else
      {
         if(f[14] <= 1.27222258)
         {
            if(f[15] <= -1.26195084)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01883767;
            }
         }
         else
         {
            return 0.00282958;
         }
      }
   }
}

double AQ_M1_Tree_43(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[10] <= 1.41183723)
      {
         if(f[32] <= 1.85896303)
         {
            if(f[13] <= -2.72601817)
            {
               return -0.01358798;
            }
            else
            {
               return 0.00033449;
            }
         }
         else
         {
            return -0.00653702;
         }
      }
      else
      {
         if(f[32] <= 1.21287526)
         {
            return -0.01937479;
         }
         else
         {
            return 0.00003424;
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[18] <= -0.12006090)
         {
            return 0.00798787;
         }
         else
         {
            if(f[19] <= 0.03656638)
            {
               return -0.01645158;
            }
            else
            {
               return -0.00226176;
            }
         }
      }
      else
      {
         if(f[38] <= -0.70710678)
         {
            if(f[13] <= 1.19725876)
            {
               return 0.01072344;
            }
            else
            {
               return -0.00497752;
            }
         }
         else
         {
            if(f[27] <= 0.34305379)
            {
               return 0.01008106;
            }
            else
            {
               return 0.00025652;
            }
         }
      }
   }
}

double AQ_M1_Tree_44(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[16] <= 6.44684897)
         {
            if(f[7] <= -0.32328881)
            {
               return -0.00434434;
            }
            else
            {
               return 0.00056210;
            }
         }
         else
         {
            if(f[6] <= 40.54711289)
            {
               return -0.01755980;
            }
            else
            {
               return 0.00129367;
            }
         }
      }
      else
      {
         return 0.01711640;
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[13] <= 0.81573189)
         {
            return 0.01456328;
         }
         else
         {
            if(f[13] <= 2.38970560)
            {
               return -0.00675644;
            }
            else
            {
               return 0.00739711;
            }
         }
      }
      else
      {
         if(f[38] <= -0.88144907)
         {
            if(f[33] <= 1.78115716)
            {
               return 0.00186667;
            }
            else
            {
               return -0.01107707;
            }
         }
         else
         {
            if(f[7] <= -1.39783115)
            {
               return -0.00477237;
            }
            else
            {
               return 0.00674527;
            }
         }
      }
   }
}

double AQ_M1_Tree_45(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[37] <= -0.68322630)
      {
         if(f[22] <= 0.17647110)
         {
            if(f[34] <= 1.18545754)
            {
               return 0.00718565;
            }
            else
            {
               return -0.00756892;
            }
         }
         else
         {
            return -0.01208673;
         }
      }
      else
      {
         if(f[12] <= 15.45262406)
         {
            return 0.01123648;
         }
         else
         {
            if(f[12] <= 35.88645144)
            {
               return -0.00334910;
            }
            else
            {
               return 0.00205478;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[13] <= 1.07400489)
         {
            return 0.00455285;
         }
         else
         {
            return -0.00609579;
         }
      }
      else
      {
         if(f[10] <= 1.99173423)
         {
            if(f[13] <= 2.57924081)
            {
               return 0.00404994;
            }
            else
            {
               return 0.02005581;
            }
         }
         else
         {
            if(f[34] <= 0.28389318)
            {
               return 0.00764918;
            }
            else
            {
               return -0.00639212;
            }
         }
      }
   }
}

double AQ_M1_Tree_46(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[36] <= 0.02276728)
      {
         if(f[13] <= -1.38268997)
         {
            if(f[37] <= -0.25881905)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02523454;
            }
         }
         else
         {
            return -0.00443046;
         }
      }
      else
      {
         if(f[33] <= 1.82133101)
         {
            if(f[10] <= 1.41183723)
            {
               return -0.00025050;
            }
            else
            {
               return -0.01482325;
            }
         }
         else
         {
            return -0.00594302;
         }
      }
   }
   else
   {
      if(f[9] <= 21.29045574)
      {
         if(f[38] <= -0.52778512)
         {
            if(f[6] <= 26.30506645)
            {
               return 0.01153358;
            }
            else
            {
               return -0.00949246;
            }
         }
         else
         {
            if(f[15] <= 0.93982393)
            {
               return -0.01489797;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[20] <= 17.70997226)
         {
            return 0.01547718;
         }
         else
         {
            return 0.00279239;
         }
      }
   }
}

double AQ_M1_Tree_47(const double &f[])
{
   if(f[13] <= 2.54694119)
   {
      if(f[20] <= 49.67721911)
      {
         if(f[16] <= -7.99865191)
         {
            if(f[33] <= 1.07573278)
            {
               return 0.00248966;
            }
            else
            {
               return -0.01158983;
            }
         }
         else
         {
            if(f[15] <= -1.09348678)
            {
               return 0.00482643;
            }
            else
            {
               return 0.00006017;
            }
         }
      }
      else
      {
         if(f[32] <= 2.35794756)
         {
            if(f[16] <= -0.31328303)
            {
               return -0.00119071;
            }
            else
            {
               return -0.01628690;
            }
         }
         else
         {
            if(f[16] <= 5.11302082)
            {
               return -0.00234154;
            }
            else
            {
               return 0.01119523;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.90545989)
      {
         return 0.01840563;
      }
      else
      {
         if(f[33] <= 4.04214774)
         {
            if(f[16] <= 3.40778133)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01594908;
            }
         }
         else
         {
            return 0.00546663;
         }
      }
   }
}

double AQ_M1_Tree_48(const double &f[])
{
   if(f[36] <= 0.06086361)
   {
      if(f[7] <= 0.13882896)
      {
         if(f[7] <= -2.19452693)
         {
            return 0.00753717;
         }
         else
         {
            if(f[7] <= -1.78016363)
            {
               return -0.01262971;
            }
            else
            {
               return -0.00057173;
            }
         }
      }
      else
      {
         if(f[27] <= 0.46282476)
         {
            if(f[27] <= 0.01219485)
            {
               return -0.00475872;
            }
            else
            {
               return 0.00754172;
            }
         }
         else
         {
            return -0.00116728;
         }
      }
   }
   else
   {
      if(f[31] <= -0.22109216)
      {
         if(f[37] <= 0.22695468)
         {
            return -0.00334259;
         }
         else
         {
            return 0.00825929;
         }
      }
      else
      {
         if(f[35] <= 1.51219096)
         {
            if(f[12] <= 24.45007325)
            {
               return 0.00651293;
            }
            else
            {
               return -0.00413694;
            }
         }
         else
         {
            if(f[6] <= 35.70292194)
            {
               return -0.00412716;
            }
            else
            {
               return -0.01303922;
            }
         }
      }
   }
}

double AQ_M1_Tree_49(const double &f[])
{
   if(f[13] <= 2.61565340)
   {
      if(f[13] <= -2.58273182)
      {
         if(f[10] <= -1.98572393)
         {
            return 0.00474256;
         }
         else
         {
            if(f[14] <= -0.92812840)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02428827;
            }
         }
      }
      else
      {
         if(f[13] <= -2.18241500)
         {
            if(f[12] <= 55.49586373)
            {
               return 0.01495786;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= -0.63214302)
            {
               return -0.00362721;
            }
            else
            {
               return 0.00062316;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.93044386)
      {
         if(f[7] <= 0.56377765)
         {
            return 0.00102898;
         }
         else
         {
            return 0.03037139;
         }
      }
      else
      {
         if(f[7] <= 2.06748549)
         {
            return 0.00460527;
         }
         else
         {
            return -0.01395746;
         }
      }
   }
}

double AQ_M1_Tree_50(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[9] <= 21.18067481)
         {
            if(f[16] <= -0.49097409)
            {
               return -0.00946125;
            }
            else
            {
               return 0.01096901;
            }
         }
         else
         {
            if(f[6] <= 40.10154935)
            {
               return -0.00771491;
            }
            else
            {
               return 0.00104006;
            }
         }
      }
      else
      {
         return 0.01945321;
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[24] <= 1.30074876)
         {
            if(f[26] <= 0.24387097)
            {
               return 0.00258690;
            }
            else
            {
               return -0.00791271;
            }
         }
         else
         {
            if(f[9] <= 18.39029615)
            {
               return 0.01471416;
            }
            else
            {
               return -0.00148391;
            }
         }
      }
      else
      {
         if(f[24] <= 0.92214589)
         {
            if(f[9] <= 65.76934710)
            {
               return 0.00657521;
            }
            else
            {
               return -0.00804365;
            }
         }
         else
         {
            return 0.00020671;
         }
      }
   }
}

double AQ_M1_Tree_51(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[12] <= 35.88645144)
      {
         if(f[33] <= 1.82133101)
         {
            if(f[33] <= 0.43084733)
            {
               return -0.00544825;
            }
            else
            {
               return 0.00267739;
            }
         }
         else
         {
            if(f[34] <= 1.99645929)
            {
               return -0.01230904;
            }
            else
            {
               return -0.00185646;
            }
         }
      }
      else
      {
         if(f[6] <= 56.50780947)
         {
            if(f[13] <= 0.02500466)
            {
               return 0.00085524;
            }
            else
            {
               return 0.01648954;
            }
         }
         else
         {
            return -0.01174267;
         }
      }
   }
   else
   {
      if(f[7] <= 0.83647514)
      {
         if(f[6] <= 46.65419617)
         {
            return 0.00191056;
         }
         else
         {
            return -0.01141944;
         }
      }
      else
      {
         if(f[9] <= 61.88055696)
         {
            if(f[12] <= 26.80310031)
            {
               return 0.00064116;
            }
            else
            {
               return 0.01169590;
            }
         }
         else
         {
            return -0.00551744;
         }
      }
   }
}

double AQ_M1_Tree_52(const double &f[])
{
   if(f[36] <= 0.06213041)
   {
      if(f[35] <= 1.58918121)
      {
         if(f[9] <= 36.32204906)
         {
            if(f[15] <= -2.06872173)
            {
               return -0.01051582;
            }
            else
            {
               return -0.00117909;
            }
         }
         else
         {
            return 0.00192258;
         }
      }
      else
      {
         if(f[16] <= 5.50864384)
         {
            if(f[6] <= 53.37298677)
            {
               return 0.00308767;
            }
            else
            {
               return -0.00893624;
            }
         }
         else
         {
            if(f[9] <= 59.18788616)
            {
               return 0.01441157;
            }
            else
            {
               return -0.00431436;
            }
         }
      }
   }
   else
   {
      if(f[28] <= 3.04609303)
      {
         if(f[9] <= 18.16344606)
         {
            return 0.00777423;
         }
         else
         {
            if(f[29] <= 1.07861342)
            {
               return 0.00087130;
            }
            else
            {
               return -0.00637288;
            }
         }
      }
      else
      {
         if(f[9] <= 52.52780589)
         {
            return -0.00881172;
         }
         else
         {
            return 0.00477587;
         }
      }
   }
}

double AQ_M1_Tree_53(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[16] <= 7.06121130)
         {
            if(f[10] <= 1.41183723)
            {
               return -0.00019716;
            }
            else
            {
               return -0.01500492;
            }
         }
         else
         {
            if(f[13] <= -0.56335158)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01543452;
            }
         }
      }
      else
      {
         return 0.02075766;
      }
   }
   else
   {
      if(f[13] <= 0.81573189)
      {
         if(f[28] <= 2.27400885)
         {
            return 0.00000000;
         }
         else
         {
            if(f[12] <= 22.13173355)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02284470;
            }
         }
      }
      else
      {
         if(f[18] <= 0.00974669)
         {
            if(f[15] <= 0.36063050)
            {
               return 0.00014905;
            }
            else
            {
               return 0.00823575;
            }
         }
         else
         {
            if(f[23] <= 1.16956668)
            {
               return 0.00050696;
            }
            else
            {
               return -0.00921561;
            }
         }
      }
   }
}

double AQ_M1_Tree_54(const double &f[])
{
   if(f[13] <= 0.50667113)
   {
      if(f[36] <= 0.09153617)
      {
         if(f[10] <= -0.02033045)
         {
            if(f[7] <= 0.04911619)
            {
               return -0.00008496;
            }
            else
            {
               return 0.00755262;
            }
         }
         else
         {
            if(f[12] <= 46.55897038)
            {
               return -0.00416625;
            }
            else
            {
               return 0.01341905;
            }
         }
      }
      else
      {
         return -0.00652311;
      }
   }
   else
   {
      if(f[6] <= 46.65419617)
      {
         if(f[6] <= 44.21193544)
         {
            if(f[13] <= 0.72767041)
            {
               return 0.01212034;
            }
            else
            {
               return 0.00140639;
            }
         }
         else
         {
            return 0.02010447;
         }
      }
      else
      {
         if(f[15] <= 1.90354369)
         {
            if(f[9] <= 40.63893167)
            {
               return -0.01948635;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[36] <= 0.05610267)
            {
               return 0.00783059;
            }
            else
            {
               return -0.00891007;
            }
         }
      }
   }
}

double AQ_M1_Tree_55(const double &f[])
{
   if(f[13] <= -0.41739710)
   {
      if(f[12] <= 44.85359295)
      {
         if(f[24] <= 1.15870875)
         {
            return -0.00669338;
         }
         else
         {
            if(f[13] <= -1.06866617)
            {
               return 0.00476130;
            }
            else
            {
               return -0.00636367;
            }
         }
      }
      else
      {
         if(f[13] <= -2.45154476)
         {
            if(f[10] <= -1.54879528)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02015237;
            }
         }
         else
         {
            return 0.00595667;
         }
      }
   }
   else
   {
      if(f[10] <= -1.11269069)
      {
         if(f[17] <= -0.25645822)
         {
            return -0.00489188;
         }
         else
         {
            return 0.01772188;
         }
      }
      else
      {
         if(f[13] <= 2.61565340)
         {
            if(f[12] <= 42.15255489)
            {
               return 0.00197806;
            }
            else
            {
               return -0.00412234;
            }
         }
         else
         {
            if(f[10] <= 1.93044386)
            {
               return 0.02082288;
            }
            else
            {
               return -0.00211735;
            }
         }
      }
   }
}

double AQ_M1_Tree_56(const double &f[])
{
   if(f[20] <= 49.12487442)
   {
      if(f[7] <= -0.84156959)
      {
         if(f[37] <= 0.47114435)
         {
            if(f[9] <= 67.14154352)
            {
               return -0.00665038;
            }
            else
            {
               return 0.00767040;
            }
         }
         else
         {
            if(f[36] <= 0.03240216)
            {
               return 0.01568528;
            }
            else
            {
               return -0.00109048;
            }
         }
      }
      else
      {
         if(f[15] <= -1.40952124)
         {
            if(f[7] <= -0.15179507)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01334535;
            }
         }
         else
         {
            if(f[10] <= -1.52130332)
            {
               return 0.01076688;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.83239815)
      {
         return 0.00881839;
      }
      else
      {
         if(f[25] <= 0.93668914)
         {
            if(f[24] <= 1.75262599)
            {
               return -0.01367298;
            }
            else
            {
               return 0.00034518;
            }
         }
         else
         {
            return 0.00234725;
         }
      }
   }
}

double AQ_M1_Tree_57(const double &f[])
{
   if(f[20] <= 49.12487442)
   {
      if(f[15] <= -3.35866982)
      {
         if(f[12] <= 20.92936703)
         {
            return 0.00318465;
         }
         else
         {
            if(f[15] <= -4.46854065)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01532573;
            }
         }
      }
      else
      {
         if(f[12] <= 69.00191675)
         {
            if(f[22] <= 0.56214585)
            {
               return 0.00049124;
            }
            else
            {
               return 0.00848541;
            }
         }
         else
         {
            if(f[38] <= 0.47114435)
            {
               return 0.01953703;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.83239815)
      {
         return 0.00788244;
      }
      else
      {
         if(f[22] <= 0.52821302)
         {
            if(f[27] <= 0.08020944)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01532030;
            }
         }
         else
         {
            if(f[36] <= 0.03660609)
            {
               return 0.00787076;
            }
            else
            {
               return -0.00647490;
            }
         }
      }
   }
}

double AQ_M1_Tree_58(const double &f[])
{
   if(f[33] <= 1.43653133)
   {
      if(f[9] <= 64.93626106)
      {
         if(f[10] <= 0.74771129)
         {
            return -0.00029498;
         }
         else
         {
            if(f[10] <= 1.43463796)
            {
               return 0.00827549;
            }
            else
            {
               return -0.00230300;
            }
         }
      }
      else
      {
         if(f[17] <= 0.11784560)
         {
            return 0.01729074;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[7] <= -0.25743037)
      {
         if(f[33] <= 3.17344510)
         {
            if(f[7] <= -2.19452693)
            {
               return 0.01293859;
            }
            else
            {
               return -0.00326827;
            }
         }
         else
         {
            if(f[28] <= 3.14224407)
            {
               return -0.01188658;
            }
            else
            {
               return 0.00070659;
            }
         }
      }
      else
      {
         if(f[9] <= 59.18788616)
         {
            if(f[36] <= 0.06056149)
            {
               return 0.00572981;
            }
            else
            {
               return -0.00478828;
            }
         }
         else
         {
            return -0.01673384;
         }
      }
   }
}

double AQ_M1_Tree_59(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[7] <= -0.32328881)
      {
         if(f[33] <= 3.17344510)
         {
            if(f[7] <= -1.22168543)
            {
               return 0.00266654;
            }
            else
            {
               return -0.00335705;
            }
         }
         else
         {
            if(f[20] <= 40.26644164)
            {
               return -0.01217367;
            }
            else
            {
               return 0.00178812;
            }
         }
      }
      else
      {
         if(f[15] <= -1.70714649)
         {
            if(f[20] <= 37.77302605)
            {
               return 0.01576701;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= 2.72003744)
            {
               return 0.00054761;
            }
            else
            {
               return 0.01352887;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.78016363)
      {
         return 0.00335120;
      }
      else
      {
         if(f[25] <= 0.94121112)
         {
            if(f[21] <= -0.52810542)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01389531;
            }
         }
         else
         {
            return 0.00019473;
         }
      }
   }
}

double AQ_M1_Tree_60(const double &f[])
{
   if(f[7] <= 2.28909368)
   {
      if(f[13] <= 2.54694119)
      {
         if(f[16] <= 11.31588819)
         {
            if(f[13] <= -2.72601817)
            {
               return -0.01372422;
            }
            else
            {
               return 0.00031870;
            }
         }
         else
         {
            if(f[28] <= 2.42259714)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02488052;
            }
         }
      }
      else
      {
         if(f[10] <= 1.90545989)
         {
            return 0.01817126;
         }
         else
         {
            if(f[6] <= 30.03646922)
            {
               return -0.00484140;
            }
            else
            {
               return 0.00716583;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 1.07971080)
      {
         if(f[17] <= -0.01975972)
         {
            return 0.00797828;
         }
         else
         {
            if(f[28] <= 2.61194094)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01122014;
            }
         }
      }
      else
      {
         if(f[30] <= 0.49929151)
         {
            return 0.00000000;
         }
         else
         {
            return -0.02148587;
         }
      }
   }
}

double AQ_M1_Tree_61(const double &f[])
{
   if(f[11] <= 0.00000000)
   {
      if(f[24] <= 0.78857188)
      {
         if(f[6] <= 23.65745127)
         {
            if(f[9] <= 16.13548509)
            {
               return 0.02105880;
            }
            else
            {
               return -0.00025091;
            }
         }
         else
         {
            if(f[9] <= 42.47639614)
            {
               return -0.01069834;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[36] <= 0.08340159)
         {
            return 0.00186917;
         }
         else
         {
            return -0.00594421;
         }
      }
   }
   else
   {
      if(f[24] <= 0.86311737)
      {
         if(f[9] <= 20.42581651)
         {
            if(f[6] <= 22.13165971)
            {
               return -0.01903027;
            }
            else
            {
               return 0.00244948;
            }
         }
         else
         {
            return 0.00688774;
         }
      }
      else
      {
         if(f[6] <= 24.61068926)
         {
            if(f[22] <= 0.53844203)
            {
               return 0.00143740;
            }
            else
            {
               return 0.02282077;
            }
         }
         else
         {
            return -0.00271151;
         }
      }
   }
}

double AQ_M1_Tree_62(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[13] <= 2.61565340)
      {
         if(f[7] <= -0.96380367)
         {
            if(f[7] <= -1.24043214)
            {
               return -0.00011774;
            }
            else
            {
               return -0.00909825;
            }
         }
         else
         {
            if(f[6] <= 38.46161287)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00548918;
            }
         }
      }
      else
      {
         if(f[7] <= 2.06748549)
         {
            if(f[7] <= 0.58136615)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02347104;
            }
         }
         else
         {
            return -0.00351302;
         }
      }
   }
   else
   {
      if(f[7] <= -1.85825756)
      {
         return 0.00607327;
      }
      else
      {
         if(f[25] <= 0.94121112)
         {
            if(f[22] <= 0.67754369)
            {
               return -0.01295829;
            }
            else
            {
               return -0.00131634;
            }
         }
         else
         {
            if(f[19] <= -0.12194677)
            {
               return -0.00374680;
            }
            else
            {
               return 0.01014830;
            }
         }
      }
   }
}

double AQ_M1_Tree_63(const double &f[])
{
   if(f[10] <= 0.47013028)
   {
      if(f[23] <= 0.70790643)
      {
         return -0.00694083;
      }
      else
      {
         if(f[9] <= 42.47639614)
         {
            if(f[32] <= 1.85896303)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00738033;
            }
         }
         else
         {
            if(f[9] <= 45.90915490)
            {
               return 0.01485160;
            }
            else
            {
               return 0.00068453;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 41.02635942)
      {
         if(f[20] <= 25.44841887)
         {
            if(f[12] <= 23.39074309)
            {
               return -0.00137048;
            }
            else
            {
               return 0.01177415;
            }
         }
         else
         {
            if(f[12] <= 21.92949511)
            {
               return 0.00852134;
            }
            else
            {
               return -0.00055619;
            }
         }
      }
      else
      {
         if(f[34] <= 0.23206078)
         {
            return 0.00625863;
         }
         else
         {
            if(f[24] <= 0.79331072)
            {
               return 0.00162528;
            }
            else
            {
               return -0.00839321;
            }
         }
      }
   }
}

double AQ_M1_Tree_64(const double &f[])
{
   if(f[13] <= 2.35053596)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[12] <= 55.37256798)
         {
            if(f[13] <= -2.18241500)
            {
               return 0.01206678;
            }
            else
            {
               return -0.00043750;
            }
         }
         else
         {
            if(f[13] <= -2.38970560)
            {
               return -0.01338373;
            }
            else
            {
               return -0.00282362;
            }
         }
      }
      else
      {
         return 0.01639588;
      }
   }
   else
   {
      if(f[7] <= 2.12611933)
      {
         if(f[16] <= 2.52759389)
         {
            if(f[36] <= 0.05610267)
            {
               return -0.00508649;
            }
            else
            {
               return 0.01024313;
            }
         }
         else
         {
            if(f[30] <= 0.56790630)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01973635;
            }
         }
      }
      else
      {
         return -0.00687871;
      }
   }
}

double AQ_M1_Tree_65(const double &f[])
{
   if(f[13] <= 2.58977979)
   {
      if(f[16] <= 11.74853531)
      {
         if(f[16] <= 7.06121130)
         {
            if(f[7] <= 0.70540953)
            {
               return -0.00139817;
            }
            else
            {
               return 0.00244112;
            }
         }
         else
         {
            if(f[10] <= 2.43846015)
            {
               return -0.00846717;
            }
            else
            {
               return 0.00617011;
            }
         }
      }
      else
      {
         if(f[26] <= 0.80980846)
         {
            if(f[13] <= 0.69869054)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02464531;
            }
         }
         else
         {
            return -0.00338773;
         }
      }
   }
   else
   {
      if(f[10] <= 1.90545989)
      {
         if(f[12] <= 58.02596662)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02669496;
         }
      }
      else
      {
         if(f[9] <= 64.57021734)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01655762;
         }
      }
   }
}

double AQ_M1_Tree_66(const double &f[])
{
   if(f[27] <= 0.67948977)
   {
      if(f[13] <= 2.61565340)
      {
         if(f[16] <= 11.74853531)
         {
            if(f[6] <= 24.22130000)
            {
               return 0.00263297;
            }
            else
            {
               return -0.00075339;
            }
         }
         else
         {
            return 0.01141903;
         }
      }
      else
      {
         if(f[10] <= 1.93044386)
         {
            return 0.01848901;
         }
         else
         {
            return -0.00372585;
         }
      }
   }
   else
   {
      if(f[38] <= -0.77259657)
      {
         if(f[13] <= 1.01797746)
         {
            if(f[34] <= 0.39483229)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01667785;
            }
         }
         else
         {
            return -0.00275505;
         }
      }
      else
      {
         if(f[36] <= 0.07232899)
         {
            if(f[20] <= 19.03519566)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01525248;
            }
         }
         else
         {
            if(f[29] <= 0.33536983)
            {
               return -0.00560541;
            }
            else
            {
               return 0.00896154;
            }
         }
      }
   }
}

double AQ_M1_Tree_67(const double &f[])
{
   if(f[9] <= 27.15666428)
   {
      if(f[10] <= -0.16654072)
      {
         if(f[10] <= -0.32972829)
         {
            if(f[22] <= 0.21056854)
            {
               return 0.00231677;
            }
            else
            {
               return -0.00678727;
            }
         }
         else
         {
            if(f[34] <= 1.08730574)
            {
               return 0.02095605;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[10] <= 0.44344065)
         {
            if(f[18] <= -0.00483302)
            {
               return -0.00224105;
            }
            else
            {
               return -0.01335608;
            }
         }
         else
         {
            return -0.00006393;
         }
      }
   }
   else
   {
      if(f[15] <= 3.43089745)
      {
         if(f[20] <= 15.35741515)
         {
            return 0.01132354;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[9] <= 59.18788616)
         {
            if(f[16] <= 4.96694855)
            {
               return -0.00055544;
            }
            else
            {
               return 0.01474385;
            }
         }
         else
         {
            return -0.00857428;
         }
      }
   }
}

double AQ_M1_Tree_68(const double &f[])
{
   if(f[7] <= 0.70540953)
   {
      if(f[33] <= 1.43653133)
      {
         if(f[7] <= 0.53037439)
         {
            if(f[10] <= 1.56133948)
            {
               return 0.00158489;
            }
            else
            {
               return -0.01017480;
            }
         }
         else
         {
            return -0.01012405;
         }
      }
      else
      {
         return -0.00387439;
      }
   }
   else
   {
      if(f[6] <= 40.10154935)
      {
         if(f[12] <= 23.88230801)
         {
            if(f[10] <= 1.16658667)
            {
               return 0.01049052;
            }
            else
            {
               return -0.00680988;
            }
         }
         else
         {
            if(f[13] <= 2.68985174)
            {
               return -0.00384080;
            }
            else
            {
               return 0.01492893;
            }
         }
      }
      else
      {
         if(f[7] <= 2.28909368)
         {
            if(f[9] <= 27.50234534)
            {
               return -0.00200401;
            }
            else
            {
               return 0.01757582;
            }
         }
         else
         {
            if(f[25] <= 0.91625150)
            {
               return -0.00998522;
            }
            else
            {
               return 0.00926288;
            }
         }
      }
   }
}

double AQ_M1_Tree_69(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[37] <= -0.77259657)
      {
         return -0.00589154;
      }
      else
      {
         if(f[9] <= 16.13548509)
         {
            if(f[6] <= 24.09435173)
            {
               return 0.01970543;
            }
            else
            {
               return -0.00670066;
            }
         }
         else
         {
            if(f[36] <= 0.05902877)
            {
               return 0.00146668;
            }
            else
            {
               return -0.00297416;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.72947329)
      {
         if(f[33] <= 0.33643980)
         {
            return -0.00285776;
         }
         else
         {
            if(f[4] <= 4.50000000)
            {
               return 0.01366425;
            }
            else
            {
               return -0.00240682;
            }
         }
      }
      else
      {
         if(f[18] <= 0.02667195)
         {
            if(f[35] <= 1.58918121)
            {
               return -0.00072034;
            }
            else
            {
               return 0.00697439;
            }
         }
         else
         {
            if(f[29] <= 1.50254885)
            {
               return -0.00702645;
            }
            else
            {
               return 0.00220368;
            }
         }
      }
   }
}

double AQ_M1_Tree_70(const double &f[])
{
   if(f[25] <= 0.57572983)
   {
      if(f[28] <= 2.59402361)
      {
         if(f[37] <= 0.52778512)
         {
            if(f[22] <= 0.24093501)
            {
               return 0.00870885;
            }
            else
            {
               return -0.00331537;
            }
         }
         else
         {
            return 0.01468637;
         }
      }
      else
      {
         if(f[33] <= 0.38449132)
         {
            return -0.01142452;
         }
         else
         {
            return 0.00200248;
         }
      }
   }
   else
   {
      if(f[33] <= 1.45643884)
      {
         if(f[17] <= 0.69325539)
         {
            if(f[19] <= 0.24067276)
            {
               return 0.00114795;
            }
            else
            {
               return -0.00713187;
            }
         }
         else
         {
            return 0.01739058;
         }
      }
      else
      {
         if(f[25] <= 0.90616003)
         {
            if(f[6] <= 41.26494586)
            {
               return -0.00731946;
            }
            else
            {
               return 0.00099206;
            }
         }
         else
         {
            if(f[21] <= 0.18119453)
            {
               return -0.00237394;
            }
            else
            {
               return 0.00839082;
            }
         }
      }
   }
}

double AQ_M1_Tree_71(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[10] <= 1.41183723)
      {
         if(f[15] <= 0.98464178)
         {
            if(f[20] <= 25.72528787)
            {
               return 0.00473177;
            }
            else
            {
               return -0.00084914;
            }
         }
         else
         {
            if(f[9] <= 21.18067481)
            {
               return 0.00419926;
            }
            else
            {
               return -0.00636078;
            }
         }
      }
      else
      {
         if(f[19] <= 0.15516710)
         {
            return -0.02461828;
         }
         else
         {
            return 0.00535909;
         }
      }
   }
   else
   {
      if(f[9] <= 21.29045574)
      {
         if(f[17] <= -0.33529787)
         {
            return 0.00706304;
         }
         else
         {
            return -0.00708277;
         }
      }
      else
      {
         if(f[12] <= 24.45007325)
         {
            if(f[24] <= 1.41678103)
            {
               return 0.01487489;
            }
            else
            {
               return -0.00136902;
            }
         }
         else
         {
            if(f[12] <= 25.74949680)
            {
               return -0.00896976;
            }
            else
            {
               return 0.00371504;
            }
         }
      }
   }
}

double AQ_M1_Tree_72(const double &f[])
{
   if(f[36] <= 0.06213041)
   {
      if(f[7] <= 0.13882896)
      {
         if(f[7] <= -2.19452693)
         {
            return 0.00894533;
         }
         else
         {
            if(f[16] <= -6.74973161)
            {
               return -0.01245844;
            }
            else
            {
               return -0.00090764;
            }
         }
      }
      else
      {
         if(f[10] <= -0.16654072)
         {
            return 0.01296283;
         }
         else
         {
            if(f[9] <= 67.77710891)
            {
               return 0.00252016;
            }
            else
            {
               return -0.01343312;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 0.08404201)
      {
         if(f[10] <= 0.31998888)
         {
            if(f[24] <= 1.15870875)
            {
               return -0.00534121;
            }
            else
            {
               return 0.00357093;
            }
         }
         else
         {
            return 0.01118574;
         }
      }
      else
      {
         if(f[10] <= -0.68229640)
         {
            if(f[12] <= 42.15255489)
            {
               return -0.02570188;
            }
            else
            {
               return -0.00055760;
            }
         }
         else
         {
            return -0.00286303;
         }
      }
   }
}

double AQ_M1_Tree_73(const double &f[])
{
   if(f[13] <= -2.58273182)
   {
      if(f[9] <= 66.44144662)
      {
         if(f[14] <= -1.08152709)
         {
            return 0.00000000;
         }
         else
         {
            if(f[0] <= 0.77950000)
            {
               return -0.02309840;
            }
            else
            {
               return -0.00147765;
            }
         }
      }
      else
      {
         return 0.01551906;
      }
   }
   else
   {
      if(f[18] <= -0.21222426)
      {
         if(f[0] <= 0.68950000)
         {
            if(f[31] <= 1.06793016)
            {
               return 0.00812318;
            }
            else
            {
               return -0.00685218;
            }
         }
         else
         {
            if(f[7] <= 1.76355700)
            {
               return -0.00653697;
            }
            else
            {
               return 0.00297750;
            }
         }
      }
      else
      {
         if(f[18] <= -0.02600235)
         {
            if(f[0] <= 0.79750000)
            {
               return 0.00552390;
            }
            else
            {
               return -0.00183656;
            }
         }
         else
         {
            if(f[23] <= 0.93888508)
            {
               return 0.00301989;
            }
            else
            {
               return -0.00201705;
            }
         }
      }
   }
}

double AQ_M1_Tree_74(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[12] <= 46.33575651)
      {
         if(f[12] <= 15.45262406)
         {
            return 0.01190720;
         }
         else
         {
            if(f[12] <= 20.05380992)
            {
               return -0.01825551;
            }
            else
            {
               return -0.00403701;
            }
         }
      }
      else
      {
         if(f[12] <= 55.37256798)
         {
            if(f[13] <= -1.96383136)
            {
               return 0.02076049;
            }
            else
            {
               return 0.00259803;
            }
         }
         else
         {
            if(f[12] <= 73.37257170)
            {
               return -0.00558835;
            }
            else
            {
               return 0.01678039;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 56.61992912)
      {
         if(f[9] <= 23.70951071)
         {
            if(f[10] <= -0.90223678)
            {
               return 0.00819131;
            }
            else
            {
               return -0.00263667;
            }
         }
         else
         {
            if(f[17] <= -0.10693021)
            {
               return 0.00649596;
            }
            else
            {
               return 0.00096866;
            }
         }
      }
      else
      {
         return -0.01179412;
      }
   }
}

double AQ_M1_Tree_75(const double &f[])
{
   if(f[9] <= 23.51047300)
   {
      if(f[13] <= -1.08302915)
      {
         if(f[13] <= -2.50008689)
         {
            return -0.01210839;
         }
         else
         {
            if(f[20] <= 24.47825328)
            {
               return 0.02025313;
            }
            else
            {
               return 0.00244519;
            }
         }
      }
      else
      {
         if(f[7] <= 0.66293770)
         {
            return -0.00719242;
         }
         else
         {
            if(f[6] <= 24.30951687)
            {
               return 0.01304018;
            }
            else
            {
               return -0.00395167;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.61679164)
      {
         if(f[9] <= 23.89030501)
         {
            return 0.01535769;
         }
         else
         {
            if(f[12] <= 23.88230801)
            {
               return -0.01394385;
            }
            else
            {
               return -0.00105243;
            }
         }
      }
      else
      {
         if(f[13] <= -0.56335158)
         {
            return 0.02233185;
         }
         else
         {
            if(f[6] <= 50.48612528)
            {
               return 0.00336275;
            }
            else
            {
               return -0.00471549;
            }
         }
      }
   }
}

double AQ_M1_Tree_76(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[16] <= 6.44684897)
      {
         if(f[10] <= 1.41183723)
         {
            if(f[31] <= 2.15959039)
            {
               return 0.00044588;
            }
            else
            {
               return -0.00906951;
            }
         }
         else
         {
            return -0.01508961;
         }
      }
      else
      {
         if(f[24] <= 0.57879507)
         {
            return 0.00000000;
         }
         else
         {
            if(f[13] <= -0.56335158)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01995253;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.72767041)
      {
         if(f[9] <= 41.61909725)
         {
            return 0.02188806;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[13] <= 2.54694119)
         {
            if(f[28] <= 1.70806589)
            {
               return 0.01206767;
            }
            else
            {
               return 0.00003082;
            }
         }
         else
         {
            if(f[10] <= 1.90545989)
            {
               return 0.01875530;
            }
            else
            {
               return -0.00347846;
            }
         }
      }
   }
}

double AQ_M1_Tree_77(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[7] <= -0.84156959)
      {
         if(f[37] <= 0.00000000)
         {
            if(f[9] <= 27.68099349)
            {
               return -0.01735702;
            }
            else
            {
               return -0.00383615;
            }
         }
         else
         {
            if(f[7] <= -1.22168543)
            {
               return 0.00334565;
            }
            else
            {
               return -0.00653174;
            }
         }
      }
      else
      {
         if(f[10] <= -1.54879528)
         {
            if(f[37] <= -0.41248606)
            {
               return -0.00358150;
            }
            else
            {
               return 0.01636393;
            }
         }
         else
         {
            if(f[13] <= 0.59064944)
            {
               return -0.00124965;
            }
            else
            {
               return 0.00255443;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -0.78852481)
      {
         if(f[6] <= 32.09268157)
         {
            return 0.01638554;
         }
         else
         {
            return -0.00378864;
         }
      }
      else
      {
         if(f[12] <= 44.09509290)
         {
            return -0.01466995;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M1_Tree_78(const double &f[])
{
   if(f[36] <= 0.06213041)
   {
      if(f[7] <= 0.13882896)
      {
         if(f[10] <= 0.19991516)
         {
            if(f[37] <= 0.25881905)
            {
               return -0.00237568;
            }
            else
            {
               return 0.00628871;
            }
         }
         else
         {
            if(f[10] <= 0.49692352)
            {
               return -0.01721497;
            }
            else
            {
               return -0.00158526;
            }
         }
      }
      else
      {
         if(f[10] <= -0.39757766)
         {
            if(f[35] <= 1.33143725)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01856715;
            }
         }
         else
         {
            if(f[37] <= -0.41248606)
            {
               return 0.00599758;
            }
            else
            {
               return -0.00085380;
            }
         }
      }
   }
   else
   {
      if(f[31] <= -0.23295689)
      {
         if(f[37] <= -0.81241148)
         {
            return -0.01093508;
         }
         else
         {
            return 0.00634608;
         }
      }
      else
      {
         if(f[10] <= -2.54940411)
         {
            return 0.01291455;
         }
         else
         {
            return -0.00394963;
         }
      }
   }
}

double AQ_M1_Tree_79(const double &f[])
{
   if(f[0] <= 0.87950000)
   {
      if(f[34] <= 0.11363220)
      {
         if(f[12] <= 49.92778476)
         {
            if(f[12] <= 35.88645144)
            {
               return 0.00267240;
            }
            else
            {
               return 0.01583787;
            }
         }
         else
         {
            if(f[4] <= 2.50000000)
            {
               return -0.01207762;
            }
            else
            {
               return 0.00144877;
            }
         }
      }
      else
      {
         if(f[7] <= 2.28909368)
         {
            if(f[18] <= 0.12111787)
            {
               return 0.00069937;
            }
            else
            {
               return -0.00244225;
            }
         }
         else
         {
            if(f[19] <= 0.07822292)
            {
               return 0.00397672;
            }
            else
            {
               return -0.01465470;
            }
         }
      }
   }
   else
   {
      if(f[25] <= 0.90498750)
      {
         if(f[6] <= 37.35944697)
         {
            return 0.01922203;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[15] <= 0.73008274)
         {
            return -0.00692242;
         }
         else
         {
            return 0.00513955;
         }
      }
   }
}

double AQ_M1_Tree_80(const double &f[])
{
   if(f[7] <= 0.86894053)
   {
      if(f[12] <= 64.07065243)
      {
         if(f[0] <= 0.76350000)
         {
            if(f[31] <= 2.10872517)
            {
               return 0.00108262;
            }
            else
            {
               return -0.01371071;
            }
         }
         else
         {
            if(f[0] <= 0.77950000)
            {
               return -0.01114322;
            }
            else
            {
               return -0.00196943;
            }
         }
      }
      else
      {
         if(f[32] <= 0.36997292)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01537575;
         }
      }
   }
   else
   {
      if(f[13] <= -0.73208682)
      {
         if(f[10] <= 0.91431556)
         {
            if(f[24] <= 1.16339190)
            {
               return -0.01471298;
            }
            else
            {
               return 0.00166035;
            }
         }
         else
         {
            if(f[9] <= 39.70456809)
            {
               return 0.02505314;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[20] <= 44.11890402)
         {
            return 0.00576497;
         }
         else
         {
            return -0.00445612;
         }
      }
   }
}

double AQ_M1_Tree_81(const double &f[])
{
   if(f[13] <= -2.72601817)
   {
      if(f[9] <= 56.95935346)
      {
         return -0.02016020;
      }
      else
      {
         return 0.00000000;
      }
   }
   else
   {
      if(f[31] <= 2.61055328)
      {
         if(f[31] <= 1.47760511)
         {
            if(f[25] <= 0.76944739)
            {
               return 0.00187336;
            }
            else
            {
               return -0.00152319;
            }
         }
         else
         {
            if(f[7] <= -0.32328881)
            {
               return -0.00077787;
            }
            else
            {
               return 0.00873328;
            }
         }
      }
      else
      {
         if(f[6] <= 37.35944697)
         {
            if(f[0] <= 0.75950000)
            {
               return -0.01110197;
            }
            else
            {
               return 0.00460483;
            }
         }
         else
         {
            return -0.02040026;
         }
      }
   }
}

double AQ_M1_Tree_82(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[37] <= -0.25881905)
      {
         if(f[9] <= 21.29045574)
         {
            if(f[7] <= 0.13882896)
            {
               return -0.00067365;
            }
            else
            {
               return 0.01705636;
            }
         }
         else
         {
            return -0.00942447;
         }
      }
      else
      {
         if(f[36] <= 0.06815720)
         {
            if(f[13] <= -2.72601817)
            {
               return -0.01230100;
            }
            else
            {
               return 0.00411380;
            }
         }
         else
         {
            if(f[13] <= -0.89607339)
            {
               return -0.00118153;
            }
            else
            {
               return -0.02259107;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 23.62215564)
      {
         return -0.00227599;
      }
      else
      {
         if(f[6] <= 50.48612528)
         {
            if(f[19] <= -0.03611589)
            {
               return 0.00765814;
            }
            else
            {
               return 0.00212698;
            }
         }
         else
         {
            if(f[7] <= -1.78016363)
            {
               return 0.00944780;
            }
            else
            {
               return -0.00620125;
            }
         }
      }
   }
}

double AQ_M1_Tree_83(const double &f[])
{
   if(f[13] <= -0.63214302)
   {
      if(f[13] <= -0.72026804)
      {
         if(f[18] <= 0.12111787)
         {
            if(f[37] <= -0.41248606)
            {
               return -0.00561603;
            }
            else
            {
               return 0.00356046;
            }
         }
         else
         {
            if(f[38] <= -0.09796466)
            {
               return -0.01168096;
            }
            else
            {
               return -0.00009472;
            }
         }
      }
      else
      {
         return -0.02073177;
      }
   }
   else
   {
      if(f[10] <= -1.11269069)
      {
         if(f[7] <= -1.46792787)
         {
            return 0.00000000;
         }
         else
         {
            if(f[36] <= 0.08292120)
            {
               return 0.02299522;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[15] <= -1.06558828)
         {
            if(f[10] <= -0.51592803)
            {
               return -0.00421613;
            }
            else
            {
               return 0.00645253;
            }
         }
         else
         {
            if(f[21] <= 0.06457660)
            {
               return -0.00312930;
            }
            else
            {
               return 0.00108354;
            }
         }
      }
   }
}

double AQ_M1_Tree_84(const double &f[])
{
   if(f[9] <= 50.25952875)
   {
      if(f[13] <= 2.72003744)
      {
         if(f[13] <= -2.61565340)
         {
            if(f[21] <= -0.18173240)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02059534;
            }
         }
         else
         {
            if(f[13] <= 1.97030826)
            {
               return -0.00000475;
            }
            else
            {
               return -0.00524898;
            }
         }
      }
      else
      {
         if(f[14] <= 1.09848389)
         {
            return 0.01966000;
         }
         else
         {
            return 0.00055722;
         }
      }
   }
   else
   {
      if(f[27] <= 0.69128682)
      {
         if(f[13] <= -1.27781397)
         {
            if(f[12] <= 41.51921335)
            {
               return -0.01180884;
            }
            else
            {
               return 0.01001622;
            }
         }
         else
         {
            if(f[9] <= 65.76934710)
            {
               return 0.01189017;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[7] <= 1.35761853)
         {
            return -0.01560972;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M1_Tree_85(const double &f[])
{
   if(f[7] <= 2.28909368)
   {
      if(f[34] <= 0.05909741)
      {
         if(f[12] <= 46.33575651)
         {
            if(f[12] <= 35.88645144)
            {
               return 0.00346093;
            }
            else
            {
               return 0.02328037;
            }
         }
         else
         {
            if(f[23] <= 1.06872711)
            {
               return 0.00304592;
            }
            else
            {
               return -0.01493044;
            }
         }
      }
      else
      {
         if(f[34] <= 0.40979245)
         {
            if(f[17] <= 0.03389944)
            {
               return 0.00013099;
            }
            else
            {
               return -0.00532138;
            }
         }
         else
         {
            if(f[27] <= 0.05532545)
            {
               return -0.00279492;
            }
            else
            {
               return 0.00194348;
            }
         }
      }
   }
   else
   {
      if(f[17] <= -0.01975972)
      {
         return 0.00097630;
      }
      else
      {
         if(f[7] <= 2.63343620)
         {
            return -0.02019483;
         }
         else
         {
            if(f[9] <= 52.00980582)
            {
               return -0.01555133;
            }
            else
            {
               return 0.00442283;
            }
         }
      }
   }
}

double AQ_M1_Tree_86(const double &f[])
{
   if(f[13] <= -2.72601817)
   {
      if(f[9] <= 58.35223853)
      {
         return -0.01834343;
      }
      else
      {
         return 0.00000000;
      }
   }
   else
   {
      if(f[10] <= -1.52130332)
      {
         if(f[18] <= 0.12111787)
         {
            if(f[36] <= 0.05516589)
            {
               return 0.00198021;
            }
            else
            {
               return 0.01352845;
            }
         }
         else
         {
            if(f[21] <= 0.10331394)
            {
               return -0.00979338;
            }
            else
            {
               return 0.00257374;
            }
         }
      }
      else
      {
         if(f[10] <= -1.20618822)
         {
            if(f[13] <= -0.46070528)
            {
               return -0.01361451;
            }
            else
            {
               return 0.00436412;
            }
         }
         else
         {
            if(f[10] <= -1.11269069)
            {
               return 0.01239858;
            }
            else
            {
               return 0.00022540;
            }
         }
      }
   }
}

double AQ_M1_Tree_87(const double &f[])
{
   if(f[13] <= -0.61679164)
   {
      if(f[18] <= 0.19240144)
      {
         if(f[22] <= 0.32492365)
         {
            if(f[23] <= 1.38032156)
            {
               return 0.00024058;
            }
            else
            {
               return 0.01552791;
            }
         }
         else
         {
            if(f[31] <= 1.41013262)
            {
               return -0.00838131;
            }
            else
            {
               return 0.00789132;
            }
         }
      }
      else
      {
         if(f[22] <= 0.50746495)
         {
            if(f[23] <= 0.87628468)
            {
               return -0.00089842;
            }
            else
            {
               return -0.01451672;
            }
         }
         else
         {
            return 0.00299216;
         }
      }
   }
   else
   {
      if(f[10] <= -1.11269069)
      {
         if(f[14] <= -0.60671813)
         {
            return -0.00352872;
         }
         else
         {
            return 0.01752397;
         }
      }
      else
      {
         if(f[20] <= 56.61992912)
         {
            if(f[15] <= 1.75702036)
            {
               return -0.00036674;
            }
            else
            {
               return 0.00374654;
            }
         }
         else
         {
            return -0.00995101;
         }
      }
   }
}

double AQ_M1_Tree_88(const double &f[])
{
   if(f[18] <= -0.21222426)
   {
      if(f[0] <= 0.69450000)
      {
         if(f[38] <= 0.13052619)
         {
            return 0.00894100;
         }
         else
         {
            return -0.00352692;
         }
      }
      else
      {
         if(f[10] <= -1.47191956)
         {
            return 0.00173832;
         }
         else
         {
            return -0.00909344;
         }
      }
   }
   else
   {
      if(f[17] <= 0.18819606)
      {
         if(f[7] <= -0.75187548)
         {
            if(f[7] <= -2.14814391)
            {
               return 0.00824480;
            }
            else
            {
               return -0.00263441;
            }
         }
         else
         {
            if(f[15] <= -1.40952124)
            {
               return 0.01117352;
            }
            else
            {
               return 0.00183689;
            }
         }
      }
      else
      {
         if(f[12] <= 35.14599313)
         {
            if(f[9] <= 19.33780639)
            {
               return 0.00651564;
            }
            else
            {
               return -0.00690060;
            }
         }
         else
         {
            if(f[23] <= 1.17509565)
            {
               return 0.00563538;
            }
            else
            {
               return -0.00607773;
            }
         }
      }
   }
}

double AQ_M1_Tree_89(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[10] <= -1.52130332)
      {
         if(f[25] <= 0.95614934)
         {
            if(f[16] <= -5.47057703)
            {
               return -0.00121902;
            }
            else
            {
               return 0.00912999;
            }
         }
         else
         {
            return -0.00892064;
         }
      }
      else
      {
         if(f[10] <= -1.22026029)
         {
            return -0.01285222;
         }
         else
         {
            if(f[9] <= 20.42581651)
            {
               return 0.00346552;
            }
            else
            {
               return -0.00315663;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.52778512)
      {
         if(f[33] <= 0.49525473)
         {
            return -0.00094481;
         }
         else
         {
            return 0.00961295;
         }
      }
      else
      {
         if(f[33] <= 0.44583801)
         {
            if(f[32] <= 0.56937905)
            {
               return 0.01346745;
            }
            else
            {
               return -0.00065709;
            }
         }
         else
         {
            if(f[16] <= 5.50864384)
            {
               return -0.00500670;
            }
            else
            {
               return 0.00286941;
            }
         }
      }
   }
}

double AQ_M1_Tree_90(const double &f[])
{
   if(f[33] <= 1.42044042)
   {
      if(f[17] <= 0.18491398)
      {
         if(f[18] <= -0.21222426)
         {
            return -0.00175390;
         }
         else
         {
            return 0.00371227;
         }
      }
      else
      {
         if(f[33] <= 0.41406166)
         {
            if(f[21] <= 0.35825250)
            {
               return -0.00914901;
            }
            else
            {
               return 0.00493806;
            }
         }
         else
         {
            return 0.00272305;
         }
      }
   }
   else
   {
      if(f[9] <= 27.15666428)
      {
         if(f[11] <= -0.00000000)
         {
            if(f[10] <= -0.93751297)
            {
               return -0.01024143;
            }
            else
            {
               return 0.00487147;
            }
         }
         else
         {
            if(f[23] <= 0.76926657)
            {
               return -0.02030349;
            }
            else
            {
               return -0.00452114;
            }
         }
      }
      else
      {
         if(f[27] <= 0.67483016)
         {
            if(f[27] <= 0.02215431)
            {
               return -0.00775739;
            }
            else
            {
               return 0.00291398;
            }
         }
         else
         {
            return -0.00780092;
         }
      }
   }
}

double AQ_M1_Tree_91(const double &f[])
{
   if(f[13] <= -2.72601817)
   {
      if(f[9] <= 57.45244077)
      {
         return -0.02277839;
      }
      else
      {
         return 0.00000000;
      }
   }
   else
   {
      if(f[37] <= -0.99465189)
      {
         if(f[9] <= 30.64550547)
         {
            if(f[37] <= -0.99892946)
            {
               return -0.00865288;
            }
            else
            {
               return 0.00460545;
            }
         }
         else
         {
            if(f[21] <= -0.00869927)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02422850;
            }
         }
      }
      else
      {
         if(f[36] <= 0.03936786)
         {
            if(f[13] <= -1.54628829)
            {
               return 0.01069727;
            }
            else
            {
               return 0.00012539;
            }
         }
         else
         {
            if(f[31] <= -0.38861993)
            {
               return 0.00296928;
            }
            else
            {
               return -0.00183758;
            }
         }
      }
   }
}

double AQ_M1_Tree_92(const double &f[])
{
   if(f[27] <= 0.67483016)
   {
      if(f[36] <= 0.05610267)
      {
         if(f[18] <= 0.38673106)
         {
            if(f[32] <= 0.05969684)
            {
               return -0.00020802;
            }
            else
            {
               return 0.00480962;
            }
         }
         else
         {
            if(f[20] <= 40.92945677)
            {
               return -0.01129116;
            }
            else
            {
               return 0.00526086;
            }
         }
      }
      else
      {
         if(f[16] <= 7.06121130)
         {
            if(f[13] <= -0.50914435)
            {
               return -0.00449165;
            }
            else
            {
               return 0.00138917;
            }
         }
         else
         {
            if(f[16] <= 12.32636753)
            {
               return -0.01152209;
            }
            else
            {
               return 0.00638549;
            }
         }
      }
   }
   else
   {
      if(f[38] <= -0.88144907)
      {
         if(f[18] <= 0.21209912)
         {
            if(f[33] <= 0.84520744)
            {
               return 0.01839943;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00786582;
         }
      }
      else
      {
         return -0.00748796;
      }
   }
}

double AQ_M1_Tree_93(const double &f[])
{
   if(f[34] <= 0.06230786)
   {
      if(f[12] <= 46.33575651)
      {
         if(f[12] <= 35.88645144)
         {
            if(f[10] <= -0.05999097)
            {
               return -0.00329684;
            }
            else
            {
               return 0.00873246;
            }
         }
         else
         {
            if(f[33] <= 0.65267257)
            {
               return 0.02906836;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[38] <= -0.22695468)
         {
            return -0.01239692;
         }
         else
         {
            return 0.00414770;
         }
      }
   }
   else
   {
      if(f[25] <= 0.56159672)
      {
         if(f[23] <= 0.76125158)
         {
            return -0.00253169;
         }
         else
         {
            return 0.00490966;
         }
      }
      else
      {
         if(f[25] <= 0.91023316)
         {
            if(f[7] <= 2.04079135)
            {
               return -0.00144354;
            }
            else
            {
               return -0.00989032;
            }
         }
         else
         {
            if(f[7] <= 0.19003471)
            {
               return -0.00188212;
            }
            else
            {
               return 0.00557360;
            }
         }
      }
   }
}

double AQ_M1_Tree_94(const double &f[])
{
   if(f[23] <= 0.99676233)
   {
      if(f[24] <= 0.58334499)
      {
         if(f[26] <= 0.87005399)
         {
            return -0.00022754;
         }
         else
         {
            return -0.01573696;
         }
      }
      else
      {
         if(f[38] <= 0.81241148)
         {
            if(f[7] <= 0.53037439)
            {
               return 0.00715212;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00002509;
         }
      }
   }
   else
   {
      if(f[17] <= -0.02797661)
      {
         if(f[23] <= 1.04092814)
         {
            return -0.00945163;
         }
         else
         {
            if(f[10] <= 0.19991516)
            {
               return 0.00613189;
            }
            else
            {
               return -0.00070914;
            }
         }
      }
      else
      {
         if(f[7] <= 0.72270376)
         {
            if(f[10] <= -0.00825232)
            {
               return -0.00160439;
            }
            else
            {
               return -0.01006186;
            }
         }
         else
         {
            if(f[7] <= 2.28909368)
            {
               return 0.00337131;
            }
            else
            {
               return -0.01008781;
            }
         }
      }
   }
}

double AQ_M1_Tree_95(const double &f[])
{
   if(f[7] <= 0.99194501)
   {
      if(f[36] <= 0.01628570)
      {
         if(f[8] <= 0.00000000)
         {
            return 0.01616319;
         }
         else
         {
            return -0.00394217;
         }
      }
      else
      {
         if(f[16] <= 0.30521104)
         {
            return -0.00023782;
         }
         else
         {
            return -0.00350765;
         }
      }
   }
   else
   {
      if(f[6] <= 40.54711289)
      {
         if(f[38] <= -0.93540483)
         {
            if(f[23] <= 0.93589668)
            {
               return 0.00322402;
            }
            else
            {
               return -0.01490267;
            }
         }
         else
         {
            if(f[26] <= 0.87005399)
            {
               return 0.00317703;
            }
            else
            {
               return -0.00599965;
            }
         }
      }
      else
      {
         if(f[7] <= 2.16286926)
         {
            if(f[30] <= 0.45821999)
            {
               return -0.00064795;
            }
            else
            {
               return 0.01685506;
            }
         }
         else
         {
            if(f[15] <= 1.08455361)
            {
               return 0.01293568;
            }
            else
            {
               return -0.00738678;
            }
         }
      }
   }
}

double AQ_M1_Tree_96(const double &f[])
{
   if(f[36] <= 0.05430303)
   {
      if(f[28] <= 2.15106848)
      {
         if(f[18] <= 0.38673106)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01074040;
         }
      }
      else
      {
         if(f[27] <= 0.22123579)
         {
            if(f[32] <= 0.05969684)
            {
               return -0.00031100;
            }
            else
            {
               return 0.00857538;
            }
         }
         else
         {
            return 0.00008512;
         }
      }
   }
   else
   {
      if(f[31] <= -0.22109216)
      {
         if(f[33] <= 0.36138010)
         {
            return 0.01069705;
         }
         else
         {
            if(f[18] <= -0.12917694)
            {
               return -0.00588837;
            }
            else
            {
               return 0.00510012;
            }
         }
      }
      else
      {
         if(f[23] <= 1.03596037)
         {
            if(f[18] <= -0.20135038)
            {
               return -0.01047399;
            }
            else
            {
               return 0.00037666;
            }
         }
         else
         {
            if(f[18] <= -0.08188729)
            {
               return 0.00152454;
            }
            else
            {
               return -0.00948692;
            }
         }
      }
   }
}

double AQ_M1_Tree_97(const double &f[])
{
   if(f[37] <= -0.99465189)
   {
      if(f[9] <= 22.00076972)
      {
         return -0.00250906;
      }
      else
      {
         if(f[34] <= 0.72176412)
         {
            return 0.00084812;
         }
         else
         {
            if(f[21] <= -0.00586633)
            {
               return 0.00283255;
            }
            else
            {
               return 0.02252445;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[7] <= -0.41497762)
         {
            if(f[37] <= 0.47114435)
            {
               return -0.00463791;
            }
            else
            {
               return 0.00246889;
            }
         }
         else
         {
            if(f[7] <= 2.28909368)
            {
               return 0.00216845;
            }
            else
            {
               return -0.00491952;
            }
         }
      }
      else
      {
         if(f[7] <= -0.78852481)
         {
            if(f[38] <= 0.25881905)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01404454;
            }
         }
         else
         {
            if(f[24] <= 1.24444616)
            {
               return -0.01619669;
            }
            else
            {
               return 0.00016756;
            }
         }
      }
   }
}

double AQ_M1_Tree_98(const double &f[])
{
   if(f[21] <= 0.05428977)
   {
      if(f[18] <= 0.17580027)
      {
         if(f[15] <= 1.41557135)
         {
            if(f[12] <= 49.05841567)
            {
               return 0.00031496;
            }
            else
            {
               return -0.00489407;
            }
         }
         else
         {
            if(f[9] <= 24.00504309)
            {
               return 0.00403741;
            }
            else
            {
               return -0.01204804;
            }
         }
      }
      else
      {
         return -0.00926729;
      }
   }
   else
   {
      if(f[26] <= 0.89420720)
      {
         if(f[26] <= 0.63037605)
         {
            return 0.00050366;
         }
         else
         {
            if(f[15] <= 2.42358422)
            {
               return 0.00263663;
            }
            else
            {
               return 0.01296106;
            }
         }
      }
      else
      {
         if(f[12] <= 47.50462952)
         {
            if(f[17] <= 0.30498731)
            {
               return -0.00038724;
            }
            else
            {
               return -0.01138517;
            }
         }
         else
         {
            if(f[12] <= 54.51051860)
            {
               return 0.01601177;
            }
            else
            {
               return -0.00150981;
            }
         }
      }
   }
}

double AQ_M1_Tree_99(const double &f[])
{
   if(f[27] <= 0.78079706)
   {
      if(f[33] <= 1.43653133)
      {
         if(f[33] <= 0.85457718)
         {
            if(f[4] <= 1.50000000)
            {
               return -0.00827970;
            }
            else
            {
               return 0.00041818;
            }
         }
         else
         {
            if(f[24] <= 1.15870875)
            {
               return 0.00280352;
            }
            else
            {
               return 0.01145851;
            }
         }
      }
      else
      {
         if(f[36] <= 0.06213041)
         {
            if(f[16] <= 5.42924001)
            {
               return -0.00201999;
            }
            else
            {
               return 0.00685434;
            }
         }
         else
         {
            if(f[22] <= 0.55011467)
            {
               return -0.00778537;
            }
            else
            {
               return 0.00238693;
            }
         }
      }
   }
   else
   {
      if(f[21] <= 0.12371511)
      {
         if(f[33] <= 0.44583801)
         {
            return 0.00000000;
         }
         else
         {
            if(f[17] <= -0.36084085)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02162258;
            }
         }
      }
      else
      {
         return 0.00153309;
      }
   }
}

double AQ_M1_Tree_100(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[16] <= -12.19114225)
      {
         return -0.01365890;
      }
      else
      {
         if(f[7] <= 2.28909368)
         {
            if(f[16] <= 11.31588819)
            {
               return 0.00053872;
            }
            else
            {
               return 0.01438221;
            }
         }
         else
         {
            if(f[23] <= 1.05817490)
            {
               return 0.00065854;
            }
            else
            {
               return -0.01194968;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -10.05248347)
      {
         return 0.01211225;
      }
      else
      {
         if(f[23] <= 1.46153495)
         {
            if(f[35] <= 1.73547068)
            {
               return -0.01272194;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00295921;
         }
      }
   }
}

double AQ_M1_Tree_101(const double &f[])
{
   if(f[22] <= 0.53343851)
   {
      if(f[16] <= 11.31588819)
      {
         if(f[16] <= 7.06121130)
         {
            if(f[30] <= 0.86683946)
            {
               return 0.00018271;
            }
            else
            {
               return -0.00350039;
            }
         }
         else
         {
            if(f[36] <= 0.06213041)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01419031;
            }
         }
      }
      else
      {
         if(f[23] <= 0.67023781)
         {
            return 0.01768670;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[30] <= 1.08627819)
      {
         if(f[18] <= -0.15801697)
         {
            if(f[34] <= 1.52935057)
            {
               return -0.01161710;
            }
            else
            {
               return 0.00205939;
            }
         }
         else
         {
            if(f[16] <= 9.87515939)
            {
               return 0.01202894;
            }
            else
            {
               return -0.00424890;
            }
         }
      }
      else
      {
         if(f[22] <= 0.65601539)
         {
            return -0.01228714;
         }
         else
         {
            return 0.00015517;
         }
      }
   }
}

double AQ_M1_Tree_102(const double &f[])
{
   if(f[20] <= 17.33981773)
   {
      if(f[19] <= 0.00474641)
      {
         if(f[20] <= 15.15716632)
         {
            return -0.00846071;
         }
         else
         {
            return 0.00305140;
         }
      }
      else
      {
         if(f[38] <= -0.91037614)
         {
            if(f[0] <= 0.75250000)
            {
               return 0.00189540;
            }
            else
            {
               return 0.02769085;
            }
         }
         else
         {
            if(f[0] <= 0.64850000)
            {
               return 0.01768799;
            }
            else
            {
               return 0.00007387;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 2.72003744)
      {
         if(f[22] <= 0.53343851)
         {
            if(f[19] <= 0.19485762)
            {
               return -0.00012242;
            }
            else
            {
               return -0.00366050;
            }
         }
         else
         {
            if(f[30] <= 0.08948848)
            {
               return -0.00383796;
            }
            else
            {
               return 0.00555025;
            }
         }
      }
      else
      {
         if(f[10] <= 1.93044386)
         {
            return 0.01684660;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M1_Tree_103(const double &f[])
{
   if(f[0] <= 0.87950000)
   {
      if(f[36] <= 0.08885645)
      {
         if(f[10] <= -0.00825232)
         {
            if(f[37] <= -0.19509032)
            {
               return -0.00103215;
            }
            else
            {
               return 0.00424990;
            }
         }
         else
         {
            if(f[36] <= 0.08117824)
            {
               return -0.00194355;
            }
            else
            {
               return 0.00691989;
            }
         }
      }
      else
      {
         if(f[10] <= 0.33439146)
         {
            if(f[10] <= -1.41978416)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01042921;
            }
         }
         else
         {
            if(f[22] <= 0.22794622)
            {
               return -0.00203443;
            }
            else
            {
               return 0.00954117;
            }
         }
      }
   }
   else
   {
      if(f[25] <= 0.95776173)
      {
         if(f[6] <= 37.35944697)
         {
            if(f[36] <= 0.07554602)
            {
               return 0.01703883;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         return -0.00454797;
      }
   }
}

double AQ_M1_Tree_104(const double &f[])
{
   if(f[35] <= 1.33397879)
   {
      if(f[37] <= 0.25881905)
      {
         return -0.00430949;
      }
      else
      {
         if(f[27] <= 0.29019941)
         {
            return -0.00516870;
         }
         else
         {
            if(f[27] <= 0.67948977)
            {
               return 0.00913148;
            }
            else
            {
               return -0.00339352;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.05430303)
      {
         if(f[7] <= 0.09746425)
         {
            if(f[7] <= -2.19452693)
            {
               return 0.00854633;
            }
            else
            {
               return -0.00227963;
            }
         }
         else
         {
            if(f[36] <= 0.04321188)
            {
               return 0.00379853;
            }
            else
            {
               return 0.01162277;
            }
         }
      }
      else
      {
         if(f[6] <= 24.22130000)
         {
            if(f[15] <= 1.54978690)
            {
               return -0.00011090;
            }
            else
            {
               return 0.00960513;
            }
         }
         else
         {
            if(f[30] <= 0.89818606)
            {
               return -0.00090337;
            }
            else
            {
               return -0.00811037;
            }
         }
      }
   }
}

double AQ_M1_Tree_105(const double &f[])
{
   if(f[6] <= 24.22130000)
   {
      if(f[31] <= 1.20766609)
      {
         if(f[6] <= 21.12288281)
         {
            if(f[31] <= -0.23295689)
            {
               return 0.00335562;
            }
            else
            {
               return -0.00468340;
            }
         }
         else
         {
            if(f[22] <= 0.06749814)
            {
               return -0.00619539;
            }
            else
            {
               return 0.00584690;
            }
         }
      }
      else
      {
         return 0.00932571;
      }
   }
   else
   {
      if(f[9] <= 36.53388464)
      {
         if(f[7] <= 2.06748549)
         {
            if(f[34] <= 0.67523378)
            {
               return -0.00589981;
            }
            else
            {
               return -0.00007841;
            }
         }
         else
         {
            return -0.01777476;
         }
      }
      else
      {
         if(f[19] <= -0.24383181)
         {
            if(f[16] <= -6.96632724)
            {
               return 0.00041124;
            }
            else
            {
               return 0.02047047;
            }
         }
         else
         {
            if(f[21] <= -0.13731336)
            {
               return -0.00862334;
            }
            else
            {
               return 0.00207822;
            }
         }
      }
   }
}

double AQ_M1_Tree_106(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[12] <= 15.45262406)
      {
         return 0.01594423;
      }
      else
      {
         if(f[12] <= 20.05380992)
         {
            if(f[9] <= 27.90064850)
            {
               return -0.00314578;
            }
            else
            {
               return -0.02938761;
            }
         }
         else
         {
            if(f[9] <= 15.61527075)
            {
               return 0.01314556;
            }
            else
            {
               return -0.00238302;
            }
         }
      }
   }
   else
   {
      if(f[10] <= -1.11269069)
      {
         if(f[19] <= -0.15646225)
         {
            return -0.00622877;
         }
         else
         {
            if(f[37] <= 0.41248606)
            {
               return 0.02112951;
            }
            else
            {
               return 0.00116887;
            }
         }
      }
      else
      {
         if(f[9] <= 23.70951071)
         {
            if(f[36] <= 0.07428829)
            {
               return -0.00497023;
            }
            else
            {
               return 0.00237125;
            }
         }
         else
         {
            if(f[9] <= 32.96309202)
            {
               return 0.00476853;
            }
            else
            {
               return -0.00121275;
            }
         }
      }
   }
}

double AQ_M1_Tree_107(const double &f[])
{
   if(f[6] <= 20.04701338)
   {
      if(f[31] <= 1.15063859)
      {
         if(f[30] <= 0.97375085)
         {
            if(f[7] <= 0.92472950)
            {
               return -0.00005378;
            }
            else
            {
               return 0.00800826;
            }
         }
         else
         {
            return -0.01241068;
         }
      }
      else
      {
         if(f[13] <= -0.73208682)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01665200;
         }
      }
   }
   else
   {
      if(f[13] <= 2.38970560)
      {
         if(f[15] <= -0.15244825)
         {
            if(f[7] <= -0.84156959)
            {
               return -0.00298776;
            }
            else
            {
               return 0.00336375;
            }
         }
         else
         {
            if(f[12] <= 21.81579611)
            {
               return -0.00789650;
            }
            else
            {
               return -0.00083787;
            }
         }
      }
      else
      {
         if(f[7] <= 2.12611933)
         {
            if(f[27] <= 0.61938761)
            {
               return 0.01064628;
            }
            else
            {
               return -0.00241751;
            }
         }
         else
         {
            return -0.00916033;
         }
      }
   }
}

double AQ_M1_Tree_108(const double &f[])
{
   if(f[35] <= 1.32994090)
   {
      if(f[37] <= 0.25881905)
      {
         if(f[15] <= -1.40952124)
         {
            if(f[5] <= -0.00000000)
            {
               return -0.00521606;
            }
            else
            {
               return 0.01160086;
            }
         }
         else
         {
            if(f[26] <= 0.22053619)
            {
               return -0.00116852;
            }
            else
            {
               return -0.01125680;
            }
         }
      }
      else
      {
         if(f[27] <= 0.28059613)
         {
            return -0.00281014;
         }
         else
         {
            if(f[27] <= 0.67948977)
            {
               return 0.01029769;
            }
            else
            {
               return -0.00406089;
            }
         }
      }
   }
   else
   {
      if(f[35] <= 1.40369069)
      {
         return 0.00881578;
      }
      else
      {
         if(f[32] <= 2.64998544)
         {
            if(f[20] <= 54.41718960)
            {
               return 0.00128988;
            }
            else
            {
               return -0.00878682;
            }
         }
         else
         {
            if(f[16] <= 4.12258843)
            {
               return -0.01072611;
            }
            else
            {
               return 0.00259407;
            }
         }
      }
   }
}

double AQ_M1_Tree_109(const double &f[])
{
   if(f[7] <= -2.14814391)
   {
      if(f[27] <= 0.05395858)
      {
         if(f[6] <= 46.99450044)
         {
            return -0.01155453;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[13] <= -1.36338339)
         {
            if(f[10] <= -1.80766831)
            {
               return 0.00529103;
            }
            else
            {
               return -0.00960144;
            }
         }
         else
         {
            if(f[34] <= 3.27117794)
            {
               return 0.01984665;
            }
            else
            {
               return 0.00071932;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -2.72601817)
      {
         return -0.01774870;
      }
      else
      {
         if(f[7] <= -2.01515801)
         {
            if(f[36] <= 0.06748777)
            {
               return -0.01717725;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[6] <= 30.28676004)
            {
               return -0.00127813;
            }
            else
            {
               return 0.00175325;
            }
         }
      }
   }
}

double AQ_PredictModel_1(const double &f[])
{
   double raw = AQ_AI_RAW_BIAS_1;
   raw += AQ_M1_Tree_0(f);
   raw += AQ_M1_Tree_1(f);
   raw += AQ_M1_Tree_2(f);
   raw += AQ_M1_Tree_3(f);
   raw += AQ_M1_Tree_4(f);
   raw += AQ_M1_Tree_5(f);
   raw += AQ_M1_Tree_6(f);
   raw += AQ_M1_Tree_7(f);
   raw += AQ_M1_Tree_8(f);
   raw += AQ_M1_Tree_9(f);
   raw += AQ_M1_Tree_10(f);
   raw += AQ_M1_Tree_11(f);
   raw += AQ_M1_Tree_12(f);
   raw += AQ_M1_Tree_13(f);
   raw += AQ_M1_Tree_14(f);
   raw += AQ_M1_Tree_15(f);
   raw += AQ_M1_Tree_16(f);
   raw += AQ_M1_Tree_17(f);
   raw += AQ_M1_Tree_18(f);
   raw += AQ_M1_Tree_19(f);
   raw += AQ_M1_Tree_20(f);
   raw += AQ_M1_Tree_21(f);
   raw += AQ_M1_Tree_22(f);
   raw += AQ_M1_Tree_23(f);
   raw += AQ_M1_Tree_24(f);
   raw += AQ_M1_Tree_25(f);
   raw += AQ_M1_Tree_26(f);
   raw += AQ_M1_Tree_27(f);
   raw += AQ_M1_Tree_28(f);
   raw += AQ_M1_Tree_29(f);
   raw += AQ_M1_Tree_30(f);
   raw += AQ_M1_Tree_31(f);
   raw += AQ_M1_Tree_32(f);
   raw += AQ_M1_Tree_33(f);
   raw += AQ_M1_Tree_34(f);
   raw += AQ_M1_Tree_35(f);
   raw += AQ_M1_Tree_36(f);
   raw += AQ_M1_Tree_37(f);
   raw += AQ_M1_Tree_38(f);
   raw += AQ_M1_Tree_39(f);
   raw += AQ_M1_Tree_40(f);
   raw += AQ_M1_Tree_41(f);
   raw += AQ_M1_Tree_42(f);
   raw += AQ_M1_Tree_43(f);
   raw += AQ_M1_Tree_44(f);
   raw += AQ_M1_Tree_45(f);
   raw += AQ_M1_Tree_46(f);
   raw += AQ_M1_Tree_47(f);
   raw += AQ_M1_Tree_48(f);
   raw += AQ_M1_Tree_49(f);
   raw += AQ_M1_Tree_50(f);
   raw += AQ_M1_Tree_51(f);
   raw += AQ_M1_Tree_52(f);
   raw += AQ_M1_Tree_53(f);
   raw += AQ_M1_Tree_54(f);
   raw += AQ_M1_Tree_55(f);
   raw += AQ_M1_Tree_56(f);
   raw += AQ_M1_Tree_57(f);
   raw += AQ_M1_Tree_58(f);
   raw += AQ_M1_Tree_59(f);
   raw += AQ_M1_Tree_60(f);
   raw += AQ_M1_Tree_61(f);
   raw += AQ_M1_Tree_62(f);
   raw += AQ_M1_Tree_63(f);
   raw += AQ_M1_Tree_64(f);
   raw += AQ_M1_Tree_65(f);
   raw += AQ_M1_Tree_66(f);
   raw += AQ_M1_Tree_67(f);
   raw += AQ_M1_Tree_68(f);
   raw += AQ_M1_Tree_69(f);
   raw += AQ_M1_Tree_70(f);
   raw += AQ_M1_Tree_71(f);
   raw += AQ_M1_Tree_72(f);
   raw += AQ_M1_Tree_73(f);
   raw += AQ_M1_Tree_74(f);
   raw += AQ_M1_Tree_75(f);
   raw += AQ_M1_Tree_76(f);
   raw += AQ_M1_Tree_77(f);
   raw += AQ_M1_Tree_78(f);
   raw += AQ_M1_Tree_79(f);
   raw += AQ_M1_Tree_80(f);
   raw += AQ_M1_Tree_81(f);
   raw += AQ_M1_Tree_82(f);
   raw += AQ_M1_Tree_83(f);
   raw += AQ_M1_Tree_84(f);
   raw += AQ_M1_Tree_85(f);
   raw += AQ_M1_Tree_86(f);
   raw += AQ_M1_Tree_87(f);
   raw += AQ_M1_Tree_88(f);
   raw += AQ_M1_Tree_89(f);
   raw += AQ_M1_Tree_90(f);
   raw += AQ_M1_Tree_91(f);
   raw += AQ_M1_Tree_92(f);
   raw += AQ_M1_Tree_93(f);
   raw += AQ_M1_Tree_94(f);
   raw += AQ_M1_Tree_95(f);
   raw += AQ_M1_Tree_96(f);
   raw += AQ_M1_Tree_97(f);
   raw += AQ_M1_Tree_98(f);
   raw += AQ_M1_Tree_99(f);
   raw += AQ_M1_Tree_100(f);
   raw += AQ_M1_Tree_101(f);
   raw += AQ_M1_Tree_102(f);
   raw += AQ_M1_Tree_103(f);
   raw += AQ_M1_Tree_104(f);
   raw += AQ_M1_Tree_105(f);
   raw += AQ_M1_Tree_106(f);
   raw += AQ_M1_Tree_107(f);
   raw += AQ_M1_Tree_108(f);
   raw += AQ_M1_Tree_109(f);
   if(raw > 30.0) raw = 30.0;
   if(raw < -30.0) raw = -30.0;
   return 1.0 / (1.0 + MathExp(-raw));
}

double AQ_M2_Tree_0(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[33] <= 1.82133101)
      {
         if(f[36] <= 0.08292120)
         {
            return -0.40409660;
         }
         else
         {
            return -0.41105932;
         }
      }
      else
      {
         if(f[7] <= -0.21702335)
         {
            return -0.41794016;
         }
         else
         {
            if(f[36] <= 0.05457983)
            {
               return -0.40219918;
            }
            else
            {
               return -0.41305723;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.41041745)
      {
         if(f[24] <= 1.44733836)
         {
            if(f[15] <= 0.96364850)
            {
               return -0.42050134;
            }
            else
            {
               return -0.40466798;
            }
         }
         else
         {
            return -0.39991783;
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            if(f[9] <= 27.68099349)
            {
               return -0.40207133;
            }
            else
            {
               return -0.38369091;
            }
         }
         else
         {
            if(f[33] <= 0.58270508)
            {
               return -0.39332517;
            }
            else
            {
               return -0.40329817;
            }
         }
      }
   }
}

double AQ_M2_Tree_1(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[37] <= -0.72947329)
      {
         if(f[22] <= 0.17816420)
         {
            return 0.00125234;
         }
         else
         {
            return -0.01442189;
         }
      }
      else
      {
         if(f[9] <= 15.92198762)
         {
            return 0.01508403;
         }
         else
         {
            if(f[9] <= 57.73423259)
            {
               return -0.00300235;
            }
            else
            {
               return 0.00571912;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 0.77413121)
      {
         if(f[13] <= 0.81573189)
         {
            return 0.01848037;
         }
         else
         {
            if(f[13] <= 2.54694119)
            {
               return -0.00155867;
            }
            else
            {
               return 0.01743704;
            }
         }
      }
      else
      {
         if(f[9] <= 61.88055696)
         {
            if(f[13] <= 2.61565340)
            {
               return 0.01179403;
            }
            else
            {
               return 0.03222817;
            }
         }
         else
         {
            if(f[10] <= 1.90545989)
            {
               return 0.01223541;
            }
            else
            {
               return -0.00968214;
            }
         }
      }
   }
}

double AQ_M2_Tree_2(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 16.13548509)
      {
         if(f[6] <= 24.50982142)
         {
            return 0.02382633;
         }
         else
         {
            return -0.01505327;
         }
      }
      else
      {
         if(f[12] <= 73.37257170)
         {
            if(f[12] <= 15.45262406)
            {
               return 0.00652719;
            }
            else
            {
               return -0.00487982;
            }
         }
         else
         {
            return 0.02140900;
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[18] <= -0.09286319)
         {
            return 0.00692459;
         }
         else
         {
            if(f[16] <= 3.33926166)
            {
               return -0.01039305;
            }
            else
            {
               return 0.00580335;
            }
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            if(f[9] <= 27.68099349)
            {
               return 0.00199540;
            }
            else
            {
               return 0.02112165;
            }
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.00776800;
            }
            else
            {
               return -0.00714215;
            }
         }
      }
   }
}

double AQ_M2_Tree_3(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[7] <= -0.31317642)
      {
         if(f[37] <= -0.06540313)
         {
            return -0.01066808;
         }
         else
         {
            if(f[8] <= -0.00000000)
            {
               return -0.00066364;
            }
            else
            {
               return -0.01286113;
            }
         }
      }
      else
      {
         if(f[8] <= 0.00000000)
         {
            if(f[36] <= 0.06656998)
            {
               return 0.00881093;
            }
            else
            {
               return -0.00246018;
            }
         }
         else
         {
            if(f[7] <= -0.15179507)
            {
               return 0.01360286;
            }
            else
            {
               return -0.00556608;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 0.77413121)
      {
         if(f[6] <= 46.65419617)
         {
            return 0.00262451;
         }
         else
         {
            return -0.01297492;
         }
      }
      else
      {
         if(f[20] <= 41.96597546)
         {
            if(f[37] <= 0.72947329)
            {
               return 0.01651324;
            }
            else
            {
               return 0.00328627;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M2_Tree_4(const double &f[])
{
   if(f[7] <= -0.39896918)
   {
      if(f[37] <= 0.52778512)
      {
         if(f[10] <= -0.77369337)
         {
            return -0.00256698;
         }
         else
         {
            if(f[12] <= 62.35858031)
            {
               return -0.01156923;
            }
            else
            {
               return 0.00559343;
            }
         }
      }
      else
      {
         if(f[23] <= 1.15360414)
         {
            if(f[12] <= 26.80310031)
            {
               return -0.00142825;
            }
            else
            {
               return 0.00859144;
            }
         }
         else
         {
            return -0.00668751;
         }
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[6] <= 40.76552496)
         {
            if(f[10] <= 0.74771129)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00607718;
            }
         }
         else
         {
            if(f[7] <= 2.33625458)
            {
               return 0.01463388;
            }
            else
            {
               return -0.00044685;
            }
         }
      }
      else
      {
         if(f[12] <= 44.09509290)
         {
            return -0.01388225;
         }
         else
         {
            return 0.00122306;
         }
      }
   }
}

double AQ_M2_Tree_5(const double &f[])
{
   if(f[11] <= 0.00000000)
   {
      if(f[37] <= -0.68322630)
      {
         return -0.00802617;
      }
      else
      {
         if(f[36] <= 0.08885645)
         {
            if(f[18] <= 0.19240144)
            {
               return 0.00150951;
            }
            else
            {
               return -0.00639383;
            }
         }
         else
         {
            return -0.00871641;
         }
      }
   }
   else
   {
      if(f[7] <= 0.68360494)
      {
         if(f[10] <= 0.70823600)
         {
            if(f[10] <= 0.07515252)
            {
               return 0.00159592;
            }
            else
            {
               return -0.01296143;
            }
         }
         else
         {
            if(f[30] <= 0.40066051)
            {
               return 0.01369137;
            }
            else
            {
               return 0.00062549;
            }
         }
      }
      else
      {
         if(f[36] <= 0.06152156)
         {
            if(f[24] <= 0.91390392)
            {
               return 0.01999610;
            }
            else
            {
               return 0.00755288;
            }
         }
         else
         {
            if(f[33] <= 2.02959983)
            {
               return 0.00692689;
            }
            else
            {
               return -0.00608094;
            }
         }
      }
   }
}

double AQ_M2_Tree_6(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[33] <= 1.82133101)
      {
         if(f[9] <= 18.31033523)
         {
            if(f[10] <= -0.16654072)
            {
               return 0.01497603;
            }
            else
            {
               return -0.00004636;
            }
         }
         else
         {
            if(f[15] <= -0.13084840)
            {
               return 0.00216056;
            }
            else
            {
               return -0.00588129;
            }
         }
      }
      else
      {
         if(f[26] <= 0.18081997)
         {
            return -0.01628017;
         }
         else
         {
            return -0.00503343;
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[18] <= -0.03110846)
         {
            return 0.00301385;
         }
         else
         {
            if(f[32] <= 1.56793142)
            {
               return -0.01898296;
            }
            else
            {
               return 0.00076195;
            }
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            return 0.01546639;
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.00531984;
            }
            else
            {
               return -0.00734443;
            }
         }
      }
   }
}

double AQ_M2_Tree_7(const double &f[])
{
   if(f[7] <= -0.32328881)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[7] <= -2.19452693)
         {
            if(f[33] <= 0.89388117)
            {
               return -0.00284100;
            }
            else
            {
               return 0.01757380;
            }
         }
         else
         {
            if(f[10] <= 0.69558161)
            {
               return -0.00406962;
            }
            else
            {
               return 0.00597015;
            }
         }
      }
      else
      {
         return -0.01095801;
      }
   }
   else
   {
      if(f[36] <= 0.05610267)
      {
         if(f[7] <= 0.13882896)
         {
            return -0.00040323;
         }
         else
         {
            if(f[12] <= 58.48787269)
            {
               return 0.00565467;
            }
            else
            {
               return 0.01761826;
            }
         }
      }
      else
      {
         if(f[20] <= 42.81920153)
         {
            if(f[22] <= 0.60569276)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02235560;
            }
         }
         else
         {
            if(f[12] <= 23.46539848)
            {
               return -0.02035423;
            }
            else
            {
               return -0.00293417;
            }
         }
      }
   }
}

double AQ_M2_Tree_8(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[33] <= 1.82133101)
      {
         if(f[33] <= 0.81913390)
         {
            return -0.00277378;
         }
         else
         {
            if(f[18] <= -0.07439639)
            {
               return -0.00206392;
            }
            else
            {
               return 0.00914554;
            }
         }
      }
      else
      {
         if(f[12] <= 44.85359295)
         {
            return -0.00953385;
         }
         else
         {
            if(f[12] <= 58.02596662)
            {
               return 0.00774042;
            }
            else
            {
               return -0.00961032;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 0.68360494)
      {
         if(f[38] <= 0.84874751)
         {
            return 0.00296189;
         }
         else
         {
            if(f[33] <= 0.35271860)
            {
               return 0.01067725;
            }
            else
            {
               return -0.01647106;
            }
         }
      }
      else
      {
         if(f[10] <= 1.90545989)
         {
            if(f[13] <= 2.61565340)
            {
               return 0.01110190;
            }
            else
            {
               return 0.03709904;
            }
         }
         else
         {
            return 0.00273707;
         }
      }
   }
}

double AQ_M2_Tree_9(const double &f[])
{
   if(f[7] <= -0.98046775)
   {
      if(f[37] <= 0.06540313)
      {
         if(f[22] <= 0.63656461)
         {
            return -0.01087277;
         }
         else
         {
            return 0.00490165;
         }
      }
      else
      {
         if(f[12] <= 69.00191675)
         {
            if(f[18] <= 0.11666222)
            {
               return 0.00214705;
            }
            else
            {
               return -0.00688863;
            }
         }
         else
         {
            return 0.02568260;
         }
      }
   }
   else
   {
      if(f[20] <= 50.71390621)
      {
         if(f[12] <= 32.64842643)
         {
            if(f[31] <= 1.22034896)
            {
               return -0.00157578;
            }
            else
            {
               return 0.00541103;
            }
         }
         else
         {
            if(f[6] <= 31.27687629)
            {
               return 0.00131044;
            }
            else
            {
               return 0.00929060;
            }
         }
      }
      else
      {
         if(f[15] <= -3.35866982)
         {
            return 0.00177255;
         }
         else
         {
            if(f[12] <= 46.55897038)
            {
               return -0.01760539;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M2_Tree_10(const double &f[])
{
   if(f[13] <= 0.50667113)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[36] <= 0.09005822)
         {
            if(f[20] <= 25.44841887)
            {
               return 0.00101071;
            }
            else
            {
               return -0.00453698;
            }
         }
         else
         {
            return -0.00851589;
         }
      }
      else
      {
         return 0.02367347;
      }
   }
   else
   {
      if(f[16] <= 5.96284479)
      {
         if(f[13] <= 0.81573189)
         {
            if(f[6] <= 45.53630734)
            {
               return 0.01514938;
            }
            else
            {
               return -0.00250471;
            }
         }
         else
         {
            if(f[33] <= 1.06042744)
            {
               return 0.00392657;
            }
            else
            {
               return -0.00287266;
            }
         }
      }
      else
      {
         if(f[12] <= 47.50462952)
         {
            if(f[10] <= 1.00306232)
            {
               return 0.01601375;
            }
            else
            {
               return -0.00160944;
            }
         }
         else
         {
            if(f[12] <= 61.09219981)
            {
               return 0.02775981;
            }
            else
            {
               return 0.00599552;
            }
         }
      }
   }
}

double AQ_M2_Tree_11(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[9] <= 18.31033523)
         {
            if(f[6] <= 24.71358831)
            {
               return 0.01210091;
            }
            else
            {
               return -0.00651418;
            }
         }
         else
         {
            if(f[10] <= 1.41183723)
            {
               return -0.00337615;
            }
            else
            {
               return -0.01469167;
            }
         }
      }
      else
      {
         return 0.02457680;
      }
   }
   else
   {
      if(f[9] <= 20.42581651)
      {
         if(f[15] <= 0.93982393)
         {
            if(f[20] <= 31.25468273)
            {
               return -0.01996043;
            }
            else
            {
               return 0.00393047;
            }
         }
         else
         {
            return 0.00224298;
         }
      }
      else
      {
         if(f[37] <= -0.72947329)
         {
            if(f[10] <= 2.37942165)
            {
               return 0.01435215;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[18] <= 0.02197242)
            {
               return 0.00725538;
            }
            else
            {
               return -0.00009998;
            }
         }
      }
   }
}

double AQ_M2_Tree_12(const double &f[])
{
   if(f[7] <= -0.17897938)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[23] <= 0.74645452)
         {
            return -0.00744451;
         }
         else
         {
            return -0.00071972;
         }
      }
      else
      {
         if(f[31] <= -0.09060414)
         {
            return -0.00105063;
         }
         else
         {
            return -0.01417156;
         }
      }
   }
   else
   {
      if(f[36] <= 0.06152156)
      {
         if(f[7] <= 0.13882896)
         {
            if(f[9] <= 24.00504309)
            {
               return -0.00828254;
            }
            else
            {
               return 0.00505112;
            }
         }
         else
         {
            if(f[35] <= 1.74767392)
            {
               return 0.00298248;
            }
            else
            {
               return 0.01066420;
            }
         }
      }
      else
      {
         if(f[6] <= 24.61068926)
         {
            if(f[16] <= 6.24187451)
            {
               return 0.00729815;
            }
            else
            {
               return -0.00886610;
            }
         }
         else
         {
            if(f[16] <= 11.31588819)
            {
               return -0.00692105;
            }
            else
            {
               return 0.01032788;
            }
         }
      }
   }
}

double AQ_M2_Tree_13(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 16.13548509)
      {
         if(f[6] <= 24.50982142)
         {
            return 0.02248458;
         }
         else
         {
            return -0.01887830;
         }
      }
      else
      {
         if(f[12] <= 32.57943041)
         {
            if(f[14] <= 0.36744022)
            {
               return -0.00193149;
            }
            else
            {
               return -0.00998131;
            }
         }
         else
         {
            if(f[7] <= -0.98046775)
            {
               return -0.00445576;
            }
            else
            {
               return 0.00315533;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 24.10713981)
      {
         if(f[7] <= 0.70540953)
         {
            return -0.00398264;
         }
         else
         {
            if(f[7] <= 1.13517715)
            {
               return 0.02091678;
            }
            else
            {
               return -0.00027481;
            }
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            return 0.01527703;
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.00644810;
            }
            else
            {
               return -0.00706657;
            }
         }
      }
   }
}

double AQ_M2_Tree_14(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[6] <= 25.75903356)
      {
         if(f[9] <= 16.45108568)
         {
            if(f[12] <= 32.57943041)
            {
               return 0.02263775;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00143177;
         }
      }
      else
      {
         if(f[6] <= 27.62474153)
         {
            if(f[36] <= 0.03570245)
            {
               return 0.00020175;
            }
            else
            {
               return -0.01689464;
            }
         }
         else
         {
            if(f[38] <= -0.63405362)
            {
               return 0.00050215;
            }
            else
            {
               return -0.00534941;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         return -0.00507403;
      }
      else
      {
         if(f[38] <= -0.68322630)
         {
            if(f[33] <= 1.71625215)
            {
               return 0.00519710;
            }
            else
            {
               return -0.00562588;
            }
         }
         else
         {
            if(f[15] <= -3.15258248)
            {
               return -0.00532669;
            }
            else
            {
               return 0.01022290;
            }
         }
      }
   }
}

double AQ_M2_Tree_15(const double &f[])
{
   if(f[20] <= 49.67721911)
   {
      if(f[16] <= -7.99865191)
      {
         if(f[33] <= 1.85198198)
         {
            if(f[16] <= -9.25717239)
            {
               return -0.00294061;
            }
            else
            {
               return 0.00904613;
            }
         }
         else
         {
            if(f[21] <= -0.29382128)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01944352;
            }
         }
      }
      else
      {
         if(f[12] <= 35.14599313)
         {
            if(f[29] <= 0.10751593)
            {
               return 0.00230390;
            }
            else
            {
               return -0.00266357;
            }
         }
         else
         {
            if(f[6] <= 27.71791247)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00741850;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -10.05248347)
      {
         return 0.00875317;
      }
      else
      {
         if(f[22] <= 0.69058366)
         {
            return -0.01200753;
         }
         else
         {
            if(f[6] <= 28.18373253)
            {
               return 0.01093505;
            }
            else
            {
               return -0.00701387;
            }
         }
      }
   }
}

double AQ_M2_Tree_16(const double &f[])
{
   if(f[7] <= -0.32328881)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[7] <= -2.14814391)
         {
            return 0.00699921;
         }
         else
         {
            if(f[6] <= 42.30941488)
            {
               return -0.00112840;
            }
            else
            {
               return -0.01065433;
            }
         }
      }
      else
      {
         return -0.01143983;
      }
   }
   else
   {
      if(f[36] <= 0.05610267)
      {
         if(f[22] <= 0.31110474)
         {
            if(f[7] <= 2.39059032)
            {
               return 0.00819177;
            }
            else
            {
               return -0.00809012;
            }
         }
         else
         {
            if(f[16] <= 5.85522241)
            {
               return -0.00345522;
            }
            else
            {
               return 0.00767642;
            }
         }
      }
      else
      {
         if(f[6] <= 24.22130000)
         {
            if(f[12] <= 24.45007325)
            {
               return 0.01160045;
            }
            else
            {
               return 0.00100214;
            }
         }
         else
         {
            if(f[12] <= 22.13173355)
            {
               return -0.00967336;
            }
            else
            {
               return -0.00151320;
            }
         }
      }
   }
}

double AQ_M2_Tree_17(const double &f[])
{
   if(f[7] <= -0.39896918)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[23] <= 0.70790643)
         {
            return -0.00956288;
         }
         else
         {
            if(f[7] <= -2.14814391)
            {
               return 0.00761472;
            }
            else
            {
               return -0.00123191;
            }
         }
      }
      else
      {
         if(f[23] <= 1.01332744)
         {
            if(f[37] <= 0.72947329)
            {
               return -0.00968578;
            }
            else
            {
               return 0.00670768;
            }
         }
         else
         {
            return -0.01723157;
         }
      }
   }
   else
   {
      if(f[9] <= 36.53388464)
      {
         if(f[7] <= 2.06748549)
         {
            if(f[20] <= 51.95418996)
            {
               return 0.00159136;
            }
            else
            {
               return -0.01036012;
            }
         }
         else
         {
            return -0.01678226;
         }
      }
      else
      {
         if(f[38] <= -0.93540483)
         {
            return -0.00701518;
         }
         else
         {
            if(f[15] <= -1.40952124)
            {
               return 0.01879951;
            }
            else
            {
               return 0.00613977;
            }
         }
      }
   }
}

double AQ_M2_Tree_18(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[37] <= -0.72947329)
      {
         if(f[7] <= -0.38645060)
         {
            if(f[10] <= -1.91921779)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01745921;
            }
         }
         else
         {
            if(f[19] <= 0.06066225)
            {
               return 0.00678283;
            }
            else
            {
               return -0.01082760;
            }
         }
      }
      else
      {
         if(f[12] <= 15.45262406)
         {
            return 0.01373744;
         }
         else
         {
            if(f[12] <= 71.58767835)
            {
               return -0.00217692;
            }
            else
            {
               return 0.02050477;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         return -0.00276870;
      }
      else
      {
         if(f[24] <= 0.92214589)
         {
            if(f[38] <= 0.84874751)
            {
               return 0.01351218;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[27] <= 0.17869139)
            {
               return 0.00827490;
            }
            else
            {
               return -0.00173987;
            }
         }
      }
   }
}

double AQ_M2_Tree_19(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[7] <= -0.98046775)
      {
         if(f[37] <= 0.00000000)
         {
            return -0.01185734;
         }
         else
         {
            return -0.00078349;
         }
      }
      else
      {
         if(f[12] <= 32.06247201)
         {
            if(f[36] <= 0.08746583)
            {
               return -0.00088356;
            }
            else
            {
               return -0.00967587;
            }
         }
         else
         {
            if(f[17] <= 0.38947182)
            {
               return 0.00643656;
            }
            else
            {
               return -0.00550867;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.52778512)
      {
         if(f[34] <= 0.98291508)
         {
            return 0.00248233;
         }
         else
         {
            return 0.01956792;
         }
      }
      else
      {
         if(f[13] <= 2.72003744)
         {
            if(f[13] <= 0.75479854)
            {
               return 0.01590435;
            }
            else
            {
               return 0.00009175;
            }
         }
         else
         {
            if(f[7] <= 1.64924263)
            {
               return 0.03000939;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M2_Tree_20(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[6] <= 24.22130000)
         {
            if(f[28] <= 2.08695030)
            {
               return -0.00170518;
            }
            else
            {
               return 0.01882410;
            }
         }
         else
         {
            return -0.00106979;
         }
      }
      else
      {
         if(f[33] <= 1.75215348)
         {
            if(f[19] <= 0.03895083)
            {
               return 0.00175513;
            }
            else
            {
               return -0.00522634;
            }
         }
         else
         {
            if(f[7] <= -0.16679780)
            {
               return -0.01186339;
            }
            else
            {
               return -0.00145528;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[10] <= 1.16658667)
         {
            if(f[10] <= 0.14664695)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01570377;
            }
         }
         else
         {
            return 0.00573951;
         }
      }
      else
      {
         if(f[20] <= 49.12487442)
         {
            return 0.00803872;
         }
         else
         {
            return -0.00246743;
         }
      }
   }
}

double AQ_M2_Tree_21(const double &f[])
{
   if(f[13] <= 0.50667113)
   {
      if(f[36] <= 0.05610267)
      {
         if(f[22] <= 0.34681604)
         {
            if(f[13] <= 0.32778163)
            {
               return 0.00298052;
            }
            else
            {
               return -0.01185643;
            }
         }
         else
         {
            if(f[31] <= 0.98962039)
            {
               return -0.00852474;
            }
            else
            {
               return 0.00240524;
            }
         }
      }
      else
      {
         return -0.00448525;
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[13] <= 1.41108038)
         {
            if(f[9] <= 22.52455812)
            {
               return 0.00740169;
            }
            else
            {
               return -0.00999967;
            }
         }
         else
         {
            if(f[34] <= 1.02699348)
            {
               return -0.01436560;
            }
            else
            {
               return 0.00333087;
            }
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            return 0.01385866;
         }
         else
         {
            if(f[9] <= 27.75329893)
            {
               return 0.01109570;
            }
            else
            {
               return 0.00060141;
            }
         }
      }
   }
}

double AQ_M2_Tree_22(const double &f[])
{
   if(f[7] <= -0.32328881)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[23] <= 0.72950038)
         {
            if(f[12] <= 26.80310031)
            {
               return -0.01508435;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[23] <= 0.96386185)
            {
               return 0.00628108;
            }
            else
            {
               return -0.00157301;
            }
         }
      }
      else
      {
         return -0.01053973;
      }
   }
   else
   {
      if(f[20] <= 42.81920153)
      {
         if(f[12] <= 35.14599313)
         {
            if(f[16] <= 7.06121130)
            {
               return 0.00208590;
            }
            else
            {
               return -0.00578922;
            }
         }
         else
         {
            if(f[7] <= 2.28909368)
            {
               return 0.00724751;
            }
            else
            {
               return -0.00461848;
            }
         }
      }
      else
      {
         if(f[23] <= 0.88578589)
         {
            if(f[15] <= 3.94749921)
            {
               return -0.01798833;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00024824;
         }
      }
   }
}

double AQ_M2_Tree_23(const double &f[])
{
   if(f[7] <= 0.70540953)
   {
      if(f[6] <= 25.88464622)
      {
         if(f[10] <= 0.73240845)
         {
            if(f[37] <= 0.58216583)
            {
               return -0.00454765;
            }
            else
            {
               return 0.00451486;
            }
         }
         else
         {
            if(f[33] <= 1.03906700)
            {
               return 0.01314927;
            }
            else
            {
               return -0.00278832;
            }
         }
      }
      else
      {
         if(f[9] <= 67.14154352)
         {
            return -0.00476747;
         }
         else
         {
            return 0.00976122;
         }
      }
   }
   else
   {
      if(f[37] <= 0.72947329)
      {
         if(f[35] <= 1.46428718)
         {
            if(f[12] <= 24.33357685)
            {
               return 0.01115408;
            }
            else
            {
               return -0.00338614;
            }
         }
         else
         {
            if(f[20] <= 38.84498066)
            {
               return 0.01204298;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[14] <= 1.45620164)
         {
            return -0.00467854;
         }
         else
         {
            return 0.00767708;
         }
      }
   }
}

double AQ_M2_Tree_24(const double &f[])
{
   if(f[10] <= 0.44344065)
   {
      if(f[23] <= 0.72950038)
      {
         if(f[19] <= 0.10864732)
         {
            return -0.01133517;
         }
         else
         {
            return -0.00230253;
         }
      }
      else
      {
         if(f[31] <= 2.42038582)
         {
            if(f[18] <= 0.19559339)
            {
               return 0.00141597;
            }
            else
            {
               return -0.00401355;
            }
         }
         else
         {
            return -0.01565112;
         }
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[15] <= -1.34662644)
         {
            if(f[21] <= -0.25182776)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01615320;
            }
         }
         else
         {
            if(f[15] <= 1.49690971)
            {
               return -0.00046708;
            }
            else
            {
               return 0.00531002;
            }
         }
      }
      else
      {
         if(f[16] <= -2.21986882)
         {
            return 0.00068131;
         }
         else
         {
            if(f[18] <= 0.24964061)
            {
               return -0.01879501;
            }
            else
            {
               return 0.00258164;
            }
         }
      }
   }
}

double AQ_M2_Tree_25(const double &f[])
{
   if(f[10] <= 0.70823600)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[23] <= 0.72542932)
         {
            if(f[15] <= 4.21946423)
            {
               return -0.00805563;
            }
            else
            {
               return 0.01298350;
            }
         }
         else
         {
            if(f[22] <= 0.31110474)
            {
               return 0.00079771;
            }
            else
            {
               return -0.00418416;
            }
         }
      }
      else
      {
         return 0.02356413;
      }
   }
   else
   {
      if(f[36] <= 0.01850090)
      {
         if(f[19] <= 0.04821620)
         {
            return -0.01845138;
         }
         else
         {
            return -0.00017678;
         }
      }
      else
      {
         if(f[12] <= 26.80310031)
         {
            if(f[12] <= 25.21356599)
            {
               return 0.00117197;
            }
            else
            {
               return -0.01433055;
            }
         }
         else
         {
            if(f[37] <= -0.35206145)
            {
               return 0.01163275;
            }
            else
            {
               return 0.00343905;
            }
         }
      }
   }
}

double AQ_M2_Tree_26(const double &f[])
{
   if(f[13] <= 2.54694119)
   {
      if(f[7] <= -0.84156959)
      {
         if(f[33] <= 4.20852607)
         {
            if(f[12] <= 63.89411401)
            {
               return -0.00311547;
            }
            else
            {
               return 0.01384696;
            }
         }
         else
         {
            if(f[37] <= 0.93540483)
            {
               return -0.01580516;
            }
            else
            {
               return 0.00193901;
            }
         }
      }
      else
      {
         if(f[10] <= -1.54879528)
         {
            if(f[13] <= -1.64204383)
            {
               return 0.00268616;
            }
            else
            {
               return 0.02394747;
            }
         }
         else
         {
            if(f[10] <= -1.22026029)
            {
               return -0.01362717;
            }
            else
            {
               return 0.00042614;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.90545989)
      {
         if(f[7] <= 0.56377765)
         {
            return 0.00716910;
         }
         else
         {
            return 0.03255090;
         }
      }
      else
      {
         if(f[9] <= 62.71715165)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01622544;
         }
      }
   }
}

double AQ_M2_Tree_27(const double &f[])
{
   if(f[13] <= 2.61565340)
   {
      if(f[13] <= -0.41739710)
      {
         if(f[12] <= 41.51921335)
         {
            if(f[10] <= -0.00825232)
            {
               return -0.00165781;
            }
            else
            {
               return -0.00924277;
            }
         }
         else
         {
            if(f[13] <= -2.45154476)
            {
               return -0.00751938;
            }
            else
            {
               return 0.00603191;
            }
         }
      }
      else
      {
         if(f[38] <= 0.91037614)
         {
            if(f[12] <= 51.85817561)
            {
               return 0.00336276;
            }
            else
            {
               return -0.00420088;
            }
         }
         else
         {
            if(f[16] <= 10.94845364)
            {
               return -0.00631299;
            }
            else
            {
               return 0.01242479;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.93044386)
      {
         if(f[38] <= -0.41248606)
         {
            return 0.00509239;
         }
         else
         {
            return 0.03084164;
         }
      }
      else
      {
         if(f[25] <= 0.81589744)
         {
            return 0.00564107;
         }
         else
         {
            return -0.00916154;
         }
      }
   }
}

double AQ_M2_Tree_28(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[12] <= 46.33575651)
      {
         if(f[9] <= 21.29045574)
         {
            if(f[16] <= -2.66431302)
            {
               return -0.01723098;
            }
            else
            {
               return 0.00696800;
            }
         }
         else
         {
            if(f[37] <= -0.16280826)
            {
               return -0.01359365;
            }
            else
            {
               return -0.00312714;
            }
         }
      }
      else
      {
         if(f[12] <= 55.37256798)
         {
            if(f[13] <= -1.96383136)
            {
               return 0.02521822;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[12] <= 73.37257170)
            {
               return -0.00820062;
            }
            else
            {
               return 0.01615555;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         return -0.00234901;
      }
      else
      {
         if(f[6] <= 19.92889237)
         {
            return 0.01235109;
         }
         else
         {
            if(f[37] <= -0.47114435)
            {
               return 0.00781927;
            }
            else
            {
               return 0.00153344;
            }
         }
      }
   }
}

double AQ_M2_Tree_29(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[37] <= -0.68322630)
      {
         if(f[7] <= -0.38645060)
         {
            if(f[10] <= -1.98572393)
            {
               return 0.00062213;
            }
            else
            {
               return -0.01457177;
            }
         }
         else
         {
            if(f[19] <= 0.05344681)
            {
               return 0.00579875;
            }
            else
            {
               return -0.00866036;
            }
         }
      }
      else
      {
         if(f[12] <= 73.37257170)
         {
            if(f[9] <= 20.60628357)
            {
               return 0.00481570;
            }
            else
            {
               return -0.00205629;
            }
         }
         else
         {
            return 0.02117070;
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[13] <= 1.07400489)
         {
            return 0.00799210;
         }
         else
         {
            if(f[18] <= -0.14863752)
            {
               return 0.00418102;
            }
            else
            {
               return -0.01384335;
            }
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            return 0.01253396;
         }
         else
         {
            return 0.00261619;
         }
      }
   }
}

double AQ_M2_Tree_30(const double &f[])
{
   if(f[7] <= 0.86894053)
   {
      if(f[6] <= 56.50780947)
      {
         if(f[23] <= 0.72542932)
         {
            if(f[29] <= 0.16844186)
            {
               return -0.01145212;
            }
            else
            {
               return -0.00083231;
            }
         }
         else
         {
            if(f[7] <= -2.19452693)
            {
               return 0.00760698;
            }
            else
            {
               return -0.00045290;
            }
         }
      }
      else
      {
         if(f[23] <= 0.95079479)
         {
            return 0.00403224;
         }
         else
         {
            return -0.01845572;
         }
      }
   }
   else
   {
      if(f[6] <= 40.76552496)
      {
         if(f[6] <= 20.37396784)
         {
            if(f[16] <= 6.15212132)
            {
               return 0.01521733;
            }
            else
            {
               return -0.00449857;
            }
         }
         else
         {
            return -0.00060339;
         }
      }
      else
      {
         if(f[7] <= 2.20564594)
         {
            return 0.01592185;
         }
         else
         {
            if(f[15] <= 1.03571073)
            {
               return 0.01732320;
            }
            else
            {
               return -0.00796416;
            }
         }
      }
   }
}

double AQ_M2_Tree_31(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[19] <= -0.11181642)
         {
            return -0.00465652;
         }
         else
         {
            if(f[15] <= 2.81466083)
            {
               return 0.01352924;
            }
            else
            {
               return -0.00678166;
            }
         }
      }
      else
      {
         if(f[19] <= 0.03895083)
         {
            if(f[33] <= 1.98171257)
            {
               return 0.00301868;
            }
            else
            {
               return -0.00676216;
            }
         }
         else
         {
            if(f[12] <= 35.88645144)
            {
               return -0.00815907;
            }
            else
            {
               return 0.00008980;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[13] <= 2.50008689)
         {
            return -0.00418267;
         }
         else
         {
            return 0.01268211;
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            return 0.01088264;
         }
         else
         {
            if(f[33] <= 0.50342825)
            {
               return 0.00908804;
            }
            else
            {
               return 0.00045150;
            }
         }
      }
   }
}

double AQ_M2_Tree_32(const double &f[])
{
   if(f[35] <= 1.32994090)
   {
      if(f[37] <= 0.25881905)
      {
         return -0.00609756;
      }
      else
      {
         if(f[27] <= 0.68475043)
         {
            if(f[27] <= 0.28059613)
            {
               return -0.00415283;
            }
            else
            {
               return 0.00932690;
            }
         }
         else
         {
            return -0.00956935;
         }
      }
   }
   else
   {
      if(f[16] <= 3.33926166)
      {
         if(f[30] <= 0.87717812)
         {
            if(f[23] <= 1.29139801)
            {
               return -0.00011068;
            }
            else
            {
               return 0.00886883;
            }
         }
         else
         {
            if(f[23] <= 1.15582990)
            {
               return -0.00214044;
            }
            else
            {
               return -0.01471440;
            }
         }
      }
      else
      {
         if(f[36] <= 0.06594287)
         {
            if(f[20] <= 53.05415713)
            {
               return 0.00970260;
            }
            else
            {
               return -0.00801394;
            }
         }
         else
         {
            if(f[28] <= 3.17060305)
            {
               return 0.00102557;
            }
            else
            {
               return -0.01381490;
            }
         }
      }
   }
}

double AQ_M2_Tree_33(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[10] <= 1.41183723)
      {
         if(f[6] <= 20.61972864)
         {
            if(f[10] <= -0.34162101)
            {
               return -0.00156419;
            }
            else
            {
               return 0.00659081;
            }
         }
         else
         {
            if(f[15] <= 0.98464178)
            {
               return -0.00104531;
            }
            else
            {
               return -0.00638273;
            }
         }
      }
      else
      {
         if(f[15] <= 1.71089083)
         {
            return -0.02244548;
         }
         else
         {
            return 0.00555593;
         }
      }
   }
   else
   {
      if(f[13] <= 0.69869054)
      {
         return 0.02289671;
      }
      else
      {
         if(f[7] <= 0.86894053)
         {
            if(f[6] <= 46.65419617)
            {
               return 0.00106902;
            }
            else
            {
               return -0.01533086;
            }
         }
         else
         {
            if(f[10] <= 1.96170853)
            {
               return 0.01020933;
            }
            else
            {
               return -0.00105293;
            }
         }
      }
   }
}

double AQ_M2_Tree_34(const double &f[])
{
   if(f[13] <= 2.54694119)
   {
      if(f[13] <= -0.31818680)
      {
         if(f[9] <= 18.59236657)
         {
            if(f[12] <= 56.54260237)
            {
               return 0.01074599;
            }
            else
            {
               return -0.00851240;
            }
         }
         else
         {
            if(f[9] <= 57.73423259)
            {
               return -0.00471158;
            }
            else
            {
               return 0.00420171;
            }
         }
      }
      else
      {
         if(f[9] <= 23.89030501)
         {
            if(f[7] <= 0.72270376)
            {
               return -0.00535587;
            }
            else
            {
               return 0.00484659;
            }
         }
         else
         {
            if(f[6] <= 50.48612528)
            {
               return 0.00440204;
            }
            else
            {
               return -0.00464505;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 61.88055696)
      {
         if(f[38] <= -0.63405362)
         {
            return 0.00107498;
         }
         else
         {
            if(f[36] <= 0.05031808)
            {
               return 0.02604161;
            }
            else
            {
               return 0.00503390;
            }
         }
      }
      else
      {
         return -0.00912755;
      }
   }
}

double AQ_M2_Tree_35(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[9] <= 18.31033523)
         {
            if(f[27] <= 0.07904034)
            {
               return 0.01471152;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[7] <= 2.28909368)
            {
               return -0.00269459;
            }
            else
            {
               return -0.01492541;
            }
         }
      }
      else
      {
         return 0.01904139;
      }
   }
   else
   {
      if(f[13] <= 0.72767041)
      {
         if(f[9] <= 41.26410081)
         {
            if(f[9] <= 26.84414187)
            {
               return 0.00286439;
            }
            else
            {
               return 0.03166638;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[13] <= 2.54694119)
         {
            if(f[9] <= 37.53284713)
            {
               return -0.00090395;
            }
            else
            {
               return 0.00562996;
            }
         }
         else
         {
            if(f[10] <= 1.90545989)
            {
               return 0.02425303;
            }
            else
            {
               return -0.00435099;
            }
         }
      }
   }
}

double AQ_M2_Tree_36(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[12] <= 44.85359295)
      {
         if(f[12] <= 15.45262406)
         {
            return 0.01154575;
         }
         else
         {
            if(f[12] <= 20.05380992)
            {
               return -0.01795360;
            }
            else
            {
               return -0.00512227;
            }
         }
      }
      else
      {
         if(f[13] <= -2.72601817)
         {
            return -0.01560960;
         }
         else
         {
            if(f[10] <= -0.97041041)
            {
               return 0.00050208;
            }
            else
            {
               return 0.01265324;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 50.71390621)
      {
         if(f[10] <= -0.90223678)
         {
            if(f[34] <= 0.35212398)
            {
               return 0.02308890;
            }
            else
            {
               return 0.00329822;
            }
         }
         else
         {
            if(f[13] <= 2.61565340)
            {
               return 0.00067484;
            }
            else
            {
               return 0.01129404;
            }
         }
      }
      else
      {
         if(f[8] <= 0.00000000)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01472343;
         }
      }
   }
}

double AQ_M2_Tree_37(const double &f[])
{
   if(f[13] <= 2.58977979)
   {
      if(f[7] <= -0.28287161)
      {
         if(f[33] <= 4.40142669)
         {
            if(f[7] <= -2.19452693)
            {
               return 0.00758426;
            }
            else
            {
               return -0.00221526;
            }
         }
         else
         {
            if(f[6] <= 38.46161287)
            {
               return -0.00385328;
            }
            else
            {
               return -0.01840757;
            }
         }
      }
      else
      {
         if(f[36] <= 0.06056149)
         {
            if(f[10] <= -0.19216129)
            {
               return 0.00940772;
            }
            else
            {
               return 0.00109411;
            }
         }
         else
         {
            if(f[6] <= 24.61068926)
            {
               return 0.00451487;
            }
            else
            {
               return -0.00577552;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.90545989)
      {
         if(f[12] <= 58.02596662)
         {
            return 0.00808065;
         }
         else
         {
            return 0.03139875;
         }
      }
      else
      {
         if(f[12] <= 64.99163512)
         {
            return -0.01618238;
         }
         else
         {
            return 0.00259806;
         }
      }
   }
}

double AQ_M2_Tree_38(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[22] <= 0.17443972)
         {
            if(f[32] <= 1.75507630)
            {
               return 0.00163220;
            }
            else
            {
               return -0.01222239;
            }
         }
         else
         {
            if(f[37] <= -0.50000000)
            {
               return -0.01052344;
            }
            else
            {
               return -0.00174223;
            }
         }
      }
      else
      {
         return 0.01855844;
      }
   }
   else
   {
      if(f[16] <= 5.50864384)
      {
         if(f[13] <= 0.91910196)
         {
            if(f[20] <= 37.56291225)
            {
               return 0.01440479;
            }
            else
            {
               return -0.00540070;
            }
         }
         else
         {
            if(f[33] <= 1.27733249)
            {
               return 0.00150028;
            }
            else
            {
               return -0.00577600;
            }
         }
      }
      else
      {
         if(f[9] <= 61.88055696)
         {
            if(f[12] <= 51.69050978)
            {
               return 0.00484910;
            }
            else
            {
               return 0.02246688;
            }
         }
         else
         {
            return -0.00600552;
         }
      }
   }
}

double AQ_M2_Tree_39(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[10] <= 1.41183723)
      {
         if(f[33] <= 1.68567721)
         {
            if(f[33] <= 0.43084733)
            {
               return -0.00284673;
            }
            else
            {
               return 0.00362128;
            }
         }
         else
         {
            return -0.00413291;
         }
      }
      else
      {
         if(f[14] <= 0.99144032)
         {
            return -0.02190647;
         }
         else
         {
            return 0.00374075;
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[18] <= -0.03568693)
         {
            return 0.00241617;
         }
         else
         {
            if(f[13] <= 1.07400489)
            {
               return 0.00321071;
            }
            else
            {
               return -0.01397398;
            }
         }
      }
      else
      {
         if(f[37] <= -0.72947329)
         {
            if(f[10] <= 1.90545989)
            {
               return 0.01498776;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.00376562;
            }
            else
            {
               return -0.00741357;
            }
         }
      }
   }
}

double AQ_M2_Tree_40(const double &f[])
{
   if(f[13] <= 0.51644608)
   {
      if(f[9] <= 15.61527075)
      {
         if(f[6] <= 23.77546205)
         {
            return 0.01836061;
         }
         else
         {
            return -0.01036848;
         }
      }
      else
      {
         if(f[33] <= 0.42089974)
         {
            return -0.00505993;
         }
         else
         {
            if(f[13] <= 0.26561199)
            {
               return 0.00016201;
            }
            else
            {
               return -0.00811717;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 46.65419617)
      {
         if(f[9] <= 21.18067481)
         {
            if(f[13] <= 1.07400489)
            {
               return 0.00734144;
            }
            else
            {
               return -0.00626274;
            }
         }
         else
         {
            return 0.00655943;
         }
      }
      else
      {
         if(f[16] <= 5.03026684)
         {
            if(f[9] <= 40.63893167)
            {
               return -0.02183319;
            }
            else
            {
               return 0.00164511;
            }
         }
         else
         {
            if(f[9] <= 57.45244077)
            {
               return 0.00651992;
            }
            else
            {
               return -0.01315436;
            }
         }
      }
   }
}

double AQ_M2_Tree_41(const double &f[])
{
   if(f[7] <= 0.83647514)
   {
      if(f[33] <= 1.75215348)
      {
         if(f[10] <= 1.56133948)
         {
            if(f[10] <= 0.74771129)
            {
               return -0.00050826;
            }
            else
            {
               return 0.00650139;
            }
         }
         else
         {
            return -0.01193450;
         }
      }
      else
      {
         if(f[7] <= -0.17897938)
         {
            if(f[7] <= -2.34860785)
            {
               return 0.00123256;
            }
            else
            {
               return -0.00932461;
            }
         }
         else
         {
            if(f[37] <= 0.35206145)
            {
               return -0.00298183;
            }
            else
            {
               return 0.01044433;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.28909368)
      {
         if(f[6] <= 40.10154935)
         {
            if(f[6] <= 22.65082398)
            {
               return 0.00700910;
            }
            else
            {
               return -0.00121086;
            }
         }
         else
         {
            return 0.01455142;
         }
      }
      else
      {
         if(f[19] <= 0.08024132)
         {
            return 0.00374852;
         }
         else
         {
            return -0.01156822;
         }
      }
   }
}

double AQ_M2_Tree_42(const double &f[])
{
   if(f[36] <= 0.06213041)
   {
      if(f[27] <= 0.69128682)
      {
         if(f[18] <= 0.43134703)
         {
            if(f[16] <= 5.20711521)
            {
               return 0.00128678;
            }
            else
            {
               return 0.00742605;
            }
         }
         else
         {
            return -0.00866709;
         }
      }
      else
      {
         if(f[31] <= 0.16804415)
         {
            return -0.01155665;
         }
         else
         {
            return 0.00022239;
         }
      }
   }
   else
   {
      if(f[37] <= 0.41248606)
      {
         if(f[28] <= 3.07958618)
         {
            if(f[25] <= 0.94688166)
            {
               return -0.00406876;
            }
            else
            {
               return 0.00528030;
            }
         }
         else
         {
            if(f[25] <= 0.51141870)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01373782;
            }
         }
      }
      else
      {
         if(f[35] <= 1.71630490)
         {
            return 0.00435103;
         }
         else
         {
            if(f[38] <= 0.32143947)
            {
               return -0.00736478;
            }
            else
            {
               return 0.00300540;
            }
         }
      }
   }
}

double AQ_M2_Tree_43(const double &f[])
{
   if(f[7] <= -0.33613617)
   {
      if(f[33] <= 4.04214774)
      {
         if(f[9] <= 70.34310620)
         {
            if(f[22] <= 0.66662103)
            {
               return -0.00275579;
            }
            else
            {
               return 0.01345464;
            }
         }
         else
         {
            return 0.01630591;
         }
      }
      else
      {
         return -0.01197082;
      }
   }
   else
   {
      if(f[36] <= 0.05610267)
      {
         if(f[15] <= 2.77764177)
         {
            if(f[21] <= 0.17873983)
            {
               return 0.00456448;
            }
            else
            {
               return -0.00399316;
            }
         }
         else
         {
            if(f[31] <= 2.61055328)
            {
               return 0.01291838;
            }
            else
            {
               return -0.00730151;
            }
         }
      }
      else
      {
         if(f[26] <= 0.22830815)
         {
            if(f[23] <= 1.18930975)
            {
               return 0.00648749;
            }
            else
            {
               return -0.00742713;
            }
         }
         else
         {
            if(f[9] <= 16.13548509)
            {
               return 0.01158382;
            }
            else
            {
               return -0.00425432;
            }
         }
      }
   }
}

double AQ_M2_Tree_44(const double &f[])
{
   if(f[13] <= 2.61565340)
   {
      if(f[18] <= 0.14557932)
      {
         if(f[16] <= 11.31588819)
         {
            if(f[38] <= 0.16280826)
            {
               return 0.00242476;
            }
            else
            {
               return -0.00297619;
            }
         }
         else
         {
            if(f[38] <= 0.52778512)
            {
               return -0.00145846;
            }
            else
            {
               return 0.02246644;
            }
         }
      }
      else
      {
         if(f[23] <= 1.16956668)
         {
            if(f[18] <= 0.24308897)
            {
               return -0.00493542;
            }
            else
            {
               return 0.00255667;
            }
         }
         else
         {
            if(f[10] <= 1.33121814)
            {
               return -0.01236811;
            }
            else
            {
               return 0.00316625;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.93044386)
      {
         if(f[7] <= 0.56377765)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02873772;
         }
      }
      else
      {
         if(f[7] <= 2.06748549)
         {
            return 0.00299580;
         }
         else
         {
            return -0.00890412;
         }
      }
   }
}

double AQ_M2_Tree_45(const double &f[])
{
   if(f[13] <= 2.68985174)
   {
      if(f[13] <= -2.72601817)
      {
         if(f[9] <= 57.45244077)
         {
            return -0.02587426;
         }
         else
         {
            return 0.00307858;
         }
      }
      else
      {
         if(f[10] <= -1.54879528)
         {
            if(f[7] <= -0.98046775)
            {
               return 0.00059998;
            }
            else
            {
               return 0.01390818;
            }
         }
         else
         {
            if(f[10] <= 0.47013028)
            {
               return -0.00203353;
            }
            else
            {
               return 0.00162854;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.04079135)
      {
         if(f[18] <= 0.11241163)
         {
            return 0.02791852;
         }
         else
         {
            return 0.00216085;
         }
      }
      else
      {
         return -0.00549306;
      }
   }
}

double AQ_M2_Tree_46(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[36] <= 0.08292120)
      {
         if(f[37] <= -0.63405362)
         {
            if(f[7] <= -0.98046775)
            {
               return -0.01162655;
            }
            else
            {
               return -0.00146525;
            }
         }
         else
         {
            if(f[13] <= 0.45800585)
            {
               return 0.00159786;
            }
            else
            {
               return -0.01648152;
            }
         }
      }
      else
      {
         if(f[10] <= 0.28732018)
         {
            if(f[13] <= -2.18241500)
            {
               return 0.00565183;
            }
            else
            {
               return -0.01156330;
            }
         }
         else
         {
            if(f[13] <= -0.26099583)
            {
               return -0.01177922;
            }
            else
            {
               return 0.00721364;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 50.71390621)
      {
         if(f[7] <= 0.83647514)
         {
            return 0.00068585;
         }
         else
         {
            if(f[10] <= 1.90545989)
            {
               return 0.01177948;
            }
            else
            {
               return 0.00015946;
            }
         }
      }
      else
      {
         return -0.00682395;
      }
   }
}

double AQ_M2_Tree_47(const double &f[])
{
   if(f[13] <= -0.41739710)
   {
      if(f[37] <= -0.63405362)
      {
         if(f[22] <= 0.18197996)
         {
            return 0.00000000;
         }
         else
         {
            if(f[7] <= 1.22257413)
            {
               return -0.01632814;
            }
            else
            {
               return 0.00487941;
            }
         }
      }
      else
      {
         if(f[15] <= 3.13020106)
         {
            if(f[9] <= 16.88373209)
            {
               return 0.01226316;
            }
            else
            {
               return -0.00299206;
            }
         }
         else
         {
            return 0.01124961;
         }
      }
   }
   else
   {
      if(f[10] <= -1.11269069)
      {
         if(f[15] <= -1.98567540)
         {
            return -0.00593159;
         }
         else
         {
            return 0.01550809;
         }
      }
      else
      {
         if(f[33] <= 1.45643884)
         {
            if(f[12] <= 42.61362205)
            {
               return 0.00421004;
            }
            else
            {
               return -0.00374605;
            }
         }
         else
         {
            if(f[9] <= 28.42495329)
            {
               return -0.00734732;
            }
            else
            {
               return 0.00154014;
            }
         }
      }
   }
}

double AQ_M2_Tree_48(const double &f[])
{
   if(f[7] <= -0.84156959)
   {
      if(f[12] <= 63.89411401)
      {
         if(f[7] <= -2.47913725)
         {
            if(f[13] <= -1.36338339)
            {
               return -0.00867516;
            }
            else
            {
               return 0.01557563;
            }
         }
         else
         {
            if(f[33] <= 1.71625215)
            {
               return -0.00272511;
            }
            else
            {
               return -0.01118878;
            }
         }
      }
      else
      {
         if(f[13] <= -2.45154476)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02124677;
         }
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[13] <= 2.61565340)
         {
            if(f[10] <= -0.18288994)
            {
               return 0.00489974;
            }
            else
            {
               return 0.00016795;
            }
         }
         else
         {
            if(f[9] <= 59.18788616)
            {
               return 0.01937976;
            }
            else
            {
               return -0.00514480;
            }
         }
      }
      else
      {
         if(f[22] <= 0.52821302)
         {
            return -0.01377704;
         }
         else
         {
            return -0.00163397;
         }
      }
   }
}

double AQ_M2_Tree_49(const double &f[])
{
   if(f[13] <= -0.61679164)
   {
      if(f[18] <= 0.18942165)
      {
         if(f[37] <= -0.58216583)
         {
            if(f[9] <= 21.29045574)
            {
               return 0.00831826;
            }
            else
            {
               return -0.01481137;
            }
         }
         else
         {
            if(f[13] <= -0.72026804)
            {
               return 0.00325576;
            }
            else
            {
               return -0.01735071;
            }
         }
      }
      else
      {
         if(f[22] <= 0.66662103)
         {
            if(f[10] <= 0.76544931)
            {
               return -0.01263566;
            }
            else
            {
               return 0.00171689;
            }
         }
         else
         {
            return 0.01152410;
         }
      }
   }
   else
   {
      if(f[20] <= 49.12487442)
      {
         if(f[10] <= -1.11269069)
         {
            if(f[18] <= -0.15167322)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01427115;
            }
         }
         else
         {
            if(f[13] <= 2.61565340)
            {
               return 0.00064364;
            }
            else
            {
               return 0.01286514;
            }
         }
      }
      else
      {
         return -0.00608121;
      }
   }
}

double AQ_M2_Tree_50(const double &f[])
{
   if(f[36] <= 0.02960598)
   {
      if(f[18] <= 0.19559339)
      {
         if(f[16] <= -6.05016507)
         {
            return -0.00389930;
         }
         else
         {
            if(f[9] <= 16.88373209)
            {
               return -0.00659915;
            }
            else
            {
               return 0.00960368;
            }
         }
      }
      else
      {
         if(f[15] <= 2.54998407)
         {
            return -0.00853112;
         }
         else
         {
            return 0.01053243;
         }
      }
   }
   else
   {
      if(f[16] <= -9.25717239)
      {
         if(f[24] <= 0.98790695)
         {
            if(f[19] <= -0.10320787)
            {
               return -0.01911213;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[15] <= -1.09348678)
         {
            if(f[10] <= 0.69558161)
            {
               return 0.00080605;
            }
            else
            {
               return 0.01128395;
            }
         }
         else
         {
            if(f[32] <= -0.62536124)
            {
               return -0.00638273;
            }
            else
            {
               return -0.00033345;
            }
         }
      }
   }
}

double AQ_M2_Tree_51(const double &f[])
{
   if(f[10] <= 0.44344065)
   {
      if(f[23] <= 0.65375071)
      {
         if(f[27] <= 0.29617194)
         {
            return -0.00349357;
         }
         else
         {
            return -0.01722800;
         }
      }
      else
      {
         if(f[31] <= 2.42038582)
         {
            if(f[36] <= 0.01628570)
            {
               return 0.01399813;
            }
            else
            {
               return 0.00010964;
            }
         }
         else
         {
            return -0.01071338;
         }
      }
   }
   else
   {
      if(f[23] <= 0.70790643)
      {
         if(f[20] <= 41.69696706)
         {
            if(f[34] <= 1.90794945)
            {
               return 0.01665142;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00359393;
         }
      }
      else
      {
         if(f[37] <= -0.35206145)
         {
            if(f[31] <= -0.13017974)
            {
               return -0.00479695;
            }
            else
            {
               return 0.00894438;
            }
         }
         else
         {
            if(f[6] <= 19.57114927)
            {
               return 0.00732477;
            }
            else
            {
               return -0.00185992;
            }
         }
      }
   }
}

double AQ_M2_Tree_52(const double &f[])
{
   if(f[20] <= 49.12487442)
   {
      if(f[7] <= -0.44643398)
      {
         if(f[33] <= 3.17344510)
         {
            if(f[33] <= 0.40849858)
            {
               return -0.00300230;
            }
            else
            {
               return 0.00222686;
            }
         }
         else
         {
            if(f[37] <= 0.98611507)
            {
               return -0.01177266;
            }
            else
            {
               return 0.00512992;
            }
         }
      }
      else
      {
         if(f[15] <= -1.40952124)
         {
            if(f[20] <= 36.76973959)
            {
               return 0.01538087;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[6] <= 40.54711289)
            {
               return -0.00029607;
            }
            else
            {
               return 0.00654664;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.83239815)
      {
         return 0.00597625;
      }
      else
      {
         if(f[25] <= 0.93668914)
         {
            if(f[15] <= 4.67588611)
            {
               return -0.01158357;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00038381;
         }
      }
   }
}

double AQ_M2_Tree_53(const double &f[])
{
   if(f[10] <= 0.69558161)
   {
      if(f[32] <= 1.85896303)
      {
         if(f[36] <= 0.02314634)
         {
            return 0.00933853;
         }
         else
         {
            if(f[12] <= 58.32328069)
            {
               return -0.00020930;
            }
            else
            {
               return -0.00937372;
            }
         }
      }
      else
      {
         if(f[21] <= 0.40744280)
         {
            return -0.00864920;
         }
         else
         {
            return 0.00035926;
         }
      }
   }
   else
   {
      if(f[6] <= 25.35939773)
      {
         if(f[11] <= 0.00000000)
         {
            if(f[10] <= 1.02628404)
            {
               return 0.00450088;
            }
            else
            {
               return -0.01532773;
            }
         }
         else
         {
            return 0.00908290;
         }
      }
      else
      {
         if(f[15] <= -0.98672171)
         {
            if(f[21] <= -0.20271986)
            {
               return -0.00019992;
            }
            else
            {
               return 0.01847043;
            }
         }
         else
         {
            if(f[10] <= 1.31149098)
            {
               return -0.00943369;
            }
            else
            {
               return 0.00169867;
            }
         }
      }
   }
}

double AQ_M2_Tree_54(const double &f[])
{
   if(f[7] <= -0.84156959)
   {
      if(f[23] <= 0.72950038)
      {
         if(f[26] <= 1.25755617)
         {
            return -0.01327971;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[23] <= 0.99676233)
         {
            if(f[7] <= -1.22168543)
            {
               return 0.00725532;
            }
            else
            {
               return -0.00559185;
            }
         }
         else
         {
            if(f[0] <= 0.81150000)
            {
               return -0.00661867;
            }
            else
            {
               return 0.00329884;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 50.71390621)
      {
         if(f[36] <= 0.06086361)
         {
            if(f[7] <= 0.13882896)
            {
               return -0.00076972;
            }
            else
            {
               return 0.00643039;
            }
         }
         else
         {
            if(f[16] <= 11.31588819)
            {
               return -0.00129905;
            }
            else
            {
               return 0.01037471;
            }
         }
      }
      else
      {
         if(f[24] <= 1.24444616)
         {
            return -0.01306862;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M2_Tree_55(const double &f[])
{
   if(f[34] <= 0.06230786)
   {
      if(f[12] <= 46.95496622)
      {
         if(f[12] <= 35.88645144)
         {
            if(f[29] <= 1.47471621)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01745512;
            }
         }
         else
         {
            if(f[33] <= 0.60676553)
            {
               return 0.03103268;
            }
            else
            {
               return 0.00038725;
            }
         }
      }
      else
      {
         return -0.00511446;
      }
   }
   else
   {
      if(f[27] <= 0.66153919)
      {
         if(f[13] <= 0.56335158)
         {
            if(f[16] <= 6.96226126)
            {
               return -0.00044966;
            }
            else
            {
               return -0.00948455;
            }
         }
         else
         {
            if(f[37] <= -0.58216583)
            {
               return 0.00761147;
            }
            else
            {
               return 0.00033313;
            }
         }
      }
      else
      {
         if(f[38] <= -0.77259657)
         {
            return 0.00265071;
         }
         else
         {
            if(f[31] <= 1.18491087)
            {
               return -0.00980206;
            }
            else
            {
               return 0.00526456;
            }
         }
      }
   }
}

double AQ_M2_Tree_56(const double &f[])
{
   if(f[13] <= 2.50008689)
   {
      if(f[30] <= 0.87717812)
      {
         if(f[12] <= 15.45262406)
         {
            if(f[27] <= 0.14446505)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01683458;
            }
         }
         else
         {
            if(f[23] <= 1.52100027)
            {
               return -0.00053333;
            }
            else
            {
               return 0.00819008;
            }
         }
      }
      else
      {
         if(f[9] <= 25.90628203)
         {
            if(f[10] <= -0.16654072)
            {
               return -0.00108269;
            }
            else
            {
               return -0.01333482;
            }
         }
         else
         {
            if(f[23] <= 1.16956668)
            {
               return 0.00333703;
            }
            else
            {
               return -0.00796495;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.90545989)
      {
         if(f[12] <= 55.18447813)
         {
            return -0.00494469;
         }
         else
         {
            return 0.02705036;
         }
      }
      else
      {
         if(f[38] <= 0.29012926)
         {
            return -0.01007437;
         }
         else
         {
            return 0.00438740;
         }
      }
   }
}

double AQ_M2_Tree_57(const double &f[])
{
   if(f[27] <= 0.67483016)
   {
      if(f[36] <= 0.05457983)
      {
         if(f[16] <= 4.96694855)
         {
            if(f[32] <= 2.75055027)
            {
               return 0.00155205;
            }
            else
            {
               return -0.00895225;
            }
         }
         else
         {
            if(f[35] <= 1.34856736)
            {
               return -0.00046998;
            }
            else
            {
               return 0.01147052;
            }
         }
      }
      else
      {
         if(f[6] <= 25.35939773)
         {
            if(f[16] <= -0.80967659)
            {
               return -0.00446828;
            }
            else
            {
               return 0.00513972;
            }
         }
         else
         {
            if(f[35] <= 1.46617251)
            {
               return 0.00179063;
            }
            else
            {
               return -0.00527443;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.07232899)
      {
         if(f[38] <= -0.77259657)
         {
            return 0.00212838;
         }
         else
         {
            if(f[14] <= 1.38655746)
            {
               return -0.01511523;
            }
            else
            {
               return 0.00165704;
            }
         }
      }
      else
      {
         return 0.00398634;
      }
   }
}

double AQ_M2_Tree_58(const double &f[])
{
   if(f[15] <= -3.02161366)
   {
      if(f[9] <= 36.69202639)
      {
         if(f[35] <= 1.74996249)
         {
            return -0.01511289;
         }
         else
         {
            return 0.00125182;
         }
      }
      else
      {
         if(f[21] <= -0.28758763)
         {
            return 0.00645949;
         }
         else
         {
            return -0.01009728;
         }
      }
   }
   else
   {
      if(f[23] <= 0.99933659)
      {
         if(f[18] <= -0.21222426)
         {
            if(f[0] <= 0.67050000)
            {
               return 0.00741439;
            }
            else
            {
               return -0.00718255;
            }
         }
         else
         {
            if(f[10] <= 0.69558161)
            {
               return 0.00112527;
            }
            else
            {
               return 0.00657095;
            }
         }
      }
      else
      {
         if(f[10] <= -0.02033045)
         {
            if(f[16] <= -3.56592488)
            {
               return -0.00433859;
            }
            else
            {
               return 0.00393988;
            }
         }
         else
         {
            if(f[36] <= 0.03063307)
            {
               return 0.00454612;
            }
            else
            {
               return -0.00546105;
            }
         }
      }
   }
}

double AQ_M2_Tree_59(const double &f[])
{
   if(f[13] <= 2.64696899)
   {
      if(f[25] <= 0.56159672)
      {
         if(f[28] <= 2.60034734)
         {
            if(f[37] <= -0.22695468)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01240498;
            }
         }
         else
         {
            if(f[15] <= -0.74562623)
            {
               return 0.00713548;
            }
            else
            {
               return -0.00610005;
            }
         }
      }
      else
      {
         if(f[0] <= 0.87950000)
         {
            if(f[13] <= -2.72601817)
            {
               return -0.01304067;
            }
            else
            {
               return -0.00100382;
            }
         }
         else
         {
            if(f[18] <= 0.23870391)
            {
               return 0.01218135;
            }
            else
            {
               return -0.00534755;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.93044386)
      {
         return 0.02334614;
      }
      else
      {
         if(f[6] <= 39.44921950)
         {
            return 0.00425717;
         }
         else
         {
            return -0.01159136;
         }
      }
   }
}

double AQ_M2_Tree_60(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 15.45262406)
      {
         if(f[27] <= 0.15084589)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01542848;
         }
      }
      else
      {
         if(f[9] <= 58.35223853)
         {
            if(f[13] <= -2.67362763)
            {
               return -0.01932171;
            }
            else
            {
               return -0.00228227;
            }
         }
         else
         {
            if(f[12] <= 38.28265309)
            {
               return -0.00385374;
            }
            else
            {
               return 0.01282507;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.72767041)
      {
         if(f[7] <= 1.85068318)
         {
            return 0.02399622;
         }
         else
         {
            return 0.00015023;
         }
      }
      else
      {
         if(f[24] <= 0.90630944)
         {
            if(f[9] <= 19.15525591)
            {
               return -0.00931266;
            }
            else
            {
               return 0.00690336;
            }
         }
         else
         {
            if(f[6] <= 23.87485777)
            {
               return 0.00350361;
            }
            else
            {
               return -0.00367383;
            }
         }
      }
   }
}

double AQ_M2_Tree_61(const double &f[])
{
   if(f[37] <= -0.99465189)
   {
      if(f[21] <= -0.08046512)
      {
         return -0.00255945;
      }
      else
      {
         if(f[24] <= 0.62586958)
         {
            return 0.01965660;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[13] <= -0.50914435)
      {
         if(f[9] <= 58.35223853)
         {
            if(f[7] <= -0.85931369)
            {
               return -0.00744595;
            }
            else
            {
               return -0.00097246;
            }
         }
         else
         {
            if(f[33] <= 0.15181016)
            {
               return -0.00750200;
            }
            else
            {
               return 0.01293440;
            }
         }
      }
      else
      {
         if(f[9] <= 23.89030501)
         {
            if(f[13] <= 2.38970560)
            {
               return -0.00348365;
            }
            else
            {
               return 0.01074161;
            }
         }
         else
         {
            if(f[27] <= 0.42164775)
            {
               return 0.00427046;
            }
            else
            {
               return -0.00179616;
            }
         }
      }
   }
}

double AQ_M2_Tree_62(const double &f[])
{
   if(f[13] <= 2.50008689)
   {
      if(f[12] <= 55.18447813)
      {
         if(f[13] <= -2.18241500)
         {
            if(f[20] <= 41.69696706)
            {
               return 0.01542447;
            }
            else
            {
               return -0.00631950;
            }
         }
         else
         {
            if(f[13] <= -0.61679164)
            {
               return -0.00251808;
            }
            else
            {
               return 0.00101239;
            }
         }
      }
      else
      {
         if(f[20] <= 31.63218490)
         {
            if(f[10] <= -1.94414940)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01164200;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[10] <= 1.90545989)
      {
         if(f[12] <= 55.18447813)
         {
            return -0.00269007;
         }
         else
         {
            if(f[14] <= 1.52155559)
            {
               return 0.02915297;
            }
            else
            {
               return 0.00363151;
            }
         }
      }
      else
      {
         if(f[12] <= 64.99163512)
         {
            return -0.01523880;
         }
         else
         {
            return 0.00149075;
         }
      }
   }
}

double AQ_M2_Tree_63(const double &f[])
{
   if(f[13] <= 2.72003744)
   {
      if(f[27] <= 0.69595845)
      {
         if(f[9] <= 50.25952875)
         {
            if(f[13] <= 1.97030826)
            {
               return 0.00010658;
            }
            else
            {
               return -0.00631780;
            }
         }
         else
         {
            if(f[31] <= 2.04818070)
            {
               return 0.00483969;
            }
            else
            {
               return -0.00780312;
            }
         }
      }
      else
      {
         if(f[30] <= 0.94179494)
         {
            if(f[38] <= -0.91037614)
            {
               return 0.00272959;
            }
            else
            {
               return -0.00843895;
            }
         }
         else
         {
            return 0.01331221;
         }
      }
   }
   else
   {
      if(f[10] <= 1.96170853)
      {
         return 0.02191952;
      }
      else
      {
         return -0.00001879;
      }
   }
}

double AQ_M2_Tree_64(const double &f[])
{
   if(f[13] <= -2.72601817)
   {
      if(f[10] <= -1.91921779)
      {
         return 0.00000000;
      }
      else
      {
         return -0.02197610;
      }
   }
   else
   {
      if(f[18] <= -0.21222426)
      {
         if(f[10] <= 1.05804610)
         {
            if(f[23] <= 0.78167850)
            {
               return -0.00854327;
            }
            else
            {
               return 0.00189524;
            }
         }
         else
         {
            if(f[32] <= -2.48329385)
            {
               return 0.00937848;
            }
            else
            {
               return -0.01398038;
            }
         }
      }
      else
      {
         if(f[9] <= 24.31672603)
         {
            if(f[13] <= -1.23732393)
            {
               return 0.00616423;
            }
            else
            {
               return -0.00384393;
            }
         }
         else
         {
            if(f[13] <= -1.08302915)
            {
               return -0.00246869;
            }
            else
            {
               return 0.00341186;
            }
         }
      }
   }
}

double AQ_M2_Tree_65(const double &f[])
{
   if(f[13] <= -0.61679164)
   {
      if(f[13] <= -0.72026804)
      {
         if(f[9] <= 58.35223853)
         {
            if(f[13] <= -2.58273182)
            {
               return -0.01498664;
            }
            else
            {
               return -0.00218772;
            }
         }
         else
         {
            if(f[23] <= 1.04092814)
            {
               return 0.01783363;
            }
            else
            {
               return -0.00230040;
            }
         }
      }
      else
      {
         return -0.02130193;
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[16] <= -0.43798959)
         {
            if(f[29] <= -1.19125083)
            {
               return 0.00509930;
            }
            else
            {
               return -0.00972619;
            }
         }
         else
         {
            return 0.00036888;
         }
      }
      else
      {
         if(f[9] <= 61.88055696)
         {
            if(f[9] <= 50.25952875)
            {
               return 0.00225708;
            }
            else
            {
               return 0.01009521;
            }
         }
         else
         {
            if(f[33] <= 1.26175593)
            {
               return 0.00231558;
            }
            else
            {
               return -0.01516643;
            }
         }
      }
   }
}

double AQ_M2_Tree_66(const double &f[])
{
   if(f[31] <= 2.73559591)
   {
      if(f[33] <= 0.02253351)
      {
         if(f[2] <= 0.00000000)
         {
            if(f[30] <= 0.47212431)
            {
               return -0.00059528;
            }
            else
            {
               return -0.01710111;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[31] <= 1.01984984)
         {
            if(f[30] <= 0.77949541)
            {
               return 0.00087311;
            }
            else
            {
               return -0.00303190;
            }
         }
         else
         {
            if(f[6] <= 21.24692536)
            {
               return 0.01039891;
            }
            else
            {
               return 0.00100615;
            }
         }
      }
   }
   else
   {
      if(f[27] <= 0.03239924)
      {
         return 0.00000000;
      }
      else
      {
         return -0.01703270;
      }
   }
}

double AQ_M2_Tree_67(const double &f[])
{
   if(f[36] <= 0.06086361)
   {
      if(f[16] <= 5.96284479)
      {
         if(f[7] <= -2.55772800)
         {
            return 0.01231994;
         }
         else
         {
            return 0.00031938;
         }
      }
      else
      {
         if(f[9] <= 61.02563165)
         {
            if(f[18] <= -0.22489151)
            {
               return -0.00206451;
            }
            else
            {
               return 0.01294212;
            }
         }
         else
         {
            return -0.00996405;
         }
      }
   }
   else
   {
      if(f[15] <= -0.15244825)
      {
         if(f[9] <= 29.69070951)
         {
            if(f[24] <= 1.03734623)
            {
               return -0.00656580;
            }
            else
            {
               return 0.00347050;
            }
         }
         else
         {
            if(f[7] <= -0.89712640)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01165095;
            }
         }
      }
      else
      {
         if(f[12] <= 28.82590388)
         {
            if(f[12] <= 24.60662914)
            {
               return -0.00335767;
            }
            else
            {
               return -0.01790834;
            }
         }
         else
         {
            return 0.00000483;
         }
      }
   }
}

double AQ_M2_Tree_68(const double &f[])
{
   if(f[33] <= 1.42044042)
   {
      if(f[33] <= 0.02253351)
      {
         if(f[6] <= 24.61068926)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01624983;
         }
      }
      else
      {
         if(f[4] <= 1.50000000)
         {
            return -0.00655925;
         }
         else
         {
            if(f[18] <= 0.03381177)
            {
               return 0.00419494;
            }
            else
            {
               return -0.00006546;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 45.96280302)
      {
         if(f[37] <= -0.99465189)
         {
            return 0.00947502;
         }
         else
         {
            if(f[12] <= 29.93115556)
            {
               return -0.00191553;
            }
            else
            {
               return -0.00771174;
            }
         }
      }
      else
      {
         if(f[23] <= 1.04708019)
         {
            if(f[19] <= 0.13599810)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01744252;
            }
         }
         else
         {
            if(f[36] <= 0.03627883)
            {
               return 0.00091031;
            }
            else
            {
               return -0.01008932;
            }
         }
      }
   }
}

double AQ_M2_Tree_69(const double &f[])
{
   if(f[27] <= 0.67948977)
   {
      if(f[13] <= -0.35057087)
      {
         if(f[37] <= -0.32143947)
         {
            if(f[15] <= 1.06107647)
            {
               return -0.00142145;
            }
            else
            {
               return -0.01381167;
            }
         }
         else
         {
            if(f[18] <= 0.19240144)
            {
               return 0.00285534;
            }
            else
            {
               return -0.00596023;
            }
         }
      }
      else
      {
         if(f[12] <= 41.26471707)
         {
            if(f[12] <= 35.14599313)
            {
               return 0.00174484;
            }
            else
            {
               return 0.01055743;
            }
         }
         else
         {
            if(f[13] <= 2.47021146)
            {
               return -0.00499108;
            }
            else
            {
               return 0.00600733;
            }
         }
      }
   }
   else
   {
      if(f[38] <= -0.77259657)
      {
         return 0.00333120;
      }
      else
      {
         if(f[36] <= 0.07232899)
         {
            if(f[15] <= 3.53937555)
            {
               return -0.01399047;
            }
            else
            {
               return 0.00224786;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M2_Tree_70(const double &f[])
{
   if(f[15] <= 4.04834877)
   {
      if(f[36] <= 0.02457423)
      {
         if(f[10] <= -0.15497500)
         {
            if(f[37] <= -0.35206145)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01828978;
            }
         }
         else
         {
            if(f[36] <= 0.01850090)
            {
               return -0.00900788;
            }
            else
            {
               return 0.00676468;
            }
         }
      }
      else
      {
         if(f[10] <= 0.69558161)
         {
            if(f[12] <= 51.69050978)
            {
               return -0.00075096;
            }
            else
            {
               return -0.00821212;
            }
         }
         else
         {
            if(f[15] <= -0.87962795)
            {
               return 0.00978106;
            }
            else
            {
               return -0.00035602;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 21.81579611)
      {
         return -0.00470781;
      }
      else
      {
         if(f[9] <= 44.40111558)
         {
            if(f[20] <= 31.63218490)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01965017;
            }
         }
         else
         {
            return -0.00097977;
         }
      }
   }
}

double AQ_M2_Tree_71(const double &f[])
{
   if(f[36] <= 0.05430303)
   {
      if(f[15] <= 2.62151216)
      {
         if(f[22] <= 0.35164228)
         {
            if(f[18] <= 0.37897403)
            {
               return 0.00278214;
            }
            else
            {
               return -0.01478270;
            }
         }
         else
         {
            return -0.00584799;
         }
      }
      else
      {
         if(f[23] <= 1.18238842)
         {
            return 0.01262353;
         }
         else
         {
            return -0.00096415;
         }
      }
   }
   else
   {
      if(f[13] <= -0.50914435)
      {
         if(f[10] <= -1.54879528)
         {
            if(f[7] <= -0.98046775)
            {
               return -0.00369993;
            }
            else
            {
               return 0.01486993;
            }
         }
         else
         {
            if(f[12] <= 15.45262406)
            {
               return 0.00876429;
            }
            else
            {
               return -0.01233487;
            }
         }
      }
      else
      {
         if(f[33] <= 2.39606531)
         {
            if(f[36] <= 0.07232899)
            {
               return -0.00214461;
            }
            else
            {
               return 0.00487887;
            }
         }
         else
         {
            return -0.00461600;
         }
      }
   }
}

double AQ_M2_Tree_72(const double &f[])
{
   if(f[13] <= -0.63214302)
   {
      if(f[13] <= -0.72026804)
      {
         if(f[9] <= 18.59236657)
         {
            if(f[12] <= 56.54260237)
            {
               return 0.01193480;
            }
            else
            {
               return -0.00564032;
            }
         }
         else
         {
            if(f[12] <= 41.51921335)
            {
               return -0.00548191;
            }
            else
            {
               return 0.00008403;
            }
         }
      }
      else
      {
         return -0.01999657;
      }
   }
   else
   {
      if(f[20] <= 56.61992912)
      {
         if(f[9] <= 23.89030501)
         {
            if(f[18] <= 0.21209912)
            {
               return -0.00296194;
            }
            else
            {
               return 0.00420297;
            }
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.00388840;
            }
            else
            {
               return -0.00460914;
            }
         }
      }
      else
      {
         if(f[28] <= 2.07031794)
         {
            return 0.00104819;
         }
         else
         {
            if(f[35] <= 1.69078839)
            {
               return -0.02057648;
            }
            else
            {
               return -0.00026070;
            }
         }
      }
   }
}

double AQ_M2_Tree_73(const double &f[])
{
   if(f[36] <= 0.02314634)
   {
      if(f[13] <= 1.41108038)
      {
         if(f[19] <= 0.20007788)
         {
            return 0.01536771;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[13] <= 2.58977979)
         {
            return -0.00729516;
         }
         else
         {
            return 0.00689337;
         }
      }
   }
   else
   {
      if(f[13] <= 0.56335158)
      {
         if(f[33] <= 1.68567721)
         {
            if(f[33] <= 0.02253351)
            {
               return -0.00971910;
            }
            else
            {
               return 0.00058620;
            }
         }
         else
         {
            if(f[6] <= 39.89019926)
            {
               return -0.00750838;
            }
            else
            {
               return -0.00016203;
            }
         }
      }
      else
      {
         if(f[13] <= 0.81573189)
         {
            if(f[34] <= 1.82247979)
            {
               return 0.01597465;
            }
            else
            {
               return -0.00036217;
            }
         }
         else
         {
            if(f[24] <= 0.87241096)
            {
               return 0.00438052;
            }
            else
            {
               return -0.00201816;
            }
         }
      }
   }
}

double AQ_M2_Tree_74(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[37] <= -0.77259657)
      {
         if(f[22] <= 0.17816420)
         {
            if(f[9] <= 21.41041745)
            {
               return 0.01194418;
            }
            else
            {
               return -0.00436619;
            }
         }
         else
         {
            return -0.01043863;
         }
      }
      else
      {
         if(f[36] <= 0.05610267)
         {
            if(f[13] <= 0.32778163)
            {
               return 0.00335261;
            }
            else
            {
               return -0.01048599;
            }
         }
         else
         {
            if(f[9] <= 18.16344606)
            {
               return 0.00712746;
            }
            else
            {
               return -0.00363438;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.72767041)
      {
         return 0.01555125;
      }
      else
      {
         if(f[9] <= 21.67832654)
         {
            if(f[18] <= -0.14863752)
            {
               return 0.00830526;
            }
            else
            {
               return -0.00908142;
            }
         }
         else
         {
            if(f[9] <= 61.02563165)
            {
               return 0.00365289;
            }
            else
            {
               return -0.00658345;
            }
         }
      }
   }
}

double AQ_M2_Tree_75(const double &f[])
{
   if(f[36] <= 0.06086361)
   {
      if(f[23] <= 0.98617891)
      {
         if(f[21] <= 0.06457660)
         {
            if(f[23] <= 0.83333738)
            {
               return -0.00474853;
            }
            else
            {
               return 0.00551176;
            }
         }
         else
         {
            if(f[38] <= 0.84874751)
            {
               return 0.01175603;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[7] <= 0.13882896)
         {
            if(f[7] <= -2.14814391)
            {
               return 0.00814204;
            }
            else
            {
               return -0.00451733;
            }
         }
         else
         {
            if(f[10] <= -0.36448804)
            {
               return 0.01214426;
            }
            else
            {
               return 0.00104937;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 16.13548509)
      {
         return 0.00997564;
      }
      else
      {
         if(f[35] <= 1.70817981)
         {
            return 0.00002281;
         }
         else
         {
            if(f[12] <= 31.49941890)
            {
               return -0.00752038;
            }
            else
            {
               return 0.00023230;
            }
         }
      }
   }
}

double AQ_M2_Tree_76(const double &f[])
{
   if(f[13] <= 2.68985174)
   {
      if(f[33] <= 1.43653133)
      {
         if(f[9] <= 57.73423259)
         {
            if(f[38] <= -0.06540313)
            {
               return -0.00145121;
            }
            else
            {
               return 0.00270536;
            }
         }
         else
         {
            if(f[6] <= 22.71760417)
            {
               return -0.00252256;
            }
            else
            {
               return 0.01100222;
            }
         }
      }
      else
      {
         if(f[36] <= 0.06152156)
         {
            if(f[7] <= 0.12470959)
            {
               return -0.00372075;
            }
            else
            {
               return 0.00426628;
            }
         }
         else
         {
            if(f[37] <= 0.41248606)
            {
               return -0.00812665;
            }
            else
            {
               return -0.00061925;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.06748549)
      {
         if(f[6] <= 30.39380997)
         {
            return 0.00096977;
         }
         else
         {
            return 0.02577206;
         }
      }
      else
      {
         return -0.00671896;
      }
   }
}

double AQ_M2_Tree_77(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[15] <= 3.08039372)
      {
         if(f[9] <= 58.35223853)
         {
            if(f[9] <= 16.88373209)
            {
               return 0.00810458;
            }
            else
            {
               return -0.00454237;
            }
         }
         else
         {
            if(f[33] <= 0.88501033)
            {
               return -0.00243280;
            }
            else
            {
               return 0.01710021;
            }
         }
      }
      else
      {
         return 0.00817604;
      }
   }
   else
   {
      if(f[33] <= 1.45643884)
      {
         if(f[36] <= 0.07232899)
         {
            if(f[13] <= 2.68985174)
            {
               return 0.00037853;
            }
            else
            {
               return 0.01586408;
            }
         }
         else
         {
            if(f[16] <= 0.88430333)
            {
               return 0.01145297;
            }
            else
            {
               return 0.00171907;
            }
         }
      }
      else
      {
         if(f[9] <= 63.65041368)
         {
            if(f[9] <= 36.93191565)
            {
               return -0.00296193;
            }
            else
            {
               return 0.00477723;
            }
         }
         else
         {
            return -0.01237310;
         }
      }
   }
}

double AQ_M2_Tree_78(const double &f[])
{
   if(f[20] <= 25.81689101)
   {
      if(f[38] <= 0.97335555)
      {
         if(f[10] <= 1.99173423)
         {
            return 0.00336401;
         }
         else
         {
            if(f[34] <= 0.27900523)
            {
               return 0.00527978;
            }
            else
            {
               return -0.01108732;
            }
         }
      }
      else
      {
         if(f[34] <= 0.18124147)
         {
            return 0.00921248;
         }
         else
         {
            if(f[17] <= 0.26800488)
            {
               return -0.01546522;
            }
            else
            {
               return 0.00136987;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.98611507)
      {
         if(f[13] <= 0.62691085)
         {
            if(f[9] <= 67.14154352)
            {
               return -0.00406163;
            }
            else
            {
               return 0.00999172;
            }
         }
         else
         {
            if(f[37] <= -0.52778512)
            {
               return 0.00736558;
            }
            else
            {
               return -0.00109383;
            }
         }
      }
      else
      {
         if(f[13] <= 0.26561199)
         {
            return 0.01352199;
         }
         else
         {
            return -0.00158918;
         }
      }
   }
}

double AQ_M2_Tree_79(const double &f[])
{
   if(f[7] <= 0.64500792)
   {
      if(f[33] <= 4.04214774)
      {
         if(f[25] <= 0.76944739)
         {
            return 0.00231529;
         }
         else
         {
            if(f[20] <= 17.21098804)
            {
               return 0.00675381;
            }
            else
            {
               return -0.00307515;
            }
         }
      }
      else
      {
         if(f[21] <= 0.13099033)
         {
            return -0.01285228;
         }
         else
         {
            return 0.00149859;
         }
      }
   }
   else
   {
      if(f[7] <= 2.28909368)
      {
         if(f[6] <= 41.26494586)
         {
            if(f[6] <= 35.42753672)
            {
               return 0.00292843;
            }
            else
            {
               return -0.00824237;
            }
         }
         else
         {
            if(f[9] <= 27.50234534)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01684183;
            }
         }
      }
      else
      {
         if(f[9] <= 63.65041368)
         {
            if(f[9] <= 47.28351632)
            {
               return -0.00935681;
            }
            else
            {
               return 0.00667482;
            }
         }
         else
         {
            return -0.02267521;
         }
      }
   }
}

double AQ_M2_Tree_80(const double &f[])
{
   if(f[7] <= 2.04079135)
   {
      if(f[10] <= 2.65584136)
      {
         if(f[13] <= 2.68985174)
         {
            if(f[16] <= 11.31588819)
            {
               return 0.00030841;
            }
            else
            {
               return 0.01459154;
            }
         }
         else
         {
            if(f[16] <= 5.76486667)
            {
               return 0.00074137;
            }
            else
            {
               return 0.02472172;
            }
         }
      }
      else
      {
         if(f[20] <= 31.37667307)
         {
            return -0.02100895;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[10] <= 2.79179418)
      {
         if(f[0] <= 0.71450000)
         {
            if(f[7] <= 2.63343620)
            {
               return -0.01778565;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[23] <= 1.02193001)
            {
               return 0.00841551;
            }
            else
            {
               return -0.00953190;
            }
         }
      }
      else
      {
         return 0.01657331;
      }
   }
}

double AQ_M2_Tree_81(const double &f[])
{
   if(f[13] <= 2.61565340)
   {
      if(f[23] <= 0.99129899)
      {
         if(f[18] <= -0.21222426)
         {
            if(f[0] <= 0.67050000)
            {
               return 0.00564424;
            }
            else
            {
               return -0.00618698;
            }
         }
         else
         {
            if(f[9] <= 50.25952875)
            {
               return 0.00134278;
            }
            else
            {
               return 0.00796348;
            }
         }
      }
      else
      {
         if(f[18] <= -0.01416436)
         {
            if(f[23] <= 1.21546506)
            {
               return -0.00183489;
            }
            else
            {
               return 0.00515584;
            }
         }
         else
         {
            if(f[36] <= 0.05544170)
            {
               return -0.00267450;
            }
            else
            {
               return -0.00892819;
            }
         }
      }
   }
   else
   {
      if(f[38] <= -0.70710678)
      {
         return -0.00529513;
      }
      else
      {
         if(f[30] <= 0.92764895)
         {
            return 0.02261285;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M2_Tree_82(const double &f[])
{
   if(f[34] <= 0.06230786)
   {
      if(f[12] <= 46.33575651)
      {
         if(f[12] <= 35.88645144)
         {
            if(f[29] <= 1.47471621)
            {
               return 0.00025033;
            }
            else
            {
               return 0.01497586;
            }
         }
         else
         {
            return 0.02552935;
         }
      }
      else
      {
         return -0.00605176;
      }
   }
   else
   {
      if(f[36] <= 0.05430303)
      {
         if(f[7] <= 0.00000000)
         {
            if(f[10] <= 0.19991516)
            {
               return 0.00048433;
            }
            else
            {
               return -0.00747242;
            }
         }
         else
         {
            if(f[37] <= 0.97335555)
            {
               return 0.00457655;
            }
            else
            {
               return -0.00945809;
            }
         }
      }
      else
      {
         if(f[37] <= 0.41248606)
         {
            if(f[10] <= -1.13545571)
            {
               return 0.00392250;
            }
            else
            {
               return -0.00571540;
            }
         }
         else
         {
            if(f[13] <= -0.17302151)
            {
               return -0.00345335;
            }
            else
            {
               return 0.00314084;
            }
         }
      }
   }
}

double AQ_M2_Tree_83(const double &f[])
{
   if(f[15] <= -3.35866982)
   {
      if(f[7] <= -0.46351284)
      {
         if(f[37] <= 0.44228869)
         {
            if(f[38] <= -0.77259657)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01966910;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[16] <= -4.08426376)
         {
            return 0.01045424;
         }
         else
         {
            return -0.00679857;
         }
      }
   }
   else
   {
      if(f[25] <= 0.58438025)
      {
         if(f[9] <= 31.03935459)
         {
            if(f[22] <= 0.28535990)
            {
               return 0.00300356;
            }
            else
            {
               return -0.00659544;
            }
         }
         else
         {
            return 0.00834876;
         }
      }
      else
      {
         if(f[7] <= 2.04079135)
         {
            if(f[7] <= 0.83647514)
            {
               return -0.00078358;
            }
            else
            {
               return 0.00268735;
            }
         }
         else
         {
            if(f[0] <= 0.70950000)
            {
               return -0.01464366;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M2_Tree_84(const double &f[])
{
   if(f[17] <= -0.13392892)
   {
      if(f[12] <= 51.03305701)
      {
         if(f[9] <= 23.01840806)
         {
            if(f[16] <= -2.66431302)
            {
               return -0.00979601;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= 1.50316729)
            {
               return 0.00524398;
            }
            else
            {
               return 0.01966129;
            }
         }
      }
      else
      {
         if(f[12] <= 57.30151571)
         {
            return -0.01162443;
         }
         else
         {
            if(f[13] <= -2.72601817)
            {
               return -0.01415411;
            }
            else
            {
               return 0.00439296;
            }
         }
      }
   }
   else
   {
      if(f[32] <= -0.62536124)
      {
         return -0.00898241;
      }
      else
      {
         if(f[20] <= 50.14344061)
         {
            if(f[20] <= 34.88080001)
            {
               return -0.00095705;
            }
            else
            {
               return 0.00455203;
            }
         }
         else
         {
            if(f[22] <= 0.50288536)
            {
               return -0.01864013;
            }
            else
            {
               return -0.00084905;
            }
         }
      }
   }
}

double AQ_M2_Tree_85(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[12] <= 15.45262406)
      {
         if(f[24] <= 1.09911925)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01800275;
         }
      }
      else
      {
         if(f[15] <= -0.10853327)
         {
            if(f[20] <= 32.79264922)
            {
               return 0.00372288;
            }
            else
            {
               return -0.00394985;
            }
         }
         else
         {
            if(f[6] <= 20.61972864)
            {
               return 0.00183052;
            }
            else
            {
               return -0.00542828;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 47.99529831)
      {
         if(f[16] <= 11.74853531)
         {
            if(f[13] <= 0.75479854)
            {
               return 0.01271859;
            }
            else
            {
               return 0.00141974;
            }
         }
         else
         {
            return 0.02628350;
         }
      }
      else
      {
         if(f[23] <= 0.90499627)
         {
            return -0.01210247;
         }
         else
         {
            if(f[7] <= 2.52572189)
            {
               return 0.00296199;
            }
            else
            {
               return -0.01007687;
            }
         }
      }
   }
}

double AQ_M2_Tree_86(const double &f[])
{
   if(f[20] <= 15.83322399)
   {
      if(f[24] <= 0.83639655)
      {
         if(f[10] <= 0.49692352)
         {
            return -0.00550957;
         }
         else
         {
            return 0.00657416;
         }
      }
      else
      {
         if(f[24] <= 1.02095761)
         {
            return 0.01959059;
         }
         else
         {
            if(f[33] <= 0.58270508)
            {
               return 0.00770588;
            }
            else
            {
               return -0.00528975;
            }
         }
      }
   }
   else
   {
      if(f[25] <= 0.97908753)
      {
         if(f[25] <= 0.91178315)
         {
            if(f[0] <= 0.87950000)
            {
               return -0.00131497;
            }
            else
            {
               return 0.00895968;
            }
         }
         else
         {
            if(f[21] <= 0.11636497)
            {
               return -0.00097364;
            }
            else
            {
               return 0.00976672;
            }
         }
      }
      else
      {
         if(f[6] <= 29.79725722)
         {
            if(f[32] <= 1.62947369)
            {
               return -0.01507048;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M2_Tree_87(const double &f[])
{
   if(f[17] <= -0.11093997)
   {
      if(f[23] <= 1.49063173)
      {
         if(f[24] <= 1.18562178)
         {
            if(f[9] <= 22.70727447)
            {
               return -0.00605133;
            }
            else
            {
               return 0.00100928;
            }
         }
         else
         {
            if(f[33] <= 1.65287468)
            {
               return 0.00737031;
            }
            else
            {
               return -0.00191910;
            }
         }
      }
      else
      {
         return 0.01121690;
      }
   }
   else
   {
      if(f[29] <= 0.57171855)
      {
         if(f[9] <= 29.51883035)
         {
            return 0.00000000;
         }
         else
         {
            if(f[8] <= -0.00000000)
            {
               return -0.00164776;
            }
            else
            {
               return -0.01452682;
            }
         }
      }
      else
      {
         if(f[23] <= 1.17893444)
         {
            if(f[9] <= 50.25952875)
            {
               return 0.00046565;
            }
            else
            {
               return 0.00921076;
            }
         }
         else
         {
            if(f[9] <= 20.68936623)
            {
               return 0.00697824;
            }
            else
            {
               return -0.00650951;
            }
         }
      }
   }
}

double AQ_M2_Tree_88(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[16] <= 6.44684897)
      {
         if(f[37] <= -0.77259657)
         {
            if(f[7] <= -0.33613617)
            {
               return -0.01168298;
            }
            else
            {
               return 0.00074007;
            }
         }
         else
         {
            if(f[13] <= -2.72601817)
            {
               return -0.01339678;
            }
            else
            {
               return 0.00109594;
            }
         }
      }
      else
      {
         if(f[13] <= -0.56335158)
         {
            if(f[37] <= 0.22695468)
            {
               return -0.00734461;
            }
            else
            {
               return 0.01181798;
            }
         }
         else
         {
            if(f[24] <= 0.58843445)
            {
               return 0.00586476;
            }
            else
            {
               return -0.02156408;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.71749960)
      {
         return 0.01863036;
      }
      else
      {
         if(f[36] <= 0.08027868)
         {
            return 0.00086457;
         }
         else
         {
            if(f[26] <= 0.80313309)
            {
               return 0.01307777;
            }
            else
            {
               return -0.00303321;
            }
         }
      }
   }
}

double AQ_M2_Tree_89(const double &f[])
{
   if(f[31] <= 2.86820322)
   {
      if(f[27] <= 0.67483016)
      {
         if(f[13] <= -2.58273182)
         {
            if(f[9] <= 65.76934710)
            {
               return -0.01494823;
            }
            else
            {
               return 0.01517521;
            }
         }
         else
         {
            if(f[13] <= -2.18241500)
            {
               return 0.01002125;
            }
            else
            {
               return 0.00045167;
            }
         }
      }
      else
      {
         if(f[31] <= 0.00917995)
         {
            if(f[12] <= 21.62819088)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01204737;
            }
         }
         else
         {
            if(f[12] <= 42.08100685)
            {
               return -0.00310530;
            }
            else
            {
               return 0.00946045;
            }
         }
      }
   }
   else
   {
      if(f[22] <= 0.35665122)
      {
         return 0.00000000;
      }
      else
      {
         return -0.01477299;
      }
   }
}

double AQ_M2_Tree_90(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[36] <= 0.06213041)
      {
         if(f[15] <= 2.62151216)
         {
            if(f[22] <= 0.31110474)
            {
               return 0.00236864;
            }
            else
            {
               return -0.00331822;
            }
         }
         else
         {
            if(f[26] <= 0.99094348)
            {
               return 0.01265066;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[26] <= 0.27763936)
         {
            if(f[15] <= 2.69882255)
            {
               return 0.00472239;
            }
            else
            {
               return -0.00864527;
            }
         }
         else
         {
            if(f[10] <= 2.26083915)
            {
               return -0.00217023;
            }
            else
            {
               return -0.01522454;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -3.78560174)
      {
         if(f[20] <= 53.05415713)
         {
            return -0.00983297;
         }
         else
         {
            return 0.00811843;
         }
      }
      else
      {
         if(f[22] <= 0.67754369)
         {
            return -0.01363648;
         }
         else
         {
            return 0.00123516;
         }
      }
   }
}

double AQ_M2_Tree_91(const double &f[])
{
   if(f[13] <= -2.72601817)
   {
      if(f[9] <= 56.28428641)
      {
         return -0.01829967;
      }
      else
      {
         return 0.00000000;
      }
   }
   else
   {
      if(f[13] <= -2.18241500)
      {
         if(f[12] <= 55.49586373)
         {
            if(f[23] <= 1.18238842)
            {
               return 0.01824636;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[9] <= 30.76259003)
            {
               return -0.00902314;
            }
            else
            {
               return 0.00592773;
            }
         }
      }
      else
      {
         if(f[13] <= -0.41739710)
         {
            if(f[22] <= 0.18624061)
            {
               return 0.00100412;
            }
            else
            {
               return -0.00498322;
            }
         }
         else
         {
            if(f[9] <= 21.67832654)
            {
               return -0.00283632;
            }
            else
            {
               return 0.00195863;
            }
         }
      }
   }
}

double AQ_M2_Tree_92(const double &f[])
{
   if(f[7] <= 2.28909368)
   {
      if(f[21] <= -0.05899744)
      {
         if(f[15] <= 1.30493715)
         {
            if(f[10] <= 1.43463796)
            {
               return 0.00027609;
            }
            else
            {
               return -0.00684279;
            }
         }
         else
         {
            if(f[32] <= 0.30259915)
            {
               return -0.01895844;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[7] <= 0.77413121)
         {
            if(f[30] <= 0.87717812)
            {
               return 0.00226500;
            }
            else
            {
               return -0.00350861;
            }
         }
         else
         {
            if(f[10] <= 0.94478394)
            {
               return 0.00101912;
            }
            else
            {
               return 0.00861562;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.34427494)
      {
         return 0.00677413;
      }
      else
      {
         if(f[38] <= 0.47114435)
         {
            if(f[12] <= 24.65462339)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01695629;
            }
         }
         else
         {
            return 0.00264708;
         }
      }
   }
}

double AQ_M2_Tree_93(const double &f[])
{
   if(f[27] <= 0.45159821)
   {
      if(f[18] <= 0.03808370)
      {
         if(f[13] <= 2.35053596)
         {
            if(f[24] <= 0.54802254)
            {
               return -0.00566935;
            }
            else
            {
               return 0.00211000;
            }
         }
         else
         {
            if(f[38] <= -0.72947329)
            {
               return -0.00128322;
            }
            else
            {
               return 0.01396808;
            }
         }
      }
      else
      {
         if(f[38] <= -0.06540313)
         {
            if(f[37] <= 0.25881905)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00770479;
            }
         }
         else
         {
            if(f[25] <= 0.78795128)
            {
               return 0.00477367;
            }
            else
            {
               return -0.00207869;
            }
         }
      }
   }
   else
   {
      if(f[33] <= 1.68567721)
      {
         return -0.00059173;
      }
      else
      {
         if(f[13] <= 0.62691085)
         {
            if(f[25] <= 0.93523656)
            {
               return -0.01269218;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M2_Tree_94(const double &f[])
{
   if(f[33] <= 1.42044042)
   {
      if(f[33] <= 0.81913390)
      {
         if(f[34] <= 0.05909741)
         {
            if(f[26] <= 0.63532231)
            {
               return 0.00012437;
            }
            else
            {
               return 0.01286285;
            }
         }
         else
         {
            return -0.00044847;
         }
      }
      else
      {
         if(f[13] <= 0.26561199)
         {
            if(f[24] <= 0.58843445)
            {
               return -0.00278035;
            }
            else
            {
               return 0.01095332;
            }
         }
         else
         {
            if(f[37] <= -0.47114435)
            {
               return 0.01377721;
            }
            else
            {
               return -0.00263278;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.99465189)
      {
         return 0.01109727;
      }
      else
      {
         if(f[36] <= 0.03296328)
         {
            if(f[37] <= -0.29012926)
            {
               return -0.00332173;
            }
            else
            {
               return 0.00560864;
            }
         }
         else
         {
            if(f[7] <= 2.04079135)
            {
               return -0.00233523;
            }
            else
            {
               return -0.01106791;
            }
         }
      }
   }
}

double AQ_M2_Tree_95(const double &f[])
{
   if(f[21] <= 0.05428977)
   {
      if(f[17] <= -0.01602676)
      {
         if(f[30] <= 0.08948848)
         {
            if(f[9] <= 34.86899739)
            {
               return -0.01158344;
            }
            else
            {
               return 0.00002517;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[9] <= 24.10713981)
         {
            return 0.00000000;
         }
         else
         {
            return -0.00862426;
         }
      }
   }
   else
   {
      if(f[6] <= 24.22130000)
      {
         if(f[18] <= 0.02898356)
         {
            if(f[34] <= 1.48902945)
            {
               return 0.01637835;
            }
            else
            {
               return -0.00096633;
            }
         }
         else
         {
            if(f[12] <= 23.57803944)
            {
               return 0.00892527;
            }
            else
            {
               return -0.00038618;
            }
         }
      }
      else
      {
         if(f[6] <= 31.15983873)
         {
            if(f[30] <= 0.86058190)
            {
               return -0.00021629;
            }
            else
            {
               return -0.00984371;
            }
         }
         else
         {
            return 0.00257448;
         }
      }
   }
}

double AQ_M2_Tree_96(const double &f[])
{
   if(f[30] <= 0.08948848)
   {
      if(f[9] <= 34.86899739)
      {
         if(f[23] <= 1.18238842)
         {
            return -0.01472005;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[6] <= 34.66224585)
         {
            return 0.00902214;
         }
         else
         {
            return -0.00742431;
         }
      }
   }
   else
   {
      if(f[6] <= 30.28676004)
      {
         if(f[6] <= 25.56850971)
         {
            if(f[31] <= -0.71107271)
            {
               return 0.01092349;
            }
            else
            {
               return -0.00010654;
            }
         }
         else
         {
            if(f[24] <= 1.67733684)
            {
               return -0.00636952;
            }
            else
            {
               return 0.00354258;
            }
         }
      }
      else
      {
         if(f[6] <= 50.48612528)
         {
            if(f[9] <= 16.88373209)
            {
               return -0.01653851;
            }
            else
            {
               return 0.00393027;
            }
         }
         else
         {
            if(f[27] <= 0.03100687)
            {
               return 0.00703132;
            }
            else
            {
               return -0.00552991;
            }
         }
      }
   }
}

double AQ_M2_Tree_97(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[32] <= 2.64998544)
      {
         if(f[17] <= 0.48958385)
         {
            if(f[10] <= 1.73734359)
            {
               return 0.00075425;
            }
            else
            {
               return -0.00447534;
            }
         }
         else
         {
            if(f[9] <= 26.25624558)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01582161;
            }
         }
      }
      else
      {
         if(f[17] <= 0.67353914)
         {
            if(f[37] <= 0.95642798)
            {
               return -0.01310529;
            }
            else
            {
               return 0.00348023;
            }
         }
         else
         {
            return 0.00537130;
         }
      }
   }
   else
   {
      if(f[7] <= -0.78852481)
      {
         if(f[23] <= 0.96386185)
         {
            return 0.01189396;
         }
         else
         {
            return -0.00278490;
         }
      }
      else
      {
         if(f[34] <= 4.99838852)
         {
            if(f[25] <= 0.93827514)
            {
               return -0.01676421;
            }
            else
            {
               return 0.00117975;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M2_Tree_98(const double &f[])
{
   if(f[36] <= 0.08885645)
   {
      if(f[15] <= 3.43089745)
      {
         if(f[19] <= 0.33527469)
         {
            return 0.00033295;
         }
         else
         {
            if(f[21] <= 0.42014242)
            {
               return -0.00991960;
            }
            else
            {
               return 0.00156190;
            }
         }
      }
      else
      {
         if(f[12] <= 47.50462952)
         {
            if(f[9] <= 43.86153113)
            {
               return 0.00395745;
            }
            else
            {
               return -0.00908997;
            }
         }
         else
         {
            if(f[7] <= 0.54813350)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01950754;
            }
         }
      }
   }
   else
   {
      if(f[18] <= 0.41996705)
      {
         if(f[9] <= 31.23984357)
         {
            if(f[12] <= 28.82590388)
            {
               return -0.01331596;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[27] <= 0.22123579)
            {
               return 0.00611418;
            }
            else
            {
               return -0.00513813;
            }
         }
      }
      else
      {
         return 0.01121754;
      }
   }
}

double AQ_M2_Tree_99(const double &f[])
{
   if(f[6] <= 56.50780947)
   {
      if(f[13] <= 2.68985174)
      {
         if(f[17] <= 0.69325539)
         {
            if(f[32] <= 2.64998544)
            {
               return 0.00061771;
            }
            else
            {
               return -0.00667654;
            }
         }
         else
         {
            if(f[34] <= 3.27117794)
            {
               return 0.01680153;
            }
            else
            {
               return -0.00018269;
            }
         }
      }
      else
      {
         if(f[20] <= 27.21473317)
         {
            return 0.02363376;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[38] <= -0.41248606)
      {
         if(f[15] <= 1.88308095)
         {
            return -0.01851996;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[34] <= 4.99838852)
         {
            if(f[34] <= 0.81293902)
            {
               return -0.00598578;
            }
            else
            {
               return 0.01179290;
            }
         }
         else
         {
            if(f[13] <= -0.84245929)
            {
               return 0.00280074;
            }
            else
            {
               return -0.01495789;
            }
         }
      }
   }
}

double AQ_M2_Tree_100(const double &f[])
{
   if(f[36] <= 0.05430303)
   {
      if(f[13] <= -2.58273182)
      {
         return -0.00759245;
      }
      else
      {
         if(f[13] <= -1.96383136)
         {
            if(f[37] <= -0.63405362)
            {
               return -0.00413637;
            }
            else
            {
               return 0.01878522;
            }
         }
         else
         {
            return 0.00136433;
         }
      }
   }
   else
   {
      if(f[13] <= -0.50914435)
      {
         if(f[12] <= 38.96777749)
         {
            if(f[9] <= 16.88373209)
            {
               return 0.01577172;
            }
            else
            {
               return -0.01219564;
            }
         }
         else
         {
            if(f[10] <= -1.47191956)
            {
               return 0.00862789;
            }
            else
            {
               return -0.00601443;
            }
         }
      }
      else
      {
         if(f[11] <= -0.00000000)
         {
            if(f[10] <= 0.31998888)
            {
               return 0.00359095;
            }
            else
            {
               return 0.02455333;
            }
         }
         else
         {
            if(f[13] <= -0.17302151)
            {
               return -0.01161035;
            }
            else
            {
               return -0.00063606;
            }
         }
      }
   }
}

double AQ_M2_Tree_101(const double &f[])
{
   if(f[13] <= -2.72601817)
   {
      if(f[10] <= -1.94414940)
      {
         return 0.00000000;
      }
      else
      {
         return -0.01910237;
      }
   }
   else
   {
      if(f[24] <= 1.15870875)
      {
         if(f[36] <= 0.05031808)
         {
            if(f[15] <= 3.08039372)
            {
               return 0.00032660;
            }
            else
            {
               return 0.01048533;
            }
         }
         else
         {
            if(f[10] <= 0.42023343)
            {
               return -0.00429922;
            }
            else
            {
               return 0.00053187;
            }
         }
      }
      else
      {
         if(f[32] <= 0.49862359)
         {
            if(f[24] <= 2.49095218)
            {
               return 0.00635238;
            }
            else
            {
               return -0.00704585;
            }
         }
         else
         {
            if(f[6] <= 19.70388549)
            {
               return 0.00746856;
            }
            else
            {
               return -0.00217225;
            }
         }
      }
   }
}

double AQ_M2_Tree_102(const double &f[])
{
   if(f[22] <= 0.58267585)
   {
      if(f[19] <= 0.19712806)
      {
         if(f[33] <= 1.43653133)
         {
            if(f[33] <= 0.89388117)
            {
               return 0.00032305;
            }
            else
            {
               return 0.00540083;
            }
         }
         else
         {
            if(f[37] <= -0.58216583)
            {
               return 0.00286537;
            }
            else
            {
               return -0.00424855;
            }
         }
      }
      else
      {
         if(f[15] <= 1.64722678)
         {
            if(f[16] <= -3.41564401)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01444800;
            }
         }
         else
         {
            if(f[31] <= 1.01984984)
            {
               return -0.00423681;
            }
            else
            {
               return 0.00226052;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 24.61068926)
      {
         return 0.01221205;
      }
      else
      {
         if(f[15] <= 3.82352187)
         {
            if(f[6] <= 38.27106928)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01295884;
            }
         }
         else
         {
            return -0.00508257;
         }
      }
   }
}

double AQ_M2_Tree_103(const double &f[])
{
   if(f[27] <= 0.67948977)
   {
      if(f[7] <= 0.77413121)
      {
         if(f[10] <= 2.02769260)
         {
            if(f[10] <= 0.44344065)
            {
               return -0.00114199;
            }
            else
            {
               return 0.00397686;
            }
         }
         else
         {
            return -0.01300389;
         }
      }
      else
      {
         if(f[26] <= 0.91142396)
         {
            if(f[33] <= 0.16150518)
            {
               return -0.00425969;
            }
            else
            {
               return 0.00584895;
            }
         }
         else
         {
            if(f[27] <= 0.01739304)
            {
               return -0.01143022;
            }
            else
            {
               return 0.00048066;
            }
         }
      }
   }
   else
   {
      if(f[31] <= 1.18491087)
      {
         if(f[33] <= 0.72737226)
         {
            if(f[33] <= 0.37249445)
            {
               return -0.00341388;
            }
            else
            {
               return 0.00707343;
            }
         }
         else
         {
            if(f[19] <= -0.40997480)
            {
               return 0.00499405;
            }
            else
            {
               return -0.01070064;
            }
         }
      }
      else
      {
         return 0.00485690;
      }
   }
}

double AQ_M2_Tree_104(const double &f[])
{
   if(f[7] <= 2.28909368)
   {
      if(f[21] <= 0.05428977)
      {
         if(f[30] <= 0.84684831)
         {
            if(f[7] <= -2.55772800)
            {
               return 0.01114750;
            }
            else
            {
               return -0.00146554;
            }
         }
         else
         {
            if(f[34] <= 1.44808162)
            {
               return -0.01637159;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[12] <= 35.88645144)
         {
            if(f[17] <= 0.19971243)
            {
               return 0.00276976;
            }
            else
            {
               return -0.00263354;
            }
         }
         else
         {
            if(f[30] <= 0.56299329)
            {
               return -0.00354220;
            }
            else
            {
               return 0.00690133;
            }
         }
      }
   }
   else
   {
      if(f[17] <= -0.28614039)
      {
         return 0.00738952;
      }
      else
      {
         if(f[31] <= 0.00000000)
         {
            return 0.00000000;
         }
         else
         {
            if(f[12] <= 48.12185800)
            {
               return -0.01720852;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M2_Tree_105(const double &f[])
{
   if(f[7] <= -0.41497762)
   {
      if(f[37] <= 0.52778512)
      {
         if(f[10] <= -1.11269069)
         {
            if(f[12] <= 26.76986456)
            {
               return 0.01125463;
            }
            else
            {
               return -0.00184458;
            }
         }
         else
         {
            return -0.00703450;
         }
      }
      else
      {
         if(f[23] <= 0.99432556)
         {
            if(f[9] <= 26.60780310)
            {
               return -0.00251907;
            }
            else
            {
               return 0.01223113;
            }
         }
         else
         {
            return -0.00348891;
         }
      }
   }
   else
   {
      if(f[15] <= -1.40952124)
      {
         if(f[21] <= -0.22853577)
         {
            return 0.00070774;
         }
         else
         {
            if(f[7] <= -0.12346271)
            {
               return -0.00037869;
            }
            else
            {
               return 0.02209830;
            }
         }
      }
      else
      {
         if(f[7] <= 2.28909368)
         {
            if(f[6] <= 41.51368578)
            {
               return -0.00012423;
            }
            else
            {
               return 0.00775978;
            }
         }
         else
         {
            return -0.00800821;
         }
      }
   }
}

double AQ_M2_Tree_106(const double &f[])
{
   if(f[32] <= 2.64998544)
   {
      if(f[20] <= 50.14344061)
      {
         if(f[14] <= 1.57200977)
         {
            if(f[16] <= -9.75451484)
            {
               return -0.00781633;
            }
            else
            {
               return 0.00062087;
            }
         }
         else
         {
            if(f[12] <= 58.30500688)
            {
               return 0.00359329;
            }
            else
            {
               return 0.01765899;
            }
         }
      }
      else
      {
         if(f[16] <= -2.97558086)
         {
            if(f[10] <= -1.31528348)
            {
               return -0.00510112;
            }
            else
            {
               return 0.00661805;
            }
         }
         else
         {
            return -0.01152504;
         }
      }
   }
   else
   {
      if(f[17] <= 0.69325539)
      {
         if(f[23] <= 1.31164262)
         {
            if(f[12] <= 34.54571287)
            {
               return -0.01128335;
            }
            else
            {
               return 0.00116923;
            }
         }
         else
         {
            return -0.01932479;
         }
      }
      else
      {
         if(f[6] <= 36.77548867)
         {
            return 0.01079135;
         }
         else
         {
            return -0.00628047;
         }
      }
   }
}

double AQ_M2_Tree_107(const double &f[])
{
   if(f[27] <= 0.67483016)
   {
      if(f[36] <= 0.06086361)
      {
         if(f[16] <= 5.67929917)
         {
            if(f[10] <= 0.00953852)
            {
               return 0.00321398;
            }
            else
            {
               return -0.00196127;
            }
         }
         else
         {
            if(f[7] <= 2.12611933)
            {
               return 0.01222758;
            }
            else
            {
               return -0.00321319;
            }
         }
      }
      else
      {
         if(f[31] <= -0.23295689)
         {
            if(f[33] <= 0.61563894)
            {
               return 0.01185885;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[16] <= -5.86463386)
            {
               return 0.00438615;
            }
            else
            {
               return -0.00360564;
            }
         }
      }
   }
   else
   {
      if(f[38] <= -0.81241148)
      {
         return 0.00254175;
      }
      else
      {
         if(f[30] <= 0.93817272)
         {
            if(f[20] <= 19.14327759)
            {
               return 0.00242098;
            }
            else
            {
               return -0.01048242;
            }
         }
         else
         {
            return 0.00723811;
         }
      }
   }
}

double AQ_M2_Tree_108(const double &f[])
{
   if(f[13] <= -2.58273182)
   {
      if(f[10] <= -2.02769260)
      {
         return 0.00365054;
      }
      else
      {
         if(f[30] <= 0.29204356)
         {
            return 0.00000000;
         }
         else
         {
            return -0.02052071;
         }
      }
   }
   else
   {
      if(f[13] <= -2.18241500)
      {
         if(f[35] <= 1.54917341)
         {
            if(f[16] <= -0.14165796)
            {
               return -0.00875248;
            }
            else
            {
               return 0.00457310;
            }
         }
         else
         {
            if(f[16] <= 2.89492817)
            {
               return 0.01946628;
            }
            else
            {
               return -0.00548453;
            }
         }
      }
      else
      {
         if(f[23] <= 0.65375071)
         {
            if(f[10] <= 0.33439146)
            {
               return -0.01039234;
            }
            else
            {
               return 0.00460048;
            }
         }
         else
         {
            if(f[23] <= 0.98617891)
            {
               return 0.00302359;
            }
            else
            {
               return -0.00079939;
            }
         }
      }
   }
}

double AQ_M2_Tree_109(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[12] <= 56.54260237)
         {
            return 0.00829513;
         }
         else
         {
            return -0.00862825;
         }
      }
      else
      {
         if(f[12] <= 46.33575651)
         {
            if(f[14] <= 0.39120006)
            {
               return 0.00038810;
            }
            else
            {
               return -0.00674956;
            }
         }
         else
         {
            if(f[9] <= 67.14154352)
            {
               return 0.00123312;
            }
            else
            {
               return 0.02586167;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.72767041)
      {
         if(f[12] <= 22.85248055)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02388178;
         }
      }
      else
      {
         if(f[12] <= 23.50943447)
         {
            if(f[32] <= 0.52853369)
            {
               return 0.01555336;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[12] <= 26.80310031)
            {
               return -0.01248520;
            }
            else
            {
               return 0.00114620;
            }
         }
      }
   }
}

double AQ_PredictModel_2(const double &f[])
{
   double raw = AQ_AI_RAW_BIAS_2;
   raw += AQ_M2_Tree_0(f);
   raw += AQ_M2_Tree_1(f);
   raw += AQ_M2_Tree_2(f);
   raw += AQ_M2_Tree_3(f);
   raw += AQ_M2_Tree_4(f);
   raw += AQ_M2_Tree_5(f);
   raw += AQ_M2_Tree_6(f);
   raw += AQ_M2_Tree_7(f);
   raw += AQ_M2_Tree_8(f);
   raw += AQ_M2_Tree_9(f);
   raw += AQ_M2_Tree_10(f);
   raw += AQ_M2_Tree_11(f);
   raw += AQ_M2_Tree_12(f);
   raw += AQ_M2_Tree_13(f);
   raw += AQ_M2_Tree_14(f);
   raw += AQ_M2_Tree_15(f);
   raw += AQ_M2_Tree_16(f);
   raw += AQ_M2_Tree_17(f);
   raw += AQ_M2_Tree_18(f);
   raw += AQ_M2_Tree_19(f);
   raw += AQ_M2_Tree_20(f);
   raw += AQ_M2_Tree_21(f);
   raw += AQ_M2_Tree_22(f);
   raw += AQ_M2_Tree_23(f);
   raw += AQ_M2_Tree_24(f);
   raw += AQ_M2_Tree_25(f);
   raw += AQ_M2_Tree_26(f);
   raw += AQ_M2_Tree_27(f);
   raw += AQ_M2_Tree_28(f);
   raw += AQ_M2_Tree_29(f);
   raw += AQ_M2_Tree_30(f);
   raw += AQ_M2_Tree_31(f);
   raw += AQ_M2_Tree_32(f);
   raw += AQ_M2_Tree_33(f);
   raw += AQ_M2_Tree_34(f);
   raw += AQ_M2_Tree_35(f);
   raw += AQ_M2_Tree_36(f);
   raw += AQ_M2_Tree_37(f);
   raw += AQ_M2_Tree_38(f);
   raw += AQ_M2_Tree_39(f);
   raw += AQ_M2_Tree_40(f);
   raw += AQ_M2_Tree_41(f);
   raw += AQ_M2_Tree_42(f);
   raw += AQ_M2_Tree_43(f);
   raw += AQ_M2_Tree_44(f);
   raw += AQ_M2_Tree_45(f);
   raw += AQ_M2_Tree_46(f);
   raw += AQ_M2_Tree_47(f);
   raw += AQ_M2_Tree_48(f);
   raw += AQ_M2_Tree_49(f);
   raw += AQ_M2_Tree_50(f);
   raw += AQ_M2_Tree_51(f);
   raw += AQ_M2_Tree_52(f);
   raw += AQ_M2_Tree_53(f);
   raw += AQ_M2_Tree_54(f);
   raw += AQ_M2_Tree_55(f);
   raw += AQ_M2_Tree_56(f);
   raw += AQ_M2_Tree_57(f);
   raw += AQ_M2_Tree_58(f);
   raw += AQ_M2_Tree_59(f);
   raw += AQ_M2_Tree_60(f);
   raw += AQ_M2_Tree_61(f);
   raw += AQ_M2_Tree_62(f);
   raw += AQ_M2_Tree_63(f);
   raw += AQ_M2_Tree_64(f);
   raw += AQ_M2_Tree_65(f);
   raw += AQ_M2_Tree_66(f);
   raw += AQ_M2_Tree_67(f);
   raw += AQ_M2_Tree_68(f);
   raw += AQ_M2_Tree_69(f);
   raw += AQ_M2_Tree_70(f);
   raw += AQ_M2_Tree_71(f);
   raw += AQ_M2_Tree_72(f);
   raw += AQ_M2_Tree_73(f);
   raw += AQ_M2_Tree_74(f);
   raw += AQ_M2_Tree_75(f);
   raw += AQ_M2_Tree_76(f);
   raw += AQ_M2_Tree_77(f);
   raw += AQ_M2_Tree_78(f);
   raw += AQ_M2_Tree_79(f);
   raw += AQ_M2_Tree_80(f);
   raw += AQ_M2_Tree_81(f);
   raw += AQ_M2_Tree_82(f);
   raw += AQ_M2_Tree_83(f);
   raw += AQ_M2_Tree_84(f);
   raw += AQ_M2_Tree_85(f);
   raw += AQ_M2_Tree_86(f);
   raw += AQ_M2_Tree_87(f);
   raw += AQ_M2_Tree_88(f);
   raw += AQ_M2_Tree_89(f);
   raw += AQ_M2_Tree_90(f);
   raw += AQ_M2_Tree_91(f);
   raw += AQ_M2_Tree_92(f);
   raw += AQ_M2_Tree_93(f);
   raw += AQ_M2_Tree_94(f);
   raw += AQ_M2_Tree_95(f);
   raw += AQ_M2_Tree_96(f);
   raw += AQ_M2_Tree_97(f);
   raw += AQ_M2_Tree_98(f);
   raw += AQ_M2_Tree_99(f);
   raw += AQ_M2_Tree_100(f);
   raw += AQ_M2_Tree_101(f);
   raw += AQ_M2_Tree_102(f);
   raw += AQ_M2_Tree_103(f);
   raw += AQ_M2_Tree_104(f);
   raw += AQ_M2_Tree_105(f);
   raw += AQ_M2_Tree_106(f);
   raw += AQ_M2_Tree_107(f);
   raw += AQ_M2_Tree_108(f);
   raw += AQ_M2_Tree_109(f);
   if(raw > 30.0) raw = 30.0;
   if(raw < -30.0) raw = -30.0;
   return 1.0 / (1.0 + MathExp(-raw));
}

double AQ_M3_Tree_0(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[7] <= -0.32328881)
      {
         if(f[37] <= -0.77259657)
         {
            if(f[10] <= -1.74651604)
            {
               return -0.40466798;
            }
            else
            {
               return -0.42406779;
            }
         }
         else
         {
            if(f[33] <= 3.17344510)
            {
               return -0.40678087;
            }
            else
            {
               return -0.41663097;
            }
         }
      }
      else
      {
         if(f[9] <= 21.18067481)
         {
            if(f[36] <= 0.05216241)
            {
               return -0.39190374;
            }
            else
            {
               return -0.40466798;
            }
         }
         else
         {
            if(f[19] <= 0.03895083)
            {
               return -0.40207828;
            }
            else
            {
               return -0.41064408;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         return -0.40910835;
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            return -0.38683876;
         }
         else
         {
            if(f[7] <= -0.47661427)
            {
               return -0.40703560;
            }
            else
            {
               return -0.39552425;
            }
         }
      }
   }
}

double AQ_M3_Tree_1(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[6] <= 24.30951687)
         {
            if(f[15] <= 2.39553784)
            {
               return 0.01722626;
            }
            else
            {
               return -0.00566224;
            }
         }
         else
         {
            if(f[24] <= 0.95370251)
            {
               return -0.01708040;
            }
            else
            {
               return 0.00466033;
            }
         }
      }
      else
      {
         if(f[12] <= 73.37257170)
         {
            if(f[23] <= 0.72542932)
            {
               return -0.00963056;
            }
            else
            {
               return -0.00337330;
            }
         }
         else
         {
            return 0.01858542;
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[13] <= 2.50008689)
         {
            return -0.00302436;
         }
         else
         {
            return 0.01562659;
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            return 0.01654980;
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.00742944;
            }
            else
            {
               return -0.00776316;
            }
         }
      }
   }
}

double AQ_M3_Tree_2(const double &f[])
{
   if(f[11] <= 0.00000000)
   {
      if(f[37] <= -0.77259657)
      {
         if(f[6] <= 23.97994636)
         {
            return 0.00000000;
         }
         else
         {
            if(f[7] <= -0.12346271)
            {
               return -0.02004565;
            }
            else
            {
               return -0.00275377;
            }
         }
      }
      else
      {
         if(f[33] <= 1.82133101)
         {
            return 0.00032967;
         }
         else
         {
            if(f[26] <= 0.19468245)
            {
               return -0.01917548;
            }
            else
            {
               return -0.00163424;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 0.77413121)
      {
         if(f[0] <= 0.74150000)
         {
            if(f[6] <= 47.99529831)
            {
               return 0.00390125;
            }
            else
            {
               return -0.01139240;
            }
         }
         else
         {
            return -0.00539258;
         }
      }
      else
      {
         if(f[24] <= 0.80687107)
         {
            if(f[10] <= 1.96170853)
            {
               return 0.01924787;
            }
            else
            {
               return 0.00154432;
            }
         }
         else
         {
            return 0.00365535;
         }
      }
   }
}

double AQ_M3_Tree_3(const double &f[])
{
   if(f[7] <= -0.33613617)
   {
      if(f[23] <= 0.72950038)
      {
         return -0.01171844;
      }
      else
      {
         if(f[23] <= 0.99676233)
         {
            return 0.00255476;
         }
         else
         {
            if(f[6] <= 41.75353097)
            {
               return -0.00338072;
            }
            else
            {
               return -0.01272178;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 32.40548730)
      {
         if(f[6] <= 24.22130000)
         {
            if(f[12] <= 27.54977799)
            {
               return 0.00757850;
            }
            else
            {
               return -0.00401221;
            }
         }
         else
         {
            if(f[38] <= 0.60876143)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00920006;
            }
         }
      }
      else
      {
         if(f[6] <= 28.18373253)
         {
            if(f[14] <= 0.21398017)
            {
               return -0.00590836;
            }
            else
            {
               return 0.00576886;
            }
         }
         else
         {
            if(f[7] <= 2.20564594)
            {
               return 0.01138079;
            }
            else
            {
               return -0.00162615;
            }
         }
      }
   }
}

double AQ_M3_Tree_4(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[33] <= 1.82133101)
         {
            if(f[16] <= 5.85522241)
            {
               return -0.00125131;
            }
            else
            {
               return -0.01566691;
            }
         }
         else
         {
            if(f[7] <= -0.25743037)
            {
               return -0.01268409;
            }
            else
            {
               return -0.00228514;
            }
         }
      }
      else
      {
         return 0.02092873;
      }
   }
   else
   {
      if(f[7] <= 0.77413121)
      {
         if(f[13] <= 0.81573189)
         {
            if(f[33] <= 1.07573278)
            {
               return 0.00202389;
            }
            else
            {
               return 0.02478021;
            }
         }
         else
         {
            if(f[13] <= 2.54694119)
            {
               return -0.00076567;
            }
            else
            {
               return 0.01652503;
            }
         }
      }
      else
      {
         if(f[20] <= 47.81948743)
         {
            if(f[10] <= 1.96170853)
            {
               return 0.01779416;
            }
            else
            {
               return 0.00495345;
            }
         }
         else
         {
            return -0.00169923;
         }
      }
   }
}

double AQ_M3_Tree_5(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[9] <= 16.13548509)
      {
         if(f[6] <= 24.50982142)
         {
            return 0.02218107;
         }
         else
         {
            return -0.02039879;
         }
      }
      else
      {
         if(f[12] <= 73.37257170)
         {
            if(f[33] <= 1.82133101)
            {
               return -0.00253781;
            }
            else
            {
               return -0.00756304;
            }
         }
         else
         {
            return 0.01669078;
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[34] <= 0.99202178)
         {
            if(f[13] <= 1.07400489)
            {
               return 0.00307421;
            }
            else
            {
               return -0.01098295;
            }
         }
         else
         {
            if(f[1] <= 0.00000000)
            {
               return -0.00656179;
            }
            else
            {
               return 0.01171280;
            }
         }
      }
      else
      {
         if(f[7] <= -0.51909772)
         {
            return 0.00000000;
         }
         else
         {
            if(f[18] <= -0.21222426)
            {
               return 0.00184310;
            }
            else
            {
               return 0.01170788;
            }
         }
      }
   }
}

double AQ_M3_Tree_6(const double &f[])
{
   if(f[10] <= 0.74771129)
   {
      if(f[36] <= 0.09005822)
      {
         if(f[18] <= 0.19559339)
         {
            if(f[36] <= 0.01628570)
            {
               return 0.02159626;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[21] <= 0.40198139)
            {
               return -0.00847786;
            }
            else
            {
               return 0.00196207;
            }
         }
      }
      else
      {
         if(f[10] <= 0.33439146)
         {
            return -0.01265538;
         }
         else
         {
            return 0.00240886;
         }
      }
   }
   else
   {
      if(f[20] <= 50.71390621)
      {
         if(f[18] <= -0.21222426)
         {
            if(f[16] <= -1.17484974)
            {
               return 0.01118012;
            }
            else
            {
               return -0.00575899;
            }
         }
         else
         {
            if(f[23] <= 0.71578937)
            {
               return 0.01523372;
            }
            else
            {
               return 0.00502042;
            }
         }
      }
      else
      {
         if(f[25] <= 0.92246429)
         {
            return -0.01589929;
         }
         else
         {
            return 0.00190295;
         }
      }
   }
}

double AQ_M3_Tree_7(const double &f[])
{
   if(f[10] <= 0.69558161)
   {
      if(f[23] <= 0.70790643)
      {
         if(f[10] <= 0.33439146)
         {
            if(f[10] <= 0.07515252)
            {
               return -0.00728608;
            }
            else
            {
               return -0.02456956;
            }
         }
         else
         {
            return 0.00136399;
         }
      }
      else
      {
         if(f[37] <= -0.77259657)
         {
            return -0.00657169;
         }
         else
         {
            if(f[18] <= 0.19240144)
            {
               return 0.00153166;
            }
            else
            {
               return -0.00531416;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 38.19694691)
      {
         if(f[37] <= -0.47114435)
         {
            if(f[10] <= 2.57117822)
            {
               return 0.01281756;
            }
            else
            {
               return -0.00743000;
            }
         }
         else
         {
            if(f[16] <= 11.74853531)
            {
               return 0.00208709;
            }
            else
            {
               return 0.02062714;
            }
         }
      }
      else
      {
         if(f[12] <= 30.80184881)
         {
            return -0.00943257;
         }
         else
         {
            return 0.00229842;
         }
      }
   }
}

double AQ_M3_Tree_8(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[36] <= 0.08340159)
      {
         if(f[20] <= 26.31671900)
         {
            if(f[19] <= 0.03895083)
            {
               return 0.00549283;
            }
            else
            {
               return -0.00186168;
            }
         }
         else
         {
            if(f[37] <= -0.52778512)
            {
               return -0.00909540;
            }
            else
            {
               return -0.00132421;
            }
         }
      }
      else
      {
         if(f[12] <= 29.39687159)
         {
            return -0.01167308;
         }
         else
         {
            if(f[21] <= 0.00780478)
            {
               return -0.00909387;
            }
            else
            {
               return 0.00852043;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         return -0.00549351;
      }
      else
      {
         if(f[37] <= -0.77259657)
         {
            if(f[20] <= 52.49878836)
            {
               return 0.02031952;
            }
            else
            {
               return -0.00518565;
            }
         }
         else
         {
            if(f[16] <= -5.40435297)
            {
               return -0.00757703;
            }
            else
            {
               return 0.00539675;
            }
         }
      }
   }
}

double AQ_M3_Tree_9(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 32.20831855)
      {
         if(f[9] <= 18.89684196)
         {
            if(f[13] <= -1.18293212)
            {
               return 0.02078878;
            }
            else
            {
               return 0.00008570;
            }
         }
         else
         {
            if(f[19] <= 0.04178159)
            {
               return -0.00142037;
            }
            else
            {
               return -0.01031802;
            }
         }
      }
      else
      {
         if(f[13] <= -2.72601817)
         {
            if(f[9] <= 58.35223853)
            {
               return -0.02328686;
            }
            else
            {
               return 0.00170559;
            }
         }
         else
         {
            return 0.00186240;
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[18] <= -0.14296549)
         {
            return 0.00715876;
         }
         else
         {
            return -0.00668031;
         }
      }
      else
      {
         if(f[37] <= -0.72947329)
         {
            return 0.01720780;
         }
         else
         {
            if(f[13] <= 2.72003744)
            {
               return 0.00324408;
            }
            else
            {
               return 0.02081414;
            }
         }
      }
   }
}

double AQ_M3_Tree_10(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[22] <= 0.19757177)
      {
         if(f[7] <= -0.94618824)
         {
            return -0.00470129;
         }
         else
         {
            if(f[19] <= 0.03895083)
            {
               return 0.00730223;
            }
            else
            {
               return -0.00135907;
            }
         }
      }
      else
      {
         if(f[12] <= 46.33575651)
         {
            return -0.00602639;
         }
         else
         {
            if(f[16] <= -2.28330608)
            {
               return -0.00607434;
            }
            else
            {
               return 0.00929686;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 0.66293770)
      {
         if(f[23] <= 1.17509565)
         {
            if(f[38] <= 0.91037614)
            {
               return 0.00527433;
            }
            else
            {
               return -0.00578354;
            }
         }
         else
         {
            if(f[30] <= 0.83608652)
            {
               return -0.00010693;
            }
            else
            {
               return -0.01877059;
            }
         }
      }
      else
      {
         if(f[36] <= 0.05610267)
         {
            return 0.01465035;
         }
         else
         {
            return 0.00376462;
         }
      }
   }
}

double AQ_M3_Tree_11(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[16] <= 6.96226126)
      {
         if(f[7] <= -0.31317642)
         {
            if(f[33] <= 3.17344510)
            {
               return -0.00274910;
            }
            else
            {
               return -0.01234117;
            }
         }
         else
         {
            if(f[6] <= 41.51368578)
            {
               return 0.00032437;
            }
            else
            {
               return 0.01042044;
            }
         }
      }
      else
      {
         if(f[6] <= 43.67798152)
         {
            return -0.01844990;
         }
         else
         {
            if(f[13] <= -0.17854866)
            {
               return 0.01499254;
            }
            else
            {
               return -0.01638806;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.79542675)
      {
         return 0.01717804;
      }
      else
      {
         if(f[10] <= 0.44344065)
         {
            if(f[13] <= 1.36338339)
            {
               return 0.00654579;
            }
            else
            {
               return -0.01049939;
            }
         }
         else
         {
            if(f[38] <= -0.52778512)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00913812;
            }
         }
      }
   }
}

double AQ_M3_Tree_12(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[33] <= 1.75215348)
      {
         if(f[33] <= 0.41406166)
         {
            if(f[9] <= 15.92198762)
            {
               return 0.01180778;
            }
            else
            {
               return -0.00584571;
            }
         }
         else
         {
            if(f[12] <= 51.40316988)
            {
               return 0.00310223;
            }
            else
            {
               return -0.00712688;
            }
         }
      }
      else
      {
         if(f[7] <= -0.21702335)
         {
            return -0.01297634;
         }
         else
         {
            if(f[6] <= 40.10154935)
            {
               return -0.00616005;
            }
            else
            {
               return 0.00743325;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.41041745)
      {
         return -0.00472110;
      }
      else
      {
         if(f[24] <= 0.92590603)
         {
            if(f[9] <= 59.18788616)
            {
               return 0.01380433;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= 2.58977979)
            {
               return 0.00077810;
            }
            else
            {
               return 0.01943473;
            }
         }
      }
   }
}

double AQ_M3_Tree_13(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[6] <= 20.61972864)
      {
         if(f[31] <= 1.17304489)
         {
            return -0.00072998;
         }
         else
         {
            if(f[31] <= 1.92481824)
            {
               return 0.01949935;
            }
            else
            {
               return -0.00454252;
            }
         }
      }
      else
      {
         if(f[29] <= 1.05566749)
         {
            if(f[25] <= 0.76515520)
            {
               return 0.00084301;
            }
            else
            {
               return -0.00527098;
            }
         }
         else
         {
            if(f[36] <= 0.05430303)
            {
               return -0.00243495;
            }
            else
            {
               return -0.01170686;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 24.10713981)
      {
         if(f[18] <= -0.12006090)
         {
            return 0.00620863;
         }
         else
         {
            if(f[13] <= 1.07400489)
            {
               return 0.00322460;
            }
            else
            {
               return -0.01100392;
            }
         }
      }
      else
      {
         if(f[38] <= -0.84874751)
         {
            return -0.00047239;
         }
         else
         {
            return 0.00852342;
         }
      }
   }
}

double AQ_M3_Tree_14(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 32.20831855)
      {
         if(f[36] <= 0.08340159)
         {
            if(f[10] <= -0.00825232)
            {
               return 0.00112150;
            }
            else
            {
               return -0.00640120;
            }
         }
         else
         {
            return -0.00928481;
         }
      }
      else
      {
         if(f[7] <= -0.99918848)
         {
            return -0.00423326;
         }
         else
         {
            if(f[16] <= 0.30521104)
            {
               return 0.01037853;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 2.68985174)
      {
         if(f[37] <= -0.52778512)
         {
            if(f[33] <= 0.40180698)
            {
               return -0.00223323;
            }
            else
            {
               return 0.01353176;
            }
         }
         else
         {
            if(f[15] <= -2.96404102)
            {
               return -0.01541750;
            }
            else
            {
               return 0.00185118;
            }
         }
      }
      else
      {
         if(f[7] <= 2.04079135)
         {
            return 0.02811201;
         }
         else
         {
            return -0.00506068;
         }
      }
   }
}

double AQ_M3_Tree_15(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[9] <= 16.13548509)
      {
         if(f[6] <= 24.50982142)
         {
            return 0.02112327;
         }
         else
         {
            return -0.01551690;
         }
      }
      else
      {
         if(f[33] <= 1.68567721)
         {
            return -0.00133045;
         }
         else
         {
            if(f[7] <= -0.16679780)
            {
               return -0.01122892;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.29045574)
      {
         if(f[13] <= 1.07400489)
         {
            return 0.01159214;
         }
         else
         {
            if(f[17] <= -0.31799316)
            {
               return 0.00675549;
            }
            else
            {
               return -0.01304925;
            }
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            if(f[21] <= -0.02962685)
            {
               return 0.00135884;
            }
            else
            {
               return 0.01820992;
            }
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.00415316;
            }
            else
            {
               return -0.00972426;
            }
         }
      }
   }
}

double AQ_M3_Tree_16(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[7] <= -0.31317642)
         {
            if(f[33] <= 3.17344510)
            {
               return -0.00382414;
            }
            else
            {
               return -0.01316296;
            }
         }
         else
         {
            if(f[20] <= 39.28186019)
            {
               return 0.00091715;
            }
            else
            {
               return -0.00755895;
            }
         }
      }
      else
      {
         return 0.02141998;
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[10] <= 0.69558161)
         {
            if(f[10] <= 0.19089946)
            {
               return 0.00024228;
            }
            else
            {
               return -0.01960185;
            }
         }
         else
         {
            return 0.00243733;
         }
      }
      else
      {
         if(f[24] <= 0.86311737)
         {
            if(f[6] <= 46.65419617)
            {
               return 0.01336490;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= 2.61565340)
            {
               return 0.00063840;
            }
            else
            {
               return 0.01219742;
            }
         }
      }
   }
}

double AQ_M3_Tree_17(const double &f[])
{
   if(f[7] <= -0.32328881)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[7] <= -2.19452693)
         {
            if(f[34] <= 1.35625750)
            {
               return -0.00059149;
            }
            else
            {
               return 0.01585341;
            }
         }
         else
         {
            if(f[13] <= -0.49184557)
            {
               return -0.00813825;
            }
            else
            {
               return -0.00077579;
            }
         }
      }
      else
      {
         return -0.01116791;
      }
   }
   else
   {
      if(f[36] <= 0.05488905)
      {
         if(f[27] <= 0.45159821)
         {
            if(f[7] <= 0.13882896)
            {
               return -0.00075121;
            }
            else
            {
               return 0.01007355;
            }
         }
         else
         {
            return -0.00064261;
         }
      }
      else
      {
         if(f[13] <= 0.32778163)
         {
            if(f[7] <= 0.03645196)
            {
               return 0.00082233;
            }
            else
            {
               return -0.00697524;
            }
         }
         else
         {
            if(f[6] <= 24.30951687)
            {
               return 0.01190144;
            }
            else
            {
               return -0.00032083;
            }
         }
      }
   }
}

double AQ_M3_Tree_18(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 16.13548509)
      {
         if(f[6] <= 24.50982142)
         {
            if(f[28] <= 2.22608782)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02928615;
            }
         }
         else
         {
            return -0.01831277;
         }
      }
      else
      {
         if(f[23] <= 0.72106633)
         {
            return -0.00859740;
         }
         else
         {
            if(f[23] <= 0.98617891)
            {
               return 0.00096394;
            }
            else
            {
               return -0.00446435;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 24.00504309)
      {
         if(f[18] <= -0.12331288)
         {
            return 0.00491237;
         }
         else
         {
            if(f[13] <= 2.38970560)
            {
               return -0.01024598;
            }
            else
            {
               return 0.00682258;
            }
         }
      }
      else
      {
         if(f[13] <= 0.72767041)
         {
            return 0.02362789;
         }
         else
         {
            if(f[24] <= 1.01695129)
            {
               return 0.00777346;
            }
            else
            {
               return 0.00108643;
            }
         }
      }
   }
}

double AQ_M3_Tree_19(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[24] <= 1.12408554)
         {
            if(f[6] <= 28.84602292)
            {
               return 0.00300688;
            }
            else
            {
               return -0.01507608;
            }
         }
         else
         {
            return 0.01274499;
         }
      }
      else
      {
         if(f[10] <= 1.41183723)
         {
            if(f[32] <= 2.51456319)
            {
               return -0.00195759;
            }
            else
            {
               return -0.01050276;
            }
         }
         else
         {
            if(f[15] <= 1.71089083)
            {
               return -0.02430964;
            }
            else
            {
               return 0.00430833;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         return -0.00290308;
      }
      else
      {
         if(f[13] <= 2.54694119)
         {
            if(f[13] <= 1.98824504)
            {
               return 0.00695112;
            }
            else
            {
               return -0.00387573;
            }
         }
         else
         {
            if(f[10] <= 1.93044386)
            {
               return 0.02991998;
            }
            else
            {
               return -0.00152800;
            }
         }
      }
   }
}

double AQ_M3_Tree_20(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[9] <= 58.35223853)
      {
         if(f[9] <= 18.31033523)
         {
            if(f[6] <= 24.30951687)
            {
               return 0.01158531;
            }
            else
            {
               return -0.00570542;
            }
         }
         else
         {
            return -0.00360399;
         }
      }
      else
      {
         return 0.00638486;
      }
   }
   else
   {
      if(f[7] <= 0.83647514)
      {
         if(f[6] <= 46.99450044)
         {
            if(f[13] <= 0.81573189)
            {
               return 0.01641251;
            }
            else
            {
               return 0.00023327;
            }
         }
         else
         {
            if(f[9] <= 37.14291941)
            {
               return -0.02356749;
            }
            else
            {
               return 0.00086062;
            }
         }
      }
      else
      {
         if(f[10] <= 1.96170853)
         {
            if(f[7] <= 2.12611933)
            {
               return 0.01607667;
            }
            else
            {
               return -0.00141998;
            }
         }
         else
         {
            if(f[10] <= 2.26083915)
            {
               return -0.00993581;
            }
            else
            {
               return 0.00567113;
            }
         }
      }
   }
}

double AQ_M3_Tree_21(const double &f[])
{
   if(f[7] <= -0.33613617)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[7] <= -2.14814391)
         {
            if(f[13] <= -1.36338339)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01517099;
            }
         }
         else
         {
            if(f[13] <= 0.50667113)
            {
               return -0.00620001;
            }
            else
            {
               return 0.00222401;
            }
         }
      }
      else
      {
         if(f[34] <= 1.84949527)
         {
            return -0.01923775;
         }
         else
         {
            return -0.00703629;
         }
      }
   }
   else
   {
      if(f[13] <= 2.54694119)
      {
         if(f[6] <= 40.10154935)
         {
            if(f[20] <= 23.29746408)
            {
               return 0.00346255;
            }
            else
            {
               return -0.00169020;
            }
         }
         else
         {
            if(f[6] <= 47.99529831)
            {
               return 0.01338628;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[10] <= 1.90545989)
         {
            return 0.02455593;
         }
         else
         {
            return -0.00035421;
         }
      }
   }
}

double AQ_M3_Tree_22(const double &f[])
{
   if(f[36] <= 0.06086361)
   {
      if(f[7] <= 0.13882896)
      {
         if(f[33] <= 3.17344510)
         {
            if(f[7] <= -2.19452693)
            {
               return 0.01233568;
            }
            else
            {
               return -0.00088448;
            }
         }
         else
         {
            return -0.00742335;
         }
      }
      else
      {
         if(f[28] <= 2.10871313)
         {
            return -0.00097323;
         }
         else
         {
            if(f[21] <= -0.36682939)
            {
               return -0.01088472;
            }
            else
            {
               return 0.00828580;
            }
         }
      }
   }
   else
   {
      if(f[31] <= -0.22109216)
      {
         if(f[37] <= 0.22695468)
         {
            if(f[33] <= 0.34723760)
            {
               return 0.00967716;
            }
            else
            {
               return -0.00903884;
            }
         }
         else
         {
            return 0.00924541;
         }
      }
      else
      {
         if(f[10] <= -2.61720012)
         {
            return 0.01565958;
         }
         else
         {
            if(f[10] <= 0.31998888)
            {
               return -0.00795940;
            }
            else
            {
               return -0.00079607;
            }
         }
      }
   }
}

double AQ_M3_Tree_23(const double &f[])
{
   if(f[7] <= -0.31317642)
   {
      if(f[37] <= 0.47114435)
      {
         if(f[10] <= -0.90223678)
         {
            if(f[13] <= -0.50914435)
            {
               return -0.00323527;
            }
            else
            {
               return 0.00870617;
            }
         }
         else
         {
            if(f[33] <= 3.90094911)
            {
               return -0.00653168;
            }
            else
            {
               return -0.01898867;
            }
         }
      }
      else
      {
         if(f[23] <= 0.97292009)
         {
            if(f[12] <= 22.74905544)
            {
               return -0.00270149;
            }
            else
            {
               return 0.01145783;
            }
         }
         else
         {
            return -0.00206207;
         }
      }
   }
   else
   {
      if(f[20] <= 49.67721911)
      {
         if(f[7] <= 2.28909368)
         {
            if(f[13] <= 2.61565340)
            {
               return 0.00368652;
            }
            else
            {
               return 0.02069125;
            }
         }
         else
         {
            return -0.00581446;
         }
      }
      else
      {
         if(f[34] <= 4.99838852)
         {
            return -0.01331775;
         }
         else
         {
            return 0.00048090;
         }
      }
   }
}

double AQ_M3_Tree_24(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[12] <= 32.57943041)
      {
         if(f[12] <= 15.45262406)
         {
            return 0.00690768;
         }
         else
         {
            if(f[13] <= -1.31502192)
            {
               return -0.01282206;
            }
            else
            {
               return -0.00325988;
            }
         }
      }
      else
      {
         if(f[13] <= -0.03150791)
         {
            return -0.00094650;
         }
         else
         {
            if(f[15] <= 2.99014105)
            {
               return 0.01671281;
            }
            else
            {
               return -0.00836177;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[13] <= 1.07400489)
         {
            return 0.00656903;
         }
         else
         {
            if(f[13] <= 2.38970560)
            {
               return -0.00885239;
            }
            else
            {
               return 0.00762939;
            }
         }
      }
      else
      {
         if(f[37] <= -0.77259657)
         {
            return 0.01294246;
         }
         else
         {
            if(f[6] <= 46.65419617)
            {
               return 0.00579418;
            }
            else
            {
               return -0.00555210;
            }
         }
      }
   }
}

double AQ_M3_Tree_25(const double &f[])
{
   if(f[13] <= 2.61565340)
   {
      if(f[33] <= 1.43653133)
      {
         if(f[13] <= 0.51644608)
         {
            if(f[17] <= -0.01187817)
            {
               return 0.00282029;
            }
            else
            {
               return -0.00302290;
            }
         }
         else
         {
            if(f[12] <= 46.55897038)
            {
               return 0.00878269;
            }
            else
            {
               return -0.00661096;
            }
         }
      }
      else
      {
         if(f[7] <= -0.39896918)
         {
            if(f[7] <= -2.19452693)
            {
               return 0.00146124;
            }
            else
            {
               return -0.00979624;
            }
         }
         else
         {
            if(f[36] <= 0.06187162)
            {
               return 0.00362757;
            }
            else
            {
               return -0.00780748;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.06748549)
      {
         if(f[6] <= 28.99391482)
         {
            return 0.00167307;
         }
         else
         {
            return 0.02868101;
         }
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_M3_Tree_26(const double &f[])
{
   if(f[13] <= 2.54694119)
   {
      if(f[9] <= 36.93191565)
      {
         if(f[20] <= 50.14344061)
         {
            if(f[16] <= -4.18298359)
            {
               return -0.00655177;
            }
            else
            {
               return -0.00025239;
            }
         }
         else
         {
            if(f[35] <= 1.70605879)
            {
               return -0.01591404;
            }
            else
            {
               return -0.00162543;
            }
         }
      }
      else
      {
         if(f[7] <= -0.99918848)
         {
            if(f[28] <= 3.07138133)
            {
               return -0.00491126;
            }
            else
            {
               return 0.00570671;
            }
         }
         else
         {
            if(f[10] <= 1.00306232)
            {
               return 0.01187230;
            }
            else
            {
               return -0.00047953;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.90545989)
      {
         return 0.02485621;
      }
      else
      {
         if(f[12] <= 64.99163512)
         {
            return -0.01722901;
         }
         else
         {
            if(f[10] <= 2.35624521)
            {
               return 0.01091130;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M3_Tree_27(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[6] <= 24.30951687)
         {
            if(f[33] <= 2.02959983)
            {
               return 0.01780488;
            }
            else
            {
               return -0.00267534;
            }
         }
         else
         {
            if(f[24] <= 0.95370251)
            {
               return -0.01456344;
            }
            else
            {
               return 0.00462716;
            }
         }
      }
      else
      {
         if(f[9] <= 58.35223853)
         {
            if(f[13] <= -2.58273182)
            {
               return -0.01592850;
            }
            else
            {
               return -0.00214438;
            }
         }
         else
         {
            return 0.00606967;
         }
      }
   }
   else
   {
      if(f[13] <= 0.72767041)
      {
         return 0.01864740;
      }
      else
      {
         if(f[9] <= 20.42581651)
         {
            if(f[24] <= 1.29285921)
            {
               return -0.00968339;
            }
            else
            {
               return 0.00433892;
            }
         }
         else
         {
            if(f[37] <= -0.72947329)
            {
               return 0.01159968;
            }
            else
            {
               return 0.00173024;
            }
         }
      }
   }
}

double AQ_M3_Tree_28(const double &f[])
{
   if(f[13] <= 2.61565340)
   {
      if(f[13] <= -0.61679164)
      {
         if(f[13] <= -0.72026804)
         {
            if(f[9] <= 21.08077652)
            {
               return 0.00601060;
            }
            else
            {
               return -0.00357934;
            }
         }
         else
         {
            return -0.02114261;
         }
      }
      else
      {
         if(f[9] <= 23.89030501)
         {
            if(f[19] <= 0.03656638)
            {
               return -0.00697378;
            }
            else
            {
               return -0.00114987;
            }
         }
         else
         {
            if(f[14] <= -0.20331827)
            {
               return 0.00802335;
            }
            else
            {
               return 0.00181444;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 64.57021734)
      {
         if(f[30] <= 0.91435354)
         {
            return 0.02811168;
         }
         else
         {
            return 0.00115224;
         }
      }
      else
      {
         return -0.00865401;
      }
   }
}

double AQ_M3_Tree_29(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[24] <= 0.98378159)
      {
         if(f[23] <= 1.43937528)
         {
            if(f[22] <= 0.19332796)
            {
               return -0.00109416;
            }
            else
            {
               return -0.00821864;
            }
         }
         else
         {
            if(f[38] <= -0.47114435)
            {
               return -0.00023494;
            }
            else
            {
               return 0.02350996;
            }
         }
      }
      else
      {
         if(f[28] <= 1.93217761)
         {
            return -0.00622967;
         }
         else
         {
            if(f[36] <= 0.09005822)
            {
               return 0.00313180;
            }
            else
            {
               return -0.00441527;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.81573189)
      {
         if(f[35] <= 1.18327724)
         {
            return -0.00069552;
         }
         else
         {
            return 0.01752944;
         }
      }
      else
      {
         if(f[13] <= 2.72003744)
         {
            if(f[37] <= -0.68322630)
            {
               return 0.00639616;
            }
            else
            {
               return -0.00041745;
            }
         }
         else
         {
            return 0.01376535;
         }
      }
   }
}

double AQ_M3_Tree_30(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[37] <= -0.68322630)
      {
         if(f[22] <= 0.17647110)
         {
            return 0.00163535;
         }
         else
         {
            if(f[7] <= 1.40127054)
            {
               return -0.01314083;
            }
            else
            {
               return 0.00467958;
            }
         }
      }
      else
      {
         if(f[9] <= 15.61527075)
         {
            return 0.01337005;
         }
         else
         {
            if(f[9] <= 57.73423259)
            {
               return -0.00208116;
            }
            else
            {
               return 0.00698974;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 0.86894053)
      {
         if(f[6] <= 46.65419617)
         {
            if(f[38] <= 0.91037614)
            {
               return 0.00372993;
            }
            else
            {
               return -0.00824508;
            }
         }
         else
         {
            return -0.01454595;
         }
      }
      else
      {
         if(f[20] <= 49.12487442)
         {
            if(f[9] <= 61.88055696)
            {
               return 0.01140591;
            }
            else
            {
               return -0.00165028;
            }
         }
         else
         {
            return -0.00870041;
         }
      }
   }
}

double AQ_M3_Tree_31(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[10] <= 1.41183723)
      {
         if(f[20] <= 25.44841887)
         {
            if(f[38] <= 0.91037614)
            {
               return 0.00382077;
            }
            else
            {
               return -0.00668938;
            }
         }
         else
         {
            if(f[38] <= 0.72947329)
            {
               return -0.00468835;
            }
            else
            {
               return 0.00304912;
            }
         }
      }
      else
      {
         if(f[14] <= 0.99144032)
         {
            return -0.02431263;
         }
         else
         {
            return 0.00447821;
         }
      }
   }
   else
   {
      if(f[9] <= 21.29045574)
      {
         if(f[24] <= 0.68187879)
         {
            return -0.01595294;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[9] <= 65.76934710)
         {
            if(f[20] <= 15.98930137)
            {
               return 0.02001348;
            }
            else
            {
               return 0.00424380;
            }
         }
         else
         {
            if(f[38] <= 0.22695468)
            {
               return -0.01740732;
            }
            else
            {
               return 0.00458078;
            }
         }
      }
   }
}

double AQ_M3_Tree_32(const double &f[])
{
   if(f[34] <= 0.06230786)
   {
      if(f[12] <= 46.33575651)
      {
         if(f[12] <= 35.88645144)
         {
            return 0.00496628;
         }
         else
         {
            return 0.02291240;
         }
      }
      else
      {
         if(f[4] <= 3.50000000)
         {
            return -0.01180137;
         }
         else
         {
            return 0.00860716;
         }
      }
   }
   else
   {
      if(f[36] <= 0.06086361)
      {
         if(f[16] <= 5.67929917)
         {
            if(f[9] <= 69.03599231)
            {
               return -0.00083509;
            }
            else
            {
               return 0.01542985;
            }
         }
         else
         {
            if(f[9] <= 59.18788616)
            {
               return 0.01150907;
            }
            else
            {
               return -0.01057796;
            }
         }
      }
      else
      {
         if(f[33] <= 1.75215348)
         {
            if(f[28] <= 3.07138133)
            {
               return 0.00105949;
            }
            else
            {
               return -0.00673653;
            }
         }
         else
         {
            if(f[15] <= 3.82352187)
            {
               return -0.01062578;
            }
            else
            {
               return 0.00121834;
            }
         }
      }
   }
}

double AQ_M3_Tree_33(const double &f[])
{
   if(f[16] <= -7.99865191)
   {
      if(f[18] <= 0.16098562)
      {
         if(f[6] <= 46.00628087)
         {
            return -0.00703148;
         }
         else
         {
            if(f[12] <= 51.69050978)
            {
               return 0.01327663;
            }
            else
            {
               return -0.00793253;
            }
         }
      }
      else
      {
         return -0.01452562;
      }
   }
   else
   {
      if(f[12] <= 34.54571287)
      {
         if(f[6] <= 24.22130000)
         {
            if(f[16] <= -0.37781778)
            {
               return -0.00308460;
            }
            else
            {
               return 0.00439189;
            }
         }
         else
         {
            if(f[23] <= 1.56629160)
            {
               return -0.00390994;
            }
            else
            {
               return 0.00987615;
            }
         }
      }
      else
      {
         if(f[23] <= 1.03034483)
         {
            if(f[6] <= 28.29827175)
            {
               return -0.00017489;
            }
            else
            {
               return 0.00938738;
            }
         }
         else
         {
            if(f[18] <= 0.28766157)
            {
               return 0.00045887;
            }
            else
            {
               return -0.01121076;
            }
         }
      }
   }
}

double AQ_M3_Tree_34(const double &f[])
{
   if(f[7] <= -0.84156959)
   {
      if(f[37] <= 0.00000000)
      {
         if(f[9] <= 27.90064850)
         {
            return -0.01791297;
         }
         else
         {
            if(f[13] <= 1.00073364)
            {
               return -0.00602723;
            }
            else
            {
               return 0.00864288;
            }
         }
      }
      else
      {
         if(f[12] <= 69.00191675)
         {
            if(f[12] <= 51.40316988)
            {
               return 0.00013684;
            }
            else
            {
               return -0.01134788;
            }
         }
         else
         {
            return 0.01787432;
         }
      }
   }
   else
   {
      if(f[15] <= -1.40952124)
      {
         if(f[9] <= 35.69265418)
         {
            if(f[22] <= 0.28116764)
            {
               return 0.00928446;
            }
            else
            {
               return -0.00326870;
            }
         }
         else
         {
            return 0.01679274;
         }
      }
      else
      {
         if(f[10] <= -1.54879528)
         {
            return 0.01059760;
         }
         else
         {
            if(f[13] <= 0.56335158)
            {
               return -0.00308500;
            }
            else
            {
               return 0.00209324;
            }
         }
      }
   }
}

double AQ_M3_Tree_35(const double &f[])
{
   if(f[13] <= 2.54694119)
   {
      if(f[13] <= -0.50914435)
      {
         if(f[12] <= 40.92635823)
         {
            if(f[24] <= 1.11491557)
            {
               return -0.00854508;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[12] <= 55.37256798)
            {
               return 0.00608474;
            }
            else
            {
               return -0.00352332;
            }
         }
      }
      else
      {
         if(f[10] <= -1.11269069)
         {
            if(f[36] <= 0.07863843)
            {
               return 0.01449764;
            }
            else
            {
               return -0.00305602;
            }
         }
         else
         {
            if(f[15] <= -1.26195084)
            {
               return 0.00466775;
            }
            else
            {
               return -0.00064196;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.90545989)
      {
         if(f[12] <= 58.02596662)
         {
            return 0.00155475;
         }
         else
         {
            return 0.02658953;
         }
      }
      else
      {
         if(f[12] <= 64.99163512)
         {
            return -0.01260992;
         }
         else
         {
            return 0.00367972;
         }
      }
   }
}

double AQ_M3_Tree_36(const double &f[])
{
   if(f[7] <= -0.32328881)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[9] <= 18.39029615)
         {
            if(f[37] <= -0.52778512)
            {
               return -0.00599739;
            }
            else
            {
               return 0.01611670;
            }
         }
         else
         {
            if(f[9] <= 20.94561236)
            {
               return -0.01930149;
            }
            else
            {
               return -0.00039214;
            }
         }
      }
      else
      {
         return -0.00995985;
      }
   }
   else
   {
      if(f[12] <= 34.12907565)
      {
         if(f[6] <= 25.56850971)
         {
            if(f[12] <= 27.54977799)
            {
               return 0.00692180;
            }
            else
            {
               return -0.00250592;
            }
         }
         else
         {
            if(f[15] <= -0.35962981)
            {
               return 0.00291583;
            }
            else
            {
               return -0.00653882;
            }
         }
      }
      else
      {
         if(f[38] <= -0.06540313)
         {
            if(f[10] <= 1.67022043)
            {
               return 0.00527554;
            }
            else
            {
               return -0.00400696;
            }
         }
         else
         {
            return 0.00790079;
         }
      }
   }
}

double AQ_M3_Tree_37(const double &f[])
{
   if(f[7] <= -0.84156959)
   {
      if(f[37] <= 0.00000000)
      {
         if(f[26] <= 0.66895900)
         {
            return -0.01245729;
         }
         else
         {
            return -0.00228330;
         }
      }
      else
      {
         if(f[7] <= -1.24043214)
         {
            if(f[19] <= 0.21406655)
            {
               return 0.00528442;
            }
            else
            {
               return -0.00835451;
            }
         }
         else
         {
            return -0.00658154;
         }
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[15] <= -1.09348678)
         {
            if(f[35] <= 1.19919777)
            {
               return 0.00043675;
            }
            else
            {
               return 0.01048764;
            }
         }
         else
         {
            if(f[15] <= 3.67525229)
            {
               return 0.00012634;
            }
            else
            {
               return 0.00985005;
            }
         }
      }
      else
      {
         if(f[12] <= 44.09509290)
         {
            if(f[34] <= 4.99838852)
            {
               return -0.01708374;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00126247;
         }
      }
   }
}

double AQ_M3_Tree_38(const double &f[])
{
   if(f[7] <= -0.84156959)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[7] <= -1.22168543)
         {
            if(f[0] <= 0.81450000)
            {
               return -0.00048236;
            }
            else
            {
               return 0.01080904;
            }
         }
         else
         {
            if(f[20] <= 39.46632574)
            {
               return -0.01271642;
            }
            else
            {
               return 0.00364347;
            }
         }
      }
      else
      {
         if(f[37] <= 0.95642798)
         {
            if(f[28] <= 3.34428985)
            {
               return -0.01760433;
            }
            else
            {
               return 0.00048324;
            }
         }
         else
         {
            return 0.00186751;
         }
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[15] <= -1.09348678)
         {
            if(f[37] <= 0.03270156)
            {
               return 0.01304162;
            }
            else
            {
               return 0.00269962;
            }
         }
         else
         {
            if(f[36] <= 0.06152156)
            {
               return 0.00258077;
            }
            else
            {
               return -0.00199116;
            }
         }
      }
      else
      {
         return -0.00959158;
      }
   }
}

double AQ_M3_Tree_39(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[6] <= 28.84602292)
         {
            if(f[38] <= -0.47114435)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01613786;
            }
         }
         else
         {
            return -0.00590707;
         }
      }
      else
      {
         if(f[19] <= 0.03895083)
         {
            if(f[33] <= 1.82133101)
            {
               return 0.00233621;
            }
            else
            {
               return -0.00647372;
            }
         }
         else
         {
            if(f[12] <= 35.88645144)
            {
               return -0.00805277;
            }
            else
            {
               return 0.00084803;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 20.42581651)
      {
         return -0.00561555;
      }
      else
      {
         if(f[9] <= 61.88055696)
         {
            if(f[16] <= 5.58893381)
            {
               return 0.00230199;
            }
            else
            {
               return 0.01261884;
            }
         }
         else
         {
            if(f[33] <= 0.59889938)
            {
               return 0.00683245;
            }
            else
            {
               return -0.01151645;
            }
         }
      }
   }
}

double AQ_M3_Tree_40(const double &f[])
{
   if(f[10] <= 0.47013028)
   {
      if(f[23] <= 0.73427163)
      {
         if(f[24] <= 1.50178273)
         {
            return -0.00914400;
         }
         else
         {
            return 0.00277314;
         }
      }
      else
      {
         if(f[9] <= 42.47639614)
         {
            if(f[18] <= 0.12111787)
            {
               return 0.00056191;
            }
            else
            {
               return -0.00490475;
            }
         }
         else
         {
            if(f[5] <= 0.00000000)
            {
               return 0.00306466;
            }
            else
            {
               return 0.02039832;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 49.12487442)
      {
         if(f[15] <= -1.06558828)
         {
            if(f[28] <= 2.45794246)
            {
               return 0.00327802;
            }
            else
            {
               return 0.01697475;
            }
         }
         else
         {
            if(f[12] <= 51.69050978)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00977157;
            }
         }
      }
      else
      {
         if(f[28] <= 1.95030043)
         {
            return 0.00640600;
         }
         else
         {
            return -0.01184154;
         }
      }
   }
}

double AQ_M3_Tree_41(const double &f[])
{
   if(f[7] <= -0.32328881)
   {
      if(f[33] <= 4.04214774)
      {
         if(f[7] <= -2.19452693)
         {
            if(f[33] <= 0.81913390)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01457260;
            }
         }
         else
         {
            if(f[22] <= 0.52821302)
            {
               return -0.00257137;
            }
            else
            {
               return 0.00626587;
            }
         }
      }
      else
      {
         return -0.00958765;
      }
   }
   else
   {
      if(f[20] <= 48.62209707)
      {
         if(f[6] <= 40.10154935)
         {
            if(f[6] <= 35.42753672)
            {
               return 0.00258424;
            }
            else
            {
               return -0.00774965;
            }
         }
         else
         {
            if(f[7] <= 2.06748549)
            {
               return 0.01143786;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[31] <= 1.58067111)
         {
            if(f[16] <= -2.33902302)
            {
               return 0.00211738;
            }
            else
            {
               return -0.01552882;
            }
         }
         else
         {
            return 0.00853056;
         }
      }
   }
}

double AQ_M3_Tree_42(const double &f[])
{
   if(f[13] <= 2.68985174)
   {
      if(f[20] <= 49.67721911)
      {
         if(f[7] <= -0.96380367)
         {
            if(f[37] <= 0.44228869)
            {
               return -0.00665482;
            }
            else
            {
               return 0.00142038;
            }
         }
         else
         {
            if(f[15] <= -1.47312074)
            {
               return 0.00749287;
            }
            else
            {
               return 0.00028334;
            }
         }
      }
      else
      {
         if(f[7] <= -1.83239815)
         {
            return 0.00830263;
         }
         else
         {
            if(f[24] <= 1.75262599)
            {
               return -0.01039154;
            }
            else
            {
               return 0.00300663;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 57.45244077)
      {
         if(f[34] <= 1.60848125)
         {
            return 0.02808128;
         }
         else
         {
            return 0.00097654;
         }
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_M3_Tree_43(const double &f[])
{
   if(f[36] <= 0.05056159)
   {
      if(f[35] <= 1.46428718)
      {
         return -0.00101465;
      }
      else
      {
         if(f[21] <= -0.18976191)
         {
            return -0.00408553;
         }
         else
         {
            if(f[30] <= 0.39322403)
            {
               return 0.01524890;
            }
            else
            {
               return 0.00391586;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.29012926)
      {
         if(f[7] <= 0.89072671)
         {
            if(f[33] <= 1.75215348)
            {
               return -0.00277638;
            }
            else
            {
               return -0.01152063;
            }
         }
         else
         {
            if(f[7] <= 1.26600091)
            {
               return 0.01052368;
            }
            else
            {
               return -0.00263514;
            }
         }
      }
      else
      {
         if(f[6] <= 25.75903356)
         {
            if(f[22] <= 0.09852888)
            {
               return -0.00435669;
            }
            else
            {
               return 0.00763886;
            }
         }
         else
         {
            if(f[31] <= -0.23295689)
            {
               return 0.00526213;
            }
            else
            {
               return -0.00387092;
            }
         }
      }
   }
}

double AQ_M3_Tree_44(const double &f[])
{
   if(f[9] <= 50.25952875)
   {
      if(f[36] <= 0.03121847)
      {
         if(f[30] <= 0.95933602)
         {
            if(f[35] <= 1.58918121)
            {
               return 0.00125700;
            }
            else
            {
               return 0.01040674;
            }
         }
         else
         {
            if(f[31] <= 1.89112991)
            {
               return -0.01120921;
            }
            else
            {
               return 0.00427751;
            }
         }
      }
      else
      {
         if(f[9] <= 46.10022337)
         {
            if(f[29] <= -1.58255464)
            {
               return -0.00824746;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[34] <= 0.21786902)
            {
               return 0.00063066;
            }
            else
            {
               return -0.01445288;
            }
         }
      }
   }
   else
   {
      if(f[27] <= 0.70026056)
      {
         if(f[2] <= 0.00000000)
         {
            if(f[5] <= -0.00000000)
            {
               return 0.00185374;
            }
            else
            {
               return 0.01229652;
            }
         }
         else
         {
            return -0.00043372;
         }
      }
      else
      {
         return -0.00477032;
      }
   }
}

double AQ_M3_Tree_45(const double &f[])
{
   if(f[13] <= 2.54694119)
   {
      if(f[13] <= -0.50914435)
      {
         if(f[13] <= -1.61245032)
         {
            if(f[9] <= 25.57714835)
            {
               return 0.00836429;
            }
            else
            {
               return -0.00198185;
            }
         }
         else
         {
            if(f[36] <= 0.07428829)
            {
               return -0.00308103;
            }
            else
            {
               return -0.01507871;
            }
         }
      }
      else
      {
         if(f[11] <= -0.00000000)
         {
            if(f[15] <= 0.16629190)
            {
               return 0.01126079;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[38] <= 0.81241148)
            {
               return 0.00134907;
            }
            else
            {
               return -0.00531912;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 41.61909725)
      {
         return 0.02383142;
      }
      else
      {
         if(f[38] <= 0.25881905)
         {
            if(f[36] <= 0.02929790)
            {
               return 0.00300189;
            }
            else
            {
               return -0.01334883;
            }
         }
         else
         {
            return 0.01017258;
         }
      }
   }
}

double AQ_M3_Tree_46(const double &f[])
{
   if(f[13] <= 2.68985174)
   {
      if(f[25] <= 0.58438025)
      {
         if(f[38] <= -0.84874751)
         {
            if(f[22] <= 0.27256186)
            {
               return 0.00428239;
            }
            else
            {
               return -0.01518325;
            }
         }
         else
         {
            if(f[28] <= 2.32269393)
            {
               return 0.01294404;
            }
            else
            {
               return 0.00148232;
            }
         }
      }
      else
      {
         if(f[28] <= 2.33344715)
         {
            if(f[17] <= 0.71081824)
            {
               return -0.00396444;
            }
            else
            {
               return 0.00528448;
            }
         }
         else
         {
            if(f[36] <= 0.05375364)
            {
               return 0.00217022;
            }
            else
            {
               return -0.00182789;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 1.98498717)
      {
         if(f[18] <= 0.06825333)
         {
            return 0.02554375;
         }
         else
         {
            return 0.00411746;
         }
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_M3_Tree_47(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[7] <= -0.84156959)
      {
         if(f[12] <= 63.89411401)
         {
            if(f[37] <= 0.29012926)
            {
               return -0.00701976;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= -2.45154476)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02211655;
            }
         }
      }
      else
      {
         if(f[10] <= -1.54879528)
         {
            if(f[12] <= 55.49586373)
            {
               return 0.02195804;
            }
            else
            {
               return -0.00114636;
            }
         }
         else
         {
            if(f[10] <= -1.20618822)
            {
               return -0.01160351;
            }
            else
            {
               return 0.00187536;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.88878327)
      {
         return 0.01151955;
      }
      else
      {
         if(f[24] <= 1.75262599)
         {
            if(f[13] <= 1.08703315)
            {
               return -0.01365776;
            }
            else
            {
               return -0.00141040;
            }
         }
         else
         {
            return 0.00214131;
         }
      }
   }
}

double AQ_M3_Tree_48(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[16] <= 6.96226126)
         {
            if(f[37] <= -0.50000000)
            {
               return -0.00394338;
            }
            else
            {
               return 0.00018571;
            }
         }
         else
         {
            if(f[6] <= 39.17142656)
            {
               return -0.01792162;
            }
            else
            {
               return 0.00063997;
            }
         }
      }
      else
      {
         return 0.01579751;
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[13] <= 0.81573189)
         {
            return 0.01169463;
         }
         else
         {
            if(f[18] <= -0.12006090)
            {
               return 0.00280679;
            }
            else
            {
               return -0.00741479;
            }
         }
      }
      else
      {
         if(f[9] <= 62.71715165)
         {
            if(f[13] <= 2.64696899)
            {
               return 0.00450053;
            }
            else
            {
               return 0.01998390;
            }
         }
         else
         {
            if(f[9] <= 69.57117917)
            {
               return -0.01162269;
            }
            else
            {
               return 0.00230054;
            }
         }
      }
   }
}

double AQ_M3_Tree_49(const double &f[])
{
   if(f[7] <= 2.28909368)
   {
      if(f[7] <= 0.86894053)
      {
         if(f[37] <= 0.25881905)
         {
            if(f[33] <= 4.40142669)
            {
               return -0.00070941;
            }
            else
            {
               return -0.01077265;
            }
         }
         else
         {
            if(f[23] <= 0.96665749)
            {
               return 0.00510432;
            }
            else
            {
               return -0.00134503;
            }
         }
      }
      else
      {
         if(f[37] <= -0.63405362)
         {
            if(f[23] <= 1.34533818)
            {
               return 0.01385944;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[15] <= 2.19788526)
            {
               return -0.00049072;
            }
            else
            {
               return 0.00709030;
            }
         }
      }
   }
   else
   {
      if(f[21] <= -0.09388915)
      {
         return 0.00418693;
      }
      else
      {
         if(f[33] <= 0.70772134)
         {
            return 0.00000000;
         }
         else
         {
            if(f[36] <= 0.03864361)
            {
               return -0.00166476;
            }
            else
            {
               return -0.01908322;
            }
         }
      }
   }
}

double AQ_M3_Tree_50(const double &f[])
{
   if(f[36] <= 0.03121847)
   {
      if(f[18] <= 0.19559339)
      {
         if(f[13] <= 1.36338339)
         {
            if(f[16] <= -5.65126603)
            {
               return -0.00374092;
            }
            else
            {
               return 0.01052492;
            }
         }
         else
         {
            if(f[13] <= 1.74872334)
            {
               return -0.01136910;
            }
            else
            {
               return 0.00861613;
            }
         }
      }
      else
      {
         if(f[10] <= 0.97486819)
         {
            return -0.00941952;
         }
         else
         {
            return 0.00854037;
         }
      }
   }
   else
   {
      if(f[9] <= 50.25952875)
      {
         if(f[21] <= -0.18976191)
         {
            return -0.00589615;
         }
         else
         {
            if(f[9] <= 48.44007404)
            {
               return -0.00028629;
            }
            else
            {
               return -0.01562720;
            }
         }
      }
      else
      {
         if(f[9] <= 61.02563165)
         {
            if(f[30] <= 0.63903547)
            {
               return -0.00232388;
            }
            else
            {
               return 0.01746838;
            }
         }
         else
         {
            return -0.00101044;
         }
      }
   }
}

double AQ_M3_Tree_51(const double &f[])
{
   if(f[7] <= 0.64500792)
   {
      if(f[7] <= 0.53037439)
      {
         if(f[9] <= 23.28874744)
         {
            if(f[13] <= -1.08302915)
            {
               return 0.00592669;
            }
            else
            {
               return -0.00560505;
            }
         }
         else
         {
            return 0.00093105;
         }
      }
      else
      {
         if(f[29] <= 1.52611982)
         {
            return -0.01703644;
         }
         else
         {
            return 0.00576950;
         }
      }
   }
   else
   {
      if(f[7] <= 2.28909368)
      {
         if(f[13] <= 2.61565340)
         {
            if(f[12] <= 62.69157278)
            {
               return 0.00400612;
            }
            else
            {
               return -0.01123795;
            }
         }
         else
         {
            if(f[9] <= 57.45244077)
            {
               return 0.02741286;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[17] <= -0.28614039)
         {
            return 0.01197406;
         }
         else
         {
            if(f[9] <= 58.35223853)
            {
               return -0.00156738;
            }
            else
            {
               return -0.02092025;
            }
         }
      }
   }
}

double AQ_M3_Tree_52(const double &f[])
{
   if(f[25] <= 0.58438025)
   {
      if(f[4] <= 3.50000000)
      {
         if(f[16] <= 3.09227012)
         {
            if(f[16] <= 0.46878009)
            {
               return 0.00204053;
            }
            else
            {
               return -0.00922646;
            }
         }
         else
         {
            return 0.00821148;
         }
      }
      else
      {
         if(f[33] <= 2.20301510)
         {
            return 0.01871879;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[20] <= 16.76721961)
      {
         if(f[10] <= 1.61685225)
         {
            if(f[24] <= 0.57395474)
            {
               return -0.00369796;
            }
            else
            {
               return 0.01035719;
            }
         }
         else
         {
            return -0.00669631;
         }
      }
      else
      {
         if(f[25] <= 0.91178315)
         {
            if(f[13] <= 1.13962626)
            {
               return -0.00322703;
            }
            else
            {
               return 0.00065096;
            }
         }
         else
         {
            if(f[16] <= -0.43798959)
            {
               return -0.00426153;
            }
            else
            {
               return 0.00547266;
            }
         }
      }
   }
}

double AQ_M3_Tree_53(const double &f[])
{
   if(f[13] <= 2.54694119)
   {
      if(f[18] <= 0.01232371)
      {
         if(f[18] <= -0.21222426)
         {
            if(f[0] <= 0.63450000)
            {
               return 0.00914038;
            }
            else
            {
               return -0.00478324;
            }
         }
         else
         {
            if(f[24] <= 0.58334499)
            {
               return -0.00240386;
            }
            else
            {
               return 0.00559507;
            }
         }
      }
      else
      {
         if(f[23] <= 1.15360414)
         {
            if(f[16] <= -7.99865191)
            {
               return -0.00772582;
            }
            else
            {
               return 0.00079566;
            }
         }
         else
         {
            if(f[13] <= 1.54484851)
            {
               return -0.00418587;
            }
            else
            {
               return -0.01714655;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.90545989)
      {
         return 0.01854263;
      }
      else
      {
         if(f[12] <= 64.99163512)
         {
            return -0.01147648;
         }
         else
         {
            if(f[18] <= 0.01232371)
            {
               return 0.01066324;
            }
            else
            {
               return -0.00018964;
            }
         }
      }
   }
}

double AQ_M3_Tree_54(const double &f[])
{
   if(f[7] <= -0.33613617)
   {
      if(f[12] <= 15.45262406)
      {
         if(f[19] <= -0.01192257)
         {
            return 0.02155060;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[9] <= 15.61527075)
         {
            return 0.01696933;
         }
         else
         {
            if(f[38] <= 0.88144907)
            {
               return -0.00195769;
            }
            else
            {
               return -0.01013192;
            }
         }
      }
   }
   else
   {
      if(f[15] <= -1.49970858)
      {
         if(f[9] <= 35.69265418)
         {
            if(f[17] <= -0.52226317)
            {
               return -0.00321903;
            }
            else
            {
               return 0.01018352;
            }
         }
         else
         {
            return 0.01882683;
         }
      }
      else
      {
         if(f[36] <= 0.05933649)
         {
            if(f[9] <= 16.73836957)
            {
               return -0.00872830;
            }
            else
            {
               return 0.00384341;
            }
         }
         else
         {
            if(f[6] <= 24.50982142)
            {
               return 0.00353902;
            }
            else
            {
               return -0.00621220;
            }
         }
      }
   }
}

double AQ_M3_Tree_55(const double &f[])
{
   if(f[33] <= 1.43653133)
   {
      if(f[33] <= 0.80835920)
      {
         if(f[19] <= 0.23033082)
         {
            if(f[15] <= 1.38870361)
            {
               return 0.00002724;
            }
            else
            {
               return 0.00954945;
            }
         }
         else
         {
            if(f[6] <= 24.09435173)
            {
               return 0.00158282;
            }
            else
            {
               return -0.00919697;
            }
         }
      }
      else
      {
         if(f[33] <= 0.97789062)
         {
            return 0.01130180;
         }
         else
         {
            if(f[38] <= 0.47114435)
            {
               return 0.00577588;
            }
            else
            {
               return -0.00353143;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.06152156)
      {
         if(f[16] <= 5.20711521)
         {
            if(f[7] <= -2.19452693)
            {
               return 0.01080789;
            }
            else
            {
               return -0.00499212;
            }
         }
         else
         {
            if(f[35] <= 1.22375170)
            {
               return -0.00603681;
            }
            else
            {
               return 0.01132651;
            }
         }
      }
      else
      {
         return -0.00532334;
      }
   }
}

double AQ_M3_Tree_56(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[37] <= -0.68322630)
      {
         if(f[22] <= 0.17816420)
         {
            if(f[7] <= -0.99918848)
            {
               return -0.00934989;
            }
            else
            {
               return 0.00572825;
            }
         }
         else
         {
            if(f[22] <= 0.50746495)
            {
               return -0.01238200;
            }
            else
            {
               return 0.00026202;
            }
         }
      }
      else
      {
         if(f[16] <= 9.00373820)
         {
            if(f[13] <= -2.72601817)
            {
               return -0.01197077;
            }
            else
            {
               return 0.00076149;
            }
         }
         else
         {
            return -0.01259542;
         }
      }
   }
   else
   {
      if(f[13] <= 0.72767041)
      {
         return 0.01684150;
      }
      else
      {
         if(f[18] <= 0.00974669)
         {
            if(f[10] <= 1.77482017)
            {
               return 0.00723461;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[23] <= 1.16956668)
            {
               return 0.00116892;
            }
            else
            {
               return -0.00840438;
            }
         }
      }
   }
}

double AQ_M3_Tree_57(const double &f[])
{
   if(f[7] <= -0.84156959)
   {
      if(f[36] <= 0.02276728)
      {
         if(f[23] <= 1.01635899)
         {
            return 0.02050671;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[7] <= -2.14814391)
         {
            if(f[36] <= 0.04997680)
            {
               return 0.01061124;
            }
            else
            {
               return -0.00399463;
            }
         }
         else
         {
            if(f[6] <= 42.54072322)
            {
               return -0.00241929;
            }
            else
            {
               return -0.01509855;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[36] <= 0.06152156)
         {
            if(f[7] <= 0.13882896)
            {
               return -0.00105706;
            }
            else
            {
               return 0.00548105;
            }
         }
         else
         {
            if(f[31] <= -0.22109216)
            {
               return 0.00590975;
            }
            else
            {
               return -0.00308009;
            }
         }
      }
      else
      {
         if(f[12] <= 44.09509290)
         {
            return -0.01129534;
         }
         else
         {
            return 0.00038823;
         }
      }
   }
}

double AQ_M3_Tree_58(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[9] <= 15.92198762)
         {
            if(f[6] <= 24.30951687)
            {
               return 0.01595092;
            }
            else
            {
               return -0.00756808;
            }
         }
         else
         {
            if(f[13] <= -2.67362763)
            {
               return -0.01473584;
            }
            else
            {
               return -0.00224441;
            }
         }
      }
      else
      {
         return 0.01959061;
      }
   }
   else
   {
      if(f[9] <= 21.29045574)
      {
         if(f[18] <= -0.13528642)
         {
            return 0.00716049;
         }
         else
         {
            if(f[13] <= 1.07400489)
            {
               return 0.00438554;
            }
            else
            {
               return -0.01338547;
            }
         }
      }
      else
      {
         if(f[37] <= -0.72947329)
         {
            if(f[21] <= -0.03208923)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01423367;
            }
         }
         else
         {
            if(f[36] <= 0.08117824)
            {
               return 0.00045218;
            }
            else
            {
               return 0.00945684;
            }
         }
      }
   }
}

double AQ_M3_Tree_59(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[36] <= 0.06086361)
      {
         if(f[7] <= 0.13882896)
         {
            if(f[23] <= 0.99676233)
            {
               return 0.00246382;
            }
            else
            {
               return -0.00460298;
            }
         }
         else
         {
            if(f[15] <= 2.62151216)
            {
               return 0.00284916;
            }
            else
            {
               return 0.01204377;
            }
         }
      }
      else
      {
         if(f[34] <= 0.06230786)
         {
            if(f[6] <= 25.56850971)
            {
               return 0.01601551;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[33] <= 1.78115716)
            {
               return -0.00095561;
            }
            else
            {
               return -0.00727792;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -2.07998485)
      {
         return 0.00841120;
      }
      else
      {
         if(f[36] <= 0.03179722)
         {
            return 0.00000000;
         }
         else
         {
            if(f[33] <= 4.40142669)
            {
               return -0.00546452;
            }
            else
            {
               return -0.01822514;
            }
         }
      }
   }
}

double AQ_M3_Tree_60(const double &f[])
{
   if(f[27] <= 0.67948977)
   {
      if(f[29] <= -1.78134447)
      {
         if(f[13] <= -1.24925439)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01217780;
         }
      }
      else
      {
         if(f[9] <= 69.57117917)
         {
            if(f[13] <= -2.61565340)
            {
               return -0.00881026;
            }
            else
            {
               return 0.00041231;
            }
         }
         else
         {
            if(f[28] <= 2.60692904)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01766261;
            }
         }
      }
   }
   else
   {
      if(f[38] <= -0.77259657)
      {
         if(f[34] <= 2.02797489)
         {
            if(f[21] <= -0.17712968)
            {
               return -0.00814977;
            }
            else
            {
               return 0.00027038;
            }
         }
         else
         {
            return 0.01181529;
         }
      }
      else
      {
         if(f[35] <= 1.65605431)
         {
            if(f[13] <= 1.05131485)
            {
               return -0.01503876;
            }
            else
            {
               return -0.00196627;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M3_Tree_61(const double &f[])
{
   if(f[9] <= 23.51047300)
   {
      if(f[13] <= -1.08302915)
      {
         if(f[13] <= -2.38970560)
         {
            return -0.01277474;
         }
         else
         {
            if(f[21] <= 0.23320839)
            {
               return 0.01416283;
            }
            else
            {
               return -0.00535008;
            }
         }
      }
      else
      {
         if(f[13] <= -0.56335158)
         {
            return -0.01620928;
         }
         else
         {
            if(f[7] <= 0.72270376)
            {
               return -0.00447329;
            }
            else
            {
               return 0.00611960;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.63214302)
      {
         if(f[9] <= 58.35223853)
         {
            return -0.00351566;
         }
         else
         {
            if(f[23] <= 1.03823198)
            {
               return 0.01497463;
            }
            else
            {
               return -0.00237685;
            }
         }
      }
      else
      {
         if(f[7] <= -2.47913725)
         {
            return 0.02073431;
         }
         else
         {
            if(f[27] <= 0.42164775)
            {
               return 0.00392642;
            }
            else
            {
               return -0.00131156;
            }
         }
      }
   }
}

double AQ_M3_Tree_62(const double &f[])
{
   if(f[27] <= 0.67483016)
   {
      if(f[9] <= 27.26917504)
      {
         if(f[18] <= -0.01619029)
         {
            if(f[10] <= -1.17479123)
            {
               return -0.01301382;
            }
            else
            {
               return 0.00317616;
            }
         }
         else
         {
            if(f[31] <= -0.24620328)
            {
               return 0.00517711;
            }
            else
            {
               return -0.00471496;
            }
         }
      }
      else
      {
         if(f[15] <= 3.43089745)
         {
            if(f[15] <= -0.45745839)
            {
               return 0.00385782;
            }
            else
            {
               return -0.00034612;
            }
         }
         else
         {
            if(f[7] <= 2.12611933)
            {
               return 0.01363123;
            }
            else
            {
               return -0.00387116;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.35686798)
      {
         if(f[6] <= 29.14028374)
         {
            return -0.00030388;
         }
         else
         {
            if(f[35] <= 1.62440205)
            {
               return -0.01224706;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         return 0.00665262;
      }
   }
}

double AQ_M3_Tree_63(const double &f[])
{
   if(f[13] <= -2.72601817)
   {
      if(f[7] <= -1.88878327)
      {
         return 0.00000000;
      }
      else
      {
         return -0.02208560;
      }
   }
   else
   {
      if(f[12] <= 64.63259596)
      {
         if(f[21] <= 0.52708678)
         {
            if(f[19] <= 0.23033082)
            {
               return 0.00042778;
            }
            else
            {
               return -0.00324101;
            }
         }
         else
         {
            if(f[34] <= 2.05692620)
            {
               return 0.01863519;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[0] <= 0.76250000)
         {
            if(f[37] <= 0.63405362)
            {
               return -0.00326325;
            }
            else
            {
               return 0.01648655;
            }
         }
         else
         {
            if(f[25] <= 0.87424415)
            {
               return 0.02207395;
            }
            else
            {
               return 0.00235762;
            }
         }
      }
   }
}

double AQ_M3_Tree_64(const double &f[])
{
   if(f[13] <= -0.41739710)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[9] <= 20.42581651)
         {
            if(f[7] <= -0.62678292)
            {
               return -0.01411139;
            }
            else
            {
               return 0.00681287;
            }
         }
         else
         {
            if(f[22] <= 0.66662103)
            {
               return -0.00501360;
            }
            else
            {
               return 0.00717510;
            }
         }
      }
      else
      {
         return 0.01836212;
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[14] <= 0.59345437)
         {
            return -0.00545010;
         }
         else
         {
            if(f[9] <= 22.52455812)
            {
               return 0.00445765;
            }
            else
            {
               return -0.01195966;
            }
         }
      }
      else
      {
         if(f[9] <= 65.76934710)
         {
            if(f[13] <= 2.64696899)
            {
               return 0.00309450;
            }
            else
            {
               return 0.01557740;
            }
         }
         else
         {
            if(f[12] <= 45.77082913)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01836385;
            }
         }
      }
   }
}

double AQ_M3_Tree_65(const double &f[])
{
   if(f[18] <= 0.19240144)
   {
      if(f[33] <= 1.43653133)
      {
         if(f[13] <= 2.68985174)
         {
            if(f[13] <= 1.54484851)
            {
               return 0.00298729;
            }
            else
            {
               return -0.00296867;
            }
         }
         else
         {
            return 0.01805918;
         }
      }
      else
      {
         if(f[36] <= 0.07709570)
         {
            if(f[23] <= 0.95405880)
            {
               return 0.00485245;
            }
            else
            {
               return -0.00233900;
            }
         }
         else
         {
            if(f[13] <= -0.93000244)
            {
               return 0.00547087;
            }
            else
            {
               return -0.01044092;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 1.14753499)
      {
         if(f[20] <= 18.63267200)
         {
            if(f[13] <= 0.23039377)
            {
               return -0.01861943;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[6] <= 52.83084612)
            {
               return 0.00271004;
            }
            else
            {
               return -0.01183633;
            }
         }
      }
      else
      {
         return -0.01043857;
      }
   }
}

double AQ_M3_Tree_66(const double &f[])
{
   if(f[7] <= 0.86894053)
   {
      if(f[10] <= 1.56133948)
      {
         if(f[10] <= 1.16658667)
         {
            if(f[7] <= 0.51587306)
            {
               return -0.00014590;
            }
            else
            {
               return -0.00727679;
            }
         }
         else
         {
            if(f[20] <= 39.46632574)
            {
               return 0.01221183;
            }
            else
            {
               return -0.00203642;
            }
         }
      }
      else
      {
         if(f[21] <= 0.23320839)
         {
            return -0.01295278;
         }
         else
         {
            return 0.00086826;
         }
      }
   }
   else
   {
      if(f[7] <= 2.28909368)
      {
         if(f[32] <= -1.43213235)
         {
            return -0.00560223;
         }
         else
         {
            if(f[37] <= -0.35206145)
            {
               return 0.00972152;
            }
            else
            {
               return 0.00277427;
            }
         }
      }
      else
      {
         if(f[17] <= -0.01975972)
         {
            return 0.00732537;
         }
         else
         {
            if(f[28] <= 2.62412414)
            {
               return -0.00288268;
            }
            else
            {
               return -0.02204051;
            }
         }
      }
   }
}

double AQ_M3_Tree_67(const double &f[])
{
   if(f[36] <= 0.06187162)
   {
      if(f[7] <= 0.13882896)
      {
         if(f[9] <= 67.77710891)
         {
            if(f[13] <= -2.58273182)
            {
               return -0.01535714;
            }
            else
            {
               return -0.00058026;
            }
         }
         else
         {
            return 0.01816011;
         }
      }
      else
      {
         if(f[4] <= 2.50000000)
         {
            if(f[6] <= 30.28676004)
            {
               return 0.00292094;
            }
            else
            {
               return 0.01294174;
            }
         }
         else
         {
            if(f[10] <= -0.39757766)
            {
               return 0.01214160;
            }
            else
            {
               return -0.00060693;
            }
         }
      }
   }
   else
   {
      if(f[33] <= 1.36037225)
      {
         if(f[13] <= -0.17302151)
         {
            if(f[28] <= 2.50871780)
            {
               return 0.00125967;
            }
            else
            {
               return -0.00769070;
            }
         }
         else
         {
            if(f[36] <= 0.07394692)
            {
               return -0.00332021;
            }
            else
            {
               return 0.00749034;
            }
         }
      }
      else
      {
         return -0.00560520;
      }
   }
}

double AQ_M3_Tree_68(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[16] <= 6.33971717)
      {
         return -0.00069766;
      }
      else
      {
         if(f[6] <= 39.17142656)
         {
            if(f[23] <= 1.04092814)
            {
               return -0.02054165;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= -0.20175512)
            {
               return 0.01343007;
            }
            else
            {
               return -0.00992887;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.52778512)
      {
         if(f[34] <= 0.98291508)
         {
            if(f[12] <= 49.92778476)
            {
               return 0.00593469;
            }
            else
            {
               return -0.00898871;
            }
         }
         else
         {
            return 0.01595116;
         }
      }
      else
      {
         if(f[33] <= 0.57213666)
         {
            if(f[12] <= 46.33575651)
            {
               return 0.00787882;
            }
            else
            {
               return -0.00216131;
            }
         }
         else
         {
            if(f[28] <= 3.20029047)
            {
               return -0.00081485;
            }
            else
            {
               return -0.01065883;
            }
         }
      }
   }
}

double AQ_M3_Tree_69(const double &f[])
{
   if(f[7] <= 2.28909368)
   {
      if(f[16] <= 11.74853531)
      {
         if(f[12] <= 35.88645144)
         {
            if(f[31] <= 1.47760511)
            {
               return -0.00202969;
            }
            else
            {
               return 0.00448570;
            }
         }
         else
         {
            if(f[21] <= 0.13099033)
            {
               return -0.00050575;
            }
            else
            {
               return 0.00655920;
            }
         }
      }
      else
      {
         if(f[28] <= 2.53386721)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02769684;
         }
      }
   }
   else
   {
      if(f[38] <= 0.52778512)
      {
         if(f[30] <= 0.40872279)
         {
            return 0.00238046;
         }
         else
         {
            if(f[9] <= 61.02563165)
            {
               return -0.00820555;
            }
            else
            {
               return -0.02576176;
            }
         }
      }
      else
      {
         if(f[25] <= 0.81430531)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01144768;
         }
      }
   }
}

double AQ_M3_Tree_70(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[10] <= 1.41183723)
      {
         if(f[12] <= 15.45262406)
         {
            if(f[24] <= 1.09911925)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01974071;
            }
         }
         else
         {
            if(f[12] <= 41.51921335)
            {
               return -0.00201906;
            }
            else
            {
               return 0.00315091;
            }
         }
      }
      else
      {
         if(f[14] <= 1.23735725)
         {
            return -0.02169847;
         }
         else
         {
            return 0.00408868;
         }
      }
   }
   else
   {
      if(f[13] <= 0.81573189)
      {
         if(f[37] <= 0.84874751)
         {
            return 0.01639610;
         }
         else
         {
            return -0.00240148;
         }
      }
      else
      {
         if(f[16] <= 5.50864384)
         {
            if(f[6] <= 51.33917609)
            {
               return 0.00090196;
            }
            else
            {
               return -0.01727160;
            }
         }
         else
         {
            if(f[10] <= 1.00306232)
            {
               return 0.01835074;
            }
            else
            {
               return 0.00202396;
            }
         }
      }
   }
}

double AQ_M3_Tree_71(const double &f[])
{
   if(f[31] <= 2.86820322)
   {
      if(f[15] <= 3.13020106)
      {
         if(f[10] <= 2.02769260)
         {
            if(f[13] <= 2.58977979)
            {
               return -0.00077932;
            }
            else
            {
               return 0.01391430;
            }
         }
         else
         {
            if(f[34] <= 0.23718608)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01167747;
            }
         }
      }
      else
      {
         if(f[9] <= 61.02563165)
         {
            if(f[9] <= 25.90628203)
            {
               return -0.00215437;
            }
            else
            {
               return 0.01147338;
            }
         }
         else
         {
            return -0.01535031;
         }
      }
   }
   else
   {
      if(f[7] <= -0.02435832)
      {
         return -0.01900798;
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_M3_Tree_72(const double &f[])
{
   if(f[33] <= 1.42044042)
   {
      if(f[33] <= 0.80835920)
      {
         if(f[10] <= 0.44344065)
         {
            if(f[10] <= 0.19089946)
            {
               return -0.00043215;
            }
            else
            {
               return -0.01313328;
            }
         }
         else
         {
            if(f[23] <= 0.80012789)
            {
               return 0.01099616;
            }
            else
            {
               return 0.00021651;
            }
         }
      }
      else
      {
         if(f[28] <= 3.04609303)
         {
            return 0.00717873;
         }
         else
         {
            if(f[16] <= -4.96590175)
            {
               return 0.01301883;
            }
            else
            {
               return -0.00677939;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.06152156)
      {
         if(f[16] <= 5.42924001)
         {
            if(f[4] <= 4.50000000)
            {
               return -0.00059501;
            }
            else
            {
               return -0.01198830;
            }
         }
         else
         {
            if(f[7] <= 1.98498717)
            {
               return 0.01016972;
            }
            else
            {
               return -0.00118500;
            }
         }
      }
      else
      {
         return -0.00542672;
      }
   }
}

double AQ_M3_Tree_73(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[12] <= 46.33575651)
      {
         if(f[32] <= 1.17596376)
         {
            if(f[22] <= 0.23239072)
            {
               return 0.00071012;
            }
            else
            {
               return -0.00723792;
            }
         }
         else
         {
            if(f[15] <= 3.17266811)
            {
               return -0.01497526;
            }
            else
            {
               return 0.00527139;
            }
         }
      }
      else
      {
         if(f[12] <= 55.37256798)
         {
            if(f[13] <= -1.96383136)
            {
               return 0.01820033;
            }
            else
            {
               return -0.00022694;
            }
         }
         else
         {
            if(f[0] <= 0.80950000)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01576920;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -2.47913725)
      {
         return 0.01908970;
      }
      else
      {
         if(f[17] <= -0.83793231)
         {
            return 0.01590139;
         }
         else
         {
            if(f[20] <= 56.61992912)
            {
               return 0.00052756;
            }
            else
            {
               return -0.01101554;
            }
         }
      }
   }
}

double AQ_M3_Tree_74(const double &f[])
{
   if(f[13] <= -2.58273182)
   {
      if(f[9] <= 65.76934710)
      {
         if(f[30] <= 0.27450131)
         {
            return 0.00000000;
         }
         else
         {
            if(f[32] <= 1.11613957)
            {
               return -0.02387025;
            }
            else
            {
               return -0.00096501;
            }
         }
      }
      else
      {
         return 0.00754248;
      }
   }
   else
   {
      if(f[12] <= 35.88645144)
      {
         if(f[6] <= 13.39992700)
         {
            return 0.01341452;
         }
         else
         {
            if(f[19] <= 0.04178159)
            {
               return 0.00051127;
            }
            else
            {
               return -0.00296570;
            }
         }
      }
      else
      {
         if(f[38] <= -0.44228869)
         {
            if(f[10] <= -0.54177557)
            {
               return 0.00330060;
            }
            else
            {
               return -0.00459430;
            }
         }
         else
         {
            if(f[21] <= -0.04125317)
            {
               return -0.00230720;
            }
            else
            {
               return 0.00832479;
            }
         }
      }
   }
}

double AQ_M3_Tree_75(const double &f[])
{
   if(f[7] <= 0.90914026)
   {
      if(f[17] <= 0.67353914)
      {
         if(f[16] <= 0.30521104)
         {
            if(f[9] <= 21.82141254)
            {
               return -0.00430750;
            }
            else
            {
               return 0.00133338;
            }
         }
         else
         {
            if(f[9] <= 20.68936623)
            {
               return 0.00349602;
            }
            else
            {
               return -0.00732739;
            }
         }
      }
      else
      {
         if(f[6] <= 37.01028877)
         {
            return 0.01806321;
         }
         else
         {
            return -0.00611988;
         }
      }
   }
   else
   {
      if(f[36] <= 0.06026690)
      {
         if(f[35] <= 1.34856736)
         {
            return -0.00137566;
         }
         else
         {
            if(f[9] <= 61.02563165)
            {
               return 0.00999604;
            }
            else
            {
               return -0.00306062;
            }
         }
      }
      else
      {
         if(f[34] <= 1.88519444)
         {
            if(f[22] <= 0.33276581)
            {
               return -0.00180370;
            }
            else
            {
               return 0.01321189;
            }
         }
         else
         {
            return -0.00936285;
         }
      }
   }
}

double AQ_M3_Tree_76(const double &f[])
{
   if(f[13] <= -0.41739710)
   {
      if(f[9] <= 21.18067481)
      {
         if(f[16] <= -0.54503425)
         {
            return -0.00276328;
         }
         else
         {
            return 0.01005284;
         }
      }
      else
      {
         if(f[37] <= -0.22695468)
         {
            if(f[9] <= 67.14154352)
            {
               return -0.01108594;
            }
            else
            {
               return 0.00713900;
            }
         }
         else
         {
            if(f[18] <= 0.19559339)
            {
               return 0.00274846;
            }
            else
            {
               return -0.00840014;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[7] <= 0.70540953)
         {
            return -0.00384474;
         }
         else
         {
            return 0.00479427;
         }
      }
      else
      {
         if(f[6] <= 19.92889237)
         {
            if(f[31] <= 1.15063859)
            {
               return 0.00427600;
            }
            else
            {
               return 0.02216767;
            }
         }
         else
         {
            if(f[37] <= -0.52778512)
            {
               return 0.00593379;
            }
            else
            {
               return 0.00025381;
            }
         }
      }
   }
}

double AQ_M3_Tree_77(const double &f[])
{
   if(f[13] <= 2.72003744)
   {
      if(f[31] <= 2.86820322)
      {
         if(f[10] <= -1.52130332)
         {
            if(f[15] <= -1.53181506)
            {
               return -0.00234219;
            }
            else
            {
               return 0.00716154;
            }
         }
         else
         {
            if(f[10] <= -1.22026029)
            {
               return -0.00931510;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[22] <= 0.35665122)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01769326;
         }
      }
   }
   else
   {
      if(f[10] <= 1.96170853)
      {
         return 0.02052934;
      }
      else
      {
         return -0.00098150;
      }
   }
}

double AQ_M3_Tree_78(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[7] <= -0.87415838)
      {
         if(f[37] <= 0.00000000)
         {
            if(f[32] <= 1.42788167)
            {
               return -0.01127787;
            }
            else
            {
               return 0.00064777;
            }
         }
         else
         {
            if(f[36] <= 0.03153508)
            {
               return 0.01300877;
            }
            else
            {
               return 0.00017480;
            }
         }
      }
      else
      {
         if(f[15] <= -1.09348678)
         {
            if(f[9] <= 23.28874744)
            {
               return -0.00053622;
            }
            else
            {
               return 0.01120470;
            }
         }
         else
         {
            if(f[19] <= 0.37251247)
            {
               return -0.00102045;
            }
            else
            {
               return 0.00637972;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 36.53388464)
      {
         if(f[26] <= 1.02914373)
         {
            return -0.01400048;
         }
         else
         {
            return 0.00044898;
         }
      }
      else
      {
         if(f[25] <= 0.78592435)
         {
            return 0.00802652;
         }
         else
         {
            return -0.00353142;
         }
      }
   }
}

double AQ_M3_Tree_79(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[12] <= 44.85359295)
      {
         if(f[12] <= 15.45262406)
         {
            return 0.01415690;
         }
         else
         {
            if(f[33] <= 0.53134480)
            {
               return -0.00995406;
            }
            else
            {
               return -0.00216428;
            }
         }
      }
      else
      {
         if(f[12] <= 55.37256798)
         {
            if(f[13] <= -1.96383136)
            {
               return 0.01855534;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[16] <= 0.72257709)
            {
               return 0.00304214;
            }
            else
            {
               return -0.01313129;
            }
         }
      }
   }
   else
   {
      if(f[10] <= -0.90223678)
      {
         if(f[19] <= -0.10566638)
         {
            return -0.00727882;
         }
         else
         {
            return 0.01420587;
         }
      }
      else
      {
         if(f[15] <= -0.53390462)
         {
            if(f[12] <= 51.03305701)
            {
               return 0.00622603;
            }
            else
            {
               return -0.00752909;
            }
         }
         else
         {
            return -0.00110513;
         }
      }
   }
}

double AQ_M3_Tree_80(const double &f[])
{
   if(f[13] <= -0.61679164)
   {
      if(f[12] <= 28.91827444)
      {
         if(f[12] <= 16.04066684)
         {
            return 0.00610508;
         }
         else
         {
            if(f[36] <= 0.05457983)
            {
               return -0.00406184;
            }
            else
            {
               return -0.01535980;
            }
         }
      }
      else
      {
         if(f[38] <= 0.60876143)
         {
            return -0.00232410;
         }
         else
         {
            if(f[7] <= -0.89712640)
            {
               return -0.00516382;
            }
            else
            {
               return 0.01254613;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[24] <= 1.29285921)
         {
            return -0.00456002;
         }
         else
         {
            if(f[33] <= 1.65287468)
            {
               return 0.00774982;
            }
            else
            {
               return -0.00583087;
            }
         }
      }
      else
      {
         if(f[13] <= -0.56335158)
         {
            return 0.01974252;
         }
         else
         {
            if(f[13] <= -0.50914435)
            {
               return -0.01462558;
            }
            else
            {
               return 0.00241157;
            }
         }
      }
   }
}

double AQ_M3_Tree_81(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[16] <= -7.99865191)
      {
         if(f[7] <= -2.19452693)
         {
            if(f[9] <= 40.09545639)
            {
               return 0.01113249;
            }
            else
            {
               return -0.00434149;
            }
         }
         else
         {
            if(f[24] <= 1.30074876)
            {
               return -0.01423369;
            }
            else
            {
               return 0.00126014;
            }
         }
      }
      else
      {
         if(f[36] <= 0.06086361)
         {
            if(f[20] <= 34.03724661)
            {
               return 0.00048440;
            }
            else
            {
               return 0.00691039;
            }
         }
         else
         {
            if(f[16] <= -5.95143805)
            {
               return 0.00897010;
            }
            else
            {
               return -0.00216583;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.85825756)
      {
         return 0.01273498;
      }
      else
      {
         if(f[19] <= 0.51049549)
         {
            if(f[35] <= 1.70605879)
            {
               return -0.01357550;
            }
            else
            {
               return -0.00016193;
            }
         }
         else
         {
            return 0.00058770;
         }
      }
   }
}

double AQ_M3_Tree_82(const double &f[])
{
   if(f[9] <= 36.93191565)
   {
      if(f[20] <= 50.14344061)
      {
         if(f[7] <= 2.06748549)
         {
            if(f[10] <= 0.66587989)
            {
               return -0.00101080;
            }
            else
            {
               return 0.00343277;
            }
         }
         else
         {
            if(f[14] <= 0.40210671)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02215363;
            }
         }
      }
      else
      {
         if(f[36] <= 0.06966474)
         {
            return -0.01287034;
         }
         else
         {
            if(f[36] <= 0.08746583)
            {
               return 0.01034171;
            }
            else
            {
               return -0.01099706;
            }
         }
      }
   }
   else
   {
      if(f[22] <= 0.67754369)
      {
         if(f[20] <= 16.13127939)
         {
            if(f[17] <= 0.01484596)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02000389;
            }
         }
         else
         {
            if(f[30] <= 0.27450131)
            {
               return 0.00732518;
            }
            else
            {
               return -0.00029875;
            }
         }
      }
      else
      {
         return 0.01540894;
      }
   }
}

double AQ_M3_Tree_83(const double &f[])
{
   if(f[13] <= 2.47021146)
   {
      if(f[13] <= 1.98824504)
      {
         if(f[12] <= 73.37257170)
         {
            if(f[13] <= -0.61679164)
            {
               return -0.00173098;
            }
            else
            {
               return 0.00149436;
            }
         }
         else
         {
            return 0.01910561;
         }
      }
      else
      {
         if(f[12] <= 43.89492134)
         {
            if(f[12] <= 32.40548730)
            {
               return -0.00638023;
            }
            else
            {
               return 0.00774138;
            }
         }
         else
         {
            if(f[34] <= 1.29724381)
            {
               return -0.01674639;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.12611933)
      {
         if(f[12] <= 55.18447813)
         {
            return -0.00406292;
         }
         else
         {
            if(f[21] <= -0.05078204)
            {
               return 0.00060995;
            }
            else
            {
               return 0.02013054;
            }
         }
      }
      else
      {
         return -0.01175697;
      }
   }
}

double AQ_M3_Tree_84(const double &f[])
{
   if(f[33] <= 1.42044042)
   {
      if(f[15] <= -0.13084840)
      {
         if(f[9] <= 21.82141254)
         {
            if(f[28] <= 2.46931992)
            {
               return 0.00470809;
            }
            else
            {
               return -0.00902481;
            }
         }
         else
         {
            if(f[12] <= 51.03305701)
            {
               return 0.00720979;
            }
            else
            {
               return -0.00246107;
            }
         }
      }
      else
      {
         if(f[36] <= 0.03791367)
         {
            if(f[8] <= 0.00000000)
            {
               return 0.00921014;
            }
            else
            {
               return -0.00116387;
            }
         }
         else
         {
            if(f[9] <= 17.93748580)
            {
               return 0.00798343;
            }
            else
            {
               return -0.00315374;
            }
         }
      }
   }
   else
   {
      if(f[14] <= 1.52155559)
      {
         if(f[32] <= -2.65817037)
         {
            return 0.00593896;
         }
         else
         {
            return -0.00379591;
         }
      }
      else
      {
         if(f[14] <= 2.05044381)
         {
            return 0.00646571;
         }
         else
         {
            return -0.00224533;
         }
      }
   }
}

double AQ_M3_Tree_85(const double &f[])
{
   if(f[13] <= -0.63214302)
   {
      if(f[13] <= -0.72026804)
      {
         if(f[9] <= 20.42581651)
         {
            if(f[13] <= -1.08302915)
            {
               return 0.00974165;
            }
            else
            {
               return -0.00695254;
            }
         }
         else
         {
            if(f[34] <= 1.60848125)
            {
               return -0.00546894;
            }
            else
            {
               return 0.00062105;
            }
         }
      }
      else
      {
         return -0.01938750;
      }
   }
   else
   {
      if(f[10] <= -1.11269069)
      {
         if(f[12] <= 19.14252246)
         {
            return -0.00610634;
         }
         else
         {
            if(f[18] <= -0.13882290)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01844204;
            }
         }
      }
      else
      {
         if(f[29] <= -1.12105106)
         {
            if(f[15] <= -0.77343915)
            {
               return 0.00779045;
            }
            else
            {
               return -0.00438796;
            }
         }
         else
         {
            if(f[21] <= -0.25182776)
            {
               return -0.01234100;
            }
            else
            {
               return 0.00018022;
            }
         }
      }
   }
}

double AQ_M3_Tree_86(const double &f[])
{
   if(f[7] <= 2.28909368)
   {
      if(f[13] <= 2.72003744)
      {
         if(f[13] <= 1.98824504)
         {
            if(f[12] <= 73.37257170)
            {
               return 0.00052424;
            }
            else
            {
               return 0.01823234;
            }
         }
         else
         {
            if(f[15] <= -1.40952124)
            {
               return 0.01223516;
            }
            else
            {
               return -0.00706530;
            }
         }
      }
      else
      {
         if(f[35] <= 1.61634215)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01581600;
         }
      }
   }
   else
   {
      if(f[17] <= -0.31123805)
      {
         return 0.00912275;
      }
      else
      {
         if(f[38] <= 0.52778512)
         {
            if(f[10] <= 0.56454225)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01539726;
            }
         }
         else
         {
            return 0.00094726;
         }
      }
   }
}

double AQ_M3_Tree_87(const double &f[])
{
   if(f[27] <= 0.67483016)
   {
      if(f[38] <= -0.88144907)
      {
         if(f[13] <= -1.96383136)
         {
            if(f[18] <= 0.16098562)
            {
               return 0.01592915;
            }
            else
            {
               return -0.00007847;
            }
         }
         else
         {
            if(f[22] <= 0.34916960)
            {
               return -0.00154679;
            }
            else
            {
               return -0.01059177;
            }
         }
      }
      else
      {
         if(f[9] <= 27.26917504)
         {
            if(f[6] <= 23.77546205)
            {
               return 0.00264383;
            }
            else
            {
               return -0.00438346;
            }
         }
         else
         {
            if(f[13] <= -1.21747420)
            {
               return -0.00241599;
            }
            else
            {
               return 0.00440137;
            }
         }
      }
   }
   else
   {
      if(f[33] <= 0.94593782)
      {
         return 0.00000000;
      }
      else
      {
         if(f[35] <= 1.23214045)
         {
            if(f[6] <= 22.85494380)
            {
               return 0.00199472;
            }
            else
            {
               return -0.01624331;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M3_Tree_88(const double &f[])
{
   if(f[0] <= 0.87950000)
   {
      if(f[27] <= 0.67948977)
      {
         if(f[7] <= -0.31317642)
         {
            if(f[7] <= -2.19452693)
            {
               return 0.00540879;
            }
            else
            {
               return -0.00287949;
            }
         }
         else
         {
            if(f[7] <= 2.28909368)
            {
               return 0.00183798;
            }
            else
            {
               return -0.00575918;
            }
         }
      }
      else
      {
         if(f[38] <= -0.72947329)
         {
            if(f[0] <= 0.79050000)
            {
               return 0.00500709;
            }
            else
            {
               return -0.00398979;
            }
         }
         else
         {
            if(f[0] <= 0.79850000)
            {
               return -0.01090977;
            }
            else
            {
               return 0.00191332;
            }
         }
      }
   }
   else
   {
      if(f[29] <= 1.36603650)
      {
         if(f[25] <= 0.90743348)
         {
            if(f[16] <= -0.66301703)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01272955;
            }
         }
         else
         {
            return -0.00897657;
         }
      }
      else
      {
         return 0.01425022;
      }
   }
}

double AQ_M3_Tree_89(const double &f[])
{
   if(f[7] <= -0.38645060)
   {
      if(f[37] <= 0.52778512)
      {
         if(f[9] <= 67.14154352)
         {
            if(f[20] <= 27.09958692)
            {
               return -0.00881264;
            }
            else
            {
               return -0.00177067;
            }
         }
         else
         {
            return 0.01240279;
         }
      }
      else
      {
         if(f[23] <= 0.98617891)
         {
            if(f[36] <= 0.05273666)
            {
               return 0.01639886;
            }
            else
            {
               return 0.00178955;
            }
         }
         else
         {
            if(f[9] <= 32.71211872)
            {
               return 0.00291963;
            }
            else
            {
               return -0.00855621;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 50.71390621)
      {
         if(f[6] <= 41.26494586)
         {
            if(f[6] <= 24.22130000)
            {
               return 0.00368486;
            }
            else
            {
               return -0.00168808;
            }
         }
         else
         {
            if(f[6] <= 49.43887376)
            {
               return 0.01333431;
            }
            else
            {
               return -0.00083371;
            }
         }
      }
      else
      {
         return -0.00850189;
      }
   }
}

double AQ_M3_Tree_90(const double &f[])
{
   if(f[7] <= -0.98046775)
   {
      if(f[37] <= 0.00000000)
      {
         if(f[10] <= -1.94414940)
         {
            if(f[6] <= 32.19974046)
            {
               return -0.00938893;
            }
            else
            {
               return 0.00912197;
            }
         }
         else
         {
            return -0.00913188;
         }
      }
      else
      {
         if(f[18] <= 0.19240144)
         {
            if(f[15] <= -1.44143705)
            {
               return -0.00213810;
            }
            else
            {
               return 0.00637674;
            }
         }
         else
         {
            if(f[38] <= 0.00000000)
            {
               return -0.01231442;
            }
            else
            {
               return 0.00087593;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[15] <= -1.40952124)
         {
            if(f[7] <= -0.12346271)
            {
               return 0.00112885;
            }
            else
            {
               return 0.01208208;
            }
         }
         else
         {
            if(f[10] <= -0.02033045)
            {
               return 0.00317960;
            }
            else
            {
               return -0.00122578;
            }
         }
      }
      else
      {
         return -0.00685249;
      }
   }
}

double AQ_M3_Tree_91(const double &f[])
{
   if(f[17] <= 0.43012960)
   {
      if(f[33] <= 1.43653133)
      {
         if(f[30] <= 0.87027865)
         {
            if(f[23] <= 1.50635068)
            {
               return 0.00169956;
            }
            else
            {
               return 0.01306452;
            }
         }
         else
         {
            if(f[27] <= 0.04975150)
            {
               return 0.00368449;
            }
            else
            {
               return -0.00779007;
            }
         }
      }
      else
      {
         if(f[26] <= 0.09687806)
         {
            return -0.00844245;
         }
         else
         {
            return -0.00129668;
         }
      }
   }
   else
   {
      if(f[9] <= 24.51833805)
      {
         if(f[9] <= 20.68936623)
         {
            if(f[31] <= 1.22034896)
            {
               return -0.00460221;
            }
            else
            {
               return 0.01097672;
            }
         }
         else
         {
            return -0.01208791;
         }
      }
      else
      {
         if(f[30] <= 1.08627819)
         {
            if(f[35] <= 1.33926866)
            {
               return 0.00149521;
            }
            else
            {
               return 0.01349530;
            }
         }
         else
         {
            return -0.00267492;
         }
      }
   }
}

double AQ_M3_Tree_92(const double &f[])
{
   if(f[0] <= 0.87950000)
   {
      if(f[17] <= -0.02797661)
      {
         if(f[23] <= 0.75497573)
         {
            if(f[37] <= 0.06540313)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01057277;
            }
         }
         else
         {
            if(f[38] <= 0.68322630)
            {
               return 0.00154856;
            }
            else
            {
               return 0.00932432;
            }
         }
      }
      else
      {
         if(f[23] <= 1.03596037)
         {
            if(f[29] <= 0.58667000)
            {
               return -0.00538657;
            }
            else
            {
               return 0.00201404;
            }
         }
         else
         {
            if(f[22] <= 0.50746495)
            {
               return -0.00694643;
            }
            else
            {
               return 0.00301534;
            }
         }
      }
   }
   else
   {
      if(f[18] <= 0.23870391)
      {
         if(f[23] <= 0.83654138)
         {
            return 0.00000000;
         }
         else
         {
            if(f[33] <= 0.82883718)
            {
               return 0.02425616;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_M3_Tree_93(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[36] <= 0.04922558)
      {
         if(f[20] <= 34.03724661)
         {
            if(f[17] <= 0.35302396)
            {
               return 0.00149694;
            }
            else
            {
               return -0.00703839;
            }
         }
         else
         {
            if(f[10] <= -0.49954353)
            {
               return 0.01276974;
            }
            else
            {
               return 0.00226787;
            }
         }
      }
      else
      {
         if(f[31] <= -0.23295689)
         {
            if(f[13] <= 1.50316729)
            {
               return 0.00051056;
            }
            else
            {
               return 0.01249868;
            }
         }
         else
         {
            if(f[23] <= 1.03596037)
            {
               return -0.00011728;
            }
            else
            {
               return -0.00549764;
            }
         }
      }
   }
   else
   {
      if(f[28] <= 2.57665350)
      {
         if(f[8] <= 0.00000000)
         {
            return 0.00259463;
         }
         else
         {
            return -0.00654361;
         }
      }
      else
      {
         if(f[14] <= -1.05104795)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01385487;
         }
      }
   }
}

double AQ_M3_Tree_94(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[20] <= 46.45401246)
      {
         if(f[12] <= 69.00191675)
         {
            if(f[16] <= 12.32636753)
            {
               return -0.00023760;
            }
            else
            {
               return 0.01030428;
            }
         }
         else
         {
            if(f[38] <= 0.47114435)
            {
               return 0.01724800;
            }
            else
            {
               return -0.00247589;
            }
         }
      }
      else
      {
         if(f[21] <= 0.34255416)
         {
            if(f[17] <= -0.56395656)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01825059;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[16] <= -3.87252934)
      {
         if(f[9] <= 37.53284713)
         {
            return -0.00355481;
         }
         else
         {
            return 0.01134615;
         }
      }
      else
      {
         if(f[12] <= 46.55897038)
         {
            return -0.01340277;
         }
         else
         {
            if(f[22] <= 0.51780708)
            {
               return -0.00553895;
            }
            else
            {
               return 0.01274031;
            }
         }
      }
   }
}

double AQ_M3_Tree_95(const double &f[])
{
   if(f[13] <= 2.68985174)
   {
      if(f[13] <= -2.72601817)
      {
         if(f[7] <= -1.88878327)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01677843;
         }
      }
      else
      {
         if(f[23] <= 0.99129899)
         {
            if(f[14] <= 1.61079459)
            {
               return 0.00018018;
            }
            else
            {
               return 0.00611092;
            }
         }
         else
         {
            if(f[18] <= 0.18685807)
            {
               return -0.00027755;
            }
            else
            {
               return -0.00547423;
            }
         }
      }
   }
   else
   {
      if(f[35] <= 1.58723817)
      {
         return -0.00072937;
      }
      else
      {
         if(f[30] <= 0.89818606)
         {
            return 0.02107256;
         }
         else
         {
            return 0.00262986;
         }
      }
   }
}

double AQ_M3_Tree_96(const double &f[])
{
   if(f[7] <= -0.98046775)
   {
      if(f[37] <= 0.00000000)
      {
         if(f[9] <= 27.68099349)
         {
            if(f[12] <= 21.17768887)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02268305;
            }
         }
         else
         {
            return -0.00443424;
         }
      }
      else
      {
         if(f[9] <= 33.76614766)
         {
            return 0.00496909;
         }
         else
         {
            if(f[36] <= 0.04806166)
            {
               return 0.00368774;
            }
            else
            {
               return -0.00703442;
            }
         }
      }
   }
   else
   {
      if(f[10] <= -1.54879528)
      {
         if(f[12] <= 54.51051860)
         {
            return 0.02021149;
         }
         else
         {
            return -0.00069331;
         }
      }
      else
      {
         if(f[10] <= -1.22026029)
         {
            if(f[13] <= -0.61679164)
            {
               return -0.01486457;
            }
            else
            {
               return 0.00185158;
            }
         }
         else
         {
            if(f[36] <= 0.05610267)
            {
               return 0.00249356;
            }
            else
            {
               return -0.00119138;
            }
         }
      }
   }
}

double AQ_M3_Tree_97(const double &f[])
{
   if(f[9] <= 27.26917504)
   {
      if(f[6] <= 24.22130000)
      {
         if(f[7] <= 0.30107217)
         {
            return -0.00183070;
         }
         else
         {
            if(f[27] <= 0.04686837)
            {
               return -0.00593736;
            }
            else
            {
               return 0.01197802;
            }
         }
      }
      else
      {
         if(f[21] <= 0.20626123)
         {
            if(f[12] <= 20.80566774)
            {
               return 0.00522245;
            }
            else
            {
               return -0.00419789;
            }
         }
         else
         {
            if(f[37] <= 0.88144907)
            {
               return -0.01267092;
            }
            else
            {
               return 0.00153291;
            }
         }
      }
   }
   else
   {
      if(f[21] <= 0.28974281)
      {
         if(f[15] <= -0.33579368)
         {
            if(f[13] <= -1.04953584)
            {
               return -0.00140260;
            }
            else
            {
               return 0.00633269;
            }
         }
         else
         {
            return -0.00139577;
         }
      }
      else
      {
         if(f[0] <= 0.74550000)
         {
            return 0.00011829;
         }
         else
         {
            return 0.01377683;
         }
      }
   }
}

double AQ_M3_Tree_98(const double &f[])
{
   if(f[7] <= 2.28909368)
   {
      if(f[16] <= 11.31588819)
      {
         if(f[18] <= -0.21222426)
         {
            if(f[16] <= 0.05254515)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00864385;
            }
         }
         else
         {
            if(f[7] <= -0.84156959)
            {
               return -0.00199598;
            }
            else
            {
               return 0.00145509;
            }
         }
      }
      else
      {
         if(f[18] <= -0.05283077)
         {
            return 0.02023598;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[30] <= 0.40469464)
      {
         return 0.00606402;
      }
      else
      {
         if(f[7] <= 2.63343620)
         {
            return -0.01901919;
         }
         else
         {
            if(f[9] <= 50.54234350)
            {
               return -0.01029789;
            }
            else
            {
               return 0.00109861;
            }
         }
      }
   }
}

double AQ_M3_Tree_99(const double &f[])
{
   if(f[13] <= 2.61565340)
   {
      if(f[23] <= 1.52100027)
      {
         if(f[13] <= -2.72601817)
         {
            if(f[9] <= 57.45244077)
            {
               return -0.01972502;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[7] <= -2.19452693)
            {
               return 0.00542304;
            }
            else
            {
               return -0.00066262;
            }
         }
      }
      else
      {
         if(f[15] <= 1.10354158)
         {
            if(f[6] <= 22.71760417)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01693062;
            }
         }
         else
         {
            if(f[19] <= 0.35686798)
            {
               return -0.01480884;
            }
            else
            {
               return 0.00487680;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 62.71715165)
      {
         if(f[7] <= 0.56377765)
         {
            return 0.00000000;
         }
         else
         {
            if(f[14] <= 1.73725208)
            {
               return 0.02481530;
            }
            else
            {
               return 0.00182291;
            }
         }
      }
      else
      {
         return -0.00786797;
      }
   }
}

double AQ_M3_Tree_100(const double &f[])
{
   if(f[23] <= 0.50258529)
   {
      if(f[34] <= 2.27330093)
      {
         if(f[24] <= 0.50760170)
         {
            return 0.00000000;
         }
         else
         {
            if(f[24] <= 1.25803838)
            {
               return -0.01843441;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         return 0.00000000;
      }
   }
   else
   {
      if(f[31] <= 2.86820322)
      {
         if(f[21] <= -0.18622735)
         {
            if(f[7] <= -1.74926293)
            {
               return 0.00495933;
            }
            else
            {
               return -0.00348910;
            }
         }
         else
         {
            if(f[19] <= -0.04689180)
            {
               return 0.00515016;
            }
            else
            {
               return 0.00059124;
            }
         }
      }
      else
      {
         if(f[22] <= 0.35665122)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01497997;
         }
      }
   }
}

double AQ_M3_Tree_101(const double &f[])
{
   if(f[34] <= 0.06230786)
   {
      if(f[12] <= 46.33575651)
      {
         if(f[12] <= 35.88645144)
         {
            if(f[26] <= 0.33930556)
            {
               return -0.00391523;
            }
            else
            {
               return 0.00857302;
            }
         }
         else
         {
            if(f[33] <= 0.60676553)
            {
               return 0.03023457;
            }
            else
            {
               return 0.00161949;
            }
         }
      }
      else
      {
         return -0.00487781;
      }
   }
   else
   {
      if(f[25] <= 0.56159672)
      {
         if(f[33] <= 0.33171434)
         {
            if(f[37] <= 0.22695468)
            {
               return -0.00844236;
            }
            else
            {
               return 0.00341134;
            }
         }
         else
         {
            return 0.00563650;
         }
      }
      else
      {
         if(f[23] <= 1.65480368)
         {
            if(f[20] <= 50.14344061)
            {
               return -0.00052031;
            }
            else
            {
               return -0.00554795;
            }
         }
         else
         {
            if(f[19] <= 0.17491551)
            {
               return 0.01645378;
            }
            else
            {
               return -0.00098631;
            }
         }
      }
   }
}

double AQ_M3_Tree_102(const double &f[])
{
   if(f[12] <= 69.00191675)
   {
      if(f[33] <= 1.43653133)
      {
         if(f[33] <= 0.02253351)
         {
            if(f[6] <= 24.22130000)
            {
               return 0.00061219;
            }
            else
            {
               return -0.01833285;
            }
         }
         else
         {
            if(f[6] <= 30.28676004)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00393992;
            }
         }
      }
      else
      {
         if(f[36] <= 0.06213041)
         {
            if(f[23] <= 0.94857462)
            {
               return 0.00486219;
            }
            else
            {
               return -0.00226363;
            }
         }
         else
         {
            if(f[34] <= 2.58373741)
            {
               return -0.00751186;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.93147456)
      {
         if(f[13] <= -2.45154476)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02050963;
         }
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_M3_Tree_103(const double &f[])
{
   if(f[18] <= 0.14557932)
   {
      if(f[22] <= 0.31110474)
      {
         if(f[10] <= 0.07515252)
         {
            if(f[23] <= 0.81419176)
            {
               return -0.00034388;
            }
            else
            {
               return 0.00705234;
            }
         }
         else
         {
            return -0.00016250;
         }
      }
      else
      {
         if(f[31] <= 1.41013262)
         {
            if(f[33] <= 0.37249445)
            {
               return -0.00933824;
            }
            else
            {
               return -0.00136926;
            }
         }
         else
         {
            return 0.00717218;
         }
      }
   }
   else
   {
      if(f[23] <= 1.15582990)
      {
         if(f[22] <= 0.28340332)
         {
            if(f[10] <= 0.69558161)
            {
               return -0.00604617;
            }
            else
            {
               return 0.00576969;
            }
         }
         else
         {
            if(f[12] <= 47.50462952)
            {
               return 0.00155273;
            }
            else
            {
               return 0.01337169;
            }
         }
      }
      else
      {
         if(f[21] <= 0.45325418)
         {
            return -0.01152130;
         }
         else
         {
            return 0.00228094;
         }
      }
   }
}

double AQ_M3_Tree_104(const double &f[])
{
   if(f[13] <= -2.72601817)
   {
      if(f[10] <= -1.98572393)
      {
         return 0.00000000;
      }
      else
      {
         return -0.01915751;
      }
   }
   else
   {
      if(f[23] <= 0.49307426)
      {
         if(f[10] <= 0.34975637)
         {
            if(f[9] <= 31.87870031)
            {
               return -0.01950368;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[18] <= 0.05006879)
            {
               return 0.01106062;
            }
            else
            {
               return -0.00348056;
            }
         }
      }
      else
      {
         if(f[34] <= 0.06230786)
         {
            if(f[12] <= 43.13305973)
            {
               return 0.00891808;
            }
            else
            {
               return -0.00532672;
            }
         }
         else
         {
            if(f[10] <= 1.47810289)
            {
               return 0.00084726;
            }
            else
            {
               return -0.00301086;
            }
         }
      }
   }
}

double AQ_M3_Tree_105(const double &f[])
{
   if(f[12] <= 15.45262406)
   {
      if(f[10] <= 0.12874802)
      {
         if(f[24] <= 1.10986141)
         {
            return 0.00351199;
         }
         else
         {
            return 0.02357437;
         }
      }
      else
      {
         if(f[6] <= 25.25636157)
         {
            return 0.00767674;
         }
         else
         {
            return -0.00603495;
         }
      }
   }
   else
   {
      if(f[25] <= 0.76944739)
      {
         if(f[32] <= 2.64998544)
         {
            if(f[36] <= 0.02420366)
            {
               return 0.01057787;
            }
            else
            {
               return 0.00132649;
            }
         }
         else
         {
            if(f[9] <= 36.53388464)
            {
               return -0.01170476;
            }
            else
            {
               return 0.00019071;
            }
         }
      }
      else
      {
         if(f[17] <= 0.69325539)
         {
            if(f[18] <= 0.12355941)
            {
               return -0.00076495;
            }
            else
            {
               return -0.00489404;
            }
         }
         else
         {
            if(f[6] <= 31.80255447)
            {
               return 0.01692658;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M3_Tree_106(const double &f[])
{
   if(f[12] <= 32.64842643)
   {
      if(f[31] <= 1.47760511)
      {
         if(f[10] <= -0.00825232)
         {
            if(f[36] <= 0.08292120)
            {
               return 0.00232720;
            }
            else
            {
               return -0.00687965;
            }
         }
         else
         {
            if(f[17] <= 0.18819606)
            {
               return -0.00158584;
            }
            else
            {
               return -0.01062015;
            }
         }
      }
      else
      {
         if(f[31] <= 1.82551850)
         {
            return 0.00982218;
         }
         else
         {
            if(f[36] <= 0.06242128)
            {
               return 0.00523170;
            }
            else
            {
               return -0.00837122;
            }
         }
      }
   }
   else
   {
      if(f[38] <= -0.09796466)
      {
         return -0.00060422;
      }
      else
      {
         if(f[21] <= -0.04125317)
         {
            if(f[25] <= 0.45879440)
            {
               return 0.01420713;
            }
            else
            {
               return -0.00334737;
            }
         }
         else
         {
            if(f[20] <= 47.81948743)
            {
               return 0.00854299;
            }
            else
            {
               return -0.00714771;
            }
         }
      }
   }
}

double AQ_M3_Tree_107(const double &f[])
{
   if(f[12] <= 15.45262406)
   {
      if(f[17] <= 0.31501619)
      {
         if(f[34] <= 0.73175519)
         {
            if(f[33] <= 0.70772134)
            {
               return 0.00770452;
            }
            else
            {
               return -0.00902016;
            }
         }
         else
         {
            return 0.02210244;
         }
      }
      else
      {
         return -0.00330067;
      }
   }
   else
   {
      if(f[12] <= 35.14599313)
      {
         if(f[13] <= -1.31502192)
         {
            if(f[24] <= 1.02532722)
            {
               return -0.01796418;
            }
            else
            {
               return -0.00244377;
            }
         }
         else
         {
            if(f[17] <= 0.17207639)
            {
               return 0.00054249;
            }
            else
            {
               return -0.00374783;
            }
         }
      }
      else
      {
         if(f[14] <= 0.25589558)
         {
            if(f[12] <= 51.03305701)
            {
               return 0.00253539;
            }
            else
            {
               return -0.00658286;
            }
         }
         else
         {
            if(f[18] <= 0.14557932)
            {
               return 0.00632767;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M3_Tree_108(const double &f[])
{
   if(f[9] <= 23.62215564)
   {
      if(f[13] <= -1.08302915)
      {
         if(f[13] <= -2.50008689)
         {
            return -0.01298832;
         }
         else
         {
            if(f[32] <= 1.88973163)
            {
               return 0.01098183;
            }
            else
            {
               return -0.00421287;
            }
         }
      }
      else
      {
         return -0.00467213;
      }
   }
   else
   {
      if(f[13] <= -0.63214302)
      {
         if(f[12] <= 23.88230801)
         {
            if(f[9] <= 28.42495329)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01660338;
            }
         }
         else
         {
            if(f[12] <= 25.74949680)
            {
               return 0.01416167;
            }
            else
            {
               return -0.00187674;
            }
         }
      }
      else
      {
         if(f[27] <= 0.42164775)
         {
            if(f[30] <= 0.41284909)
            {
               return 0.00828305;
            }
            else
            {
               return 0.00198510;
            }
         }
         else
         {
            if(f[26] <= 0.22474914)
            {
               return 0.00182878;
            }
            else
            {
               return -0.00804786;
            }
         }
      }
   }
}

double AQ_M3_Tree_109(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[16] <= 5.34880994)
      {
         if(f[10] <= 1.11516641)
         {
            if(f[13] <= -0.41739710)
            {
               return -0.00157062;
            }
            else
            {
               return 0.00386652;
            }
         }
         else
         {
            return -0.00927395;
         }
      }
      else
      {
         if(f[36] <= 0.06152156)
         {
            if(f[7] <= 2.20564594)
            {
               return 0.00635050;
            }
            else
            {
               return -0.01277120;
            }
         }
         else
         {
            if(f[9] <= 40.09545639)
            {
               return -0.01954974;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.71749960)
      {
         return 0.01554631;
      }
      else
      {
         if(f[9] <= 21.18067481)
         {
            if(f[13] <= 1.07400489)
            {
               return 0.00961951;
            }
            else
            {
               return -0.00718612;
            }
         }
         else
         {
            if(f[6] <= 46.65419617)
            {
               return 0.00416853;
            }
            else
            {
               return -0.00318109;
            }
         }
      }
   }
}

double AQ_PredictModel_3(const double &f[])
{
   double raw = AQ_AI_RAW_BIAS_3;
   raw += AQ_M3_Tree_0(f);
   raw += AQ_M3_Tree_1(f);
   raw += AQ_M3_Tree_2(f);
   raw += AQ_M3_Tree_3(f);
   raw += AQ_M3_Tree_4(f);
   raw += AQ_M3_Tree_5(f);
   raw += AQ_M3_Tree_6(f);
   raw += AQ_M3_Tree_7(f);
   raw += AQ_M3_Tree_8(f);
   raw += AQ_M3_Tree_9(f);
   raw += AQ_M3_Tree_10(f);
   raw += AQ_M3_Tree_11(f);
   raw += AQ_M3_Tree_12(f);
   raw += AQ_M3_Tree_13(f);
   raw += AQ_M3_Tree_14(f);
   raw += AQ_M3_Tree_15(f);
   raw += AQ_M3_Tree_16(f);
   raw += AQ_M3_Tree_17(f);
   raw += AQ_M3_Tree_18(f);
   raw += AQ_M3_Tree_19(f);
   raw += AQ_M3_Tree_20(f);
   raw += AQ_M3_Tree_21(f);
   raw += AQ_M3_Tree_22(f);
   raw += AQ_M3_Tree_23(f);
   raw += AQ_M3_Tree_24(f);
   raw += AQ_M3_Tree_25(f);
   raw += AQ_M3_Tree_26(f);
   raw += AQ_M3_Tree_27(f);
   raw += AQ_M3_Tree_28(f);
   raw += AQ_M3_Tree_29(f);
   raw += AQ_M3_Tree_30(f);
   raw += AQ_M3_Tree_31(f);
   raw += AQ_M3_Tree_32(f);
   raw += AQ_M3_Tree_33(f);
   raw += AQ_M3_Tree_34(f);
   raw += AQ_M3_Tree_35(f);
   raw += AQ_M3_Tree_36(f);
   raw += AQ_M3_Tree_37(f);
   raw += AQ_M3_Tree_38(f);
   raw += AQ_M3_Tree_39(f);
   raw += AQ_M3_Tree_40(f);
   raw += AQ_M3_Tree_41(f);
   raw += AQ_M3_Tree_42(f);
   raw += AQ_M3_Tree_43(f);
   raw += AQ_M3_Tree_44(f);
   raw += AQ_M3_Tree_45(f);
   raw += AQ_M3_Tree_46(f);
   raw += AQ_M3_Tree_47(f);
   raw += AQ_M3_Tree_48(f);
   raw += AQ_M3_Tree_49(f);
   raw += AQ_M3_Tree_50(f);
   raw += AQ_M3_Tree_51(f);
   raw += AQ_M3_Tree_52(f);
   raw += AQ_M3_Tree_53(f);
   raw += AQ_M3_Tree_54(f);
   raw += AQ_M3_Tree_55(f);
   raw += AQ_M3_Tree_56(f);
   raw += AQ_M3_Tree_57(f);
   raw += AQ_M3_Tree_58(f);
   raw += AQ_M3_Tree_59(f);
   raw += AQ_M3_Tree_60(f);
   raw += AQ_M3_Tree_61(f);
   raw += AQ_M3_Tree_62(f);
   raw += AQ_M3_Tree_63(f);
   raw += AQ_M3_Tree_64(f);
   raw += AQ_M3_Tree_65(f);
   raw += AQ_M3_Tree_66(f);
   raw += AQ_M3_Tree_67(f);
   raw += AQ_M3_Tree_68(f);
   raw += AQ_M3_Tree_69(f);
   raw += AQ_M3_Tree_70(f);
   raw += AQ_M3_Tree_71(f);
   raw += AQ_M3_Tree_72(f);
   raw += AQ_M3_Tree_73(f);
   raw += AQ_M3_Tree_74(f);
   raw += AQ_M3_Tree_75(f);
   raw += AQ_M3_Tree_76(f);
   raw += AQ_M3_Tree_77(f);
   raw += AQ_M3_Tree_78(f);
   raw += AQ_M3_Tree_79(f);
   raw += AQ_M3_Tree_80(f);
   raw += AQ_M3_Tree_81(f);
   raw += AQ_M3_Tree_82(f);
   raw += AQ_M3_Tree_83(f);
   raw += AQ_M3_Tree_84(f);
   raw += AQ_M3_Tree_85(f);
   raw += AQ_M3_Tree_86(f);
   raw += AQ_M3_Tree_87(f);
   raw += AQ_M3_Tree_88(f);
   raw += AQ_M3_Tree_89(f);
   raw += AQ_M3_Tree_90(f);
   raw += AQ_M3_Tree_91(f);
   raw += AQ_M3_Tree_92(f);
   raw += AQ_M3_Tree_93(f);
   raw += AQ_M3_Tree_94(f);
   raw += AQ_M3_Tree_95(f);
   raw += AQ_M3_Tree_96(f);
   raw += AQ_M3_Tree_97(f);
   raw += AQ_M3_Tree_98(f);
   raw += AQ_M3_Tree_99(f);
   raw += AQ_M3_Tree_100(f);
   raw += AQ_M3_Tree_101(f);
   raw += AQ_M3_Tree_102(f);
   raw += AQ_M3_Tree_103(f);
   raw += AQ_M3_Tree_104(f);
   raw += AQ_M3_Tree_105(f);
   raw += AQ_M3_Tree_106(f);
   raw += AQ_M3_Tree_107(f);
   raw += AQ_M3_Tree_108(f);
   raw += AQ_M3_Tree_109(f);
   if(raw > 30.0) raw = 30.0;
   if(raw < -30.0) raw = -30.0;
   return 1.0 / (1.0 + MathExp(-raw));
}

double AQ_M4_Tree_0(const double &f[])
{
   if(f[11] <= 0.00000000)
   {
      if(f[15] <= -2.45853768)
      {
         return -0.41620398;
      }
      else
      {
         if(f[12] <= 71.58767835)
         {
            if(f[9] <= 17.34849448)
            {
               return -0.39721524;
            }
            else
            {
               return -0.40804131;
            }
         }
         else
         {
            return -0.38359298;
         }
      }
   }
   else
   {
      if(f[9] <= 37.53284713)
      {
         if(f[10] <= 1.16658667)
         {
            if(f[12] <= 43.13305973)
            {
               return -0.40477513;
            }
            else
            {
               return -0.41860745;
            }
         }
         else
         {
            if(f[12] <= 23.57803944)
            {
               return -0.41291474;
            }
            else
            {
               return -0.39437294;
            }
         }
      }
      else
      {
         if(f[37] <= -0.68322630)
         {
            if(f[36] <= 0.05488905)
            {
               return -0.37793699;
            }
            else
            {
               return -0.40478414;
            }
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return -0.39664080;
            }
            else
            {
               return -0.40988196;
            }
         }
      }
   }
}

double AQ_M4_Tree_1(const double &f[])
{
   if(f[7] <= -0.32328881)
   {
      if(f[37] <= 0.47114435)
      {
         if(f[33] <= 4.57527374)
         {
            if(f[9] <= 67.77710891)
            {
               return -0.00627221;
            }
            else
            {
               return 0.01102050;
            }
         }
         else
         {
            return -0.01712064;
         }
      }
      else
      {
         if(f[23] <= 0.99432556)
         {
            if(f[12] <= 20.30945485)
            {
               return -0.00716125;
            }
            else
            {
               return 0.01047589;
            }
         }
         else
         {
            return -0.00412936;
         }
      }
   }
   else
   {
      if(f[12] <= 34.12907565)
      {
         if(f[9] <= 26.53925138)
         {
            if(f[9] <= 21.18067481)
            {
               return 0.00292312;
            }
            else
            {
               return -0.00787695;
            }
         }
         else
         {
            return 0.00445708;
         }
      }
      else
      {
         if(f[38] <= -0.58216583)
         {
            return 0.00144109;
         }
         else
         {
            if(f[6] <= 34.83170533)
            {
               return 0.00567582;
            }
            else
            {
               return 0.01641985;
            }
         }
      }
   }
}

double AQ_M4_Tree_2(const double &f[])
{
   if(f[10] <= 0.67696049)
   {
      if(f[36] <= 0.08390645)
      {
         if(f[37] <= -0.06540313)
         {
            if(f[22] <= 0.18414954)
            {
               return 0.00076489;
            }
            else
            {
               return -0.00673317;
            }
         }
         else
         {
            if(f[10] <= 0.07515252)
            {
               return 0.00328809;
            }
            else
            {
               return -0.00416564;
            }
         }
      }
      else
      {
         if(f[10] <= 0.33439146)
         {
            return -0.01077015;
         }
         else
         {
            return 0.00534286;
         }
      }
   }
   else
   {
      if(f[37] <= -0.52778512)
      {
         if(f[12] <= 32.40548730)
         {
            if(f[15] <= -0.87962795)
            {
               return 0.01781004;
            }
            else
            {
               return -0.00224878;
            }
         }
         else
         {
            if(f[31] <= -0.37695781)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02066066;
            }
         }
      }
      else
      {
         if(f[34] <= 0.16527702)
         {
            return 0.00896454;
         }
         else
         {
            return 0.00048650;
         }
      }
   }
}

double AQ_M4_Tree_3(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[33] <= 1.82133101)
      {
         if(f[16] <= 5.85522241)
         {
            if(f[10] <= 1.41183723)
            {
               return -0.00048936;
            }
            else
            {
               return -0.02046283;
            }
         }
         else
         {
            return -0.01414928;
         }
      }
      else
      {
         if(f[12] <= 45.77082913)
         {
            return -0.01111702;
         }
         else
         {
            if(f[12] <= 55.49586373)
            {
               return 0.00933256;
            }
            else
            {
               return -0.00874699;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 24.10713981)
      {
         if(f[18] <= 0.00974669)
         {
            return 0.00448438;
         }
         else
         {
            if(f[32] <= 1.19203607)
            {
               return -0.01670543;
            }
            else
            {
               return -0.00000279;
            }
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            return 0.01708343;
         }
         else
         {
            if(f[13] <= 0.75479854)
            {
               return 0.02366856;
            }
            else
            {
               return 0.00404531;
            }
         }
      }
   }
}

double AQ_M4_Tree_4(const double &f[])
{
   if(f[7] <= -0.39896918)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[9] <= 22.70727447)
         {
            if(f[9] <= 18.39029615)
            {
               return 0.00521636;
            }
            else
            {
               return -0.01508813;
            }
         }
         else
         {
            if(f[9] <= 27.41548411)
            {
               return 0.00816101;
            }
            else
            {
               return -0.00191527;
            }
         }
      }
      else
      {
         return -0.01129494;
      }
   }
   else
   {
      if(f[9] <= 36.53388464)
      {
         if(f[10] <= 1.14705826)
         {
            if(f[32] <= 0.52853369)
            {
               return 0.00270964;
            }
            else
            {
               return -0.00351743;
            }
         }
         else
         {
            if(f[15] <= 0.98464178)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01490239;
            }
         }
      }
      else
      {
         if(f[7] <= 2.28909368)
         {
            if(f[21] <= -0.06161102)
            {
               return 0.00110641;
            }
            else
            {
               return 0.01257488;
            }
         }
         else
         {
            return -0.00161105;
         }
      }
   }
}

double AQ_M4_Tree_5(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 30.93211161)
      {
         if(f[36] <= 0.08340159)
         {
            return -0.00377585;
         }
         else
         {
            return -0.01182382;
         }
      }
      else
      {
         if(f[6] <= 56.50780947)
         {
            if(f[13] <= 0.02500466)
            {
               return -0.00058321;
            }
            else
            {
               return 0.01023609;
            }
         }
         else
         {
            return -0.01206543;
         }
      }
   }
   else
   {
      if(f[13] <= 2.54694119)
      {
         if(f[13] <= 1.36338339)
         {
            if(f[36] <= 0.03296328)
            {
               return 0.01665244;
            }
            else
            {
               return 0.00605210;
            }
         }
         else
         {
            if(f[10] <= 0.44344065)
            {
               return -0.00967647;
            }
            else
            {
               return 0.00363832;
            }
         }
      }
      else
      {
         if(f[10] <= 1.90545989)
         {
            return 0.03002258;
         }
         else
         {
            if(f[12] <= 64.99163512)
            {
               return -0.01482854;
            }
            else
            {
               return 0.01104563;
            }
         }
      }
   }
}

double AQ_M4_Tree_6(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[6] <= 24.22130000)
         {
            return 0.01306397;
         }
         else
         {
            if(f[36] <= 0.07669027)
            {
               return 0.00099393;
            }
            else
            {
               return -0.02143078;
            }
         }
      }
      else
      {
         if(f[12] <= 32.57943041)
         {
            if(f[14] <= 0.36744022)
            {
               return -0.00314891;
            }
            else
            {
               return -0.01107865;
            }
         }
         else
         {
            if(f[16] <= -7.99865191)
            {
               return -0.01107552;
            }
            else
            {
               return 0.00066456;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[18] <= -0.12568458)
         {
            return 0.00724949;
         }
         else
         {
            if(f[13] <= 1.07400489)
            {
               return 0.00526766;
            }
            else
            {
               return -0.01372180;
            }
         }
      }
      else
      {
         if(f[24] <= 0.92590603)
         {
            return 0.01429042;
         }
         else
         {
            return 0.00475746;
         }
      }
   }
}

double AQ_M4_Tree_7(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 40.92635823)
      {
         return -0.00415463;
      }
      else
      {
         if(f[13] <= -2.45154476)
         {
            if(f[12] <= 55.18447813)
            {
               return 0.00855899;
            }
            else
            {
               return -0.01266973;
            }
         }
         else
         {
            if(f[20] <= 25.81689101)
            {
               return 0.01194619;
            }
            else
            {
               return 0.00047380;
            }
         }
      }
   }
   else
   {
      if(f[16] <= 3.85575235)
      {
         if(f[12] <= 49.29462752)
         {
            if(f[24] <= 1.02532722)
            {
               return 0.00953897;
            }
            else
            {
               return -0.00022060;
            }
         }
         else
         {
            if(f[13] <= 2.39870471)
            {
               return -0.00959465;
            }
            else
            {
               return 0.01009624;
            }
         }
      }
      else
      {
         if(f[10] <= 1.96170853)
         {
            if(f[12] <= 42.49892218)
            {
               return 0.00899699;
            }
            else
            {
               return 0.02789749;
            }
         }
         else
         {
            return 0.00194609;
         }
      }
   }
}

double AQ_M4_Tree_8(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[22] <= 0.18960458)
      {
         if(f[7] <= -0.76858908)
         {
            if(f[33] <= 1.75215348)
            {
               return -0.00086828;
            }
            else
            {
               return -0.01318496;
            }
         }
         else
         {
            if(f[16] <= -0.19818693)
            {
               return 0.00986552;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[23] <= 0.75842673)
         {
            return -0.01212785;
         }
         else
         {
            if(f[9] <= 58.35223853)
            {
               return -0.00469200;
            }
            else
            {
               return 0.00597377;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         return -0.00558002;
      }
      else
      {
         if(f[10] <= 2.02769260)
         {
            if(f[13] <= 2.57924081)
            {
               return 0.00736918;
            }
            else
            {
               return 0.02872031;
            }
         }
         else
         {
            if(f[13] <= 1.58423231)
            {
               return 0.01233688;
            }
            else
            {
               return -0.00460364;
            }
         }
      }
   }
}

double AQ_M4_Tree_9(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[7] <= -0.32328881)
      {
         if(f[37] <= -0.72947329)
         {
            return -0.01490025;
         }
         else
         {
            return -0.00335753;
         }
      }
      else
      {
         if(f[36] <= 0.06187162)
         {
            if(f[10] <= -0.18288994)
            {
               return 0.00994354;
            }
            else
            {
               return -0.00123432;
            }
         }
         else
         {
            if(f[16] <= 5.85522241)
            {
               return -0.00173029;
            }
            else
            {
               return -0.01618056;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.44344065)
      {
         if(f[13] <= 1.36338339)
         {
            return 0.00555072;
         }
         else
         {
            return -0.00967900;
         }
      }
      else
      {
         if(f[37] <= -0.47114435)
         {
            if(f[10] <= 1.99173423)
            {
               return 0.01951983;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[33] <= 0.51217878)
            {
               return 0.01087759;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M4_Tree_10(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[33] <= 1.82133101)
      {
         if(f[33] <= 0.85457718)
         {
            if(f[32] <= 1.85896303)
            {
               return -0.00137899;
            }
            else
            {
               return -0.01106539;
            }
         }
         else
         {
            return 0.00430728;
         }
      }
      else
      {
         if(f[7] <= -0.16679780)
         {
            return -0.01211056;
         }
         else
         {
            return -0.00246093;
         }
      }
   }
   else
   {
      if(f[37] <= -0.47114435)
      {
         if(f[16] <= 3.02829071)
         {
            if(f[15] <= -0.96073301)
            {
               return 0.01512159;
            }
            else
            {
               return -0.00147713;
            }
         }
         else
         {
            if(f[7] <= 2.28909368)
            {
               return 0.02194188;
            }
            else
            {
               return -0.00282481;
            }
         }
      }
      else
      {
         if(f[16] <= -4.71497868)
         {
            return -0.01063338;
         }
         else
         {
            if(f[18] <= 0.00974669)
            {
               return 0.00695262;
            }
            else
            {
               return -0.00052794;
            }
         }
      }
   }
}

double AQ_M4_Tree_11(const double &f[])
{
   if(f[5] <= -0.00000000)
   {
      if(f[18] <= 0.11666222)
      {
         if(f[21] <= -0.18622735)
         {
            if(f[29] <= -1.06252712)
            {
               return -0.00109094;
            }
            else
            {
               return -0.01151402;
            }
         }
         else
         {
            if(f[24] <= 1.04630311)
            {
               return -0.00155401;
            }
            else
            {
               return 0.00775695;
            }
         }
      }
      else
      {
         if(f[34] <= 0.06230786)
         {
            return 0.00714827;
         }
         else
         {
            return -0.00831082;
         }
      }
   }
   else
   {
      if(f[20] <= 49.12487442)
      {
         if(f[36] <= 0.05488905)
         {
            if(f[18] <= 0.26403199)
            {
               return 0.00822411;
            }
            else
            {
               return -0.00536576;
            }
         }
         else
         {
            if(f[9] <= 16.13548509)
            {
               return 0.01632537;
            }
            else
            {
               return -0.00172911;
            }
         }
      }
      else
      {
         if(f[22] <= 0.67754369)
         {
            return -0.01385146;
         }
         else
         {
            return 0.00113489;
         }
      }
   }
}

double AQ_M4_Tree_12(const double &f[])
{
   if(f[7] <= -0.31317642)
   {
      if(f[33] <= 1.75215348)
      {
         if(f[33] <= 0.42089974)
         {
            if(f[9] <= 18.16344606)
            {
               return 0.01059495;
            }
            else
            {
               return -0.00753758;
            }
         }
         else
         {
            if(f[9] <= 22.70727447)
            {
               return -0.00780584;
            }
            else
            {
               return 0.00469638;
            }
         }
      }
      else
      {
         return -0.00961276;
      }
   }
   else
   {
      if(f[36] <= 0.05610267)
      {
         if(f[9] <= 16.73836957)
         {
            return -0.00674094;
         }
         else
         {
            if(f[27] <= 0.29299035)
            {
               return 0.00902226;
            }
            else
            {
               return 0.00171949;
            }
         }
      }
      else
      {
         if(f[6] <= 24.71358831)
         {
            if(f[10] <= -0.77369337)
            {
               return -0.01060216;
            }
            else
            {
               return 0.00626028;
            }
         }
         else
         {
            if(f[12] <= 19.14252246)
            {
               return -0.01521722;
            }
            else
            {
               return -0.00240573;
            }
         }
      }
   }
}

double AQ_M4_Tree_13(const double &f[])
{
   if(f[7] <= 0.70540953)
   {
      if(f[33] <= 1.75215348)
      {
         if(f[12] <= 64.07065243)
         {
            if(f[17] <= -0.02797661)
            {
               return 0.00219827;
            }
            else
            {
               return -0.00297842;
            }
         }
         else
         {
            return 0.01195717;
         }
      }
      else
      {
         if(f[10] <= 1.14705826)
         {
            if(f[23] <= 0.57709382)
            {
               return -0.02500339;
            }
            else
            {
               return -0.00675655;
            }
         }
         else
         {
            if(f[6] <= 38.46161287)
            {
               return 0.01462331;
            }
            else
            {
               return -0.00790598;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 40.54711289)
      {
         if(f[20] <= 38.84498066)
         {
            return 0.00335501;
         }
         else
         {
            if(f[17] <= 0.43012960)
            {
               return -0.01337568;
            }
            else
            {
               return 0.00440337;
            }
         }
      }
      else
      {
         if(f[7] <= 2.20564594)
         {
            return 0.01756552;
         }
         else
         {
            return -0.00417106;
         }
      }
   }
}

double AQ_M4_Tree_14(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[37] <= -0.77259657)
      {
         if(f[7] <= -0.32328881)
         {
            if(f[6] <= 21.56011137)
            {
               return 0.00075609;
            }
            else
            {
               return -0.01911138;
            }
         }
         else
         {
            if(f[19] <= 0.27554207)
            {
               return 0.00251961;
            }
            else
            {
               return -0.01668996;
            }
         }
      }
      else
      {
         if(f[36] <= 0.09005822)
         {
            if(f[28] <= 1.93217761)
            {
               return -0.00691264;
            }
            else
            {
               return 0.00060941;
            }
         }
         else
         {
            return -0.00654405;
         }
      }
   }
   else
   {
      if(f[13] <= 0.81573189)
      {
         return 0.01611252;
      }
      else
      {
         if(f[7] <= 0.68360494)
         {
            if(f[20] <= 17.33981773)
            {
               return 0.01066085;
            }
            else
            {
               return -0.00149573;
            }
         }
         else
         {
            if(f[20] <= 54.41718960)
            {
               return 0.00877399;
            }
            else
            {
               return -0.01255060;
            }
         }
      }
   }
}

double AQ_M4_Tree_15(const double &f[])
{
   if(f[16] <= -0.49097409)
   {
      if(f[9] <= 21.82141254)
      {
         if(f[25] <= 0.54735451)
         {
            return 0.00115653;
         }
         else
         {
            if(f[24] <= 1.19752948)
            {
               return -0.01564417;
            }
            else
            {
               return -0.00208064;
            }
         }
      }
      else
      {
         if(f[16] <= -7.99865191)
         {
            if(f[37] <= 0.41248606)
            {
               return -0.01300106;
            }
            else
            {
               return 0.00009563;
            }
         }
         else
         {
            if(f[10] <= 0.69558161)
            {
               return -0.00131089;
            }
            else
            {
               return 0.00530552;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 50.71390621)
      {
         if(f[36] <= 0.05933649)
         {
            if(f[16] <= 5.42924001)
            {
               return 0.00213843;
            }
            else
            {
               return 0.01254211;
            }
         }
         else
         {
            if(f[6] <= 25.35939773)
            {
               return 0.00412550;
            }
            else
            {
               return -0.00512914;
            }
         }
      }
      else
      {
         return -0.01156733;
      }
   }
}

double AQ_M4_Tree_16(const double &f[])
{
   if(f[7] <= -0.32328881)
   {
      if(f[33] <= 4.04214774)
      {
         if(f[23] <= 0.72950038)
         {
            return -0.00946099;
         }
         else
         {
            if(f[23] <= 0.98617891)
            {
               return 0.00470396;
            }
            else
            {
               return -0.00329759;
            }
         }
      }
      else
      {
         return -0.01221090;
      }
   }
   else
   {
      if(f[6] <= 41.26494586)
      {
         if(f[6] <= 25.56850971)
         {
            if(f[10] <= 0.33439146)
            {
               return -0.00049754;
            }
            else
            {
               return 0.00870299;
            }
         }
         else
         {
            if(f[36] <= 0.05430303)
            {
               return 0.00200012;
            }
            else
            {
               return -0.00632083;
            }
         }
      }
      else
      {
         if(f[7] <= 2.06748549)
         {
            if(f[7] <= 0.75422439)
            {
               return 0.00073837;
            }
            else
            {
               return 0.01977957;
            }
         }
         else
         {
            if(f[15] <= 1.03571073)
            {
               return 0.01627973;
            }
            else
            {
               return -0.00518924;
            }
         }
      }
   }
}

double AQ_M4_Tree_17(const double &f[])
{
   if(f[7] <= -0.32328881)
   {
      if(f[33] <= 4.04214774)
      {
         if(f[7] <= -2.19452693)
         {
            if(f[33] <= 0.91680053)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01553452;
            }
         }
         else
         {
            if(f[6] <= 42.54072322)
            {
               return -0.00020496;
            }
            else
            {
               return -0.01180108;
            }
         }
      }
      else
      {
         if(f[9] <= 37.30388357)
         {
            return -0.01725498;
         }
         else
         {
            return -0.00279577;
         }
      }
   }
   else
   {
      if(f[20] <= 50.71390621)
      {
         if(f[15] <= -1.56423328)
         {
            if(f[7] <= -0.15179507)
            {
               return -0.00678280;
            }
            else
            {
               return 0.01592451;
            }
         }
         else
         {
            if(f[12] <= 58.40211107)
            {
               return 0.00058234;
            }
            else
            {
               return 0.00961125;
            }
         }
      }
      else
      {
         if(f[12] <= 44.09509290)
         {
            return -0.01368365;
         }
         else
         {
            return 0.00234602;
         }
      }
   }
}

double AQ_M4_Tree_18(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[7] <= -0.32328881)
      {
         if(f[24] <= 0.98002409)
         {
            return -0.00950069;
         }
         else
         {
            if(f[28] <= 2.25748724)
            {
               return -0.00703754;
            }
            else
            {
               return 0.00159634;
            }
         }
      }
      else
      {
         if(f[16] <= 6.96226126)
         {
            if(f[24] <= 1.49174718)
            {
               return 0.00011563;
            }
            else
            {
               return 0.00817539;
            }
         }
         else
         {
            if(f[6] <= 40.32170973)
            {
               return -0.01713229;
            }
            else
            {
               return 0.00002376;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.81573189)
      {
         return 0.01691809;
      }
      else
      {
         if(f[7] <= 0.68360494)
         {
            if(f[38] <= 0.91037614)
            {
               return 0.00186309;
            }
            else
            {
               return -0.01192558;
            }
         }
         else
         {
            if(f[36] <= 0.05610267)
            {
               return 0.01167787;
            }
            else
            {
               return -0.00086631;
            }
         }
      }
   }
}

double AQ_M4_Tree_19(const double &f[])
{
   if(f[7] <= 0.70540953)
   {
      if(f[12] <= 24.33357685)
      {
         if(f[6] <= 25.88464622)
         {
            return 0.00007874;
         }
         else
         {
            return -0.00753905;
         }
      }
      else
      {
         if(f[23] <= 1.11458426)
         {
            if(f[16] <= -7.99865191)
            {
               return -0.00503458;
            }
            else
            {
               return 0.00329921;
            }
         }
         else
         {
            if(f[17] <= 0.24281775)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01350620;
            }
         }
      }
   }
   else
   {
      if(f[11] <= 0.00000000)
      {
         if(f[6] <= 41.26494586)
         {
            if(f[20] <= 24.31909384)
            {
               return 0.00351536;
            }
            else
            {
               return -0.01043945;
            }
         }
         else
         {
            return 0.00828800;
         }
      }
      else
      {
         if(f[36] <= 0.05610267)
         {
            if(f[7] <= 2.04079135)
            {
               return 0.01409056;
            }
            else
            {
               return 0.00019418;
            }
         }
         else
         {
            return 0.00054746;
         }
      }
   }
}

double AQ_M4_Tree_20(const double &f[])
{
   if(f[7] <= 0.64500792)
   {
      if(f[6] <= 42.54072322)
      {
         if(f[9] <= 23.51047300)
         {
            return -0.00396917;
         }
         else
         {
            if(f[34] <= 0.38718838)
            {
               return -0.00271131;
            }
            else
            {
               return 0.00382264;
            }
         }
      }
      else
      {
         if(f[7] <= -2.19452693)
         {
            return 0.00479701;
         }
         else
         {
            return -0.01104070;
         }
      }
   }
   else
   {
      if(f[36] <= 0.06086361)
      {
         if(f[9] <= 67.14154352)
         {
            if(f[11] <= 0.00000000)
            {
               return 0.00144012;
            }
            else
            {
               return 0.01236251;
            }
         }
         else
         {
            if(f[12] <= 47.20062046)
            {
               return 0.00261280;
            }
            else
            {
               return -0.02500819;
            }
         }
      }
      else
      {
         if(f[23] <= 0.76926657)
         {
            if(f[20] <= 41.69696706)
            {
               return 0.00936859;
            }
            else
            {
               return -0.01278352;
            }
         }
         else
         {
            return -0.00532636;
         }
      }
   }
}

double AQ_M4_Tree_21(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[33] <= 1.68567721)
      {
         if(f[33] <= 0.85457718)
         {
            return -0.00229026;
         }
         else
         {
            return 0.00413745;
         }
      }
      else
      {
         if(f[12] <= 40.92635823)
         {
            return -0.00893369;
         }
         else
         {
            return 0.00030295;
         }
      }
   }
   else
   {
      if(f[7] <= 0.83647514)
      {
         if(f[38] <= 0.91037614)
         {
            if(f[6] <= 46.65419617)
            {
               return 0.00416327;
            }
            else
            {
               return -0.01021594;
            }
         }
         else
         {
            if(f[10] <= 1.14705826)
            {
               return -0.01448128;
            }
            else
            {
               return 0.00548798;
            }
         }
      }
      else
      {
         if(f[10] <= 1.96170853)
         {
            if(f[7] <= 2.06748549)
            {
               return 0.01705739;
            }
            else
            {
               return 0.00129985;
            }
         }
         else
         {
            if(f[28] <= 3.34428985)
            {
               return 0.00392724;
            }
            else
            {
               return -0.01484492;
            }
         }
      }
   }
}

double AQ_M4_Tree_22(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[6] <= 28.84602292)
         {
            return 0.01168966;
         }
         else
         {
            return -0.00618560;
         }
      }
      else
      {
         if(f[15] <= -0.13084840)
         {
            if(f[33] <= 1.68567721)
            {
               return 0.00245744;
            }
            else
            {
               return -0.00676237;
            }
         }
         else
         {
            if(f[12] <= 44.85359295)
            {
               return -0.00779912;
            }
            else
            {
               return 0.00170611;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[24] <= 0.68187879)
         {
            return -0.01668285;
         }
         else
         {
            return -0.00149894;
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            if(f[33] <= 0.25569511)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01678008;
            }
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.00553023;
            }
            else
            {
               return -0.01314376;
            }
         }
      }
   }
}

double AQ_M4_Tree_23(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[9] <= 18.68676433)
      {
         if(f[6] <= 28.84602292)
         {
            if(f[5] <= -0.00000000)
            {
               return -0.00196970;
            }
            else
            {
               return 0.01416123;
            }
         }
         else
         {
            if(f[9] <= 17.07223400)
            {
               return -0.02554058;
            }
            else
            {
               return 0.00367339;
            }
         }
      }
      else
      {
         return -0.00299016;
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[13] <= 1.07400489)
         {
            if(f[19] <= 0.03656638)
            {
               return -0.00696322;
            }
            else
            {
               return 0.02121286;
            }
         }
         else
         {
            if(f[18] <= -0.14296549)
            {
               return 0.00584117;
            }
            else
            {
               return -0.01366085;
            }
         }
      }
      else
      {
         if(f[9] <= 61.88055696)
         {
            if(f[13] <= 2.61565340)
            {
               return 0.00488215;
            }
            else
            {
               return 0.02204727;
            }
         }
         else
         {
            return -0.00419864;
         }
      }
   }
}

double AQ_M4_Tree_24(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[9] <= 18.31033523)
         {
            if(f[24] <= 1.12974795)
            {
               return -0.00094028;
            }
            else
            {
               return 0.01506270;
            }
         }
         else
         {
            if(f[22] <= 0.19332796)
            {
               return -0.00042331;
            }
            else
            {
               return -0.00518941;
            }
         }
      }
      else
      {
         return 0.02505541;
      }
   }
   else
   {
      if(f[9] <= 21.29045574)
      {
         if(f[18] <= -0.14863752)
         {
            return 0.00853895;
         }
         else
         {
            if(f[13] <= 1.07400489)
            {
               return 0.00346304;
            }
            else
            {
               return -0.01458108;
            }
         }
      }
      else
      {
         if(f[24] <= 0.91705648)
         {
            if(f[10] <= 1.99173423)
            {
               return 0.01347169;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= 2.61565340)
            {
               return 0.00034158;
            }
            else
            {
               return 0.01542392;
            }
         }
      }
   }
}

double AQ_M4_Tree_25(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 16.45108568)
      {
         if(f[6] <= 24.50982142)
         {
            return 0.01991473;
         }
         else
         {
            return -0.01449046;
         }
      }
      else
      {
         if(f[19] <= 0.03895083)
         {
            if(f[33] <= 1.98171257)
            {
               return 0.00161881;
            }
            else
            {
               return -0.00735407;
            }
         }
         else
         {
            return -0.00485996;
         }
      }
   }
   else
   {
      if(f[9] <= 21.29045574)
      {
         if(f[18] <= -0.14296549)
         {
            return 0.00733890;
         }
         else
         {
            if(f[13] <= 1.07400489)
            {
               return 0.00724447;
            }
            else
            {
               return -0.01376010;
            }
         }
      }
      else
      {
         if(f[24] <= 0.92590603)
         {
            if(f[9] <= 65.76934710)
            {
               return 0.01111999;
            }
            else
            {
               return -0.00635937;
            }
         }
         else
         {
            if(f[18] <= -0.21652187)
            {
               return -0.00687428;
            }
            else
            {
               return 0.00387595;
            }
         }
      }
   }
}

double AQ_M4_Tree_26(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 21.18067481)
      {
         if(f[15] <= -2.55863975)
         {
            return -0.01549590;
         }
         else
         {
            if(f[13] <= -1.08302915)
            {
               return 0.01465993;
            }
            else
            {
               return 0.00118949;
            }
         }
      }
      else
      {
         if(f[15] <= 0.98464178)
         {
            if(f[10] <= 1.41183723)
            {
               return -0.00057098;
            }
            else
            {
               return -0.01919075;
            }
         }
         else
         {
            if(f[14] <= 0.71746411)
            {
               return -0.01688538;
            }
            else
            {
               return -0.00485221;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.29045574)
      {
         if(f[24] <= 1.30074876)
         {
            return -0.01095028;
         }
         else
         {
            return 0.00551567;
         }
      }
      else
      {
         if(f[37] <= -0.72947329)
         {
            if(f[10] <= 1.90545989)
            {
               return 0.01653589;
            }
            else
            {
               return 0.00033722;
            }
         }
         else
         {
            return 0.00269196;
         }
      }
   }
}

double AQ_M4_Tree_27(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[9] <= 67.14154352)
      {
         if(f[13] <= -2.67362763)
         {
            return -0.01965377;
         }
         else
         {
            if(f[12] <= 32.20831855)
            {
               return -0.00386425;
            }
            else
            {
               return 0.00087515;
            }
         }
      }
      else
      {
         if(f[12] <= 47.20062046)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02990229;
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[13] <= 1.07400489)
         {
            return 0.00875018;
         }
         else
         {
            if(f[18] <= -0.14863752)
            {
               return 0.00685530;
            }
            else
            {
               return -0.01266075;
            }
         }
      }
      else
      {
         if(f[24] <= 0.92214589)
         {
            if(f[20] <= 23.29746408)
            {
               return 0.01566545;
            }
            else
            {
               return 0.00520384;
            }
         }
         else
         {
            if(f[13] <= 2.35053596)
            {
               return -0.00051431;
            }
            else
            {
               return 0.01059331;
            }
         }
      }
   }
}

double AQ_M4_Tree_28(const double &f[])
{
   if(f[13] <= 2.61565340)
   {
      if(f[13] <= 0.54696199)
      {
         if(f[36] <= 0.08340159)
         {
            if(f[9] <= 16.13548509)
            {
               return 0.01183961;
            }
            else
            {
               return -0.00057945;
            }
         }
         else
         {
            if(f[31] <= -0.23295689)
            {
               return 0.00095169;
            }
            else
            {
               return -0.00785006;
            }
         }
      }
      else
      {
         if(f[9] <= 21.67832654)
         {
            if(f[18] <= -0.11272633)
            {
               return 0.00793648;
            }
            else
            {
               return -0.00807869;
            }
         }
         else
         {
            if(f[6] <= 46.65419617)
            {
               return 0.00590557;
            }
            else
            {
               return -0.00342269;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 64.57021734)
      {
         if(f[7] <= 0.56377765)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02931863;
         }
      }
      else
      {
         return -0.00876135;
      }
   }
}

double AQ_M4_Tree_29(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[9] <= 15.61527075)
      {
         if(f[37] <= -0.50000000)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01785100;
         }
      }
      else
      {
         if(f[12] <= 73.37257170)
         {
            if(f[29] <= 1.05566749)
            {
               return -0.00120126;
            }
            else
            {
               return -0.00565745;
            }
         }
         else
         {
            return 0.01901868;
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[13] <= 0.81573189)
         {
            return 0.01682607;
         }
         else
         {
            if(f[18] <= -0.12568458)
            {
               return 0.00487058;
            }
            else
            {
               return -0.00680467;
            }
         }
      }
      else
      {
         if(f[37] <= -0.52778512)
         {
            if(f[9] <= 27.90064850)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01431918;
            }
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return 0.00424715;
            }
            else
            {
               return -0.00574415;
            }
         }
      }
   }
}

double AQ_M4_Tree_30(const double &f[])
{
   if(f[7] <= -0.84156959)
   {
      if(f[37] <= 0.03270156)
      {
         if(f[9] <= 27.90064850)
         {
            if(f[12] <= 22.74905544)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02658247;
            }
         }
         else
         {
            if(f[9] <= 46.69342480)
            {
               return -0.00132169;
            }
            else
            {
               return -0.01166090;
            }
         }
      }
      else
      {
         if(f[36] <= 0.03121847)
         {
            return 0.00876238;
         }
         else
         {
            return -0.00129397;
         }
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[15] <= -0.96073301)
         {
            if(f[9] <= 21.91936130)
            {
               return -0.00148802;
            }
            else
            {
               return 0.01224987;
            }
         }
         else
         {
            if(f[7] <= 0.70540953)
            {
               return -0.00116572;
            }
            else
            {
               return 0.00355729;
            }
         }
      }
      else
      {
         if(f[12] <= 44.09509290)
         {
            return -0.01522031;
         }
         else
         {
            return 0.00099781;
         }
      }
   }
}

double AQ_M4_Tree_31(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 41.51921335)
      {
         if(f[33] <= 1.82133101)
         {
            if(f[33] <= 0.43084733)
            {
               return -0.00533804;
            }
            else
            {
               return 0.00252925;
            }
         }
         else
         {
            return -0.00837534;
         }
      }
      else
      {
         if(f[9] <= 55.29522837)
         {
            if(f[7] <= -0.84156959)
            {
               return -0.01077189;
            }
            else
            {
               return 0.00459249;
            }
         }
         else
         {
            if(f[23] <= 1.05817490)
            {
               return 0.02402053;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 20.42581651)
      {
         if(f[28] <= 2.39687276)
         {
            if(f[24] <= 0.75491661)
            {
               return -0.01502317;
            }
            else
            {
               return 0.01157381;
            }
         }
         else
         {
            return -0.01216827;
         }
      }
      else
      {
         if(f[37] <= -0.72947329)
         {
            return 0.01169772;
         }
         else
         {
            return 0.00285625;
         }
      }
   }
}

double AQ_M4_Tree_32(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[9] <= 21.18067481)
      {
         if(f[16] <= -0.49097409)
         {
            return -0.00844483;
         }
         else
         {
            if(f[21] <= 0.25597242)
            {
               return 0.01426123;
            }
            else
            {
               return -0.00109186;
            }
         }
      }
      else
      {
         if(f[34] <= 1.56727918)
         {
            if(f[12] <= 49.29462752)
            {
               return -0.01060843;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00085274;
         }
      }
   }
   else
   {
      if(f[13] <= 2.61565340)
      {
         if(f[9] <= 23.70951071)
         {
            if(f[19] <= 0.03656638)
            {
               return -0.00589174;
            }
            else
            {
               return 0.00086584;
            }
         }
         else
         {
            if(f[24] <= 0.80368837)
            {
               return 0.00596030;
            }
            else
            {
               return 0.00019138;
            }
         }
      }
      else
      {
         if(f[9] <= 64.57021734)
         {
            return 0.02018043;
         }
         else
         {
            return -0.00794684;
         }
      }
   }
}

double AQ_M4_Tree_33(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[7] <= -0.84156959)
      {
         if(f[23] <= 0.72950038)
         {
            if(f[10] <= -2.22480143)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01484982;
            }
         }
         else
         {
            if(f[18] <= 0.19559339)
            {
               return 0.00116945;
            }
            else
            {
               return -0.00650297;
            }
         }
      }
      else
      {
         if(f[15] <= -0.96073301)
         {
            if(f[9] <= 23.62215564)
            {
               return -0.00140183;
            }
            else
            {
               return 0.01176707;
            }
         }
         else
         {
            if(f[15] <= 3.13020106)
            {
               return -0.00065499;
            }
            else
            {
               return 0.00628862;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.88878327)
      {
         return 0.00878134;
      }
      else
      {
         if(f[32] <= 2.22143546)
         {
            if(f[33] <= 4.40142669)
            {
               return -0.00579122;
            }
            else
            {
               return -0.02098570;
            }
         }
         else
         {
            return 0.00226386;
         }
      }
   }
}

double AQ_M4_Tree_34(const double &f[])
{
   if(f[7] <= -0.33613617)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[37] <= 0.25881905)
         {
            if(f[33] <= 0.41406166)
            {
               return -0.00886828;
            }
            else
            {
               return 0.00000021;
            }
         }
         else
         {
            if(f[25] <= 0.96694906)
            {
               return 0.00458247;
            }
            else
            {
               return -0.00990843;
            }
         }
      }
      else
      {
         return -0.01140970;
      }
   }
   else
   {
      if(f[36] <= 0.06152156)
      {
         if(f[9] <= 16.73836957)
         {
            return -0.00706466;
         }
         else
         {
            if(f[35] <= 1.45568121)
            {
               return 0.00005110;
            }
            else
            {
               return 0.00727164;
            }
         }
      }
      else
      {
         if(f[6] <= 24.61068926)
         {
            if(f[16] <= 6.15212132)
            {
               return 0.00580741;
            }
            else
            {
               return -0.00888940;
            }
         }
         else
         {
            if(f[18] <= 0.27532314)
            {
               return -0.00730473;
            }
            else
            {
               return 0.00773887;
            }
         }
      }
   }
}

double AQ_M4_Tree_35(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[16] <= -7.99865191)
      {
         if(f[33] <= 1.06042744)
         {
            if(f[10] <= -1.20618822)
            {
               return -0.00191311;
            }
            else
            {
               return 0.00914618;
            }
         }
         else
         {
            if(f[10] <= -2.45148582)
            {
               return 0.00381947;
            }
            else
            {
               return -0.01591192;
            }
         }
      }
      else
      {
         if(f[12] <= 69.00191675)
         {
            if(f[33] <= 0.02253351)
            {
               return -0.00997548;
            }
            else
            {
               return 0.00064204;
            }
         }
         else
         {
            if(f[38] <= 0.47114435)
            {
               return 0.02059979;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.83239815)
      {
         return 0.00981133;
      }
      else
      {
         if(f[31] <= 1.65267951)
         {
            if(f[22] <= 0.52821302)
            {
               return -0.01675785;
            }
            else
            {
               return -0.00410081;
            }
         }
         else
         {
            return 0.00325612;
         }
      }
   }
}

double AQ_M4_Tree_36(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[12] <= 41.51921335)
      {
         if(f[12] <= 15.45262406)
         {
            return 0.01417570;
         }
         else
         {
            if(f[22] <= 0.18960458)
            {
               return -0.00170960;
            }
            else
            {
               return -0.01027470;
            }
         }
      }
      else
      {
         if(f[10] <= -0.97041041)
         {
            if(f[9] <= 58.35223853)
            {
               return -0.00580363;
            }
            else
            {
               return 0.01365568;
            }
         }
         else
         {
            if(f[7] <= 1.06633933)
            {
               return 0.01815001;
            }
            else
            {
               return -0.00096275;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 23.62215564)
      {
         if(f[24] <= 1.30879657)
         {
            return -0.00399788;
         }
         else
         {
            return 0.00383933;
         }
      }
      else
      {
         if(f[6] <= 19.92889237)
         {
            return 0.00948428;
         }
         else
         {
            if(f[15] <= -0.43417037)
            {
               return 0.00563839;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M4_Tree_37(const double &f[])
{
   if(f[13] <= -0.50914435)
   {
      if(f[9] <= 21.29045574)
      {
         if(f[16] <= -0.49097409)
         {
            if(f[13] <= -1.08302915)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01997000;
            }
         }
         else
         {
            return 0.01124243;
         }
      }
      else
      {
         if(f[37] <= -0.19509032)
         {
            if(f[22] <= 0.59932993)
            {
               return -0.01276669;
            }
            else
            {
               return 0.00670723;
            }
         }
         else
         {
            if(f[10] <= -0.49954353)
            {
               return 0.00194626;
            }
            else
            {
               return -0.00768481;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 23.70951071)
      {
         if(f[6] <= 31.04636485)
         {
            return 0.00027254;
         }
         else
         {
            return -0.00776071;
         }
      }
      else
      {
         if(f[10] <= 1.99173423)
         {
            if(f[13] <= 2.57924081)
            {
               return 0.00353532;
            }
            else
            {
               return 0.01879682;
            }
         }
         else
         {
            return -0.00248893;
         }
      }
   }
}

double AQ_M4_Tree_38(const double &f[])
{
   if(f[7] <= -0.31317642)
   {
      if(f[37] <= 0.47114435)
      {
         if(f[10] <= -2.61720012)
         {
            return 0.00785514;
         }
         else
         {
            if(f[12] <= 19.40353115)
            {
               return 0.00178827;
            }
            else
            {
               return -0.00707961;
            }
         }
      }
      else
      {
         if(f[23] <= 0.98617891)
         {
            return 0.00694417;
         }
         else
         {
            if(f[26] <= 0.79694645)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01297678;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.28909368)
      {
         if(f[12] <= 34.12907565)
         {
            if(f[12] <= 27.54977799)
            {
               return 0.00186862;
            }
            else
            {
               return -0.00536905;
            }
         }
         else
         {
            if(f[7] <= 1.82253221)
            {
               return 0.00229423;
            }
            else
            {
               return 0.01494440;
            }
         }
      }
      else
      {
         if(f[0] <= 0.71450000)
         {
            return -0.01450482;
         }
         else
         {
            return -0.00011819;
         }
      }
   }
}

double AQ_M4_Tree_39(const double &f[])
{
   if(f[13] <= -0.61679164)
   {
      if(f[13] <= -0.72026804)
      {
         if(f[22] <= 0.72140268)
         {
            if(f[18] <= 0.19240144)
            {
               return -0.00108727;
            }
            else
            {
               return -0.00795823;
            }
         }
         else
         {
            return 0.01339427;
         }
      }
      else
      {
         if(f[9] <= 41.81278356)
         {
            return -0.02274023;
         }
         else
         {
            return -0.00007781;
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[20] <= 52.49878836)
         {
            if(f[7] <= 0.72270376)
            {
               return -0.00267765;
            }
            else
            {
               return 0.00641891;
            }
         }
         else
         {
            return -0.01916984;
         }
      }
      else
      {
         if(f[7] <= 2.28909368)
         {
            if(f[27] <= 0.42164775)
            {
               return 0.00573686;
            }
            else
            {
               return -0.00073330;
            }
         }
         else
         {
            if(f[7] <= 2.63343620)
            {
               return -0.01235405;
            }
            else
            {
               return 0.00127980;
            }
         }
      }
   }
}

double AQ_M4_Tree_40(const double &f[])
{
   if(f[7] <= -0.84156959)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[7] <= -2.14814391)
         {
            if(f[7] <= -2.67144065)
            {
               return -0.00023384;
            }
            else
            {
               return 0.01291751;
            }
         }
         else
         {
            if(f[6] <= 42.30941488)
            {
               return -0.00017192;
            }
            else
            {
               return -0.01161038;
            }
         }
      }
      else
      {
         if(f[20] <= 39.96262703)
         {
            if(f[10] <= -0.87997213)
            {
               return -0.00376761;
            }
            else
            {
               return -0.02054293;
            }
         }
         else
         {
            return -0.00101930;
         }
      }
   }
   else
   {
      if(f[20] <= 50.71390621)
      {
         if(f[6] <= 40.93230345)
         {
            if(f[10] <= -1.54879528)
            {
               return 0.01257981;
            }
            else
            {
               return 0.00053629;
            }
         }
         else
         {
            if(f[7] <= 0.64500792)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01188086;
            }
         }
      }
      else
      {
         return -0.00812338;
      }
   }
}

double AQ_M4_Tree_41(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 21.18067481)
      {
         if(f[16] <= -0.96668934)
         {
            if(f[20] <= 21.14258575)
            {
               return 0.00924656;
            }
            else
            {
               return -0.00961372;
            }
         }
         else
         {
            return 0.00725117;
         }
      }
      else
      {
         if(f[15] <= -0.10853327)
         {
            if(f[13] <= -0.51644608)
            {
               return -0.00306274;
            }
            else
            {
               return 0.00580133;
            }
         }
         else
         {
            if(f[12] <= 46.33575651)
            {
               return -0.00814681;
            }
            else
            {
               return 0.00313795;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         return -0.00462648;
      }
      else
      {
         if(f[37] <= -0.72947329)
         {
            if(f[33] <= 0.33171434)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01505729;
            }
         }
         else
         {
            if(f[10] <= -0.05999097)
            {
               return -0.00393968;
            }
            else
            {
               return 0.00396148;
            }
         }
      }
   }
}

double AQ_M4_Tree_42(const double &f[])
{
   if(f[13] <= 2.54694119)
   {
      if(f[20] <= 49.67721911)
      {
         if(f[22] <= 0.58267585)
         {
            if(f[32] <= 2.64998544)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00681605;
            }
         }
         else
         {
            if(f[28] <= 1.78036047)
            {
               return -0.00312547;
            }
            else
            {
               return 0.01201577;
            }
         }
      }
      else
      {
         if(f[16] <= -7.65987181)
         {
            if(f[17] <= -0.70823136)
            {
               return -0.00316507;
            }
            else
            {
               return 0.01603049;
            }
         }
         else
         {
            if(f[24] <= 1.16339190)
            {
               return -0.01294762;
            }
            else
            {
               return -0.00019108;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.90545989)
      {
         if(f[12] <= 58.02596662)
         {
            return 0.00349923;
         }
         else
         {
            return 0.02657353;
         }
      }
      else
      {
         if(f[12] <= 64.99163512)
         {
            return -0.01347943;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M4_Tree_43(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[7] <= -0.94618824)
      {
         if(f[37] <= 0.00000000)
         {
            if(f[10] <= -1.98572393)
            {
               return 0.00162378;
            }
            else
            {
               return -0.01129941;
            }
         }
         else
         {
            if(f[7] <= -1.22168543)
            {
               return 0.00255929;
            }
            else
            {
               return -0.00744684;
            }
         }
      }
      else
      {
         if(f[7] <= 2.28909368)
         {
            if(f[9] <= 36.53388464)
            {
               return 0.00128100;
            }
            else
            {
               return 0.00682228;
            }
         }
         else
         {
            if(f[19] <= 0.03041302)
            {
               return 0.00340261;
            }
            else
            {
               return -0.01144567;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.83239815)
      {
         return 0.00760234;
      }
      else
      {
         if(f[22] <= 0.72140268)
         {
            if(f[21] <= -0.60027140)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01300177;
            }
         }
         else
         {
            return 0.00021500;
         }
      }
   }
}

double AQ_M4_Tree_44(const double &f[])
{
   if(f[7] <= -0.84156959)
   {
      if(f[37] <= 0.06540313)
      {
         if(f[9] <= 28.24267117)
         {
            if(f[32] <= 1.37046934)
            {
               return -0.02126761;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[12] <= 24.45007325)
            {
               return -0.01295605;
            }
            else
            {
               return -0.00033024;
            }
         }
      }
      else
      {
         if(f[32] <= 1.73308856)
         {
            if(f[36] <= 0.02929790)
            {
               return 0.01347292;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00933821;
         }
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[15] <= -1.40952124)
         {
            if(f[9] <= 36.69202639)
            {
               return 0.00450923;
            }
            else
            {
               return 0.02182526;
            }
         }
         else
         {
            if(f[36] <= 0.06187162)
            {
               return 0.00348343;
            }
            else
            {
               return -0.00166660;
            }
         }
      }
      else
      {
         return -0.00919965;
      }
   }
}

double AQ_M4_Tree_45(const double &f[])
{
   if(f[13] <= 2.72003744)
   {
      if(f[21] <= -0.18976191)
      {
         if(f[23] <= 1.55077119)
         {
            if(f[36] <= 0.04949183)
            {
               return -0.00746924;
            }
            else
            {
               return -0.00164769;
            }
         }
         else
         {
            return 0.00805884;
         }
      }
      else
      {
         if(f[17] <= -0.30081733)
         {
            if(f[33] <= 4.75408165)
            {
               return 0.01081964;
            }
            else
            {
               return -0.00851568;
            }
         }
         else
         {
            if(f[13] <= 1.98824504)
            {
               return 0.00040757;
            }
            else
            {
               return -0.00492687;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 65.24258944)
      {
         return 0.02213772;
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_M4_Tree_46(const double &f[])
{
   if(f[7] <= -0.32328881)
   {
      if(f[7] <= -2.55772800)
      {
         if(f[34] <= 1.40096444)
         {
            return -0.00116776;
         }
         else
         {
            return 0.01544131;
         }
      }
      else
      {
         if(f[15] <= -3.83068008)
         {
            return -0.01516411;
         }
         else
         {
            if(f[10] <= 0.66587989)
            {
               return -0.00295066;
            }
            else
            {
               return 0.00674531;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 50.14344061)
      {
         if(f[15] <= -1.09348678)
         {
            if(f[7] <= -0.16679780)
            {
               return -0.00703911;
            }
            else
            {
               return 0.01112827;
            }
         }
         else
         {
            if(f[36] <= 0.06152156)
            {
               return 0.00310887;
            }
            else
            {
               return -0.00164482;
            }
         }
      }
      else
      {
         if(f[34] <= 2.39442070)
         {
            return -0.01283434;
         }
         else
         {
            if(f[28] <= 2.57665350)
            {
               return 0.00587631;
            }
            else
            {
               return -0.00924570;
            }
         }
      }
   }
}

double AQ_M4_Tree_47(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 73.37257170)
      {
         if(f[12] <= 15.45262406)
         {
            if(f[38] <= -0.19509032)
            {
               return 0.02167175;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[20] <= 25.64059521)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00485588;
            }
         }
      }
      else
      {
         return 0.02128767;
      }
   }
   else
   {
      if(f[9] <= 20.50607840)
      {
         if(f[32] <= -0.64882303)
         {
            return 0.00230637;
         }
         else
         {
            if(f[16] <= 1.63423558)
            {
               return -0.01682227;
            }
            else
            {
               return 0.00104771;
            }
         }
      }
      else
      {
         if(f[37] <= -0.72947329)
         {
            if(f[33] <= 0.43084733)
            {
               return 0.00007215;
            }
            else
            {
               return 0.01342830;
            }
         }
         else
         {
            if(f[13] <= 0.75479854)
            {
               return 0.01632879;
            }
            else
            {
               return 0.00001986;
            }
         }
      }
   }
}

double AQ_M4_Tree_48(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[9] <= 18.31033523)
      {
         if(f[6] <= 28.84602292)
         {
            if(f[21] <= -0.09020177)
            {
               return -0.00174085;
            }
            else
            {
               return 0.01511510;
            }
         }
         else
         {
            if(f[9] <= 16.60715592)
            {
               return -0.02071352;
            }
            else
            {
               return 0.00582248;
            }
         }
      }
      else
      {
         if(f[18] <= 0.11897482)
         {
            if(f[38] <= -0.35206145)
            {
               return 0.00356244;
            }
            else
            {
               return -0.00323443;
            }
         }
         else
         {
            return -0.00571163;
         }
      }
   }
   else
   {
      if(f[9] <= 23.89030501)
      {
         if(f[13] <= 2.50008689)
         {
            return -0.00388998;
         }
         else
         {
            return 0.01380662;
         }
      }
      else
      {
         if(f[6] <= 46.65419617)
         {
            if(f[24] <= 1.34735582)
            {
               return 0.00776149;
            }
            else
            {
               return -0.00039263;
            }
         }
         else
         {
            return -0.00266619;
         }
      }
   }
}

double AQ_M4_Tree_49(const double &f[])
{
   if(f[36] <= 0.06086361)
   {
      if(f[16] <= 5.42924001)
      {
         if(f[10] <= 0.00953852)
         {
            if(f[13] <= -2.58273182)
            {
               return -0.00780864;
            }
            else
            {
               return 0.00432328;
            }
         }
         else
         {
            if(f[17] <= 0.19185457)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00925654;
            }
         }
      }
      else
      {
         if(f[9] <= 61.02563165)
         {
            if(f[13] <= 1.17756680)
            {
               return 0.00433957;
            }
            else
            {
               return 0.01898412;
            }
         }
         else
         {
            if(f[10] <= 1.81342533)
            {
               return 0.00683999;
            }
            else
            {
               return -0.01550838;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 15.61527075)
      {
         return 0.01443139;
      }
      else
      {
         if(f[10] <= -2.27685179)
         {
            return 0.01217194;
         }
         else
         {
            if(f[31] <= -0.25646578)
            {
               return 0.00279968;
            }
            else
            {
               return -0.00423315;
            }
         }
      }
   }
}

double AQ_M4_Tree_50(const double &f[])
{
   if(f[27] <= 0.67948977)
   {
      if(f[13] <= 2.54694119)
      {
         if(f[18] <= 0.19559339)
         {
            if(f[36] <= 0.02314634)
            {
               return 0.00969838;
            }
            else
            {
               return 0.00030698;
            }
         }
         else
         {
            if(f[23] <= 1.15360414)
            {
               return -0.00028159;
            }
            else
            {
               return -0.01056181;
            }
         }
      }
      else
      {
         if(f[10] <= 1.90545989)
         {
            return 0.02261564;
         }
         else
         {
            if(f[12] <= 64.99163512)
            {
               return -0.01700145;
            }
            else
            {
               return 0.00682433;
            }
         }
      }
   }
   else
   {
      if(f[33] <= 1.06042744)
      {
         if(f[12] <= 34.54571287)
         {
            if(f[26] <= 0.06224220)
            {
               return 0.00290459;
            }
            else
            {
               return -0.01191925;
            }
         }
         else
         {
            return 0.00473785;
         }
      }
      else
      {
         if(f[22] <= 0.53343851)
         {
            return -0.01476460;
         }
         else
         {
            return 0.00017981;
         }
      }
   }
}

double AQ_M4_Tree_51(const double &f[])
{
   if(f[13] <= 2.72003744)
   {
      if(f[17] <= 0.67353914)
      {
         if(f[32] <= 2.64998544)
         {
            if(f[27] <= 0.67948977)
            {
               return 0.00049100;
            }
            else
            {
               return -0.00483606;
            }
         }
         else
         {
            if(f[9] <= 20.60628357)
            {
               return 0.00473206;
            }
            else
            {
               return -0.01347981;
            }
         }
      }
      else
      {
         if(f[34] <= 3.16349519)
         {
            if(f[9] <= 24.78912841)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02073878;
            }
         }
         else
         {
            if(f[28] <= 2.26838109)
            {
               return -0.00381523;
            }
            else
            {
               return 0.00280671;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.96170853)
      {
         return 0.02238409;
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_M4_Tree_52(const double &f[])
{
   if(f[7] <= -0.96380367)
   {
      if(f[37] <= 0.06540313)
      {
         if(f[30] <= 0.79888285)
         {
            if(f[24] <= 0.51926525)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01235253;
            }
         }
         else
         {
            if(f[10] <= -0.87997213)
            {
               return 0.01022725;
            }
            else
            {
               return -0.00953559;
            }
         }
      }
      else
      {
         if(f[12] <= 68.42752313)
         {
            if(f[12] <= 31.49941890)
            {
               return 0.00358511;
            }
            else
            {
               return -0.00375024;
            }
         }
         else
         {
            return 0.01724032;
         }
      }
   }
   else
   {
      if(f[10] <= -1.54879528)
      {
         if(f[12] <= 54.51051860)
         {
            return 0.01929609;
         }
         else
         {
            return -0.00214700;
         }
      }
      else
      {
         if(f[10] <= -1.22026029)
         {
            return -0.01169703;
         }
         else
         {
            if(f[20] <= 50.14344061)
            {
               return 0.00133180;
            }
            else
            {
               return -0.00762988;
            }
         }
      }
   }
}

double AQ_M4_Tree_53(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[10] <= 1.41183723)
      {
         if(f[36] <= 0.06086361)
         {
            if(f[13] <= 0.32778163)
            {
               return 0.00199852;
            }
            else
            {
               return -0.01006992;
            }
         }
         else
         {
            if(f[16] <= 5.58893381)
            {
               return -0.00157549;
            }
            else
            {
               return -0.01362986;
            }
         }
      }
      else
      {
         if(f[17] <= 0.15106875)
         {
            return -0.02305893;
         }
         else
         {
            return 0.00425798;
         }
      }
   }
   else
   {
      if(f[16] <= 5.58893381)
      {
         if(f[12] <= 46.55897038)
         {
            if(f[33] <= 0.94593782)
            {
               return 0.00784900;
            }
            else
            {
               return -0.00176444;
            }
         }
         else
         {
            if(f[12] <= 64.07065243)
            {
               return -0.00797696;
            }
            else
            {
               return 0.00644084;
            }
         }
      }
      else
      {
         if(f[10] <= 1.90545989)
         {
            return 0.01105089;
         }
         else
         {
            return 0.00019061;
         }
      }
   }
}

double AQ_M4_Tree_54(const double &f[])
{
   if(f[13] <= 0.50667113)
   {
      if(f[12] <= 46.33575651)
      {
         return -0.00245847;
      }
      else
      {
         if(f[12] <= 55.49586373)
         {
            if(f[16] <= -2.21986882)
            {
               return -0.00223217;
            }
            else
            {
               return 0.02056191;
            }
         }
         else
         {
            if(f[12] <= 73.37257170)
            {
               return -0.00719496;
            }
            else
            {
               return 0.01630040;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.63405362)
      {
         if(f[9] <= 21.49525945)
         {
            return -0.00329072;
         }
         else
         {
            if(f[10] <= 1.90545989)
            {
               return 0.01354487;
            }
            else
            {
               return -0.00037999;
            }
         }
      }
      else
      {
         if(f[9] <= 61.88055696)
         {
            if(f[16] <= 5.50864384)
            {
               return -0.00085959;
            }
            else
            {
               return 0.00839138;
            }
         }
         else
         {
            if(f[34] <= 0.22260543)
            {
               return 0.00468227;
            }
            else
            {
               return -0.01679315;
            }
         }
      }
   }
}

double AQ_M4_Tree_55(const double &f[])
{
   if(f[34] <= 0.06230786)
   {
      if(f[12] <= 46.33575651)
      {
         if(f[12] <= 35.88645144)
         {
            return 0.00416877;
         }
         else
         {
            if(f[33] <= 0.60676553)
            {
               return 0.03420930;
            }
            else
            {
               return 0.00305275;
            }
         }
      }
      else
      {
         return -0.00480141;
      }
   }
   else
   {
      if(f[35] <= 1.33926866)
      {
         if(f[37] <= 0.25881905)
         {
            if(f[10] <= 0.67696049)
            {
               return -0.00819935;
            }
            else
            {
               return 0.00031103;
            }
         }
         else
         {
            if(f[34] <= 1.15502444)
            {
               return 0.00527439;
            }
            else
            {
               return -0.00286532;
            }
         }
      }
      else
      {
         if(f[12] <= 22.13173355)
         {
            if(f[6] <= 24.71358831)
            {
               return 0.00319023;
            }
            else
            {
               return -0.00569089;
            }
         }
         else
         {
            if(f[12] <= 23.46539848)
            {
               return 0.01536644;
            }
            else
            {
               return 0.00146995;
            }
         }
      }
   }
}

double AQ_M4_Tree_56(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[10] <= 1.41183723)
      {
         if(f[15] <= 0.98464178)
         {
            if(f[7] <= -0.70084070)
            {
               return -0.00259809;
            }
            else
            {
               return 0.00382950;
            }
         }
         else
         {
            if(f[37] <= -0.50000000)
            {
               return -0.01152838;
            }
            else
            {
               return -0.00121428;
            }
         }
      }
      else
      {
         if(f[14] <= 1.00478544)
         {
            return -0.02382799;
         }
         else
         {
            return 0.00844482;
         }
      }
   }
   else
   {
      if(f[13] <= 0.72767041)
      {
         if(f[7] <= 1.76355700)
         {
            return 0.02449004;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[35] <= 1.57955736)
         {
            if(f[24] <= 0.88919725)
            {
               return 0.00185450;
            }
            else
            {
               return -0.00583958;
            }
         }
         else
         {
            if(f[36] <= 0.04806166)
            {
               return 0.00737766;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M4_Tree_57(const double &f[])
{
   if(f[10] <= 1.33121814)
   {
      if(f[30] <= 0.87027865)
      {
         if(f[30] <= 0.08948848)
         {
            if(f[9] <= 34.72506706)
            {
               return -0.01271362;
            }
            else
            {
               return 0.00168296;
            }
         }
         else
         {
            return 0.00086037;
         }
      }
      else
      {
         if(f[23] <= 1.15360414)
         {
            if(f[9] <= 31.87870031)
            {
               return -0.00436942;
            }
            else
            {
               return 0.00392817;
            }
         }
         else
         {
            if(f[7] <= 0.66293770)
            {
               return -0.01591255;
            }
            else
            {
               return 0.00044068;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.47810289)
      {
         if(f[7] <= 1.60842852)
         {
            return 0.01891175;
         }
         else
         {
            return -0.00056093;
         }
      }
      else
      {
         if(f[30] <= 0.66790836)
         {
            return -0.00391335;
         }
         else
         {
            if(f[16] <= 2.30671155)
            {
               return -0.00904239;
            }
            else
            {
               return 0.00704288;
            }
         }
      }
   }
}

double AQ_M4_Tree_58(const double &f[])
{
   if(f[13] <= -0.63214302)
   {
      if(f[13] <= -0.72026804)
      {
         if(f[22] <= 0.64474485)
         {
            if(f[37] <= -0.19509032)
            {
               return -0.00699827;
            }
            else
            {
               return -0.00002717;
            }
         }
         else
         {
            if(f[12] <= 37.52892426)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01903879;
            }
         }
      }
      else
      {
         return -0.02042488;
      }
   }
   else
   {
      if(f[13] <= 2.72003744)
      {
         if(f[9] <= 23.28874744)
         {
            if(f[9] <= 22.52455812)
            {
               return -0.00028209;
            }
            else
            {
               return -0.01339032;
            }
         }
         else
         {
            if(f[37] <= -0.52778512)
            {
               return 0.00658613;
            }
            else
            {
               return 0.00075306;
            }
         }
      }
      else
      {
         if(f[9] <= 59.18788616)
         {
            return 0.02050003;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M4_Tree_59(const double &f[])
{
   if(f[13] <= 2.61565340)
   {
      if(f[13] <= -2.72601817)
      {
         if(f[7] <= -1.88878327)
         {
            return 0.00115226;
         }
         else
         {
            return -0.02194828;
         }
      }
      else
      {
         if(f[36] <= 0.03841827)
         {
            if(f[13] <= 1.36338339)
            {
               return 0.00405742;
            }
            else
            {
               return -0.00467786;
            }
         }
         else
         {
            if(f[9] <= 15.61527075)
            {
               return 0.00803988;
            }
            else
            {
               return -0.00149241;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.06748549)
      {
         if(f[7] <= 0.53037439)
         {
            return 0.00000000;
         }
         else
         {
            if(f[10] <= 2.02769260)
            {
               return 0.03107617;
            }
            else
            {
               return 0.00504712;
            }
         }
      }
      else
      {
         return -0.00869313;
      }
   }
}

double AQ_M4_Tree_60(const double &f[])
{
   if(f[21] <= 0.05428977)
   {
      if(f[29] <= 1.04357720)
      {
         if(f[33] <= 1.62411902)
         {
            if(f[37] <= -0.41248606)
            {
               return -0.00327508;
            }
            else
            {
               return 0.00350086;
            }
         }
         else
         {
            if(f[14] <= -0.21825563)
            {
               return -0.00165747;
            }
            else
            {
               return -0.01068806;
            }
         }
      }
      else
      {
         return -0.01190818;
      }
   }
   else
   {
      if(f[23] <= 1.15360414)
      {
         if(f[9] <= 27.26917504)
         {
            if(f[32] <= 1.59116433)
            {
               return -0.00367732;
            }
            else
            {
               return 0.00454457;
            }
         }
         else
         {
            return 0.00613212;
         }
      }
      else
      {
         if(f[36] <= 0.05056159)
         {
            if(f[22] <= 0.27256186)
            {
               return 0.00623689;
            }
            else
            {
               return -0.00399393;
            }
         }
         else
         {
            if(f[25] <= 0.90073258)
            {
               return -0.01426560;
            }
            else
            {
               return 0.00108768;
            }
         }
      }
   }
}

double AQ_M4_Tree_61(const double &f[])
{
   if(f[23] <= 0.49307426)
   {
      if(f[31] <= 0.78173220)
      {
         if(f[9] <= 32.71211872)
         {
            if(f[9] <= 25.73368680)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01306714;
            }
         }
         else
         {
            return 0.00683052;
         }
      }
      else
      {
         return -0.01588260;
      }
   }
   else
   {
      if(f[23] <= 0.99676233)
      {
         if(f[23] <= 0.86971494)
         {
            if(f[29] <= 0.67854590)
            {
               return -0.00242261;
            }
            else
            {
               return 0.00399434;
            }
         }
         else
         {
            if(f[26] <= 0.62536880)
            {
               return 0.00234576;
            }
            else
            {
               return 0.00960868;
            }
         }
      }
      else
      {
         if(f[18] <= 0.20636088)
         {
            if(f[23] <= 1.32296997)
            {
               return -0.00092860;
            }
            else
            {
               return 0.00610618;
            }
         }
         else
         {
            if(f[16] <= 1.85358128)
            {
               return -0.01124981;
            }
            else
            {
               return 0.00114485;
            }
         }
      }
   }
}

double AQ_M4_Tree_62(const double &f[])
{
   if(f[13] <= 0.56335158)
   {
      if(f[12] <= 15.45262406)
      {
         return 0.00994043;
      }
      else
      {
         if(f[25] <= 0.49919954)
         {
            return 0.00420669;
         }
         else
         {
            if(f[18] <= 0.17318914)
            {
               return -0.00151037;
            }
            else
            {
               return -0.00693521;
            }
         }
      }
   }
   else
   {
      if(f[21] <= -0.05644204)
      {
         if(f[13] <= 1.72167262)
         {
            if(f[12] <= 29.49202538)
            {
               return 0.00006142;
            }
            else
            {
               return -0.01056641;
            }
         }
         else
         {
            if(f[12] <= 43.59007268)
            {
               return 0.02298598;
            }
            else
            {
               return -0.00274651;
            }
         }
      }
      else
      {
         if(f[13] <= 0.72767041)
         {
            if(f[6] <= 38.46161287)
            {
               return 0.01967995;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[36] <= 0.05031808)
            {
               return 0.00701444;
            }
            else
            {
               return -0.00031380;
            }
         }
      }
   }
}

double AQ_M4_Tree_63(const double &f[])
{
   if(f[18] <= -0.21652187)
   {
      if(f[0] <= 0.64450000)
      {
         return 0.00671937;
      }
      else
      {
         if(f[23] <= 1.28210009)
         {
            if(f[12] <= 23.73196041)
            {
               return -0.00015801;
            }
            else
            {
               return -0.00871803;
            }
         }
         else
         {
            return 0.00134479;
         }
      }
   }
   else
   {
      if(f[18] <= 0.03381177)
      {
         if(f[12] <= 18.46719159)
         {
            if(f[17] <= 0.19971243)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01820631;
            }
         }
         else
         {
            if(f[32] <= 0.12762431)
            {
               return 0.00156665;
            }
            else
            {
               return 0.00736890;
            }
         }
      }
      else
      {
         if(f[38] <= -0.06540313)
         {
            if(f[6] <= 54.23683112)
            {
               return -0.00171770;
            }
            else
            {
               return -0.01690668;
            }
         }
         else
         {
            if(f[38] <= 0.91037614)
            {
               return 0.00438933;
            }
            else
            {
               return -0.00313248;
            }
         }
      }
   }
}

double AQ_M4_Tree_64(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[12] <= 32.20831855)
      {
         if(f[9] <= 16.13548509)
         {
            if(f[6] <= 24.50982142)
            {
               return 0.02017115;
            }
            else
            {
               return -0.01063309;
            }
         }
         else
         {
            if(f[33] <= 0.43084733)
            {
               return -0.00826644;
            }
            else
            {
               return -0.00158014;
            }
         }
      }
      else
      {
         if(f[13] <= 0.02500466)
         {
            return -0.00043516;
         }
         else
         {
            if(f[34] <= 2.02797489)
            {
               return 0.02161293;
            }
            else
            {
               return -0.00800195;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.67832654)
      {
         if(f[18] <= -0.03110846)
         {
            return 0.00299273;
         }
         else
         {
            return -0.01069848;
         }
      }
      else
      {
         if(f[37] <= -0.58216583)
         {
            return 0.00907874;
         }
         else
         {
            if(f[13] <= 0.75479854)
            {
               return 0.01464848;
            }
            else
            {
               return 0.00039380;
            }
         }
      }
   }
}

double AQ_M4_Tree_65(const double &f[])
{
   if(f[13] <= -2.58273182)
   {
      if(f[9] <= 57.73423259)
      {
         if(f[6] <= 23.06491722)
         {
            return 0.00000000;
         }
         else
         {
            return -0.02251671;
         }
      }
      else
      {
         return 0.00646276;
      }
   }
   else
   {
      if(f[13] <= 2.54694119)
      {
         if(f[13] <= -2.18241500)
         {
            if(f[12] <= 55.49586373)
            {
               return 0.01416545;
            }
            else
            {
               return -0.00176751;
            }
         }
         else
         {
            if(f[36] <= 0.09543123)
            {
               return 0.00026583;
            }
            else
            {
               return -0.00481005;
            }
         }
      }
      else
      {
         if(f[10] <= 1.90545989)
         {
            if(f[6] <= 23.39006366)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02258906;
            }
         }
         else
         {
            if(f[9] <= 64.57021734)
            {
               return 0.00023779;
            }
            else
            {
               return -0.01548772;
            }
         }
      }
   }
}

double AQ_M4_Tree_66(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[10] <= 1.41183723)
      {
         if(f[12] <= 73.37257170)
         {
            if(f[12] <= 55.37256798)
            {
               return -0.00108018;
            }
            else
            {
               return -0.00958727;
            }
         }
         else
         {
            return 0.02201048;
         }
      }
      else
      {
         if(f[14] <= 0.99144032)
         {
            return -0.02607201;
         }
         else
         {
            return 0.00183153;
         }
      }
   }
   else
   {
      if(f[37] <= -0.52778512)
      {
         if(f[34] <= 0.97321575)
         {
            if(f[33] <= 0.48838223)
            {
               return -0.00747808;
            }
            else
            {
               return 0.00469879;
            }
         }
         else
         {
            if(f[27] <= 0.26881636)
            {
               return 0.02019349;
            }
            else
            {
               return 0.00331532;
            }
         }
      }
      else
      {
         if(f[33] <= 0.44583801)
         {
            return 0.00724346;
         }
         else
         {
            if(f[9] <= 61.88055696)
            {
               return -0.00128305;
            }
            else
            {
               return -0.01510421;
            }
         }
      }
   }
}

double AQ_M4_Tree_67(const double &f[])
{
   if(f[7] <= -0.84156959)
   {
      if(f[33] <= 3.17344510)
      {
         if(f[7] <= -1.22168543)
         {
            return 0.00175547;
         }
         else
         {
            if(f[22] <= 0.53343851)
            {
               return -0.00926174;
            }
            else
            {
               return 0.01291494;
            }
         }
      }
      else
      {
         if(f[37] <= 0.95642798)
         {
            return -0.01345734;
         }
         else
         {
            return 0.00216870;
         }
      }
   }
   else
   {
      if(f[15] <= -1.09348678)
      {
         if(f[20] <= 39.28186019)
         {
            if(f[10] <= 0.62356202)
            {
               return 0.00457404;
            }
            else
            {
               return 0.01691298;
            }
         }
         else
         {
            if(f[9] <= 36.53388464)
            {
               return -0.00628332;
            }
            else
            {
               return 0.01068253;
            }
         }
      }
      else
      {
         if(f[7] <= 2.28909368)
         {
            if(f[6] <= 43.37198201)
            {
               return -0.00037290;
            }
            else
            {
               return 0.00790540;
            }
         }
         else
         {
            return -0.00902203;
         }
      }
   }
}

double AQ_M4_Tree_68(const double &f[])
{
   if(f[13] <= -0.63214302)
   {
      if(f[13] <= -0.72026804)
      {
         if(f[37] <= -0.63405362)
         {
            if(f[22] <= 0.22020453)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01517291;
            }
         }
         else
         {
            if(f[9] <= 58.35223853)
            {
               return -0.00105653;
            }
            else
            {
               return 0.01109962;
            }
         }
      }
      else
      {
         return -0.01999949;
      }
   }
   else
   {
      if(f[10] <= -1.11269069)
      {
         if(f[15] <= -1.98567540)
         {
            return -0.00241257;
         }
         else
         {
            if(f[23] <= 1.04708019)
            {
               return 0.02065775;
            }
            else
            {
               return 0.00380219;
            }
         }
      }
      else
      {
         if(f[13] <= 2.68985174)
         {
            if(f[12] <= 23.88230801)
            {
               return 0.00309224;
            }
            else
            {
               return -0.00107338;
            }
         }
         else
         {
            if(f[7] <= 2.06748549)
            {
               return 0.01915294;
            }
            else
            {
               return -0.00574341;
            }
         }
      }
   }
}

double AQ_M4_Tree_69(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[7] <= -0.84156959)
      {
         if(f[23] <= 0.74645452)
         {
            if(f[22] <= 0.23881512)
            {
               return -0.01499790;
            }
            else
            {
               return -0.00207471;
            }
         }
         else
         {
            if(f[12] <= 63.89411401)
            {
               return -0.00173001;
            }
            else
            {
               return 0.01510022;
            }
         }
      }
      else
      {
         if(f[10] <= -1.54879528)
         {
            if(f[36] <= 0.05056159)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01895493;
            }
         }
         else
         {
            if(f[10] <= -1.22026029)
            {
               return -0.01053127;
            }
            else
            {
               return 0.00136699;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.88878327)
      {
         return 0.00591680;
      }
      else
      {
         if(f[22] <= 0.52821302)
         {
            if(f[26] <= 1.07828155)
            {
               return -0.01871595;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00145614;
         }
      }
   }
}

double AQ_M4_Tree_70(const double &f[])
{
   if(f[13] <= -2.72601817)
   {
      if(f[7] <= -1.92273781)
      {
         return 0.00000000;
      }
      else
      {
         return -0.02051337;
      }
   }
   else
   {
      if(f[9] <= 36.93191565)
      {
         if(f[20] <= 50.14344061)
         {
            if(f[13] <= 2.39870471)
            {
               return -0.00067196;
            }
            else
            {
               return 0.01100626;
            }
         }
         else
         {
            if(f[13] <= 1.26335190)
            {
               return -0.01234271;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[30] <= 0.29731698)
         {
            if(f[16] <= -6.43679006)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01207150;
            }
         }
         else
         {
            if(f[18] <= -0.20472102)
            {
               return -0.00801498;
            }
            else
            {
               return 0.00208955;
            }
         }
      }
   }
}

double AQ_M4_Tree_71(const double &f[])
{
   if(f[33] <= 0.02253351)
   {
      if(f[6] <= 22.02272514)
      {
         return 0.00000000;
      }
      else
      {
         if(f[15] <= 0.14892267)
         {
            return -0.02060350;
         }
         else
         {
            return -0.00230409;
         }
      }
   }
   else
   {
      if(f[33] <= 1.43653133)
      {
         if(f[9] <= 49.91164000)
         {
            if(f[10] <= 1.56133948)
            {
               return 0.00148212;
            }
            else
            {
               return -0.00721321;
            }
         }
         else
         {
            if(f[0] <= 0.69050000)
            {
               return -0.00200234;
            }
            else
            {
               return 0.00960730;
            }
         }
      }
      else
      {
         if(f[9] <= 36.32204906)
         {
            if(f[15] <= -2.96404102)
            {
               return -0.01103910;
            }
            else
            {
               return -0.00208769;
            }
         }
         else
         {
            if(f[9] <= 61.02563165)
            {
               return 0.00326934;
            }
            else
            {
               return -0.00709166;
            }
         }
      }
   }
}

double AQ_M4_Tree_72(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[26] <= 1.02914373)
      {
         if(f[21] <= 0.05014320)
         {
            if(f[15] <= 1.25883857)
            {
               return 0.00050674;
            }
            else
            {
               return -0.00929535;
            }
         }
         else
         {
            if(f[15] <= 1.38870361)
            {
               return -0.00009800;
            }
            else
            {
               return 0.00581608;
            }
         }
      }
      else
      {
         if(f[33] <= 0.08475504)
         {
            return 0.00732844;
         }
         else
         {
            return -0.00431196;
         }
      }
   }
   else
   {
      if(f[16] <= -2.28330608)
      {
         if(f[9] <= 36.69202639)
         {
            if(f[26] <= 0.50544227)
            {
               return -0.01509439;
            }
            else
            {
               return 0.00231164;
            }
         }
         else
         {
            if(f[10] <= -1.40084436)
            {
               return -0.00152388;
            }
            else
            {
               return 0.02284705;
            }
         }
      }
      else
      {
         if(f[22] <= 0.67754369)
         {
            return -0.01484917;
         }
         else
         {
            return 0.00036614;
         }
      }
   }
}

double AQ_M4_Tree_73(const double &f[])
{
   if(f[33] <= 1.42044042)
   {
      if(f[30] <= 0.83608652)
      {
         if(f[23] <= 1.50635068)
         {
            if(f[13] <= 1.81483812)
            {
               return 0.00076937;
            }
            else
            {
               return 0.00849577;
            }
         }
         else
         {
            if(f[13] <= 1.48170608)
            {
               return 0.02060620;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[17] <= 0.67353914)
         {
            if(f[23] <= 0.78859679)
            {
               return 0.00418726;
            }
            else
            {
               return -0.00681656;
            }
         }
         else
         {
            return 0.01787899;
         }
      }
   }
   else
   {
      if(f[4] <= 4.50000000)
      {
         if(f[23] <= 0.78859679)
         {
            if(f[9] <= 39.06253260)
            {
               return -0.00871282;
            }
            else
            {
               return 0.00159245;
            }
         }
         else
         {
            return 0.00116392;
         }
      }
      else
      {
         if(f[15] <= 3.13020106)
         {
            return -0.01156181;
         }
         else
         {
            return 0.00107538;
         }
      }
   }
}

double AQ_M4_Tree_74(const double &f[])
{
   if(f[7] <= 2.28909368)
   {
      if(f[13] <= 2.61565340)
      {
         if(f[15] <= 4.13291942)
         {
            if(f[9] <= 70.34310620)
            {
               return -0.00040277;
            }
            else
            {
               return 0.01216164;
            }
         }
         else
         {
            if(f[9] <= 32.83678192)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01670163;
            }
         }
      }
      else
      {
         if(f[7] <= 0.56377765)
         {
            return -0.00197425;
         }
         else
         {
            if(f[9] <= 57.45244077)
            {
               return 0.02910045;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[17] <= -0.01975972)
      {
         if(f[23] <= 1.03034483)
         {
            return 0.01202789;
         }
         else
         {
            return -0.00320007;
         }
      }
      else
      {
         if(f[34] <= 0.45209518)
         {
            return 0.00180258;
         }
         else
         {
            if(f[22] <= 0.27026267)
            {
               return -0.02474930;
            }
            else
            {
               return -0.00593575;
            }
         }
      }
   }
}

double AQ_M4_Tree_75(const double &f[])
{
   if(f[12] <= 35.14599313)
   {
      if(f[16] <= 7.06121130)
      {
         if(f[37] <= -0.91037614)
         {
            if(f[22] <= 0.14430342)
            {
               return 0.00123824;
            }
            else
            {
               return -0.01146160;
            }
         }
         else
         {
            if(f[9] <= 16.45108568)
            {
               return 0.01135950;
            }
            else
            {
               return -0.00029197;
            }
         }
      }
      else
      {
         return -0.00913917;
      }
   }
   else
   {
      if(f[12] <= 37.75463030)
      {
         if(f[29] <= 0.35429811)
         {
            return 0.00000000;
         }
         else
         {
            if(f[22] <= 0.49843623)
            {
               return 0.01900823;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[16] <= 3.40778133)
         {
            if(f[9] <= 58.89960554)
            {
               return -0.00242449;
            }
            else
            {
               return 0.00904698;
            }
         }
         else
         {
            if(f[9] <= 40.83720725)
            {
               return 0.00974521;
            }
            else
            {
               return -0.00047315;
            }
         }
      }
   }
}

double AQ_M4_Tree_76(const double &f[])
{
   if(f[13] <= 2.72003744)
   {
      if(f[31] <= 3.32666412)
      {
         if(f[31] <= 1.55956344)
         {
            if(f[27] <= 0.56424967)
            {
               return 0.00012901;
            }
            else
            {
               return -0.00391581;
            }
         }
         else
         {
            if(f[12] <= 25.74949680)
            {
               return 0.01094768;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         return -0.01514003;
      }
   }
   else
   {
      if(f[7] <= 1.98498717)
      {
         if(f[18] <= 0.07547950)
         {
            return 0.02637380;
         }
         else
         {
            return 0.00144864;
         }
      }
      else
      {
         return -0.00679776;
      }
   }
}

double AQ_M4_Tree_77(const double &f[])
{
   if(f[7] <= -0.87415838)
   {
      if(f[15] <= -3.35866982)
      {
         if(f[21] <= -0.32094770)
         {
            return 0.00000000;
         }
         else
         {
            return -0.02087086;
         }
      }
      else
      {
         if(f[22] <= 0.66662103)
         {
            return -0.00226001;
         }
         else
         {
            return 0.01676255;
         }
      }
   }
   else
   {
      if(f[15] <= -1.06558828)
      {
         if(f[6] <= 31.27687629)
         {
            if(f[20] <= 38.38894970)
            {
               return 0.00587193;
            }
            else
            {
               return -0.00789361;
            }
         }
         else
         {
            if(f[21] <= -0.18976191)
            {
               return 0.00253217;
            }
            else
            {
               return 0.01894654;
            }
         }
      }
      else
      {
         if(f[6] <= 24.22130000)
         {
            if(f[31] <= 1.22034896)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00884513;
            }
         }
         else
         {
            if(f[36] <= 0.06086361)
            {
               return 0.00131293;
            }
            else
            {
               return -0.00607365;
            }
         }
      }
   }
}

double AQ_M4_Tree_78(const double &f[])
{
   if(f[13] <= -0.41739710)
   {
      if(f[37] <= -0.25881905)
      {
         if(f[22] <= 0.18414954)
         {
            if(f[9] <= 25.27041906)
            {
               return 0.00915959;
            }
            else
            {
               return -0.00536619;
            }
         }
         else
         {
            return -0.01297111;
         }
      }
      else
      {
         if(f[18] <= 0.12111787)
         {
            if(f[10] <= -0.18288994)
            {
               return 0.00643339;
            }
            else
            {
               return -0.00376682;
            }
         }
         else
         {
            return -0.00515961;
         }
      }
   }
   else
   {
      if(f[15] <= -1.06558828)
      {
         if(f[16] <= -7.99865191)
         {
            return -0.00549135;
         }
         else
         {
            if(f[20] <= 45.43360408)
            {
               return 0.00889129;
            }
            else
            {
               return -0.00160131;
            }
         }
      }
      else
      {
         if(f[18] <= -0.21222426)
         {
            return -0.00621994;
         }
         else
         {
            if(f[10] <= -1.06517355)
            {
               return 0.01137108;
            }
            else
            {
               return 0.00050841;
            }
         }
      }
   }
}

double AQ_M4_Tree_79(const double &f[])
{
   if(f[13] <= 2.61565340)
   {
      if(f[16] <= 12.32636753)
      {
         if(f[10] <= 1.59294977)
         {
            if(f[16] <= 6.96226126)
            {
               return 0.00010074;
            }
            else
            {
               return -0.00533795;
            }
         }
         else
         {
            if(f[15] <= 1.54978690)
            {
               return -0.00962330;
            }
            else
            {
               return 0.00367022;
            }
         }
      }
      else
      {
         if(f[13] <= 0.69869054)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01781086;
         }
      }
   }
   else
   {
      if(f[10] <= 1.93044386)
      {
         if(f[12] <= 58.02596662)
         {
            return 0.00192610;
         }
         else
         {
            return 0.02280992;
         }
      }
      else
      {
         if(f[25] <= 0.81589744)
         {
            return 0.00000000;
         }
         else
         {
            return -0.00951651;
         }
      }
   }
}

double AQ_M4_Tree_80(const double &f[])
{
   if(f[9] <= 50.25952875)
   {
      if(f[13] <= -2.72601817)
      {
         return -0.01604179;
      }
      else
      {
         if(f[13] <= -2.18241500)
         {
            if(f[15] <= 0.98464178)
            {
               return 0.01291034;
            }
            else
            {
               return -0.00244040;
            }
         }
         else
         {
            if(f[23] <= 0.50258529)
            {
               return -0.00987114;
            }
            else
            {
               return 0.00002585;
            }
         }
      }
   }
   else
   {
      if(f[27] <= 0.70026056)
      {
         if(f[13] <= -1.36338339)
         {
            if(f[9] <= 67.77710891)
            {
               return -0.00823651;
            }
            else
            {
               return 0.00899363;
            }
         }
         else
         {
            if(f[0] <= 0.74350000)
            {
               return 0.00320596;
            }
            else
            {
               return 0.01528359;
            }
         }
      }
      else
      {
         if(f[28] <= 2.83305112)
         {
            return -0.01515345;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M4_Tree_81(const double &f[])
{
   if(f[13] <= -0.61679164)
   {
      if(f[36] <= 0.05430303)
      {
         if(f[9] <= 67.14154352)
         {
            if(f[13] <= -2.67362763)
            {
               return -0.01862037;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.02240638;
         }
      }
      else
      {
         if(f[9] <= 18.68676433)
         {
            if(f[6] <= 23.65745127)
            {
               return 0.01732061;
            }
            else
            {
               return -0.01354545;
            }
         }
         else
         {
            return -0.00824372;
         }
      }
   }
   else
   {
      if(f[10] <= -1.11269069)
      {
         if(f[36] <= 0.07350818)
         {
            return 0.01541771;
         }
         else
         {
            return -0.00034982;
         }
      }
      else
      {
         if(f[7] <= 0.75422439)
         {
            if(f[9] <= 44.89538370)
            {
               return -0.00045926;
            }
            else
            {
               return -0.01203885;
            }
         }
         else
         {
            if(f[36] <= 0.05610267)
            {
               return 0.00703214;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M4_Tree_82(const double &f[])
{
   if(f[7] <= 0.86894053)
   {
      if(f[37] <= 0.22695468)
      {
         if(f[33] <= 1.82133101)
         {
            if(f[10] <= 0.67696049)
            {
               return -0.00253761;
            }
            else
            {
               return 0.00459734;
            }
         }
         else
         {
            if(f[34] <= 2.12378074)
            {
               return -0.01344618;
            }
            else
            {
               return -0.00090639;
            }
         }
      }
      else
      {
         if(f[22] <= 0.05857093)
         {
            if(f[10] <= -0.34162101)
            {
               return 0.00012706;
            }
            else
            {
               return -0.01147916;
            }
         }
         else
         {
            if(f[7] <= -2.19452693)
            {
               return 0.01205389;
            }
            else
            {
               return 0.00154985;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.80687107)
      {
         return 0.00654445;
      }
      else
      {
         if(f[24] <= 1.15870875)
         {
            return -0.00288873;
         }
         else
         {
            if(f[27] <= 0.02215431)
            {
               return -0.00753270;
            }
            else
            {
               return 0.00422855;
            }
         }
      }
   }
}

double AQ_M4_Tree_83(const double &f[])
{
   if(f[33] <= 0.02253351)
   {
      if(f[24] <= 1.50178273)
      {
         if(f[25] <= 0.75654168)
         {
            return -0.00159449;
         }
         else
         {
            return -0.01746351;
         }
      }
      else
      {
         return 0.00000000;
      }
   }
   else
   {
      if(f[33] <= 1.82133101)
      {
         if(f[12] <= 42.61362205)
         {
            if(f[12] <= 30.80184881)
            {
               return 0.00014296;
            }
            else
            {
               return 0.00661767;
            }
         }
         else
         {
            if(f[33] <= 0.51217878)
            {
               return 0.00144347;
            }
            else
            {
               return -0.00589123;
            }
         }
      }
      else
      {
         if(f[12] <= 46.55897038)
         {
            if(f[37] <= -0.99465189)
            {
               return 0.01214198;
            }
            else
            {
               return -0.00491002;
            }
         }
         else
         {
            if(f[12] <= 55.37256798)
            {
               return 0.00984434;
            }
            else
            {
               return -0.00237207;
            }
         }
      }
   }
}

double AQ_M4_Tree_84(const double &f[])
{
   if(f[9] <= 23.51047300)
   {
      if(f[7] <= -0.76858908)
      {
         if(f[9] <= 18.31033523)
         {
            return 0.00006841;
         }
         else
         {
            return -0.01487861;
         }
      }
      else
      {
         if(f[34] <= 0.79481806)
         {
            if(f[6] <= 30.79122838)
            {
               return -0.00173207;
            }
            else
            {
               return -0.01396592;
            }
         }
         else
         {
            if(f[21] <= 0.25313977)
            {
               return 0.00577446;
            }
            else
            {
               return -0.00585400;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -2.14814391)
      {
         if(f[27] <= 0.07036454)
         {
            return -0.00285884;
         }
         else
         {
            return 0.01199143;
         }
      }
      else
      {
         if(f[6] <= 50.18819487)
         {
            if(f[16] <= 11.31588819)
            {
               return 0.00086422;
            }
            else
            {
               return 0.01762178;
            }
         }
         else
         {
            if(f[27] <= 0.11355075)
            {
               return 0.00145752;
            }
            else
            {
               return -0.00892843;
            }
         }
      }
   }
}

double AQ_M4_Tree_85(const double &f[])
{
   if(f[27] <= 0.67948977)
   {
      if(f[7] <= 0.75422439)
      {
         if(f[6] <= 24.22130000)
         {
            if(f[6] <= 22.13165971)
            {
               return 0.00024498;
            }
            else
            {
               return 0.00831715;
            }
         }
         else
         {
            if(f[15] <= -0.15244825)
            {
               return 0.00020732;
            }
            else
            {
               return -0.00483588;
            }
         }
      }
      else
      {
         if(f[6] <= 40.10154935)
         {
            if(f[6] <= 35.42753672)
            {
               return 0.00228917;
            }
            else
            {
               return -0.00821201;
            }
         }
         else
         {
            if(f[7] <= 2.16286926)
            {
               return 0.01425571;
            }
            else
            {
               return -0.00292165;
            }
         }
      }
   }
   else
   {
      if(f[27] <= 0.73532129)
      {
         if(f[36] <= 0.07232899)
         {
            return -0.01438103;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[9] <= 50.54234350)
         {
            return 0.00116596;
         }
         else
         {
            return -0.01042783;
         }
      }
   }
}

double AQ_M4_Tree_86(const double &f[])
{
   if(f[7] <= -0.39896918)
   {
      if(f[9] <= 21.67832654)
      {
         if(f[9] <= 18.39029615)
         {
            if(f[24] <= 0.87694165)
            {
               return -0.00867759;
            }
            else
            {
               return 0.01416508;
            }
         }
         else
         {
            return -0.01613438;
         }
      }
      else
      {
         if(f[18] <= 0.19559339)
         {
            return 0.00122259;
         }
         else
         {
            return -0.00461731;
         }
      }
   }
   else
   {
      if(f[7] <= 2.06748549)
      {
         if(f[6] <= 41.51368578)
         {
            if(f[10] <= -0.77369337)
            {
               return -0.00557874;
            }
            else
            {
               return 0.00168363;
            }
         }
         else
         {
            if(f[9] <= 28.53078843)
            {
               return -0.00109043;
            }
            else
            {
               return 0.01683231;
            }
         }
      }
      else
      {
         if(f[0] <= 0.71250000)
         {
            return -0.01258243;
         }
         else
         {
            if(f[38] <= -0.77259657)
            {
               return -0.01035067;
            }
            else
            {
               return 0.00690393;
            }
         }
      }
   }
}

double AQ_M4_Tree_87(const double &f[])
{
   if(f[13] <= -0.61679164)
   {
      if(f[12] <= 41.51921335)
      {
         if(f[12] <= 16.04066684)
         {
            return 0.00831798;
         }
         else
         {
            if(f[12] <= 23.88230801)
            {
               return -0.01234073;
            }
            else
            {
               return -0.00369850;
            }
         }
      }
      else
      {
         if(f[22] <= 0.64474485)
         {
            if(f[12] <= 73.37257170)
            {
               return -0.00060214;
            }
            else
            {
               return 0.01662375;
            }
         }
         else
         {
            return 0.01804729;
         }
      }
   }
   else
   {
      if(f[20] <= 56.61992912)
      {
         if(f[25] <= 0.66811140)
         {
            if(f[38] <= -0.83146961)
            {
               return -0.00085800;
            }
            else
            {
               return 0.00675020;
            }
         }
         else
         {
            if(f[21] <= 0.09360124)
            {
               return -0.00151805;
            }
            else
            {
               return 0.00338455;
            }
         }
      }
      else
      {
         if(f[28] <= 2.07031794)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01690932;
         }
      }
   }
}

double AQ_M4_Tree_88(const double &f[])
{
   if(f[13] <= -0.61679164)
   {
      if(f[13] <= -0.72026804)
      {
         if(f[12] <= 73.37257170)
         {
            if(f[21] <= 0.46148855)
            {
               return -0.00271838;
            }
            else
            {
               return 0.00972924;
            }
         }
         else
         {
            return 0.01387926;
         }
      }
      else
      {
         if(f[18] <= 0.14064793)
         {
            return -0.01977238;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[10] <= -1.11269069)
      {
         if(f[2] <= 0.00000000)
         {
            if(f[19] <= -0.15326445)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01884875;
            }
         }
         else
         {
            return -0.00256544;
         }
      }
      else
      {
         if(f[7] <= 0.68360494)
         {
            if(f[7] <= 0.49835843)
            {
               return -0.00029292;
            }
            else
            {
               return -0.01105620;
            }
         }
         else
         {
            if(f[15] <= -1.40952124)
            {
               return 0.01271023;
            }
            else
            {
               return 0.00199419;
            }
         }
      }
   }
}

double AQ_M4_Tree_89(const double &f[])
{
   if(f[25] <= 0.76944739)
   {
      if(f[22] <= 0.31110474)
      {
         if(f[7] <= -0.94618824)
         {
            if(f[37] <= -0.16280826)
            {
               return -0.00896354;
            }
            else
            {
               return 0.00362273;
            }
         }
         else
         {
            if(f[15] <= -0.35962981)
            {
               return 0.01207342;
            }
            else
            {
               return 0.00188437;
            }
         }
      }
      else
      {
         if(f[9] <= 36.93191565)
         {
            return -0.00400240;
         }
         else
         {
            return 0.00392206;
         }
      }
   }
   else
   {
      if(f[13] <= -0.63214302)
      {
         if(f[18] <= 0.03381177)
         {
            if(f[22] <= 0.34681604)
            {
               return 0.00372189;
            }
            else
            {
               return -0.01026219;
            }
         }
         else
         {
            if(f[15] <= 2.16927487)
            {
               return -0.01155335;
            }
            else
            {
               return 0.00193572;
            }
         }
      }
      else
      {
         if(f[9] <= 23.89030501)
         {
            return -0.00354647;
         }
         else
         {
            return 0.00153404;
         }
      }
   }
}

double AQ_M4_Tree_90(const double &f[])
{
   if(f[12] <= 34.54571287)
   {
      if(f[16] <= 7.06121130)
      {
         if(f[13] <= -0.61679164)
         {
            if(f[9] <= 19.71225851)
            {
               return 0.00475090;
            }
            else
            {
               return -0.00599838;
            }
         }
         else
         {
            if(f[31] <= -0.75949364)
            {
               return 0.01003578;
            }
            else
            {
               return 0.00005253;
            }
         }
      }
      else
      {
         if(f[16] <= 11.31588819)
         {
            return -0.01189880;
         }
         else
         {
            return 0.00492877;
         }
      }
   }
   else
   {
      if(f[21] <= 0.13099033)
      {
         if(f[6] <= 30.28676004)
         {
            return -0.00376215;
         }
         else
         {
            if(f[7] <= -0.50682279)
            {
               return -0.00262479;
            }
            else
            {
               return 0.00617676;
            }
         }
      }
      else
      {
         if(f[23] <= 1.17219816)
         {
            if(f[38] <= -0.88144907)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01116272;
            }
         }
         else
         {
            return -0.00501873;
         }
      }
   }
}

double AQ_M4_Tree_91(const double &f[])
{
   if(f[7] <= -2.14814391)
   {
      if(f[27] <= 0.07775588)
      {
         if(f[18] <= 0.10760762)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01268699;
         }
      }
      else
      {
         if(f[35] <= 1.21938136)
         {
            return 0.00000000;
         }
         else
         {
            if(f[15] <= 0.44751243)
            {
               return 0.01712353;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -2.01515801)
      {
         if(f[34] <= 4.15835243)
         {
            return -0.01849425;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[20] <= 50.14344061)
         {
            if(f[7] <= -0.87415838)
            {
               return -0.00249683;
            }
            else
            {
               return 0.00137690;
            }
         }
         else
         {
            if(f[28] <= 2.54122194)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01273180;
            }
         }
      }
   }
}

double AQ_M4_Tree_92(const double &f[])
{
   if(f[18] <= -0.21222426)
   {
      if(f[18] <= -0.35865434)
      {
         return 0.00126454;
      }
      else
      {
         if(f[12] <= 20.05380992)
         {
            return 0.00509182;
         }
         else
         {
            if(f[37] <= -0.91037614)
            {
               return 0.00156637;
            }
            else
            {
               return -0.01020368;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.69558161)
      {
         if(f[18] <= 0.05920423)
         {
            if(f[24] <= 0.63569207)
            {
               return -0.00487687;
            }
            else
            {
               return 0.00351429;
            }
         }
         else
         {
            if(f[12] <= 15.45262406)
            {
               return 0.01145883;
            }
            else
            {
               return -0.00357104;
            }
         }
      }
      else
      {
         if(f[36] <= 0.02239964)
         {
            if(f[37] <= -0.35206145)
            {
               return 0.00100130;
            }
            else
            {
               return -0.01567873;
            }
         }
         else
         {
            if(f[7] <= 1.74211365)
            {
               return 0.00626998;
            }
            else
            {
               return -0.00139068;
            }
         }
      }
   }
}

double AQ_M4_Tree_93(const double &f[])
{
   if(f[6] <= 50.48612528)
   {
      if(f[13] <= -0.50914435)
      {
         if(f[9] <= 21.18067481)
         {
            if(f[10] <= -0.79733914)
            {
               return -0.00643494;
            }
            else
            {
               return 0.01056317;
            }
         }
         else
         {
            if(f[12] <= 49.29462752)
            {
               return -0.00560319;
            }
            else
            {
               return 0.00377074;
            }
         }
      }
      else
      {
         if(f[9] <= 23.62215564)
         {
            return -0.00226691;
         }
         else
         {
            if(f[10] <= 2.02769260)
            {
               return 0.00557393;
            }
            else
            {
               return -0.00181310;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.27330093)
      {
         if(f[12] <= 41.42990343)
         {
            return -0.01450246;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[23] <= 0.95079479)
         {
            if(f[13] <= 0.54696199)
            {
               return 0.01827965;
            }
            else
            {
               return -0.00373158;
            }
         }
         else
         {
            return -0.00479861;
         }
      }
   }
}

double AQ_M4_Tree_94(const double &f[])
{
   if(f[36] <= 0.06086361)
   {
      if(f[16] <= 5.42924001)
      {
         if(f[7] <= -2.19452693)
         {
            return 0.00927964;
         }
         else
         {
            if(f[6] <= 53.77459773)
            {
               return 0.00048489;
            }
            else
            {
               return -0.01381282;
            }
         }
      }
      else
      {
         if(f[7] <= 2.12611933)
         {
            if(f[9] <= 27.41548411)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01579610;
            }
         }
         else
         {
            if(f[9] <= 62.71715165)
            {
               return 0.00322954;
            }
            else
            {
               return -0.01733075;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 15.92198762)
      {
         return 0.01224606;
      }
      else
      {
         if(f[35] <= 1.73771188)
         {
            if(f[37] <= 0.35206145)
            {
               return -0.00375130;
            }
            else
            {
               return 0.00448042;
            }
         }
         else
         {
            if(f[6] <= 20.90170494)
            {
               return 0.00142353;
            }
            else
            {
               return -0.00689987;
            }
         }
      }
   }
}

double AQ_M4_Tree_95(const double &f[])
{
   if(f[36] <= 0.03296328)
   {
      if(f[13] <= 1.36338339)
      {
         if(f[13] <= 0.98437816)
         {
            if(f[13] <= -1.38268997)
            {
               return 0.00765170;
            }
            else
            {
               return -0.00355406;
            }
         }
         else
         {
            if(f[1] <= 0.00000000)
            {
               return 0.00298235;
            }
            else
            {
               return 0.02218090;
            }
         }
      }
      else
      {
         if(f[12] <= 57.01561927)
         {
            if(f[6] <= 40.54711289)
            {
               return -0.01851162;
            }
            else
            {
               return 0.00381850;
            }
         }
         else
         {
            return 0.00414738;
         }
      }
   }
   else
   {
      if(f[18] <= -0.20472102)
      {
         if(f[13] <= 1.33551817)
         {
            if(f[38] <= 0.06540313)
            {
               return -0.00218818;
            }
            else
            {
               return -0.01259384;
            }
         }
         else
         {
            if(f[20] <= 35.26463675)
            {
               return -0.00447398;
            }
            else
            {
               return 0.01174134;
            }
         }
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_M4_Tree_96(const double &f[])
{
   if(f[31] <= -0.23295689)
   {
      if(f[17] <= -0.43797917)
      {
         return -0.00323158;
      }
      else
      {
         if(f[16] <= 4.45418579)
         {
            if(f[37] <= -0.16280826)
            {
               return 0.00161415;
            }
            else
            {
               return 0.01152492;
            }
         }
         else
         {
            if(f[27] <= 0.30252178)
            {
               return 0.01090847;
            }
            else
            {
               return -0.01116979;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.06086361)
      {
         if(f[7] <= 0.30107217)
         {
            if(f[7] <= -2.19452693)
            {
               return 0.00856075;
            }
            else
            {
               return -0.00301541;
            }
         }
         else
         {
            if(f[31] <= -0.13017974)
            {
               return -0.01147215;
            }
            else
            {
               return 0.00527827;
            }
         }
      }
      else
      {
         if(f[10] <= -2.54940411)
         {
            return 0.01317993;
         }
         else
         {
            if(f[6] <= 47.99529831)
            {
               return -0.00246444;
            }
            else
            {
               return -0.01326751;
            }
         }
      }
   }
}

double AQ_M4_Tree_97(const double &f[])
{
   if(f[9] <= 26.15275700)
   {
      if(f[21] <= 0.20626123)
      {
         return 0.00020627;
      }
      else
      {
         if(f[9] <= 18.68676433)
         {
            return 0.00022193;
         }
         else
         {
            if(f[37] <= -0.84874751)
            {
               return 0.00015055;
            }
            else
            {
               return -0.01421806;
            }
         }
      }
   }
   else
   {
      if(f[21] <= 0.20347894)
      {
         if(f[15] <= 1.15095772)
         {
            if(f[12] <= 51.03305701)
            {
               return 0.00200151;
            }
            else
            {
               return -0.00409508;
            }
         }
         else
         {
            if(f[35] <= 1.60291981)
            {
               return -0.01123528;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[12] <= 46.33575651)
         {
            if(f[12] <= 38.44583375)
            {
               return 0.00445364;
            }
            else
            {
               return -0.00870948;
            }
         }
         else
         {
            if(f[33] <= 2.29088948)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01771266;
            }
         }
      }
   }
}

double AQ_M4_Tree_98(const double &f[])
{
   if(f[0] <= 0.87950000)
   {
      if(f[25] <= 0.76944739)
      {
         if(f[32] <= 2.64998544)
         {
            if(f[25] <= 0.74437898)
            {
               return 0.00072472;
            }
            else
            {
               return 0.00756078;
            }
         }
         else
         {
            if(f[12] <= 47.50462952)
            {
               return -0.01132323;
            }
            else
            {
               return 0.00464060;
            }
         }
      }
      else
      {
         if(f[21] <= 0.28190624)
         {
            if(f[18] <= 0.03381177)
            {
               return -0.00042955;
            }
            else
            {
               return -0.00598895;
            }
         }
         else
         {
            if(f[32] <= 1.48761573)
            {
               return 0.01267744;
            }
            else
            {
               return -0.00001907;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.11089999)
      {
         if(f[14] <= 0.36744022)
         {
            return 0.00314557;
         }
         else
         {
            return -0.00577171;
         }
      }
      else
      {
         if(f[32] <= 1.88973163)
         {
            return 0.01955199;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M4_Tree_99(const double &f[])
{
   if(f[36] <= 0.03791367)
   {
      if(f[15] <= 2.85787270)
      {
         if(f[15] <= 1.73314907)
         {
            if(f[15] <= -0.03696358)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00700126;
            }
         }
         else
         {
            return -0.00701464;
         }
      }
      else
      {
         return 0.00942800;
      }
   }
   else
   {
      if(f[23] <= 0.99676233)
      {
         if(f[18] <= -0.20472102)
         {
            if(f[16] <= 11.31588819)
            {
               return -0.00807484;
            }
            else
            {
               return 0.00633062;
            }
         }
         else
         {
            if(f[24] <= 0.59457476)
            {
               return -0.00342459;
            }
            else
            {
               return 0.00442222;
            }
         }
      }
      else
      {
         if(f[7] <= 1.98498717)
         {
            if(f[18] <= 0.03619770)
            {
               return 0.00108066;
            }
            else
            {
               return -0.00445746;
            }
         }
         else
         {
            if(f[34] <= 0.21249633)
            {
               return 0.00189837;
            }
            else
            {
               return -0.01566837;
            }
         }
      }
   }
}

double AQ_M4_Tree_100(const double &f[])
{
   if(f[13] <= 0.62691085)
   {
      if(f[16] <= 6.44684897)
      {
         if(f[10] <= 1.41183723)
         {
            if(f[13] <= -0.50914435)
            {
               return -0.00149094;
            }
            else
            {
               return 0.00248042;
            }
         }
         else
         {
            return -0.01363050;
         }
      }
      else
      {
         if(f[13] <= -0.54751480)
         {
            if(f[13] <= -1.06866617)
            {
               return -0.01077580;
            }
            else
            {
               return 0.01203464;
            }
         }
         else
         {
            if(f[24] <= 0.57879507)
            {
               return 0.00020729;
            }
            else
            {
               return -0.01945324;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.72767041)
      {
         return 0.01655824;
      }
      else
      {
         if(f[37] <= -0.72947329)
         {
            if(f[34] <= 0.92905106)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01168701;
            }
         }
         else
         {
            if(f[33] <= 0.57213666)
            {
               return 0.00396179;
            }
            else
            {
               return -0.00220377;
            }
         }
      }
   }
}

double AQ_M4_Tree_101(const double &f[])
{
   if(f[0] <= 0.87950000)
   {
      if(f[0] <= 0.76550000)
      {
         if(f[31] <= 2.52599097)
         {
            if(f[7] <= 2.20564594)
            {
               return 0.00165199;
            }
            else
            {
               return -0.00537483;
            }
         }
         else
         {
            if(f[38] <= 0.88144907)
            {
               return -0.01563604;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[14] <= 2.35014730)
         {
            if(f[0] <= 0.77850000)
            {
               return -0.00868451;
            }
            else
            {
               return -0.00163315;
            }
         }
         else
         {
            if(f[9] <= 25.90628203)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01736574;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 49.29462752)
      {
         if(f[6] <= 39.68991894)
         {
            if(f[36] <= 0.07969829)
            {
               return 0.01865090;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00072093;
         }
      }
      else
      {
         return -0.00164701;
      }
   }
}

double AQ_M4_Tree_102(const double &f[])
{
   if(f[7] <= 0.83647514)
   {
      if(f[23] <= 0.72542932)
      {
         if(f[10] <= 0.33439146)
         {
            if(f[10] <= 0.07515252)
            {
               return -0.00537884;
            }
            else
            {
               return -0.02205717;
            }
         }
         else
         {
            if(f[6] <= 27.26066160)
            {
               return 0.01103784;
            }
            else
            {
               return -0.00353532;
            }
         }
      }
      else
      {
         return 0.00013096;
      }
   }
   else
   {
      if(f[6] <= 40.10154935)
      {
         if(f[9] <= 22.32738611)
         {
            if(f[7] <= 1.16562336)
            {
               return 0.01540066;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= 2.68985174)
            {
               return -0.00236241;
            }
            else
            {
               return 0.01502616;
            }
         }
      }
      else
      {
         if(f[7] <= 2.04079135)
         {
            if(f[9] <= 27.50234534)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01813718;
            }
         }
         else
         {
            return -0.00151784;
         }
      }
   }
}

double AQ_M4_Tree_103(const double &f[])
{
   if(f[20] <= 50.14344061)
   {
      if(f[15] <= 3.43089745)
      {
         if(f[15] <= -3.35866982)
         {
            return -0.00612424;
         }
         else
         {
            if(f[15] <= -1.03714777)
            {
               return 0.00447152;
            }
            else
            {
               return -0.00003839;
            }
         }
      }
      else
      {
         if(f[20] <= 33.41764260)
         {
            if(f[16] <= 11.74853531)
            {
               return -0.00611846;
            }
            else
            {
               return 0.01220559;
            }
         }
         else
         {
            if(f[36] <= 0.06152156)
            {
               return 0.01847553;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 37.14291941)
      {
         if(f[25] <= 0.94121112)
         {
            return -0.01230941;
         }
         else
         {
            return 0.00039989;
         }
      }
      else
      {
         if(f[15] <= -3.22526836)
         {
            return 0.01541085;
         }
         else
         {
            if(f[17] <= 0.54740303)
            {
               return -0.01189159;
            }
            else
            {
               return 0.00071200;
            }
         }
      }
   }
}

double AQ_M4_Tree_104(const double &f[])
{
   if(f[34] <= 0.06230786)
   {
      if(f[12] <= 43.13305973)
      {
         if(f[12] <= 35.88645144)
         {
            if(f[29] <= 1.47471621)
            {
               return -0.00064685;
            }
            else
            {
               return 0.01565065;
            }
         }
         else
         {
            return 0.02400934;
         }
      }
      else
      {
         if(f[38] <= -0.22695468)
         {
            return -0.01147923;
         }
         else
         {
            return 0.00385584;
         }
      }
   }
   else
   {
      if(f[10] <= -1.54879528)
      {
         if(f[38] <= -0.63405362)
         {
            if(f[10] <= -2.12964307)
            {
               return -0.00019638;
            }
            else
            {
               return 0.01713310;
            }
         }
         else
         {
            if(f[13] <= -1.41722419)
            {
               return -0.00413331;
            }
            else
            {
               return 0.00587771;
            }
         }
      }
      else
      {
         if(f[13] <= -2.50008689)
         {
            return -0.01803582;
         }
         else
         {
            if(f[12] <= 58.02596662)
            {
               return -0.00121021;
            }
            else
            {
               return 0.00576527;
            }
         }
      }
   }
}

double AQ_M4_Tree_105(const double &f[])
{
   if(f[36] <= 0.06086361)
   {
      if(f[7] <= 0.12470959)
      {
         if(f[33] <= 4.04214774)
         {
            if(f[7] <= -2.19452693)
            {
               return 0.01107100;
            }
            else
            {
               return -0.00035580;
            }
         }
         else
         {
            return -0.00874252;
         }
      }
      else
      {
         if(f[27] <= 0.46282476)
         {
            if(f[10] <= 0.02327056)
            {
               return 0.01268753;
            }
            else
            {
               return 0.00338001;
            }
         }
         else
         {
            if(f[12] <= 43.59007268)
            {
               return -0.00764184;
            }
            else
            {
               return 0.00477780;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.50667113)
      {
         if(f[9] <= 42.47639614)
         {
            return -0.00448488;
         }
         else
         {
            return 0.00250357;
         }
      }
      else
      {
         if(f[35] <= 1.67547614)
         {
            return 0.00810949;
         }
         else
         {
            if(f[15] <= -1.26195084)
            {
               return 0.01257550;
            }
            else
            {
               return -0.00362941;
            }
         }
      }
   }
}

double AQ_M4_Tree_106(const double &f[])
{
   if(f[0] <= 0.87950000)
   {
      if(f[33] <= 0.02253351)
      {
         if(f[36] <= 0.04806166)
         {
            return 0.00000000;
         }
         else
         {
            if(f[26] <= 0.31985347)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02046504;
            }
         }
      }
      else
      {
         if(f[31] <= 2.61055328)
         {
            if(f[31] <= 1.69967111)
            {
               return 0.00008912;
            }
            else
            {
               return 0.00563179;
            }
         }
         else
         {
            if(f[10] <= 1.01535644)
            {
               return -0.01281299;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.80687107)
      {
         return -0.00198103;
      }
      else
      {
         if(f[30] <= 0.59251445)
         {
            return 0.00000000;
         }
         else
         {
            if(f[32] <= 2.01084918)
            {
               return 0.01902568;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M4_Tree_107(const double &f[])
{
   if(f[13] <= -2.72601817)
   {
      if(f[9] <= 57.45244077)
      {
         return -0.01944752;
      }
      else
      {
         return 0.00000000;
      }
   }
   else
   {
      if(f[12] <= 64.63259596)
      {
         if(f[16] <= 12.32636753)
         {
            if(f[30] <= 0.87717812)
            {
               return 0.00075258;
            }
            else
            {
               return -0.00256489;
            }
         }
         else
         {
            if(f[7] <= 2.20564594)
            {
               return 0.02024563;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[7] <= -0.78852481)
         {
            if(f[26] <= 0.65080019)
            {
               return 0.02445482;
            }
            else
            {
               return 0.00315991;
            }
         }
         else
         {
            if(f[7] <= -0.03603430)
            {
               return -0.01275488;
            }
            else
            {
               return 0.00619954;
            }
         }
      }
   }
}

double AQ_M4_Tree_108(const double &f[])
{
   if(f[13] <= -2.72601817)
   {
      if(f[7] <= -1.88878327)
      {
         return 0.00000000;
      }
      else
      {
         return -0.01823660;
      }
   }
   else
   {
      if(f[33] <= 1.43653133)
      {
         if(f[33] <= 0.85457718)
         {
            if(f[13] <= 0.23039377)
            {
               return -0.00191150;
            }
            else
            {
               return 0.00228079;
            }
         }
         else
         {
            if(f[24] <= 1.21981016)
            {
               return 0.00193051;
            }
            else
            {
               return 0.01034231;
            }
         }
      }
      else
      {
         if(f[36] <= 0.06152156)
         {
            if(f[16] <= 5.58893381)
            {
               return -0.00205740;
            }
            else
            {
               return 0.00605290;
            }
         }
         else
         {
            if(f[10] <= -2.12964307)
            {
               return 0.00854461;
            }
            else
            {
               return -0.00601006;
            }
         }
      }
   }
}

double AQ_M4_Tree_109(const double &f[])
{
   if(f[7] <= 2.28909368)
   {
      if(f[22] <= 0.53343851)
      {
         if(f[16] <= 10.94845364)
         {
            if(f[16] <= -10.91033273)
            {
               return -0.01035133;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[31] <= 0.97707511)
            {
               return 0.02263923;
            }
            else
            {
               return -0.00052534;
            }
         }
      }
      else
      {
         if(f[18] <= -0.15801697)
         {
            if(f[36] <= 0.03888268)
            {
               return 0.00495392;
            }
            else
            {
               return -0.00691591;
            }
         }
         else
         {
            if(f[6] <= 28.71672850)
            {
               return 0.01343471;
            }
            else
            {
               return 0.00073455;
            }
         }
      }
   }
   else
   {
      if(f[21] <= -0.09388915)
      {
         return 0.00867010;
      }
      else
      {
         if(f[38] <= 0.52778512)
         {
            if(f[24] <= 0.73258813)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01739845;
            }
         }
         else
         {
            return 0.00089931;
         }
      }
   }
}

double AQ_PredictModel_4(const double &f[])
{
   double raw = AQ_AI_RAW_BIAS_4;
   raw += AQ_M4_Tree_0(f);
   raw += AQ_M4_Tree_1(f);
   raw += AQ_M4_Tree_2(f);
   raw += AQ_M4_Tree_3(f);
   raw += AQ_M4_Tree_4(f);
   raw += AQ_M4_Tree_5(f);
   raw += AQ_M4_Tree_6(f);
   raw += AQ_M4_Tree_7(f);
   raw += AQ_M4_Tree_8(f);
   raw += AQ_M4_Tree_9(f);
   raw += AQ_M4_Tree_10(f);
   raw += AQ_M4_Tree_11(f);
   raw += AQ_M4_Tree_12(f);
   raw += AQ_M4_Tree_13(f);
   raw += AQ_M4_Tree_14(f);
   raw += AQ_M4_Tree_15(f);
   raw += AQ_M4_Tree_16(f);
   raw += AQ_M4_Tree_17(f);
   raw += AQ_M4_Tree_18(f);
   raw += AQ_M4_Tree_19(f);
   raw += AQ_M4_Tree_20(f);
   raw += AQ_M4_Tree_21(f);
   raw += AQ_M4_Tree_22(f);
   raw += AQ_M4_Tree_23(f);
   raw += AQ_M4_Tree_24(f);
   raw += AQ_M4_Tree_25(f);
   raw += AQ_M4_Tree_26(f);
   raw += AQ_M4_Tree_27(f);
   raw += AQ_M4_Tree_28(f);
   raw += AQ_M4_Tree_29(f);
   raw += AQ_M4_Tree_30(f);
   raw += AQ_M4_Tree_31(f);
   raw += AQ_M4_Tree_32(f);
   raw += AQ_M4_Tree_33(f);
   raw += AQ_M4_Tree_34(f);
   raw += AQ_M4_Tree_35(f);
   raw += AQ_M4_Tree_36(f);
   raw += AQ_M4_Tree_37(f);
   raw += AQ_M4_Tree_38(f);
   raw += AQ_M4_Tree_39(f);
   raw += AQ_M4_Tree_40(f);
   raw += AQ_M4_Tree_41(f);
   raw += AQ_M4_Tree_42(f);
   raw += AQ_M4_Tree_43(f);
   raw += AQ_M4_Tree_44(f);
   raw += AQ_M4_Tree_45(f);
   raw += AQ_M4_Tree_46(f);
   raw += AQ_M4_Tree_47(f);
   raw += AQ_M4_Tree_48(f);
   raw += AQ_M4_Tree_49(f);
   raw += AQ_M4_Tree_50(f);
   raw += AQ_M4_Tree_51(f);
   raw += AQ_M4_Tree_52(f);
   raw += AQ_M4_Tree_53(f);
   raw += AQ_M4_Tree_54(f);
   raw += AQ_M4_Tree_55(f);
   raw += AQ_M4_Tree_56(f);
   raw += AQ_M4_Tree_57(f);
   raw += AQ_M4_Tree_58(f);
   raw += AQ_M4_Tree_59(f);
   raw += AQ_M4_Tree_60(f);
   raw += AQ_M4_Tree_61(f);
   raw += AQ_M4_Tree_62(f);
   raw += AQ_M4_Tree_63(f);
   raw += AQ_M4_Tree_64(f);
   raw += AQ_M4_Tree_65(f);
   raw += AQ_M4_Tree_66(f);
   raw += AQ_M4_Tree_67(f);
   raw += AQ_M4_Tree_68(f);
   raw += AQ_M4_Tree_69(f);
   raw += AQ_M4_Tree_70(f);
   raw += AQ_M4_Tree_71(f);
   raw += AQ_M4_Tree_72(f);
   raw += AQ_M4_Tree_73(f);
   raw += AQ_M4_Tree_74(f);
   raw += AQ_M4_Tree_75(f);
   raw += AQ_M4_Tree_76(f);
   raw += AQ_M4_Tree_77(f);
   raw += AQ_M4_Tree_78(f);
   raw += AQ_M4_Tree_79(f);
   raw += AQ_M4_Tree_80(f);
   raw += AQ_M4_Tree_81(f);
   raw += AQ_M4_Tree_82(f);
   raw += AQ_M4_Tree_83(f);
   raw += AQ_M4_Tree_84(f);
   raw += AQ_M4_Tree_85(f);
   raw += AQ_M4_Tree_86(f);
   raw += AQ_M4_Tree_87(f);
   raw += AQ_M4_Tree_88(f);
   raw += AQ_M4_Tree_89(f);
   raw += AQ_M4_Tree_90(f);
   raw += AQ_M4_Tree_91(f);
   raw += AQ_M4_Tree_92(f);
   raw += AQ_M4_Tree_93(f);
   raw += AQ_M4_Tree_94(f);
   raw += AQ_M4_Tree_95(f);
   raw += AQ_M4_Tree_96(f);
   raw += AQ_M4_Tree_97(f);
   raw += AQ_M4_Tree_98(f);
   raw += AQ_M4_Tree_99(f);
   raw += AQ_M4_Tree_100(f);
   raw += AQ_M4_Tree_101(f);
   raw += AQ_M4_Tree_102(f);
   raw += AQ_M4_Tree_103(f);
   raw += AQ_M4_Tree_104(f);
   raw += AQ_M4_Tree_105(f);
   raw += AQ_M4_Tree_106(f);
   raw += AQ_M4_Tree_107(f);
   raw += AQ_M4_Tree_108(f);
   raw += AQ_M4_Tree_109(f);
   if(raw > 30.0) raw = 30.0;
   if(raw < -30.0) raw = -30.0;
   return 1.0 / (1.0 + MathExp(-raw));
}

double AQ_PredictWinProb(const double &f[])
{
   if(ArraySize(f) < 39) return 0.50;
   return (AQ_PredictModel_0(f) + AQ_PredictModel_1(f) + AQ_PredictModel_2(f) + AQ_PredictModel_3(f) + AQ_PredictModel_4(f)) / 5.0;
}

#endif
