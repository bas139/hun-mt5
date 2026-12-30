//+------------------------------------------------------------------+
//|                                      AuraQuant_TrainedAI.mqh     |
//|  Auto-generated 5-Seed Bagged LightGBM v5.0 trained on MT5 bars  |
//+------------------------------------------------------------------+
#ifndef __AURAQUANT_TRAINED_AI_MQH__
#define __AURAQUANT_TRAINED_AI_MQH__

#define AQ_AI_TRAINED_AT      "2026-12-30 11:26 UTC"
#define AQ_AI_TRAIN_SAMPLES   42770
#define AQ_AI_OOS_SAMPLES     14309
#define AQ_AI_OOS_RAW_WR      0.4246
#define AQ_AI_OOS_AI_WR       0.4888
#define AQ_AI_OOS_AI_PF       1.1610
#define AQ_AI_THR_GRADE_B     0.452404
#define AQ_AI_THR_GRADE_A     0.471494
#define AQ_AI_THR_GRADE_AP    0.495638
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
   if(f[36] <= 0.09039548)
   {
      if(f[7] <= -0.02042003)
      {
         if(f[38] <= 0.72236396)
         {
            return -0.28736700;
         }
         else
         {
            return -0.28142021;
         }
      }
      else
      {
         if(f[7] <= 0.40810123)
         {
            return -0.29371539;
         }
         else
         {
            if(f[36] <= 0.02470269)
            {
               return -0.28230151;
            }
            else
            {
               return -0.28962039;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.39263645)
      {
         if(f[31] <= -0.67233787)
         {
            if(f[16] <= -0.63477145)
            {
               return -0.29117414;
            }
            else
            {
               return -0.27952274;
            }
         }
         else
         {
            if(f[12] <= 27.57211071)
            {
               return -0.29586549;
            }
            else
            {
               return -0.29137411;
            }
         }
      }
      else
      {
         if(f[6] <= 29.31938387)
         {
            return -0.29258582;
         }
         else
         {
            if(f[38] <= 0.03271714)
            {
               return -0.27179990;
            }
            else
            {
               return -0.29390682;
            }
         }
      }
   }
}

double AQ_Tree_1(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[13] <= -1.12125791)
      {
         if(f[38] <= 0.78661891)
         {
            if(f[8] <= 0.00000000)
            {
               return 0.00031394;
            }
            else
            {
               return -0.00707282;
            }
         }
         else
         {
            if(f[7] <= -1.22431130)
            {
               return -0.00633957;
            }
            else
            {
               return 0.01070446;
            }
         }
      }
      else
      {
         if(f[31] <= 1.87170635)
         {
            if(f[16] <= 7.02555824)
            {
               return -0.00327691;
            }
            else
            {
               return -0.01215312;
            }
         }
         else
         {
            return 0.00436281;
         }
      }
   }
   else
   {
      if(f[13] <= 1.82018198)
      {
         if(f[5] <= -0.00000000)
         {
            if(f[7] <= -0.86347924)
            {
               return 0.00055451;
            }
            else
            {
               return 0.00773182;
            }
         }
         else
         {
            return 0.00018927;
         }
      }
      else
      {
         if(f[7] <= 1.89197920)
         {
            return 0.01036214;
         }
         else
         {
            return -0.00452579;
         }
      }
   }
}

double AQ_Tree_2(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.10682947)
      {
         if(f[33] <= 1.44642458)
         {
            if(f[12] <= 28.65508569)
            {
               return -0.00093024;
            }
            else
            {
               return 0.00428047;
            }
         }
         else
         {
            return -0.00260084;
         }
      }
      else
      {
         if(f[38] <= 0.78661891)
         {
            if(f[38] <= 0.13052619)
            {
               return -0.00423533;
            }
            else
            {
               return -0.01136953;
            }
         }
         else
         {
            if(f[13] <= -1.16249194)
            {
               return 0.01261771;
            }
            else
            {
               return -0.00287440;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01816389)
      {
         return 0.00994291;
      }
      else
      {
         if(f[23] <= 0.76694485)
         {
            if(f[28] <= 2.65016551)
            {
               return 0.00116271;
            }
            else
            {
               return 0.01019897;
            }
         }
         else
         {
            if(f[9] <= 57.05734107)
            {
               return 0.00062951;
            }
            else
            {
               return -0.01066031;
            }
         }
      }
   }
}

double AQ_Tree_3(const double &f[])
{
   if(f[13] <= 0.66749599)
   {
      if(f[12] <= 17.82578029)
      {
         if(f[11] <= 0.00000000)
         {
            if(f[13] <= -0.49722983)
            {
               return 0.00654301;
            }
            else
            {
               return -0.00615454;
            }
         }
         else
         {
            if(f[7] <= 0.66140896)
            {
               return 0.02099325;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[12] <= 33.43704083)
         {
            return -0.00268194;
         }
         else
         {
            if(f[12] <= 48.34517201)
            {
               return 0.00209253;
            }
            else
            {
               return -0.00305784;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 2.30209863)
      {
         if(f[10] <= 2.13447869)
         {
            if(f[18] <= -0.50195345)
            {
               return -0.00965439;
            }
            else
            {
               return 0.00321948;
            }
         }
         else
         {
            if(f[6] <= 20.71390477)
            {
               return 0.00897156;
            }
            else
            {
               return -0.00868942;
            }
         }
      }
      else
      {
         return 0.01132509;
      }
   }
}

double AQ_Tree_4(const double &f[])
{
   if(f[13] <= -0.28157929)
   {
      if(f[13] <= -1.12125791)
      {
         if(f[38] <= 0.95032354)
         {
            if(f[9] <= 46.17542190)
            {
               return -0.00191792;
            }
            else
            {
               return 0.00590100;
            }
         }
         else
         {
            return 0.00985925;
         }
      }
      else
      {
         if(f[23] <= 0.90625839)
         {
            if(f[37] <= 0.00000000)
            {
               return -0.01231955;
            }
            else
            {
               return -0.00331335;
            }
         }
         else
         {
            if(f[6] <= 35.33893579)
            {
               return 0.00041763;
            }
            else
            {
               return -0.00737111;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 1.82018198)
      {
         if(f[18] <= -0.43103805)
         {
            return -0.00726409;
         }
         else
         {
            return 0.00134253;
         }
      }
      else
      {
         if(f[10] <= 1.97254732)
         {
            return 0.01116527;
         }
         else
         {
            if(f[10] <= 2.28550961)
            {
               return -0.00913910;
            }
            else
            {
               return 0.01191547;
            }
         }
      }
   }
}

double AQ_Tree_5(const double &f[])
{
   if(f[36] <= 0.11814346)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[16] <= 3.22193787)
         {
            return -0.00040424;
         }
         else
         {
            if(f[36] <= 0.02839382)
            {
               return 0.00936427;
            }
            else
            {
               return 0.00088613;
            }
         }
      }
      else
      {
         return 0.00410503;
      }
   }
   else
   {
      if(f[37] <= 0.00000000)
      {
         if(f[30] <= 0.41818182)
         {
            if(f[38] <= -0.06540313)
            {
               return -0.00431380;
            }
            else
            {
               return 0.00735934;
            }
         }
         else
         {
            if(f[24] <= 0.64576822)
            {
               return -0.01632260;
            }
            else
            {
               return -0.00570788;
            }
         }
      }
      else
      {
         if(f[30] <= 0.62961583)
         {
            if(f[20] <= 38.62097156)
            {
               return -0.00204082;
            }
            else
            {
               return -0.01192537;
            }
         }
         else
         {
            if(f[6] <= 29.53343797)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00851619;
            }
         }
      }
   }
}

double AQ_Tree_6(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[23] <= 1.21589833)
         {
            if(f[37] <= -0.03271714)
            {
               return -0.00561929;
            }
            else
            {
               return -0.00138135;
            }
         }
         else
         {
            if(f[7] <= -2.18234398)
            {
               return 0.01531449;
            }
            else
            {
               return 0.00014092;
            }
         }
      }
      else
      {
         if(f[22] <= 0.13578917)
         {
            return -0.00469563;
         }
         else
         {
            return 0.00516734;
         }
      }
   }
   else
   {
      if(f[34] <= 2.72426304)
      {
         if(f[23] <= 0.76694485)
         {
            if(f[22] <= 0.29658010)
            {
               return 0.01115396;
            }
            else
            {
               return -0.00275363;
            }
         }
         else
         {
            if(f[16] <= -4.95886750)
            {
               return -0.01073630;
            }
            else
            {
               return 0.00083214;
            }
         }
      }
      else
      {
         if(f[37] <= 0.72982065)
         {
            return 0.00898033;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_Tree_7(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[33] <= 0.02420377)
      {
         return 0.00541583;
      }
      else
      {
         if(f[36] <= 0.11433240)
         {
            if(f[22] <= 0.29658010)
            {
               return 0.00064704;
            }
            else
            {
               return -0.00256882;
            }
         }
         else
         {
            if(f[37] <= 0.00000000)
            {
               return -0.00628599;
            }
            else
            {
               return -0.00062310;
            }
         }
      }
   }
   else
   {
      if(f[11] <= 0.00000000)
      {
         if(f[38] <= 0.75894213)
         {
            if(f[9] <= 52.32273087)
            {
               return -0.00207306;
            }
            else
            {
               return 0.00968354;
            }
         }
         else
         {
            if(f[18] <= 0.02246784)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01096702;
            }
         }
      }
      else
      {
         if(f[36] <= 0.06851606)
         {
            return 0.00892085;
         }
         else
         {
            if(f[9] <= 39.58969448)
            {
               return 0.00449141;
            }
            else
            {
               return -0.00795860;
            }
         }
      }
   }
}

double AQ_Tree_8(const double &f[])
{
   if(f[36] <= 0.11682893)
   {
      if(f[10] <= 2.28550961)
      {
         if(f[5] <= -0.00000000)
         {
            if(f[22] <= 0.37230103)
            {
               return 0.00381873;
            }
            else
            {
               return -0.00180303;
            }
         }
         else
         {
            if(f[36] <= 0.02433601)
            {
               return 0.00507626;
            }
            else
            {
               return -0.00111040;
            }
         }
      }
      else
      {
         if(f[38] <= -0.42261826)
         {
            return -0.00141946;
         }
         else
         {
            return 0.02002930;
         }
      }
   }
   else
   {
      if(f[12] <= 31.68643554)
      {
         if(f[25] <= 0.81428337)
         {
            if(f[10] <= -1.33313582)
            {
               return -0.00989160;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00760674;
         }
      }
      else
      {
         if(f[12] <= 43.24509277)
         {
            if(f[30] <= 0.52270015)
            {
               return -0.00228738;
            }
            else
            {
               return 0.00697572;
            }
         }
         else
         {
            return -0.00260425;
         }
      }
   }
}

double AQ_Tree_9(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[36] <= 0.10682947)
      {
         if(f[22] <= 0.38125000)
         {
            if(f[33] <= 4.74018670)
            {
               return 0.00270316;
            }
            else
            {
               return -0.00229770;
            }
         }
         else
         {
            if(f[7] <= -1.63166436)
            {
               return -0.01026534;
            }
            else
            {
               return -0.00136498;
            }
         }
      }
      else
      {
         if(f[12] <= 27.11405673)
         {
            if(f[16] <= 2.63739299)
            {
               return -0.00320704;
            }
            else
            {
               return -0.01002993;
            }
         }
         else
         {
            if(f[16] <= -4.52283990)
            {
               return -0.00675518;
            }
            else
            {
               return 0.00063460;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.61113624)
      {
         return -0.00573800;
      }
      else
      {
         if(f[32] <= 2.44595507)
         {
            return 0.01243831;
         }
         else
         {
            if(f[36] <= 0.03508222)
            {
               return 0.00970623;
            }
            else
            {
               return 0.00015437;
            }
         }
      }
   }
}

double AQ_Tree_10(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[36] <= 0.11433240)
      {
         if(f[30] <= 0.26423033)
         {
            if(f[24] <= 0.67389315)
            {
               return 0.00291464;
            }
            else
            {
               return -0.00682108;
            }
         }
         else
         {
            if(f[31] <= -0.36769890)
            {
               return 0.00643756;
            }
            else
            {
               return 0.00035391;
            }
         }
      }
      else
      {
         if(f[13] <= 0.28734700)
         {
            if(f[20] <= 30.79509583)
            {
               return -0.00724838;
            }
            else
            {
               return -0.00040124;
            }
         }
         else
         {
            if(f[16] <= -7.81171574)
            {
               return 0.02001296;
            }
            else
            {
               return -0.00050147;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.45800585)
      {
         return 0.00046788;
      }
      else
      {
         if(f[37] <= 0.69930992)
         {
            return 0.01144122;
         }
         else
         {
            if(f[7] <= 0.05468579)
            {
               return -0.00770448;
            }
            else
            {
               return 0.00660550;
            }
         }
      }
   }
}

double AQ_Tree_11(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.11301715)
      {
         if(f[33] <= 2.01890008)
         {
            if(f[38] <= -0.62592347)
            {
               return -0.00081950;
            }
            else
            {
               return 0.00328598;
            }
         }
         else
         {
            return -0.00304254;
         }
      }
      else
      {
         if(f[38] <= 0.78661891)
         {
            if(f[10] <= -2.19944371)
            {
               return 0.00924078;
            }
            else
            {
               return -0.00732576;
            }
         }
         else
         {
            if(f[13] <= -1.16249194)
            {
               return 0.01496102;
            }
            else
            {
               return -0.00245921;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01816389)
      {
         return 0.00878533;
      }
      else
      {
         if(f[23] <= 0.76694485)
         {
            if(f[22] <= 0.24233983)
            {
               return 0.01009564;
            }
            else
            {
               return 0.00044821;
            }
         }
         else
         {
            if(f[10] <= 2.13447869)
            {
               return 0.00065927;
            }
            else
            {
               return -0.00732371;
            }
         }
      }
   }
}

double AQ_Tree_12(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[36] <= 0.11682893)
      {
         if(f[18] <= -0.17335334)
         {
            if(f[28] <= 2.62574893)
            {
               return -0.00374215;
            }
            else
            {
               return 0.00259028;
            }
         }
         else
         {
            if(f[0] <= 0.83750000)
            {
               return 0.00187492;
            }
            else
            {
               return -0.00356757;
            }
         }
      }
      else
      {
         if(f[20] <= 20.03022446)
         {
            if(f[29] <= 0.07400806)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00995108;
            }
         }
         else
         {
            if(f[9] <= 32.57861386)
            {
               return 0.00024281;
            }
            else
            {
               return -0.00380905;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.87137608)
      {
         if(f[4] <= 2.50000000)
         {
            return 0.01482471;
         }
         else
         {
            if(f[30] <= 0.78443815)
            {
               return -0.00081681;
            }
            else
            {
               return 0.00970195;
            }
         }
      }
      else
      {
         return -0.00724318;
      }
   }
}

double AQ_Tree_13(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.10421836)
      {
         if(f[33] <= 1.37242161)
         {
            return 0.00185295;
         }
         else
         {
            if(f[7] <= -1.89111670)
            {
               return 0.00642942;
            }
            else
            {
               return -0.00329622;
            }
         }
      }
      else
      {
         if(f[38] <= 0.77296446)
         {
            if(f[10] <= -2.19944371)
            {
               return 0.00573618;
            }
            else
            {
               return -0.00701143;
            }
         }
         else
         {
            if(f[9] <= 45.86284681)
            {
               return 0.00348859;
            }
            else
            {
               return -0.01450675;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.48163689)
      {
         if(f[10] <= 1.13658940)
         {
            if(f[24] <= 1.22408671)
            {
               return 0.01402912;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00424131;
         }
      }
      else
      {
         if(f[34] <= 2.14826558)
         {
            return 0.00000000;
         }
         else
         {
            return 0.00525878;
         }
      }
   }
}

double AQ_Tree_14(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[16] <= -11.68348538)
      {
         return 0.01239404;
      }
      else
      {
         if(f[36] <= 0.11682893)
         {
            if(f[13] <= 2.30209863)
            {
               return 0.00004685;
            }
            else
            {
               return 0.01693445;
            }
         }
         else
         {
            if(f[13] <= 0.22362949)
            {
               return -0.00438908;
            }
            else
            {
               return 0.00064500;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.19944418)
      {
         if(f[33] <= 2.06201439)
         {
            return 0.00287248;
         }
         else
         {
            if(f[6] <= 42.93702352)
            {
               return -0.00799672;
            }
            else
            {
               return 0.00274484;
            }
         }
      }
      else
      {
         if(f[26] <= 0.85524930)
         {
            if(f[6] <= 59.58156902)
            {
               return 0.00580964;
            }
            else
            {
               return -0.01044680;
            }
         }
         else
         {
            if(f[20] <= 34.39352031)
            {
               return 0.02490466;
            }
            else
            {
               return 0.00559208;
            }
         }
      }
   }
}

double AQ_Tree_15(const double &f[])
{
   if(f[36] <= 0.01697573)
   {
      if(f[13] <= 0.22362949)
      {
         if(f[13] <= -0.49722983)
         {
            if(f[28] <= 1.90100677)
            {
               return -0.00939623;
            }
            else
            {
               return 0.00747651;
            }
         }
         else
         {
            return -0.01461558;
         }
      }
      else
      {
         if(f[24] <= 0.83428146)
         {
            return 0.00059339;
         }
         else
         {
            return 0.01447209;
         }
      }
   }
   else
   {
      if(f[12] <= 17.47626914)
      {
         if(f[20] <= 40.77668526)
         {
            if(f[16] <= 1.43993935)
            {
               return 0.01263466;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00581215;
         }
      }
      else
      {
         if(f[13] <= -0.41822353)
         {
            if(f[12] <= 60.60600335)
            {
               return -0.00298318;
            }
            else
            {
               return 0.01037251;
            }
         }
         else
         {
            if(f[34] <= 2.19128462)
            {
               return -0.00045757;
            }
            else
            {
               return 0.00330045;
            }
         }
      }
   }
}

double AQ_Tree_16(const double &f[])
{
   if(f[13] <= 0.39119628)
   {
      if(f[24] <= 0.38258755)
      {
         if(f[15] <= 0.86475068)
         {
            if(f[10] <= -0.21563006)
            {
               return -0.00733101;
            }
            else
            {
               return 0.01186547;
            }
         }
         else
         {
            return -0.02133454;
         }
      }
      else
      {
         if(f[38] <= -0.83743053)
         {
            return -0.00337631;
         }
         else
         {
            if(f[10] <= 0.93520484)
            {
               return 0.00113218;
            }
            else
            {
               return -0.00480096;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.38084722)
      {
         if(f[13] <= 0.48163689)
         {
            if(f[10] <= 1.13658940)
            {
               return 0.01534969;
            }
            else
            {
               return -0.01275532;
            }
         }
         else
         {
            if(f[13] <= 1.81038234)
            {
               return -0.00058417;
            }
            else
            {
               return 0.00509559;
            }
         }
      }
      else
      {
         if(f[18] <= -0.48041403)
         {
            return -0.00868740;
         }
         else
         {
            return 0.00712042;
         }
      }
   }
}

double AQ_Tree_17(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[37] <= 0.00000000)
      {
         if(f[30] <= 0.41388308)
         {
            if(f[10] <= 1.26913113)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00963745;
            }
         }
         else
         {
            return -0.00379067;
         }
      }
      else
      {
         if(f[32] <= 1.04342448)
         {
            if(f[38] <= 0.74455857)
            {
               return -0.00194377;
            }
            else
            {
               return 0.00318769;
            }
         }
         else
         {
            if(f[9] <= 33.27068007)
            {
               return 0.00634583;
            }
            else
            {
               return -0.00137255;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.19944418)
      {
         if(f[17] <= -0.90182338)
         {
            return -0.01408163;
         }
         else
         {
            if(f[7] <= -2.61484297)
            {
               return 0.01516197;
            }
            else
            {
               return 0.00000502;
            }
         }
      }
      else
      {
         if(f[31] <= 1.45887360)
         {
            return 0.00394354;
         }
         else
         {
            return 0.01502129;
         }
      }
   }
}

double AQ_Tree_18(const double &f[])
{
   if(f[36] <= 0.03580631)
   {
      if(f[15] <= 2.84986156)
      {
         if(f[10] <= 2.37265938)
         {
            if(f[22] <= 0.27777778)
            {
               return 0.00276271;
            }
            else
            {
               return -0.00197480;
            }
         }
         else
         {
            return 0.01682411;
         }
      }
      else
      {
         return 0.01075318;
      }
   }
   else
   {
      if(f[36] <= 0.20710059)
      {
         if(f[24] <= 1.13245031)
         {
            if(f[32] <= -0.18608086)
            {
               return 0.00159905;
            }
            else
            {
               return -0.00329157;
            }
         }
         else
         {
            if(f[8] <= -0.00000000)
            {
               return 0.00391458;
            }
            else
            {
               return -0.00074693;
            }
         }
      }
      else
      {
         if(f[21] <= 0.09361351)
         {
            if(f[30] <= 0.28672725)
            {
               return 0.00081986;
            }
            else
            {
               return -0.01178149;
            }
         }
         else
         {
            if(f[12] <= 40.81048574)
            {
               return 0.00232718;
            }
            else
            {
               return -0.00793984;
            }
         }
      }
   }
}

double AQ_Tree_19(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[38] <= 0.73727734)
      {
         if(f[24] <= 0.37001437)
         {
            if(f[14] <= -0.50397351)
            {
               return 0.00138285;
            }
            else
            {
               return -0.02026702;
            }
         }
         else
         {
            if(f[12] <= 35.57336473)
            {
               return -0.00266608;
            }
            else
            {
               return 0.00067040;
            }
         }
      }
      else
      {
         if(f[13] <= -1.12125791)
         {
            if(f[7] <= -1.22431130)
            {
               return -0.00226103;
            }
            else
            {
               return 0.01175916;
            }
         }
         else
         {
            if(f[16] <= 4.95194367)
            {
               return 0.00011818;
            }
            else
            {
               return -0.01154829;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -0.12251437)
      {
         if(f[22] <= 0.03188406)
         {
            return -0.00651611;
         }
         else
         {
            if(f[16] <= -5.55128982)
            {
               return -0.00124452;
            }
            else
            {
               return 0.00688862;
            }
         }
      }
      else
      {
         return 0.00032676;
      }
   }
}

double AQ_Tree_20(const double &f[])
{
   if(f[13] <= 0.32190770)
   {
      if(f[13] <= -1.58007714)
      {
         if(f[13] <= -1.82018198)
         {
            return -0.00071579;
         }
         else
         {
            if(f[6] <= 19.31746133)
            {
               return 0.01861138;
            }
            else
            {
               return 0.00334181;
            }
         }
      }
      else
      {
         if(f[12] <= 47.93740537)
         {
            if(f[18] <= 0.18876616)
            {
               return -0.00260631;
            }
            else
            {
               return 0.00196487;
            }
         }
         else
         {
            if(f[16] <= -5.65986098)
            {
               return 0.00679586;
            }
            else
            {
               return -0.01427469;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 2.30209863)
      {
         if(f[34] <= 2.72426304)
         {
            if(f[13] <= 0.48163689)
            {
               return 0.00773172;
            }
            else
            {
               return -0.00020432;
            }
         }
         else
         {
            return 0.00521860;
         }
      }
      else
      {
         if(f[36] <= 0.14377407)
         {
            return 0.02088709;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_Tree_21(const double &f[])
{
   if(f[13] <= 0.66749599)
   {
      if(f[12] <= 17.47626914)
      {
         return 0.00744280;
      }
      else
      {
         if(f[13] <= -1.59202607)
         {
            if(f[13] <= -2.20184051)
            {
               return -0.00522214;
            }
            else
            {
               return 0.00451807;
            }
         }
         else
         {
            if(f[12] <= 48.34517201)
            {
               return -0.00140023;
            }
            else
            {
               return -0.00806509;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.00209395)
      {
         if(f[18] <= 0.39503866)
         {
            return 0.00176731;
         }
         else
         {
            if(f[7] <= -0.77389819)
            {
               return 0.00517496;
            }
            else
            {
               return -0.01461728;
            }
         }
      }
      else
      {
         if(f[7] <= 1.89197920)
         {
            if(f[10] <= 0.19944418)
            {
               return 0.00110412;
            }
            else
            {
               return 0.00991387;
            }
         }
         else
         {
            if(f[26] <= 1.06824059)
            {
               return -0.00698033;
            }
            else
            {
               return 0.01351218;
            }
         }
      }
   }
}

double AQ_Tree_22(const double &f[])
{
   if(f[7] <= -0.02042003)
   {
      if(f[17] <= -0.85994240)
      {
         if(f[30] <= 0.13237856)
         {
            return -0.01480558;
         }
         else
         {
            return 0.00100509;
         }
      }
      else
      {
         if(f[34] <= 0.94533592)
         {
            if(f[9] <= 13.16880307)
            {
               return -0.02094838;
            }
            else
            {
               return 0.00026779;
            }
         }
         else
         {
            if(f[13] <= 0.17970909)
            {
               return 0.00147183;
            }
            else
            {
               return 0.00714999;
            }
         }
      }
   }
   else
   {
      if(f[31] <= -0.36769890)
      {
         if(f[30] <= 0.35904576)
         {
            return 0.00000000;
         }
         else
         {
            return 0.00658570;
         }
      }
      else
      {
         if(f[7] <= 0.79515378)
         {
            if(f[23] <= 0.88849541)
            {
               return -0.00806184;
            }
            else
            {
               return -0.00131725;
            }
         }
         else
         {
            if(f[7] <= 2.26308302)
            {
               return 0.00102125;
            }
            else
            {
               return -0.00667574;
            }
         }
      }
   }
}

double AQ_Tree_23(const double &f[])
{
   if(f[38] <= 0.78661891)
   {
      if(f[7] <= 2.54675447)
      {
         if(f[7] <= 0.79515378)
         {
            if(f[12] <= 17.47626914)
            {
               return 0.00580188;
            }
            else
            {
               return -0.00171919;
            }
         }
         else
         {
            if(f[15] <= 1.82211701)
            {
               return -0.00097933;
            }
            else
            {
               return 0.00568149;
            }
         }
      }
      else
      {
         if(f[33] <= 1.44642458)
         {
            return -0.00014446;
         }
         else
         {
            return -0.01556896;
         }
      }
   }
   else
   {
      if(f[23] <= 1.13405650)
      {
         if(f[17] <= 0.64636663)
         {
            if(f[20] <= 46.21698049)
            {
               return 0.00450251;
            }
            else
            {
               return -0.00715621;
            }
         }
         else
         {
            return 0.02166606;
         }
      }
      else
      {
         if(f[23] <= 1.31548878)
         {
            return -0.00630298;
         }
         else
         {
            if(f[26] <= 0.27885759)
            {
               return 0.01039026;
            }
            else
            {
               return -0.00034018;
            }
         }
      }
   }
}

double AQ_Tree_24(const double &f[])
{
   if(f[36] <= 0.11814346)
   {
      if(f[38] <= -0.81915204)
      {
         if(f[7] <= -0.46509198)
         {
            return 0.00275572;
         }
         else
         {
            if(f[27] <= 0.26829268)
            {
               return -0.00681715;
            }
            else
            {
               return 0.00031231;
            }
         }
      }
      else
      {
         if(f[33] <= 1.28737372)
         {
            return 0.00289208;
         }
         else
         {
            return -0.00072137;
         }
      }
   }
   else
   {
      if(f[7] <= -1.24493781)
      {
         if(f[16] <= -11.68348538)
         {
            return 0.00742180;
         }
         else
         {
            if(f[15] <= 1.13574263)
            {
               return -0.01169294;
            }
            else
            {
               return 0.00178668;
            }
         }
      }
      else
      {
         if(f[37] <= -0.31107263)
         {
            if(f[17] <= -0.37532020)
            {
               return 0.01195155;
            }
            else
            {
               return -0.00751467;
            }
         }
         else
         {
            if(f[30] <= 0.56333221)
            {
               return -0.00349646;
            }
            else
            {
               return 0.00335700;
            }
         }
      }
   }
}

double AQ_Tree_25(const double &f[])
{
   if(f[36] <= 0.02267923)
   {
      if(f[13] <= 1.85564864)
      {
         if(f[28] <= 2.16765851)
         {
            if(f[10] <= -0.18792704)
            {
               return -0.00854114;
            }
            else
            {
               return 0.00304423;
            }
         }
         else
         {
            return 0.00438489;
         }
      }
      else
      {
         return 0.01720764;
      }
   }
   else
   {
      if(f[22] <= 0.11718405)
      {
         if(f[24] <= 0.39675855)
         {
            if(f[31] <= 0.36346778)
            {
               return -0.00421006;
            }
            else
            {
               return -0.02470950;
            }
         }
         else
         {
            if(f[13] <= -0.33346201)
            {
               return -0.00494738;
            }
            else
            {
               return 0.00021578;
            }
         }
      }
      else
      {
         if(f[38] <= 0.95688340)
         {
            if(f[34] <= 0.02591974)
            {
               return -0.00728563;
            }
            else
            {
               return -0.00016447;
            }
         }
         else
         {
            if(f[18] <= -0.01131061)
            {
               return -0.00062521;
            }
            else
            {
               return 0.00917460;
            }
         }
      }
   }
}

double AQ_Tree_26(const double &f[])
{
   if(f[37] <= -0.99512552)
   {
      if(f[19] <= 0.21252740)
      {
         if(f[31] <= -0.24004731)
         {
            return 0.00020792;
         }
         else
         {
            return 0.01378439;
         }
      }
      else
      {
         if(f[28] <= 2.63157895)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01842470;
         }
      }
   }
   else
   {
      if(f[37] <= 0.00000000)
      {
         if(f[31] <= -0.45857418)
         {
            if(f[34] <= 0.21224829)
            {
               return -0.00432769;
            }
            else
            {
               return 0.00578274;
            }
         }
         else
         {
            if(f[36] <= 0.11965812)
            {
               return -0.00112147;
            }
            else
            {
               return -0.00582540;
            }
         }
      }
      else
      {
         if(f[14] <= 0.03572665)
         {
            if(f[12] <= 46.77949997)
            {
               return -0.00381765;
            }
            else
            {
               return 0.00657438;
            }
         }
         else
         {
            if(f[18] <= 0.07135091)
            {
               return 0.00016505;
            }
            else
            {
               return 0.00489923;
            }
         }
      }
   }
}

double AQ_Tree_27(const double &f[])
{
   if(f[36] <= 0.03580631)
   {
      if(f[29] <= -0.46686483)
      {
         if(f[12] <= 24.36076097)
         {
            return -0.00965821;
         }
         else
         {
            return 0.00020946;
         }
      }
      else
      {
         if(f[7] <= 2.26308302)
         {
            if(f[15] <= 3.56262790)
            {
               return 0.00358132;
            }
            else
            {
               return 0.01253369;
            }
         }
         else
         {
            if(f[23] <= 1.02129437)
            {
               return 0.00047377;
            }
            else
            {
               return -0.02006992;
            }
         }
      }
   }
   else
   {
      if(f[31] <= 0.22978494)
      {
         if(f[17] <= 0.54003581)
         {
            return 0.00121211;
         }
         else
         {
            return -0.01088758;
         }
      }
      else
      {
         if(f[24] <= 0.44294900)
         {
            if(f[29] <= 0.52385265)
            {
               return -0.00047577;
            }
            else
            {
               return -0.01825376;
            }
         }
         else
         {
            if(f[31] <= 1.16439948)
            {
               return -0.00233231;
            }
            else
            {
               return 0.00052881;
            }
         }
      }
   }
}

double AQ_Tree_28(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[36] <= 0.09314704)
         {
            if(f[33] <= 1.96911258)
            {
               return 0.00129275;
            }
            else
            {
               return -0.00211406;
            }
         }
         else
         {
            if(f[13] <= -0.20155778)
            {
               return -0.00541984;
            }
            else
            {
               return -0.00014327;
            }
         }
      }
      else
      {
         if(f[13] <= -1.16249194)
         {
            if(f[7] <= -1.22431130)
            {
               return -0.00380218;
            }
            else
            {
               return 0.01186516;
            }
         }
         else
         {
            if(f[13] <= -1.00000478)
            {
               return -0.01369099;
            }
            else
            {
               return 0.00197837;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.02267923)
      {
         return 0.01528484;
      }
      else
      {
         if(f[10] <= 1.80145297)
         {
            if(f[13] <= 2.50439076)
            {
               return 0.01095357;
            }
            else
            {
               return -0.01062394;
            }
         }
         else
         {
            return -0.00630962;
         }
      }
   }
}

double AQ_Tree_29(const double &f[])
{
   if(f[7] <= -2.61484297)
   {
      if(f[15] <= -0.13585371)
      {
         if(f[9] <= 35.15762336)
         {
            return -0.00264225;
         }
         else
         {
            return 0.01761937;
         }
      }
      else
      {
         if(f[9] <= 35.98390338)
         {
            return 0.01279327;
         }
         else
         {
            return -0.00837896;
         }
      }
   }
   else
   {
      if(f[7] <= -1.24493781)
      {
         if(f[36] <= 0.11301715)
         {
            if(f[12] <= 23.41486436)
            {
               return 0.01053220;
            }
            else
            {
               return -0.00228295;
            }
         }
         else
         {
            if(f[18] <= 0.21961663)
            {
               return -0.01127438;
            }
            else
            {
               return 0.00031732;
            }
         }
      }
      else
      {
         if(f[7] <= -0.33376821)
         {
            if(f[37] <= -0.98658463)
            {
               return 0.01594706;
            }
            else
            {
               return 0.00136945;
            }
         }
         else
         {
            if(f[23] <= 1.43343834)
            {
               return -0.00139341;
            }
            else
            {
               return 0.00546217;
            }
         }
      }
   }
}

double AQ_Tree_30(const double &f[])
{
   if(f[36] <= 0.03887323)
   {
      if(f[32] <= 0.72727530)
      {
         if(f[33] <= 0.15972641)
         {
            return 0.00620496;
         }
         else
         {
            if(f[34] <= 3.22008240)
            {
               return -0.00286364;
            }
            else
            {
               return 0.00280777;
            }
         }
      }
      else
      {
         if(f[38] <= 0.78661891)
         {
            return 0.00260192;
         }
         else
         {
            return 0.01128181;
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[12] <= 18.44054523)
         {
            return 0.01112222;
         }
         else
         {
            if(f[12] <= 30.84126995)
            {
               return -0.00248220;
            }
            else
            {
               return 0.00261172;
            }
         }
      }
      else
      {
         if(f[37] <= 0.00000000)
         {
            if(f[32] <= -0.30503040)
            {
               return 0.00114038;
            }
            else
            {
               return -0.00558791;
            }
         }
         else
         {
            if(f[16] <= -0.54285544)
            {
               return -0.00892549;
            }
            else
            {
               return 0.00079057;
            }
         }
      }
   }
}

double AQ_Tree_31(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[33] <= 0.23341107)
      {
         if(f[15] <= 1.20677660)
         {
            return 0.00000451;
         }
         else
         {
            if(f[24] <= 0.81828890)
            {
               return -0.00162499;
            }
            else
            {
               return 0.00802955;
            }
         }
      }
      else
      {
         if(f[38] <= -0.75894213)
         {
            return -0.00400001;
         }
         else
         {
            if(f[13] <= -2.34828867)
            {
               return -0.01602517;
            }
            else
            {
               return -0.00060886;
            }
         }
      }
   }
   else
   {
      if(f[18] <= -0.31559247)
      {
         if(f[33] <= 2.81071597)
         {
            return 0.00162886;
         }
         else
         {
            return -0.01073566;
         }
      }
      else
      {
         if(f[24] <= 0.77898708)
         {
            if(f[32] <= -0.55824921)
            {
               return 0.00756256;
            }
            else
            {
               return -0.00267606;
            }
         }
         else
         {
            if(f[34] <= 3.88942603)
            {
               return 0.01302212;
            }
            else
            {
               return 0.00352629;
            }
         }
      }
   }
}

double AQ_Tree_32(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[7] <= 1.45770616)
      {
         if(f[36] <= 0.13592233)
         {
            if(f[20] <= 32.81150360)
            {
               return 0.00169959;
            }
            else
            {
               return -0.00214196;
            }
         }
         else
         {
            if(f[20] <= 24.55650515)
            {
               return -0.00690931;
            }
            else
            {
               return -0.00013188;
            }
         }
      }
      else
      {
         if(f[10] <= 2.43556976)
         {
            if(f[30] <= 0.33812847)
            {
               return 0.00166895;
            }
            else
            {
               return -0.00984766;
            }
         }
         else
         {
            return 0.01214644;
         }
      }
   }
   else
   {
      if(f[23] <= 0.64596990)
      {
         return 0.00912465;
      }
      else
      {
         if(f[36] <= 0.03653445)
         {
            if(f[15] <= 2.84986156)
            {
               return 0.00249642;
            }
            else
            {
               return 0.01297163;
            }
         }
         else
         {
            if(f[10] <= 2.37265938)
            {
               return 0.00058542;
            }
            else
            {
               return -0.01081303;
            }
         }
      }
   }
}

double AQ_Tree_33(const double &f[])
{
   if(f[36] <= 0.03718459)
   {
      if(f[15] <= 3.56262790)
      {
         if(f[33] <= 0.81088264)
         {
            if(f[12] <= 35.65921870)
            {
               return 0.00151817;
            }
            else
            {
               return 0.00782699;
            }
         }
         else
         {
            if(f[10] <= 0.12676596)
            {
               return -0.00410294;
            }
            else
            {
               return 0.00288428;
            }
         }
      }
      else
      {
         if(f[34] <= 2.10771066)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01587211;
         }
      }
   }
   else
   {
      if(f[38] <= 0.95688340)
      {
         if(f[14] <= -0.74675292)
         {
            if(f[24] <= 0.61113624)
            {
               return 0.01296114;
            }
            else
            {
               return -0.00022302;
            }
         }
         else
         {
            return -0.00156182;
         }
      }
      else
      {
         if(f[28] <= 3.51233880)
         {
            if(f[36] <= 0.21472393)
            {
               return 0.00575794;
            }
            else
            {
               return -0.00484884;
            }
         }
         else
         {
            return -0.01211012;
         }
      }
   }
}

double AQ_Tree_34(const double &f[])
{
   if(f[31] <= -0.63162813)
   {
      if(f[30] <= 0.31883269)
      {
         if(f[22] <= 0.59930956)
         {
            if(f[20] <= 36.95493853)
            {
               return -0.00076227;
            }
            else
            {
               return 0.00876880;
            }
         }
         else
         {
            return -0.00568704;
         }
      }
      else
      {
         return 0.00906231;
      }
   }
   else
   {
      if(f[36] <= 0.03653445)
      {
         if(f[15] <= 2.89386248)
         {
            if(f[7] <= 2.43588101)
            {
               return 0.00089959;
            }
            else
            {
               return -0.01648398;
            }
         }
         else
         {
            if(f[10] <= -0.18792704)
            {
               return 0.00036232;
            }
            else
            {
               return 0.01205708;
            }
         }
      }
      else
      {
         if(f[5] <= -0.00000000)
         {
            if(f[7] <= -1.10942190)
            {
               return -0.00240526;
            }
            else
            {
               return 0.00342819;
            }
         }
         else
         {
            if(f[7] <= 0.79515378)
            {
               return -0.00361505;
            }
            else
            {
               return 0.00007324;
            }
         }
      }
   }
}

double AQ_Tree_35(const double &f[])
{
   if(f[13] <= -0.21613106)
   {
      if(f[24] <= 1.10522054)
      {
         if(f[9] <= 46.53914494)
         {
            if(f[12] <= 61.38294583)
            {
               return -0.00484155;
            }
            else
            {
               return 0.01097660;
            }
         }
         else
         {
            if(f[12] <= 36.78931217)
            {
               return -0.00598095;
            }
            else
            {
               return 0.00812383;
            }
         }
      }
      else
      {
         return 0.00096302;
      }
   }
   else
   {
      if(f[34] <= 2.28114963)
      {
         if(f[13] <= -0.04800660)
         {
            if(f[12] <= 25.93027656)
            {
               return -0.00418033;
            }
            else
            {
               return 0.01237466;
            }
         }
         else
         {
            if(f[13] <= 1.81038234)
            {
               return -0.00107992;
            }
            else
            {
               return 0.00467458;
            }
         }
      }
      else
      {
         if(f[18] <= -0.48041403)
         {
            return -0.00754911;
         }
         else
         {
            if(f[7] <= 2.12469238)
            {
               return 0.00604265;
            }
            else
            {
               return -0.00348179;
            }
         }
      }
   }
}

double AQ_Tree_36(const double &f[])
{
   if(f[7] <= -2.61484297)
   {
      if(f[15] <= -0.16033958)
      {
         if(f[9] <= 35.98390338)
         {
            return -0.00198591;
         }
         else
         {
            if(f[30] <= 0.28263078)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02239521;
            }
         }
      }
      else
      {
         return -0.00182518;
      }
   }
   else
   {
      if(f[7] <= -1.22431130)
      {
         if(f[36] <= 0.11301715)
         {
            if(f[10] <= -2.19944371)
            {
               return -0.01303606;
            }
            else
            {
               return 0.00173251;
            }
         }
         else
         {
            if(f[10] <= -0.27994262)
            {
               return -0.01250650;
            }
            else
            {
               return 0.00009188;
            }
         }
      }
      else
      {
         if(f[7] <= -0.50414844)
         {
            if(f[37] <= -0.98658463)
            {
               return 0.01420237;
            }
            else
            {
               return 0.00204033;
            }
         }
         else
         {
            if(f[31] <= -0.63162813)
            {
               return 0.00399877;
            }
            else
            {
               return -0.00090117;
            }
         }
      }
   }
}

double AQ_Tree_37(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[12] <= 58.95030435)
      {
         if(f[24] <= 1.09979925)
         {
            if(f[7] <= -2.75527894)
            {
               return 0.00951529;
            }
            else
            {
               return -0.00302535;
            }
         }
         else
         {
            if(f[37] <= 0.01090744)
            {
               return -0.00262188;
            }
            else
            {
               return 0.00316688;
            }
         }
      }
      else
      {
         if(f[16] <= 2.37182763)
         {
            if(f[37] <= 0.14132479)
            {
               return 0.02108395;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00287472;
         }
      }
   }
   else
   {
      if(f[34] <= 0.67507233)
      {
         return -0.00054731;
      }
      else
      {
         if(f[37] <= 0.39271506)
         {
            if(f[5] <= -0.00000000)
            {
               return 0.00976333;
            }
            else
            {
               return 0.00266772;
            }
         }
         else
         {
            if(f[18] <= -0.18138009)
            {
               return -0.00967445;
            }
            else
            {
               return 0.00240684;
            }
         }
      }
   }
}

double AQ_Tree_38(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[19] <= 0.39263645)
      {
         if(f[31] <= 0.28962343)
         {
            if(f[24] <= 0.24571353)
            {
               return 0.01339922;
            }
            else
            {
               return 0.00054184;
            }
         }
         else
         {
            if(f[24] <= 0.39675855)
            {
               return -0.01169623;
            }
            else
            {
               return -0.00104565;
            }
         }
      }
      else
      {
         if(f[37] <= -0.52803643)
         {
            if(f[38] <= -0.31107263)
            {
               return 0.00210553;
            }
            else
            {
               return -0.01141639;
            }
         }
         else
         {
            if(f[32] <= 2.71468982)
            {
               return 0.01235886;
            }
            else
            {
               return 0.00207116;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.26932403)
      {
         return 0.01758258;
      }
      else
      {
         if(f[23] <= 1.25039634)
         {
            if(f[34] <= 0.60609555)
            {
               return -0.00264530;
            }
            else
            {
               return 0.01399705;
            }
         }
         else
         {
            return -0.01384842;
         }
      }
   }
}

double AQ_Tree_39(const double &f[])
{
   if(f[36] <= 0.03617571)
   {
      if(f[15] <= 3.63198416)
      {
         if(f[28] <= 2.11021783)
         {
            if(f[10] <= -0.13840043)
            {
               return -0.00734568;
            }
            else
            {
               return 0.00135648;
            }
         }
         else
         {
            if(f[28] <= 2.84045086)
            {
               return 0.00487294;
            }
            else
            {
               return -0.00074082;
            }
         }
      }
      else
      {
         return 0.01218064;
      }
   }
   else
   {
      if(f[31] <= 0.22978494)
      {
         if(f[18] <= 0.31157246)
         {
            return 0.00118199;
         }
         else
         {
            if(f[6] <= 40.25949596)
            {
               return -0.01128764;
            }
            else
            {
               return 0.00520502;
            }
         }
      }
      else
      {
         if(f[24] <= 0.44294900)
         {
            if(f[30] <= 0.27371030)
            {
               return 0.00464693;
            }
            else
            {
               return -0.01399629;
            }
         }
         else
         {
            if(f[18] <= -0.26640738)
            {
               return -0.00834245;
            }
            else
            {
               return -0.00102504;
            }
         }
      }
   }
}

double AQ_Tree_40(const double &f[])
{
   if(f[34] <= 0.04437188)
   {
      if(f[12] <= 35.57336473)
      {
         if(f[12] <= 24.26477090)
         {
            if(f[13] <= 0.26575449)
            {
               return -0.00676506;
            }
            else
            {
               return 0.00955747;
            }
         }
         else
         {
            return -0.01228573;
         }
      }
      else
      {
         return 0.00053684;
      }
   }
   else
   {
      if(f[10] <= -0.19727536)
      {
         if(f[24] <= 0.37001437)
         {
            if(f[31] <= 0.10548402)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01851422;
            }
         }
         else
         {
            if(f[17] <= -0.90182338)
            {
               return -0.01618099;
            }
            else
            {
               return -0.00035089;
            }
         }
      }
      else
      {
         if(f[5] <= -0.00000000)
         {
            if(f[13] <= 0.36711461)
            {
               return 0.00101972;
            }
            else
            {
               return 0.00690544;
            }
         }
         else
         {
            if(f[36] <= 0.02433601)
            {
               return 0.00594426;
            }
            else
            {
               return -0.00045695;
            }
         }
      }
   }
}

double AQ_Tree_41(const double &f[])
{
   if(f[12] <= 18.05630366)
   {
      if(f[7] <= -0.80466215)
      {
         if(f[15] <= -2.26651869)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01967561;
         }
      }
      else
      {
         if(f[13] <= -0.02529290)
         {
            return -0.00141904;
         }
         else
         {
            return 0.00600904;
         }
      }
   }
   else
   {
      if(f[13] <= 0.66749599)
      {
         if(f[37] <= 0.03271714)
         {
            if(f[21] <= -0.18246411)
            {
               return 0.00239609;
            }
            else
            {
               return -0.00376613;
            }
         }
         else
         {
            if(f[14] <= 0.24979013)
            {
               return -0.00227422;
            }
            else
            {
               return 0.00236775;
            }
         }
      }
      else
      {
         if(f[7] <= -1.76885647)
         {
            if(f[36] <= 0.04597701)
            {
               return -0.01600995;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[7] <= -0.33376821)
            {
               return 0.00485946;
            }
            else
            {
               return 0.00065101;
            }
         }
      }
   }
}

double AQ_Tree_42(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[18] <= 0.32710252)
         {
            if(f[13] <= 1.81038234)
            {
               return -0.00004018;
            }
            else
            {
               return 0.00697350;
            }
         }
         else
         {
            if(f[36] <= 0.17599001)
            {
               return -0.00531832;
            }
            else
            {
               return 0.00573447;
            }
         }
      }
      else
      {
         if(f[18] <= 0.09391673)
         {
            if(f[33] <= 4.31841248)
            {
               return 0.00216427;
            }
            else
            {
               return -0.00607687;
            }
         }
         else
         {
            if(f[9] <= 32.44515683)
            {
               return 0.00909594;
            }
            else
            {
               return 0.00048303;
            }
         }
      }
   }
   else
   {
      if(f[0] <= 0.65550000)
      {
         if(f[16] <= 0.41822864)
         {
            return 0.00984348;
         }
         else
         {
            return -0.00761640;
         }
      }
      else
      {
         if(f[15] <= 2.09914508)
         {
            return -0.00786750;
         }
         else
         {
            return 0.00073134;
         }
      }
   }
}

double AQ_Tree_43(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[30] <= 0.31883269)
      {
         if(f[12] <= 33.86034274)
         {
            if(f[14] <= -3.12959189)
            {
               return -0.01780507;
            }
            else
            {
               return -0.00095777;
            }
         }
         else
         {
            if(f[10] <= -0.38485652)
            {
               return -0.00067866;
            }
            else
            {
               return 0.00887079;
            }
         }
      }
      else
      {
         if(f[24] <= 0.94845431)
         {
            if(f[14] <= -0.37305784)
            {
               return 0.00982573;
            }
            else
            {
               return -0.00230490;
            }
         }
         else
         {
            return 0.01095624;
         }
      }
   }
   else
   {
      if(f[16] <= -12.83896743)
      {
         return 0.01440438;
      }
      else
      {
         if(f[19] <= 0.39263645)
         {
            if(f[5] <= -0.00000000)
            {
               return 0.00038066;
            }
            else
            {
               return -0.00185415;
            }
         }
         else
         {
            if(f[37] <= 0.06540313)
            {
               return -0.00074265;
            }
            else
            {
               return 0.00891733;
            }
         }
      }
   }
}

double AQ_Tree_44(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[31] <= -0.36769890)
      {
         if(f[19] <= -0.40034195)
         {
            return -0.00456894;
         }
         else
         {
            if(f[10] <= -0.19727536)
            {
               return 0.00024235;
            }
            else
            {
               return 0.00580961;
            }
         }
      }
      else
      {
         if(f[7] <= -0.50414844)
         {
            if(f[7] <= -0.96829186)
            {
               return -0.00108938;
            }
            else
            {
               return 0.00430671;
            }
         }
         else
         {
            if(f[36] <= 0.02433601)
            {
               return 0.00287299;
            }
            else
            {
               return -0.00220478;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.61113624)
      {
         return -0.01149211;
      }
      else
      {
         if(f[9] <= 28.05825281)
         {
            if(f[23] <= 1.37399552)
            {
               return -0.00233284;
            }
            else
            {
               return 0.01473587;
            }
         }
         else
         {
            if(f[9] <= 51.87441656)
            {
               return 0.01131076;
            }
            else
            {
               return -0.00261235;
            }
         }
      }
   }
}

double AQ_Tree_45(const double &f[])
{
   if(f[33] <= 0.22493399)
   {
      if(f[30] <= 0.34706872)
      {
         if(f[22] <= 0.11889428)
         {
            return -0.01123717;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[37] <= -0.17364818)
         {
            if(f[30] <= 0.42670599)
            {
               return 0.01316013;
            }
            else
            {
               return -0.00140839;
            }
         }
         else
         {
            if(f[14] <= 0.16328435)
            {
               return -0.00110400;
            }
            else
            {
               return 0.00716229;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 0.32199982)
      {
         if(f[38] <= 0.78661891)
         {
            if(f[25] <= 0.56756757)
            {
               return 0.00139872;
            }
            else
            {
               return -0.00557056;
            }
         }
         else
         {
            return 0.00176218;
         }
      }
      else
      {
         if(f[31] <= 0.36346778)
         {
            return 0.00182079;
         }
         else
         {
            if(f[24] <= 1.41753813)
            {
               return -0.00225840;
            }
            else
            {
               return 0.00269185;
            }
         }
      }
   }
}

double AQ_Tree_46(const double &f[])
{
   if(f[36] <= 0.03718459)
   {
      if(f[17] <= -0.20089687)
      {
         if(f[10] <= 0.11416128)
         {
            if(f[10] <= -0.89075738)
            {
               return 0.00035317;
            }
            else
            {
               return -0.01203705;
            }
         }
         else
         {
            return 0.00108461;
         }
      }
      else
      {
         if(f[10] <= 1.10364281)
         {
            if(f[29] <= 1.85255355)
            {
               return 0.00687366;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[10] <= 1.83737232)
            {
               return -0.00540452;
            }
            else
            {
               return 0.00811753;
            }
         }
      }
   }
   else
   {
      if(f[31] <= 0.04174358)
      {
         return 0.00122094;
      }
      else
      {
         if(f[24] <= 0.44294900)
         {
            if(f[29] <= -0.75297516)
            {
               return 0.01320297;
            }
            else
            {
               return -0.01101853;
            }
         }
         else
         {
            if(f[10] <= 2.04730442)
            {
               return -0.00088372;
            }
            else
            {
               return -0.00812049;
            }
         }
      }
   }
}

double AQ_Tree_47(const double &f[])
{
   if(f[12] <= 27.57211071)
   {
      if(f[23] <= 1.26930864)
      {
         if(f[38] <= 0.78661891)
         {
            if(f[13] <= -1.44905503)
            {
               return 0.00479109;
            }
            else
            {
               return -0.00352249;
            }
         }
         else
         {
            if(f[18] <= -0.26640738)
            {
               return -0.00992192;
            }
            else
            {
               return 0.00424318;
            }
         }
      }
      else
      {
         if(f[9] <= 21.12126247)
         {
            if(f[27] <= 0.47813845)
            {
               return 0.01481339;
            }
            else
            {
               return -0.00092708;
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
      if(f[13] <= -0.28157929)
      {
         if(f[10] <= 0.92029449)
         {
            return -0.00001706;
         }
         else
         {
            return -0.00861167;
         }
      }
      else
      {
         if(f[13] <= -0.08440457)
         {
            return 0.01112782;
         }
         else
         {
            if(f[23] <= 0.76694485)
            {
               return 0.00594335;
            }
            else
            {
               return 0.00014104;
            }
         }
      }
   }
}

double AQ_Tree_48(const double &f[])
{
   if(f[33] <= 0.02166589)
   {
      if(f[34] <= 0.44710595)
      {
         if(f[14] <= 1.54108077)
         {
            return 0.01175857;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[13] <= -0.58300325)
         {
            return 0.01363968;
         }
         else
         {
            return -0.00406789;
         }
      }
   }
   else
   {
      if(f[34] <= 2.86534543)
      {
         if(f[37] <= -0.99512552)
         {
            if(f[17] <= 0.27372771)
            {
               return 0.00927069;
            }
            else
            {
               return -0.00340837;
            }
         }
         else
         {
            if(f[37] <= 0.01090744)
            {
               return -0.00228552;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[18] <= -0.34352766)
         {
            if(f[33] <= 1.93394254)
            {
               return 0.00265590;
            }
            else
            {
               return -0.01016330;
            }
         }
         else
         {
            if(f[13] <= -0.22495029)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00508886;
            }
         }
      }
   }
}

double AQ_Tree_49(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[17] <= -0.90182338)
      {
         if(f[37] <= -0.00000000)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01735207;
         }
      }
      else
      {
         if(f[24] <= 0.38258755)
         {
            if(f[21] <= -0.13748209)
            {
               return 0.00941945;
            }
            else
            {
               return -0.00954655;
            }
         }
         else
         {
            if(f[34] <= 0.04437188)
            {
               return -0.00300266;
            }
            else
            {
               return 0.00124756;
            }
         }
      }
   }
   else
   {
      if(f[18] <= 0.23249173)
      {
         if(f[15] <= 2.09914508)
         {
            if(f[30] <= 0.43059855)
            {
               return -0.00142278;
            }
            else
            {
               return -0.01181857;
            }
         }
         else
         {
            if(f[24] <= 0.74889687)
            {
               return -0.01076525;
            }
            else
            {
               return 0.00940075;
            }
         }
      }
      else
      {
         if(f[10] <= 0.22957139)
         {
            return 0.01055393;
         }
         else
         {
            return -0.00727945;
         }
      }
   }
}

double AQ_Tree_50(const double &f[])
{
   if(f[18] <= -0.26132531)
   {
      if(f[33] <= 1.68152478)
      {
         if(f[17] <= -0.59635431)
         {
            if(f[20] <= 57.72147887)
            {
               return 0.00839734;
            }
            else
            {
               return -0.01046225;
            }
         }
         else
         {
            if(f[27] <= 0.61086856)
            {
               return -0.00055035;
            }
            else
            {
               return -0.01073502;
            }
         }
      }
      else
      {
         if(f[0] <= 0.70050000)
         {
            if(f[17] <= -0.05981222)
            {
               return -0.00702829;
            }
            else
            {
               return 0.01066977;
            }
         }
         else
         {
            return -0.00931858;
         }
      }
   }
   else
   {
      if(f[15] <= 3.56262790)
      {
         if(f[32] <= -0.66666667)
         {
            if(f[34] <= 0.02591974)
            {
               return -0.01368951;
            }
            else
            {
               return 0.00358327;
            }
         }
         else
         {
            if(f[7] <= 2.26308302)
            {
               return -0.00031689;
            }
            else
            {
               return -0.00880164;
            }
         }
      }
      else
      {
         return 0.00503842;
      }
   }
}

double AQ_Tree_51(const double &f[])
{
   if(f[36] <= 0.00981167)
   {
      if(f[7] <= -0.29451069)
      {
         return 0.01597136;
      }
      else
      {
         if(f[35] <= 1.32266169)
         {
            return -0.00846381;
         }
         else
         {
            if(f[34] <= 0.54094635)
            {
               return -0.00346783;
            }
            else
            {
               return 0.01427802;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.99512552)
      {
         if(f[22] <= 0.46105263)
         {
            if(f[19] <= 0.21784781)
            {
               return 0.01229176;
            }
            else
            {
               return -0.00026027;
            }
         }
         else
         {
            if(f[24] <= 0.66435985)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01757038;
            }
         }
      }
      else
      {
         if(f[31] <= 1.17828772)
         {
            if(f[13] <= -1.55241709)
            {
               return 0.00282120;
            }
            else
            {
               return -0.00125012;
            }
         }
         else
         {
            if(f[10] <= -0.67571884)
            {
               return -0.00273509;
            }
            else
            {
               return 0.00352929;
            }
         }
      }
   }
}

double AQ_Tree_52(const double &f[])
{
   if(f[34] <= 0.02332491)
   {
      if(f[12] <= 20.06361682)
      {
         if(f[23] <= 0.98125346)
         {
            return -0.00394114;
         }
         else
         {
            return 0.01539221;
         }
      }
      else
      {
         if(f[12] <= 35.57336473)
         {
            if(f[27] <= 0.09369986)
            {
               return -0.00153717;
            }
            else
            {
               return -0.01639588;
            }
         }
         else
         {
            if(f[24] <= 0.71887319)
            {
               return -0.00880165;
            }
            else
            {
               return 0.00404888;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 13.16880307)
      {
         if(f[13] <= 1.11623960)
         {
            return -0.01668146;
         }
         else
         {
            return 0.00014678;
         }
      }
      else
      {
         if(f[38] <= 0.78661891)
         {
            if(f[13] <= 1.79682795)
            {
               return -0.00035574;
            }
            else
            {
               return 0.00523115;
            }
         }
         else
         {
            if(f[13] <= -1.17608864)
            {
               return 0.00886262;
            }
            else
            {
               return 0.00121923;
            }
         }
      }
   }
}

double AQ_Tree_53(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[13] <= 0.10668619)
      {
         if(f[13] <= -0.21613106)
         {
            if(f[13] <= -1.59202607)
            {
               return 0.00264273;
            }
            else
            {
               return -0.00215886;
            }
         }
         else
         {
            if(f[18] <= 0.20393939)
            {
               return 0.00074606;
            }
            else
            {
               return 0.00887850;
            }
         }
      }
      else
      {
         if(f[23] <= 0.70112474)
         {
            return 0.00518481;
         }
         else
         {
            if(f[14] <= 1.00609074)
            {
               return -0.01254722;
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
      if(f[23] <= 0.76694485)
      {
         if(f[22] <= 0.29658010)
         {
            return 0.00937870;
         }
         else
         {
            if(f[13] <= 0.52886352)
            {
               return 0.01091433;
            }
            else
            {
               return -0.00496791;
            }
         }
      }
      else
      {
         if(f[24] <= 0.24571353)
         {
            return 0.01586676;
         }
         else
         {
            return 0.00020484;
         }
      }
   }
}

double AQ_Tree_54(const double &f[])
{
   if(f[36] <= 0.20710059)
   {
      if(f[13] <= 2.30209863)
      {
         if(f[10] <= 2.18073108)
         {
            if(f[13] <= 1.81038234)
            {
               return 0.00018162;
            }
            else
            {
               return 0.00637398;
            }
         }
         else
         {
            if(f[12] <= 29.78118894)
            {
               return 0.00271700;
            }
            else
            {
               return -0.01256781;
            }
         }
      }
      else
      {
         if(f[36] <= 0.14105793)
         {
            if(f[20] <= 36.72601209)
            {
               return 0.02214866;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00020335;
         }
      }
   }
   else
   {
      if(f[21] <= 0.39605562)
      {
         if(f[9] <= 50.86347881)
         {
            if(f[26] <= 0.21979406)
            {
               return -0.01107955;
            }
            else
            {
               return -0.00380617;
            }
         }
         else
         {
            return 0.00745421;
         }
      }
      else
      {
         if(f[37] <= 0.43245348)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01414132;
         }
      }
   }
}

double AQ_Tree_55(const double &f[])
{
   if(f[34] <= 0.02591974)
   {
      if(f[0] <= 0.79650000)
      {
         if(f[19] <= -0.01578976)
         {
            if(f[21] <= -0.32777454)
            {
               return 0.00321298;
            }
            else
            {
               return -0.01466736;
            }
         }
         else
         {
            if(f[36] <= 0.02916651)
            {
               return -0.01508936;
            }
            else
            {
               return 0.00426876;
            }
         }
      }
      else
      {
         return -0.01421357;
      }
   }
   else
   {
      if(f[13] <= 2.30209863)
      {
         if(f[7] <= -0.33376821)
         {
            if(f[7] <= -0.93111635)
            {
               return -0.00050901;
            }
            else
            {
               return 0.00396511;
            }
         }
         else
         {
            if(f[19] <= 0.38604933)
            {
               return -0.00117046;
            }
            else
            {
               return 0.00408891;
            }
         }
      }
      else
      {
         if(f[10] <= 0.48764402)
         {
            return -0.00433229;
         }
         else
         {
            if(f[23] <= 1.22440311)
            {
               return 0.02294251;
            }
            else
            {
               return -0.00518738;
            }
         }
      }
   }
}

double AQ_Tree_56(const double &f[])
{
   if(f[9] <= 26.09600995)
   {
      if(f[6] <= 31.22900316)
      {
         if(f[16] <= 0.79928631)
         {
            return 0.00192912;
         }
         else
         {
            return -0.00176551;
         }
      }
      else
      {
         if(f[32] <= 1.30870891)
         {
            if(f[16] <= 8.71627827)
            {
               return 0.00223945;
            }
            else
            {
               return -0.01994744;
            }
         }
         else
         {
            if(f[37] <= -0.37256074)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01378441;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 27.33766675)
      {
         if(f[6] <= 23.39415972)
         {
            return -0.00923017;
         }
         else
         {
            return -0.00081953;
         }
      }
      else
      {
         if(f[17] <= -0.29184054)
         {
            if(f[38] <= -0.79989897)
            {
               return -0.00924749;
            }
            else
            {
               return -0.00071537;
            }
         }
         else
         {
            if(f[25] <= 0.93333333)
            {
               return 0.00168342;
            }
            else
            {
               return -0.00290892;
            }
         }
      }
   }
}

double AQ_Tree_57(const double &f[])
{
   if(f[19] <= 0.38045097)
   {
      if(f[33] <= 0.02420377)
      {
         if(f[34] <= 0.30559887)
         {
            if(f[27] <= 0.06223647)
            {
               return -0.00256617;
            }
            else
            {
               return 0.01635789;
            }
         }
         else
         {
            return -0.00012071;
         }
      }
      else
      {
         if(f[26] <= 0.03584222)
         {
            if(f[21] <= -0.14879848)
            {
               return 0.01400009;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[26] <= 0.08124926)
            {
               return -0.00559407;
            }
            else
            {
               return -0.00047158;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 39.94709164)
      {
         if(f[12] <= 30.58575920)
         {
            if(f[36] <= 0.04716398)
            {
               return 0.00787399;
            }
            else
            {
               return -0.00094235;
            }
         }
         else
         {
            if(f[34] <= 3.74851902)
            {
               return 0.01520856;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         return -0.00178293;
      }
   }
}

double AQ_Tree_58(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[27] <= 0.21080171)
      {
         if(f[32] <= -2.26757950)
         {
            return -0.00170481;
         }
         else
         {
            return 0.00916964;
         }
      }
      else
      {
         if(f[10] <= -0.19727536)
         {
            if(f[23] <= 1.40505410)
            {
               return -0.00399637;
            }
            else
            {
               return 0.01030491;
            }
         }
         else
         {
            if(f[24] <= 0.64018735)
            {
               return 0.01347263;
            }
            else
            {
               return 0.00186591;
            }
         }
      }
   }
   else
   {
      if(f[31] <= 1.16439948)
      {
         if(f[13] <= -0.20155778)
         {
            return -0.00277117;
         }
         else
         {
            return -0.00044218;
         }
      }
      else
      {
         if(f[36] <= 0.03925830)
         {
            if(f[12] <= 22.11993101)
            {
               return 0.01423345;
            }
            else
            {
               return 0.00352270;
            }
         }
         else
         {
            if(f[24] <= 0.49465457)
            {
               return -0.01455324;
            }
            else
            {
               return 0.00040472;
            }
         }
      }
   }
}

double AQ_Tree_59(const double &f[])
{
   if(f[36] <= 0.11682893)
   {
      if(f[13] <= 2.30209863)
      {
         if(f[13] <= 1.94361476)
         {
            if(f[18] <= -0.25528261)
            {
               return -0.00201896;
            }
            else
            {
               return 0.00139715;
            }
         }
         else
         {
            if(f[29] <= -0.19337690)
            {
               return 0.00071999;
            }
            else
            {
               return -0.01567224;
            }
         }
      }
      else
      {
         return 0.01219830;
      }
   }
   else
   {
      if(f[13] <= 0.28734700)
      {
         if(f[18] <= 0.21337711)
         {
            if(f[37] <= -0.69930992)
            {
               return -0.01082647;
            }
            else
            {
               return -0.00331514;
            }
         }
         else
         {
            if(f[14] <= 1.68955752)
            {
               return 0.00515789;
            }
            else
            {
               return -0.00353824;
            }
         }
      }
      else
      {
         if(f[29] <= 2.13805351)
         {
            if(f[38] <= 0.80644460)
            {
               return 0.00303446;
            }
            else
            {
               return -0.00491971;
            }
         }
         else
         {
            return -0.01085648;
         }
      }
   }
}

double AQ_Tree_60(const double &f[])
{
   if(f[36] <= 0.00914598)
   {
      if(f[7] <= -0.22747329)
      {
         if(f[9] <= 32.44515683)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02119717;
         }
      }
      else
      {
         if(f[35] <= 1.40070643)
         {
            return -0.00702605;
         }
         else
         {
            return 0.00669389;
         }
      }
   }
   else
   {
      if(f[12] <= 17.47626914)
      {
         if(f[20] <= 40.25917877)
         {
            if(f[7] <= 1.04846854)
            {
               return 0.00896130;
            }
            else
            {
               return -0.00513002;
            }
         }
         else
         {
            if(f[10] <= 0.30485286)
            {
               return -0.01149647;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[12] <= 27.51957754)
         {
            if(f[36] <= 0.11965812)
            {
               return -0.00053526;
            }
            else
            {
               return -0.00484703;
            }
         }
         else
         {
            if(f[12] <= 28.07967018)
            {
               return 0.00893800;
            }
            else
            {
               return 0.00008091;
            }
         }
      }
   }
}

double AQ_Tree_61(const double &f[])
{
   if(f[24] <= 0.45248102)
   {
      if(f[17] <= -0.49837153)
      {
         return 0.01860190;
      }
      else
      {
         if(f[30] <= 0.42236062)
         {
            if(f[4] <= 2.50000000)
            {
               return 0.00557094;
            }
            else
            {
               return -0.00622317;
            }
         }
         else
         {
            if(f[23] <= 1.09307857)
            {
               return -0.00583460;
            }
            else
            {
               return -0.01780290;
            }
         }
      }
   }
   else
   {
      if(f[17] <= -0.44576791)
      {
         if(f[6] <= 29.88867509)
         {
            if(f[28] <= 1.52368040)
            {
               return 0.01123467;
            }
            else
            {
               return -0.00628523;
            }
         }
         else
         {
            return -0.00007901;
         }
      }
      else
      {
         if(f[36] <= 0.12915129)
         {
            if(f[33] <= 0.23341107)
            {
               return 0.00378455;
            }
            else
            {
               return 0.00077394;
            }
         }
         else
         {
            if(f[6] <= 32.07658797)
            {
               return -0.00246056;
            }
            else
            {
               return 0.00262099;
            }
         }
      }
   }
}

double AQ_Tree_62(const double &f[])
{
   if(f[37] <= -0.99702681)
   {
      if(f[19] <= 0.21252740)
      {
         if(f[12] <= 21.92354560)
         {
            return -0.00057000;
         }
         else
         {
            if(f[35] <= 1.41472770)
            {
               return 0.00398274;
            }
            else
            {
               return 0.01794229;
            }
         }
      }
      else
      {
         return -0.00665328;
      }
   }
   else
   {
      if(f[36] <= 0.21265823)
      {
         if(f[13] <= -0.26438856)
         {
            if(f[24] <= 1.09979925)
            {
               return -0.00310572;
            }
            else
            {
               return 0.00152940;
            }
         }
         else
         {
            if(f[5] <= -0.00000000)
            {
               return 0.00285889;
            }
            else
            {
               return 0.00013356;
            }
         }
      }
      else
      {
         if(f[15] <= 2.09914508)
         {
            if(f[13] <= -1.16249194)
            {
               return 0.00239375;
            }
            else
            {
               return -0.00890141;
            }
         }
         else
         {
            if(f[37] <= -0.32143947)
            {
               return -0.01177380;
            }
            else
            {
               return 0.00963353;
            }
         }
      }
   }
}

double AQ_Tree_63(const double &f[])
{
   if(f[13] <= 1.82018198)
   {
      if(f[16] <= -12.83896743)
      {
         if(f[13] <= -0.71109874)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01846314;
         }
      }
      else
      {
         if(f[31] <= 0.10548402)
         {
            if(f[18] <= 0.31157246)
            {
               return 0.00145443;
            }
            else
            {
               return -0.00799241;
            }
         }
         else
         {
            if(f[24] <= 0.39675855)
            {
               return -0.00930521;
            }
            else
            {
               return -0.00084362;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 1.31548878)
      {
         if(f[10] <= 1.93744986)
         {
            if(f[12] <= 57.15400029)
            {
               return 0.01582144;
            }
            else
            {
               return -0.00573370;
            }
         }
         else
         {
            if(f[36] <= 0.02221244)
            {
               return 0.01871431;
            }
            else
            {
               return -0.00639450;
            }
         }
      }
      else
      {
         if(f[35] <= 1.72833583)
         {
            return -0.01192123;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_Tree_64(const double &f[])
{
   if(f[13] <= 1.45421147)
   {
      if(f[36] <= 0.09039548)
      {
         if(f[19] <= 0.26819313)
         {
            return 0.00128503;
         }
         else
         {
            if(f[36] <= 0.03653445)
            {
               return 0.00302555;
            }
            else
            {
               return -0.00690555;
            }
         }
      }
      else
      {
         if(f[37] <= -0.65106671)
         {
            if(f[30] <= 0.41388308)
            {
               return 0.00386967;
            }
            else
            {
               return -0.00961035;
            }
         }
         else
         {
            if(f[15] <= 1.97778728)
            {
               return -0.00198645;
            }
            else
            {
               return 0.00455782;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 16.12112424)
      {
         if(f[36] <= 0.10925053)
         {
            return -0.02216476;
         }
         else
         {
            return 0.00131747;
         }
      }
      else
      {
         if(f[12] <= 57.15400029)
         {
            if(f[10] <= 1.97254732)
            {
               return 0.00718088;
            }
            else
            {
               return -0.00553188;
            }
         }
         else
         {
            return -0.00334055;
         }
      }
   }
}

double AQ_Tree_65(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[13] <= 0.28734700)
      {
         if(f[36] <= 0.09039548)
         {
            return 0.00035595;
         }
         else
         {
            if(f[38] <= 0.78661891)
            {
               return -0.00399605;
            }
            else
            {
               return 0.00157216;
            }
         }
      }
      else
      {
         if(f[13] <= 0.48163689)
         {
            if(f[12] <= 21.34037924)
            {
               return 0.01476755;
            }
            else
            {
               return 0.00120511;
            }
         }
         else
         {
            if(f[13] <= 0.50379446)
            {
               return -0.00981657;
            }
            else
            {
               return 0.00073522;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.16288578)
      {
         return 0.00000000;
      }
      else
      {
         if(f[18] <= 0.28741347)
         {
            if(f[23] <= 1.28831741)
            {
               return 0.00711660;
            }
            else
            {
               return 0.02664009;
            }
         }
         else
         {
            if(f[24] <= 1.66894663)
            {
               return -0.00478517;
            }
            else
            {
               return 0.01516317;
            }
         }
      }
   }
}

double AQ_Tree_66(const double &f[])
{
   if(f[37] <= 0.96863395)
   {
      if(f[31] <= -0.39561915)
      {
         if(f[17] <= -0.90182338)
         {
            return -0.00531761;
         }
         else
         {
            if(f[10] <= 1.90905194)
            {
               return 0.00312023;
            }
            else
            {
               return 0.01240650;
            }
         }
      }
      else
      {
         if(f[9] <= 13.16880307)
         {
            if(f[27] <= 0.09169625)
            {
               return 0.00251246;
            }
            else
            {
               return -0.01937511;
            }
         }
         else
         {
            if(f[12] <= 17.17473128)
            {
               return 0.00542443;
            }
            else
            {
               return -0.00038137;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 4.39157754)
      {
         if(f[32] <= -1.28112458)
         {
            if(f[12] <= 37.94966033)
            {
               return -0.01759564;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[31] <= -0.04481488)
            {
               return 0.00150868;
            }
            else
            {
               return -0.00513249;
            }
         }
      }
      else
      {
         return 0.01674238;
      }
   }
}

double AQ_Tree_67(const double &f[])
{
   if(f[31] <= -0.65147677)
   {
      if(f[17] <= 0.04331253)
      {
         if(f[37] <= 0.97381904)
         {
            if(f[17] <= -0.90182338)
            {
               return -0.00568754;
            }
            else
            {
               return 0.00313189;
            }
         }
         else
         {
            if(f[33] <= 1.62134825)
            {
               return -0.01220663;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[32] <= 1.82902702)
         {
            if(f[34] <= 1.11710141)
            {
               return 0.00539174;
            }
            else
            {
               return 0.02353033;
            }
         }
         else
         {
            return -0.00206845;
         }
      }
   }
   else
   {
      if(f[16] <= -14.69049154)
      {
         return 0.01462017;
      }
      else
      {
         if(f[38] <= 0.95688340)
         {
            if(f[34] <= 0.02054430)
            {
               return -0.00688955;
            }
            else
            {
               return -0.00053039;
            }
         }
         else
         {
            if(f[30] <= 0.86606520)
            {
               return 0.00004137;
            }
            else
            {
               return 0.00777929;
            }
         }
      }
   }
}

double AQ_Tree_68(const double &f[])
{
   if(f[7] <= -2.61484297)
   {
      if(f[6] <= 39.31331932)
      {
         return 0.00000000;
      }
      else
      {
         if(f[29] <= 1.59364419)
         {
            if(f[37] <= -0.75894213)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02171213;
            }
         }
         else
         {
            return -0.00205496;
         }
      }
   }
   else
   {
      if(f[7] <= -1.24493781)
      {
         if(f[6] <= 52.39213020)
         {
            if(f[16] <= -4.44856144)
            {
               return -0.00677901;
            }
            else
            {
               return -0.00063482;
            }
         }
         else
         {
            if(f[6] <= 59.58156902)
            {
               return 0.01083658;
            }
            else
            {
               return -0.00241555;
            }
         }
      }
      else
      {
         if(f[7] <= -0.50414844)
         {
            if(f[33] <= 1.37242161)
            {
               return 0.00456715;
            }
            else
            {
               return -0.00179549;
            }
         }
         else
         {
            if(f[31] <= -0.65147677)
            {
               return 0.00344338;
            }
            else
            {
               return -0.00101015;
            }
         }
      }
   }
}

double AQ_Tree_69(const double &f[])
{
   if(f[31] <= -0.35395353)
   {
      if(f[30] <= 0.30458200)
      {
         if(f[24] <= 0.94399052)
         {
            if(f[36] <= 0.04716398)
            {
               return -0.00190813;
            }
            else
            {
               return 0.00900364;
            }
         }
         else
         {
            if(f[28] <= 2.12541208)
            {
               return -0.00676759;
            }
            else
            {
               return 0.00135393;
            }
         }
      }
      else
      {
         if(f[32] <= 2.21141245)
         {
            if(f[0] <= 0.81850000)
            {
               return 0.00732276;
            }
            else
            {
               return -0.00323794;
            }
         }
         else
         {
            return -0.00878491;
         }
      }
   }
   else
   {
      if(f[19] <= 0.39263645)
      {
         if(f[36] <= 0.14377407)
         {
            if(f[20] <= 26.57000138)
            {
               return 0.00124971;
            }
            else
            {
               return -0.00159491;
            }
         }
         else
         {
            if(f[36] <= 0.16236592)
            {
               return -0.00695089;
            }
            else
            {
               return -0.00135690;
            }
         }
      }
      else
      {
         return 0.00365320;
      }
   }
}

double AQ_Tree_70(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[13] <= 2.30209863)
      {
         if(f[9] <= 34.04145710)
         {
            if(f[13] <= 0.32190770)
            {
               return -0.00032124;
            }
            else
            {
               return 0.00246274;
            }
         }
         else
         {
            if(f[25] <= 0.94472160)
            {
               return -0.00037683;
            }
            else
            {
               return -0.00652032;
            }
         }
      }
      else
      {
         if(f[36] <= 0.14377407)
         {
            return 0.01449170;
         }
         else
         {
            return -0.00071149;
         }
      }
   }
   else
   {
      if(f[21] <= 0.09594633)
      {
         if(f[12] <= 51.17108517)
         {
            return -0.00966681;
         }
         else
         {
            if(f[20] <= 24.83381068)
            {
               return 0.01167772;
            }
            else
            {
               return -0.00644376;
            }
         }
      }
      else
      {
         if(f[6] <= 20.71390477)
         {
            return -0.00812060;
         }
         else
         {
            if(f[12] <= 41.08141787)
            {
               return 0.00832299;
            }
            else
            {
               return -0.00642226;
            }
         }
      }
   }
}

double AQ_Tree_71(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[36] <= 0.11682893)
      {
         if(f[10] <= -2.19944371)
         {
            if(f[37] <= -0.82531083)
            {
               return -0.02077425;
            }
            else
            {
               return -0.00165084;
            }
         }
         else
         {
            if(f[10] <= -2.02028245)
            {
               return 0.01025525;
            }
            else
            {
               return 0.00036537;
            }
         }
      }
      else
      {
         if(f[10] <= -2.19944371)
         {
            if(f[37] <= 0.49049438)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01526442;
            }
         }
         else
         {
            if(f[10] <= -0.56189030)
            {
               return -0.00652698;
            }
            else
            {
               return -0.00047130;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.06540313)
      {
         if(f[17] <= 0.50628843)
         {
            return 0.00913479;
         }
         else
         {
            return -0.00304962;
         }
      }
      else
      {
         if(f[32] <= 2.75745142)
         {
            return 0.01469176;
         }
         else
         {
            return 0.00209866;
         }
      }
   }
}

double AQ_Tree_72(const double &f[])
{
   if(f[7] <= -1.24493781)
   {
      if(f[7] <= -2.61484297)
      {
         return 0.00500006;
      }
      else
      {
         if(f[36] <= 0.05890624)
         {
            if(f[10] <= -2.09782687)
            {
               return -0.01662728;
            }
            else
            {
               return 0.00240383;
            }
         }
         else
         {
            return -0.00570014;
         }
      }
   }
   else
   {
      if(f[7] <= -0.30677163)
      {
         if(f[37] <= -0.98658463)
         {
            if(f[35] <= 1.70910987)
            {
               return 0.02228783;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[16] <= 2.79240227)
            {
               return 0.00146001;
            }
            else
            {
               return 0.01594852;
            }
         }
      }
      else
      {
         if(f[36] <= 0.02343949)
         {
            if(f[7] <= 0.71998493)
            {
               return -0.00003905;
            }
            else
            {
               return 0.00769131;
            }
         }
         else
         {
            if(f[37] <= 0.01090744)
            {
               return -0.00200583;
            }
            else
            {
               return 0.00048257;
            }
         }
      }
   }
}

double AQ_Tree_73(const double &f[])
{
   if(f[13] <= -0.20155778)
   {
      if(f[38] <= 0.73727734)
      {
         if(f[36] <= 0.10305168)
         {
            if(f[20] <= 15.06729737)
            {
               return -0.01051858;
            }
            else
            {
               return -0.00018798;
            }
         }
         else
         {
            if(f[32] <= -1.56323153)
            {
               return 0.00394851;
            }
            else
            {
               return -0.00651386;
            }
         }
      }
      else
      {
         if(f[22] <= 0.13578917)
         {
            return -0.00349669;
         }
         else
         {
            if(f[36] <= 0.05890624)
            {
               return 0.00001643;
            }
            else
            {
               return 0.01014058;
            }
         }
      }
   }
   else
   {
      if(f[18] <= -0.50195345)
      {
         return -0.00798153;
      }
      else
      {
         if(f[13] <= -0.04800660)
         {
            if(f[38] <= 0.65106671)
            {
               return 0.00804461;
            }
            else
            {
               return -0.00270946;
            }
         }
         else
         {
            if(f[13] <= 0.28734700)
            {
               return -0.00236366;
            }
            else
            {
               return 0.00140633;
            }
         }
      }
   }
}

double AQ_Tree_74(const double &f[])
{
   if(f[26] <= 1.10185966)
   {
      if(f[33] <= 2.15841714)
      {
         if(f[37] <= 0.96863395)
         {
            if(f[12] <= 17.17473128)
            {
               return 0.00750225;
            }
            else
            {
               return 0.00051775;
            }
         }
         else
         {
            if(f[19] <= -0.02099642)
            {
               return -0.01134816;
            }
            else
            {
               return 0.00008670;
            }
         }
      }
      else
      {
         if(f[36] <= 0.18330606)
         {
            return -0.00156034;
         }
         else
         {
            return -0.00799968;
         }
      }
   }
   else
   {
      if(f[22] <= 0.55077694)
      {
         if(f[27] <= 0.04362475)
         {
            if(f[8] <= -0.00000000)
            {
               return -0.00756477;
            }
            else
            {
               return 0.00209612;
            }
         }
         else
         {
            if(f[20] <= 29.87474896)
            {
               return 0.00734011;
            }
            else
            {
               return -0.00024499;
            }
         }
      }
      else
      {
         if(f[9] <= 33.70388012)
         {
            return 0.01574201;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_Tree_75(const double &f[])
{
   if(f[13] <= -0.20155778)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[36] <= 0.09039548)
         {
            if(f[20] <= 30.79509583)
            {
               return 0.00139972;
            }
            else
            {
               return -0.00384666;
            }
         }
         else
         {
            return -0.00539102;
         }
      }
      else
      {
         return 0.00250127;
      }
   }
   else
   {
      if(f[13] <= -0.01221629)
      {
         if(f[12] <= 25.93027656)
         {
            if(f[17] <= -0.24131084)
            {
               return 0.01144403;
            }
            else
            {
               return -0.00636446;
            }
         }
         else
         {
            if(f[33] <= 2.01890008)
            {
               return 0.01471902;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[23] <= 0.63939914)
         {
            if(f[19] <= 0.04954504)
            {
               return 0.01273427;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= 0.28734700)
            {
               return -0.00389960;
            }
            else
            {
               return 0.00072611;
            }
         }
      }
   }
}

double AQ_Tree_76(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[37] <= -0.93585025)
      {
         if(f[10] <= -1.85114899)
         {
            return -0.00960998;
         }
         else
         {
            if(f[28] <= 3.35053835)
            {
               return 0.00468710;
            }
            else
            {
               return -0.00453812;
            }
         }
      }
      else
      {
         if(f[7] <= 2.26308302)
         {
            if(f[37] <= 0.00000000)
            {
               return -0.00181035;
            }
            else
            {
               return 0.00043805;
            }
         }
         else
         {
            if(f[20] <= 32.81150360)
            {
               return -0.01092713;
            }
            else
            {
               return 0.00360399;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.70710678)
      {
         if(f[20] <= 31.02181250)
         {
            return 0.00784495;
         }
         else
         {
            return -0.00920578;
         }
      }
      else
      {
         if(f[24] <= 1.97028887)
         {
            if(f[38] <= 0.40274669)
            {
               return 0.01111399;
            }
            else
            {
               return 0.00029294;
            }
         }
         else
         {
            return -0.00009289;
         }
      }
   }
}

double AQ_Tree_77(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[37] <= -0.99702681)
      {
         if(f[22] <= 0.44574599)
         {
            if(f[12] <= 21.77926418)
            {
               return -0.00228620;
            }
            else
            {
               return 0.01057592;
            }
         }
         else
         {
            if(f[15] <= 0.42066208)
            {
               return 0.00157298;
            }
            else
            {
               return -0.01289450;
            }
         }
      }
      else
      {
         if(f[37] <= 0.00000000)
         {
            if(f[14] <= -0.37305784)
            {
               return 0.00212735;
            }
            else
            {
               return -0.00271851;
            }
         }
         else
         {
            if(f[14] <= 0.06118344)
            {
               return -0.00239413;
            }
            else
            {
               return 0.00238555;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.26932403)
      {
         if(f[10] <= -0.27994262)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01909231;
         }
      }
      else
      {
         if(f[28] <= 2.80833333)
         {
            return 0.00242451;
         }
         else
         {
            return -0.01190112;
         }
      }
   }
}

double AQ_Tree_78(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[33] <= 2.06201439)
      {
         if(f[10] <= 1.05837582)
         {
            if(f[36] <= 0.08383234)
            {
               return 0.00257187;
            }
            else
            {
               return -0.00024768;
            }
         }
         else
         {
            if(f[6] <= 17.64433193)
            {
               return 0.00683382;
            }
            else
            {
               return -0.00322565;
            }
         }
      }
      else
      {
         if(f[10] <= 0.19944418)
         {
            if(f[32] <= -1.86248132)
            {
               return -0.01199831;
            }
            else
            {
               return -0.00271461;
            }
         }
         else
         {
            if(f[34] <= 2.86534543)
            {
               return -0.00236294;
            }
            else
            {
               return 0.00575898;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.03508222)
      {
         return 0.00900980;
      }
      else
      {
         if(f[24] <= 0.57805553)
         {
            return -0.01378751;
         }
         else
         {
            if(f[32] <= 2.49193895)
            {
               return 0.00813968;
            }
            else
            {
               return -0.00182002;
            }
         }
      }
   }
}

double AQ_Tree_79(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.00837271)
      {
         return 0.01139187;
      }
      else
      {
         if(f[13] <= 0.13308385)
         {
            if(f[24] <= 1.40813098)
            {
               return -0.00147112;
            }
            else
            {
               return 0.00225438;
            }
         }
         else
         {
            if(f[15] <= -0.06735675)
            {
               return -0.01155223;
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
      if(f[7] <= -0.13608683)
      {
         if(f[37] <= -0.68355163)
         {
            if(f[10] <= -0.57462934)
            {
               return -0.00579784;
            }
            else
            {
               return 0.01286107;
            }
         }
         else
         {
            return 0.00163151;
         }
      }
      else
      {
         if(f[15] <= 1.08738218)
         {
            if(f[10] <= -0.87237867)
            {
               return 0.01826040;
            }
            else
            {
               return -0.00222089;
            }
         }
         else
         {
            if(f[28] <= 3.22641509)
            {
               return 0.00082481;
            }
            else
            {
               return 0.00953977;
            }
         }
      }
   }
}

double AQ_Tree_80(const double &f[])
{
   if(f[33] <= 0.02166589)
   {
      if(f[31] <= 0.47670235)
      {
         if(f[32] <= 1.18099003)
         {
            if(f[17] <= -0.18299534)
            {
               return 0.00383725;
            }
            else
            {
               return 0.02195079;
            }
         }
         else
         {
            return -0.00088216;
         }
      }
      else
      {
         return 0.00049646;
      }
   }
   else
   {
      if(f[0] <= 0.86650000)
      {
         if(f[31] <= -0.04481488)
         {
            if(f[10] <= 1.67250399)
            {
               return 0.00066821;
            }
            else
            {
               return 0.00752876;
            }
         }
         else
         {
            if(f[31] <= 1.22977703)
            {
               return -0.00122479;
            }
            else
            {
               return 0.00135212;
            }
         }
      }
      else
      {
         if(f[33] <= 0.14388943)
         {
            if(f[26] <= 0.66282455)
            {
               return -0.00241888;
            }
            else
            {
               return 0.01041721;
            }
         }
         else
         {
            if(f[37] <= 0.78661891)
            {
               return -0.00309790;
            }
            else
            {
               return -0.01348901;
            }
         }
      }
   }
}

double AQ_Tree_81(const double &f[])
{
   if(f[31] <= -0.63162813)
   {
      if(f[31] <= -1.25633552)
      {
         if(f[12] <= 37.94966033)
         {
            if(f[28] <= 1.52368040)
            {
               return 0.00625164;
            }
            else
            {
               return -0.00726426;
            }
         }
         else
         {
            return 0.00575892;
         }
      }
      else
      {
         return 0.00596283;
      }
   }
   else
   {
      if(f[12] <= 26.81298476)
      {
         if(f[10] <= -1.03332460)
         {
            if(f[6] <= 26.51095618)
            {
               return -0.01146710;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[12] <= 26.00118244)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00646466;
            }
         }
      }
      else
      {
         if(f[10] <= 1.08304761)
         {
            if(f[13] <= -0.28157929)
            {
               return -0.00046804;
            }
            else
            {
               return 0.00292164;
            }
         }
         else
         {
            if(f[34] <= 0.10023246)
            {
               return -0.01128052;
            }
            else
            {
               return -0.00119627;
            }
         }
      }
   }
}

double AQ_Tree_82(const double &f[])
{
   if(f[34] <= 2.49333787)
   {
      if(f[22] <= 0.03188406)
      {
         if(f[22] <= 0.01813590)
         {
            return -0.00089508;
         }
         else
         {
            return -0.00868964;
         }
      }
      else
      {
         if(f[23] <= 0.67534317)
         {
            if(f[17] <= 0.09865262)
            {
               return 0.00834647;
            }
            else
            {
               return -0.00174820;
            }
         }
         else
         {
            if(f[16] <= -4.61737515)
            {
               return -0.00466439;
            }
            else
            {
               return -0.00011156;
            }
         }
      }
   }
   else
   {
      if(f[14] <= 2.15502184)
      {
         if(f[0] <= 0.59500000)
         {
            return -0.01241699;
         }
         else
         {
            if(f[7] <= 2.02492933)
            {
               return 0.00166182;
            }
            else
            {
               return -0.00724734;
            }
         }
      }
      else
      {
         if(f[12] <= 22.74083160)
         {
            return -0.00441231;
         }
         else
         {
            if(f[6] <= 44.95439968)
            {
               return 0.01763239;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_Tree_83(const double &f[])
{
   if(f[19] <= 0.12888826)
   {
      if(f[13] <= -1.59202607)
      {
         if(f[36] <= 0.07769145)
         {
            if(f[19] <= -0.16400676)
            {
               return -0.00067668;
            }
            else
            {
               return 0.01238054;
            }
         }
         else
         {
            return -0.00044108;
         }
      }
      else
      {
         if(f[13] <= -1.46619309)
         {
            return -0.01074570;
         }
         else
         {
            return -0.00077595;
         }
      }
   }
   else
   {
      if(f[37] <= -0.18436925)
      {
         if(f[36] <= 0.14507772)
         {
            if(f[18] <= 0.04310307)
            {
               return 0.00522969;
            }
            else
            {
               return -0.00147710;
            }
         }
         else
         {
            if(f[7] <= 1.45770616)
            {
               return -0.01581174;
            }
            else
            {
               return 0.00633644;
            }
         }
      }
      else
      {
         if(f[7] <= 2.26308302)
         {
            if(f[10] <= 0.98859989)
            {
               return 0.00535107;
            }
            else
            {
               return -0.00006117;
            }
         }
         else
         {
            return -0.01099103;
         }
      }
   }
}

double AQ_Tree_84(const double &f[])
{
   if(f[31] <= 0.27177536)
   {
      if(f[27] <= 0.02221641)
      {
         if(f[32] <= 0.68550864)
         {
            return 0.00000000;
         }
         else
         {
            if(f[32] <= 1.90092051)
            {
               return -0.01699770;
            }
            else
            {
               return 0.00301258;
            }
         }
      }
      else
      {
         if(f[27] <= 0.17857143)
         {
            if(f[13] <= 1.82018198)
            {
               return 0.00272291;
            }
            else
            {
               return 0.01715817;
            }
         }
         else
         {
            return 0.00052923;
         }
      }
   }
   else
   {
      if(f[24] <= 0.39675855)
      {
         if(f[31] <= 0.38057864)
         {
            return 0.00261438;
         }
         else
         {
            return -0.01237983;
         }
      }
      else
      {
         if(f[36] <= 0.03718459)
         {
            if(f[26] <= 0.50415512)
            {
               return 0.00566223;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[18] <= -0.26640738)
            {
               return -0.00959757;
            }
            else
            {
               return -0.00093887;
            }
         }
      }
   }
}

double AQ_Tree_85(const double &f[])
{
   if(f[34] <= 0.04437188)
   {
      if(f[25] <= 0.57333333)
      {
         return 0.00636512;
      }
      else
      {
         if(f[16] <= -1.55308952)
         {
            return -0.01320889;
         }
         else
         {
            if(f[8] <= 0.00000000)
            {
               return 0.00231218;
            }
            else
            {
               return -0.00623868;
            }
         }
      }
   }
   else
   {
      if(f[22] <= 0.03839136)
      {
         if(f[18] <= -0.12206814)
         {
            if(f[21] <= 0.04598000)
            {
               return -0.00132994;
            }
            else
            {
               return 0.01282313;
            }
         }
         else
         {
            if(f[7] <= -0.35597470)
            {
               return -0.00004129;
            }
            else
            {
               return -0.00780574;
            }
         }
      }
      else
      {
         if(f[22] <= 0.05054152)
         {
            if(f[30] <= 0.33812847)
            {
               return -0.00671390;
            }
            else
            {
               return 0.00835415;
            }
         }
         else
         {
            if(f[28] <= 3.29761905)
            {
               return 0.00072969;
            }
            else
            {
               return -0.00216544;
            }
         }
      }
   }
}

double AQ_Tree_86(const double &f[])
{
   if(f[7] <= 2.26308302)
   {
      if(f[33] <= 0.02166589)
      {
         if(f[27] <= 0.02953872)
         {
            return -0.00334836;
         }
         else
         {
            if(f[34] <= 1.23949618)
            {
               return 0.01067262;
            }
            else
            {
               return -0.00159004;
            }
         }
      }
      else
      {
         if(f[13] <= -1.59202607)
         {
            if(f[13] <= -1.82018198)
            {
               return -0.00196790;
            }
            else
            {
               return 0.00690183;
            }
         }
         else
         {
            if(f[24] <= 0.37001437)
            {
               return -0.00543973;
            }
            else
            {
               return -0.00033458;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 1.00085170)
      {
         if(f[20] <= 33.31898501)
         {
            if(f[27] <= 0.32727273)
            {
               return -0.01074721;
            }
            else
            {
               return 0.00394423;
            }
         }
         else
         {
            return 0.00932843;
         }
      }
      else
      {
         if(f[38] <= -0.78661891)
         {
            return -0.02315027;
         }
         else
         {
            return -0.00685873;
         }
      }
   }
}

double AQ_Tree_87(const double &f[])
{
   if(f[9] <= 13.16880307)
   {
      if(f[7] <= 0.19068137)
      {
         if(f[14] <= -0.15045957)
         {
            return -0.00261375;
         }
         else
         {
            return -0.02312816;
         }
      }
      else
      {
         if(f[7] <= 0.48806111)
         {
            return 0.00867410;
         }
         else
         {
            return -0.00310381;
         }
      }
   }
   else
   {
      if(f[33] <= 0.01890303)
      {
         if(f[25] <= 0.48994560)
         {
            return -0.00601598;
         }
         else
         {
            if(f[34] <= 1.23949618)
            {
               return 0.01121922;
            }
            else
            {
               return -0.00372723;
            }
         }
      }
      else
      {
         if(f[37] <= 0.99845357)
         {
            if(f[37] <= 0.01090744)
            {
               return -0.00103831;
            }
            else
            {
               return 0.00107899;
            }
         }
         else
         {
            if(f[34] <= 0.77124916)
            {
               return -0.01212726;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_Tree_88(const double &f[])
{
   if(f[37] <= -0.99512552)
   {
      if(f[22] <= 0.43476937)
      {
         if(f[19] <= 0.21784781)
         {
            if(f[12] <= 21.92354560)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01371716;
            }
         }
         else
         {
            if(f[34] <= 0.44036387)
            {
               return -0.00792689;
            }
            else
            {
               return 0.00497612;
            }
         }
      }
      else
      {
         return -0.00886448;
      }
   }
   else
   {
      if(f[17] <= -0.90182338)
      {
         if(f[37] <= -0.00000000)
         {
            if(f[26] <= 0.42113060)
            {
               return -0.00601438;
            }
            else
            {
               return 0.00784275;
            }
         }
         else
         {
            return -0.01322185;
         }
      }
      else
      {
         if(f[7] <= -2.61484297)
         {
            if(f[24] <= 0.83037722)
            {
               return 0.01704094;
            }
            else
            {
               return 0.00035584;
            }
         }
         else
         {
            if(f[24] <= 0.55920059)
            {
               return -0.00269199;
            }
            else
            {
               return 0.00037570;
            }
         }
      }
   }
}

double AQ_Tree_89(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[4] <= 2.50000000)
      {
         if(f[37] <= 0.00000000)
         {
            if(f[30] <= 0.41818182)
            {
               return 0.00428912;
            }
            else
            {
               return -0.00250184;
            }
         }
         else
         {
            if(f[19] <= -0.06123670)
            {
               return -0.00366851;
            }
            else
            {
               return 0.00290106;
            }
         }
      }
      else
      {
         if(f[7] <= -1.14824762)
         {
            if(f[18] <= 0.08485760)
            {
               return -0.01185865;
            }
            else
            {
               return -0.00125653;
            }
         }
         else
         {
            if(f[37] <= -0.95688340)
            {
               return 0.00424855;
            }
            else
            {
               return -0.00174229;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.12469238)
      {
         if(f[7] <= 0.76495110)
         {
            if(f[12] <= 53.26105340)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01014678;
            }
         }
         else
         {
            return 0.00806162;
         }
      }
      else
      {
         return -0.00589820;
      }
   }
}

double AQ_Tree_90(const double &f[])
{
   if(f[23] <= 1.52110865)
   {
      if(f[36] <= 0.21265823)
      {
         if(f[10] <= 1.37129687)
         {
            if(f[10] <= 1.08304761)
            {
               return 0.00014637;
            }
            else
            {
               return -0.00619030;
            }
         }
         else
         {
            if(f[32] <= 0.67199801)
            {
               return 0.00535344;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[6] <= 21.80348150)
         {
            return -0.01002987;
         }
         else
         {
            if(f[23] <= 0.93872196)
            {
               return 0.00304381;
            }
            else
            {
               return -0.00611754;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 31.31537993)
      {
         return 0.01009795;
      }
      else
      {
         if(f[36] <= 0.04758263)
         {
            if(f[10] <= -0.02399828)
            {
               return -0.00098273;
            }
            else
            {
               return 0.01497177;
            }
         }
         else
         {
            if(f[30] <= 0.42670599)
            {
               return -0.01241838;
            }
            else
            {
               return 0.00169261;
            }
         }
      }
   }
}

double AQ_Tree_91(const double &f[])
{
   if(f[26] <= 1.07972306)
   {
      if(f[13] <= -1.59202607)
      {
         if(f[9] <= 45.58357221)
         {
            if(f[13] <= -1.82018198)
            {
               return -0.00344295;
            }
            else
            {
               return 0.00416514;
            }
         }
         else
         {
            if(f[13] <= -2.50439076)
            {
               return -0.00594244;
            }
            else
            {
               return 0.01640804;
            }
         }
      }
      else
      {
         if(f[13] <= -1.46619309)
         {
            if(f[17] <= 0.04747309)
            {
               return -0.01610445;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[22] <= 0.03499208)
            {
               return -0.00442424;
            }
            else
            {
               return -0.00003093;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.21052632)
      {
         if(f[22] <= 0.05395466)
         {
            return 0.01102213;
         }
         else
         {
            if(f[12] <= 45.57306090)
            {
               return 0.00323373;
            }
            else
            {
               return -0.00439352;
            }
         }
      }
      else
      {
         return -0.00647310;
      }
   }
}

double AQ_Tree_92(const double &f[])
{
   if(f[22] <= 0.83079966)
   {
      if(f[37] <= 0.99845357)
      {
         if(f[31] <= -0.65147677)
         {
            if(f[0] <= 0.63450000)
            {
               return 0.01476914;
            }
            else
            {
               return 0.00185409;
            }
         }
         else
         {
            if(f[34] <= 0.02839455)
            {
               return -0.00517183;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[9] <= 19.55891640)
         {
            if(f[22] <= 0.24233983)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01335739;
            }
         }
         else
         {
            if(f[16] <= 6.00601317)
            {
               return -0.01141758;
            }
            else
            {
               return 0.00286094;
            }
         }
      }
   }
   else
   {
      return -0.01523790;
   }
}

double AQ_Tree_93(const double &f[])
{
   if(f[33] <= 0.23341107)
   {
      if(f[30] <= 0.88288581)
      {
         if(f[13] <= -1.99137938)
         {
            if(f[32] <= 0.02183520)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02078766;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[29] <= 2.08176527)
         {
            return 0.00821230;
         }
         else
         {
            return -0.00066518;
         }
      }
   }
   else
   {
      if(f[34] <= 0.02332491)
      {
         if(f[12] <= 22.38746253)
         {
            return 0.00557760;
         }
         else
         {
            if(f[12] <= 39.66814546)
            {
               return -0.01680764;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[10] <= 0.04537003)
         {
            if(f[24] <= 1.38204943)
            {
               return -0.00243036;
            }
            else
            {
               return 0.00156187;
            }
         }
         else
         {
            if(f[34] <= 0.14857165)
            {
               return -0.00478804;
            }
            else
            {
               return 0.00156360;
            }
         }
      }
   }
}

double AQ_Tree_94(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[10] <= 1.08304761)
      {
         if(f[4] <= 2.50000000)
         {
            if(f[6] <= 28.82674388)
            {
               return -0.00001636;
            }
            else
            {
               return 0.00321427;
            }
         }
         else
         {
            return -0.00129913;
         }
      }
      else
      {
         if(f[10] <= 1.37129687)
         {
            return -0.00704348;
         }
         else
         {
            if(f[31] <= -0.69938514)
            {
               return 0.00912863;
            }
            else
            {
               return -0.00192000;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.19944418)
      {
         if(f[14] <= -2.27568486)
         {
            return -0.01026925;
         }
         else
         {
            if(f[35] <= 1.52485708)
            {
               return 0.00353346;
            }
            else
            {
               return -0.00324567;
            }
         }
      }
      else
      {
         if(f[38] <= 0.89194179)
         {
            if(f[26] <= 0.84737755)
            {
               return 0.00142138;
            }
            else
            {
               return 0.01172543;
            }
         }
         else
         {
            return 0.01511081;
         }
      }
   }
}

double AQ_Tree_95(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[37] <= -0.99512552)
      {
         if(f[15] <= 2.33468145)
         {
            return 0.00814432;
         }
         else
         {
            return -0.00666903;
         }
      }
      else
      {
         if(f[37] <= 0.00000000)
         {
            if(f[30] <= 0.41388308)
            {
               return 0.00153477;
            }
            else
            {
               return -0.00262716;
            }
         }
         else
         {
            if(f[19] <= -0.06123670)
            {
               return -0.00261642;
            }
            else
            {
               return 0.00207449;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.87137608)
      {
         if(f[12] <= 54.97707095)
         {
            if(f[36] <= 0.07334643)
            {
               return 0.00204935;
            }
            else
            {
               return 0.01534345;
            }
         }
         else
         {
            if(f[21] <= -0.13748209)
            {
               return 0.01405040;
            }
            else
            {
               return -0.00633007;
            }
         }
      }
      else
      {
         if(f[9] <= 40.72041234)
         {
            return -0.01584307;
         }
         else
         {
            return 0.00328451;
         }
      }
   }
}

double AQ_Tree_96(const double &f[])
{
   if(f[27] <= 0.00510217)
   {
      if(f[9] <= 18.39483076)
      {
         return 0.00471783;
      }
      else
      {
         if(f[10] <= -1.11890938)
         {
            return 0.00000000;
         }
         else
         {
            if(f[22] <= 0.56405682)
            {
               return -0.00716945;
            }
            else
            {
               return 0.00382245;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.96298784)
      {
         if(f[12] <= 17.17473128)
         {
            if(f[6] <= 36.91338564)
            {
               return 0.00172248;
            }
            else
            {
               return 0.01512552;
            }
         }
         else
         {
            if(f[16] <= -12.83896743)
            {
               return 0.01191409;
            }
            else
            {
               return -0.00045569;
            }
         }
      }
      else
      {
         if(f[13] <= -1.17608864)
         {
            if(f[36] <= 0.06070241)
            {
               return 0.00179243;
            }
            else
            {
               return 0.02484965;
            }
         }
         else
         {
            if(f[34] <= 1.93300322)
            {
               return -0.00138032;
            }
            else
            {
               return 0.00783836;
            }
         }
      }
   }
}

double AQ_Tree_97(const double &f[])
{
   if(f[33] <= 0.15652400)
   {
      if(f[9] <= 17.09044182)
      {
         if(f[10] <= -0.11057530)
         {
            return 0.00332782;
         }
         else
         {
            return -0.01406810;
         }
      }
      else
      {
         if(f[20] <= 17.22196786)
         {
            return 0.00882350;
         }
         else
         {
            return 0.00194388;
         }
      }
   }
   else
   {
      if(f[7] <= 0.79515378)
      {
         if(f[16] <= 4.87988483)
         {
            if(f[33] <= 0.51520552)
            {
               return -0.00228313;
            }
            else
            {
               return 0.00030986;
            }
         }
         else
         {
            if(f[10] <= 1.16890987)
            {
               return -0.00342466;
            }
            else
            {
               return -0.02427590;
            }
         }
      }
      else
      {
         if(f[9] <= 36.94812405)
         {
            if(f[10] <= 1.87678917)
            {
               return 0.00250406;
            }
            else
            {
               return 0.01729550;
            }
         }
         else
         {
            if(f[19] <= 0.00000000)
            {
               return 0.00615740;
            }
            else
            {
               return -0.00376754;
            }
         }
      }
   }
}

double AQ_Tree_98(const double &f[])
{
   if(f[31] <= 0.10548402)
   {
      if(f[0] <= 0.62250000)
      {
         return 0.00835279;
      }
      else
      {
         if(f[24] <= 0.33353058)
         {
            if(f[15] <= 0.88627964)
            {
               return 0.01294736;
            }
            else
            {
               return -0.00005659;
            }
         }
         else
         {
            if(f[27] <= 0.01923077)
            {
               return -0.00570232;
            }
            else
            {
               return 0.00081385;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.38258755)
      {
         if(f[30] <= 0.42236062)
         {
            return 0.00000000;
         }
         else
         {
            if(f[23] <= 1.06960910)
            {
               return -0.00715635;
            }
            else
            {
               return -0.02495140;
            }
         }
      }
      else
      {
         if(f[4] <= 2.50000000)
         {
            if(f[31] <= 1.16439948)
            {
               return -0.00092708;
            }
            else
            {
               return 0.00254675;
            }
         }
         else
         {
            if(f[34] <= 2.72426304)
            {
               return -0.00339661;
            }
            else
            {
               return 0.00187864;
            }
         }
      }
   }
}

double AQ_Tree_99(const double &f[])
{
   if(f[15] <= -1.42524121)
   {
      if(f[37] <= -0.98279652)
      {
         return 0.00914578;
      }
      else
      {
         if(f[9] <= 52.32273087)
         {
            if(f[9] <= 20.43075131)
            {
               return 0.00188465;
            }
            else
            {
               return -0.00425177;
            }
         }
         else
         {
            return 0.00635660;
         }
      }
   }
   else
   {
      if(f[37] <= 0.00000000)
      {
         if(f[36] <= 0.06410990)
         {
            if(f[15] <= 3.56262790)
            {
               return 0.00051399;
            }
            else
            {
               return 0.00861397;
            }
         }
         else
         {
            if(f[30] <= 0.42236062)
            {
               return 0.00329873;
            }
            else
            {
               return -0.00483087;
            }
         }
      }
      else
      {
         if(f[37] <= 0.96298784)
         {
            if(f[24] <= 1.41753813)
            {
               return 0.00146072;
            }
            else
            {
               return 0.00599172;
            }
         }
         else
         {
            if(f[9] <= 48.40712551)
            {
               return -0.00047396;
            }
            else
            {
               return -0.01236793;
            }
         }
      }
   }
}

double AQ_Tree_100(const double &f[])
{
   if(f[36] <= 0.21472393)
   {
      if(f[33] <= 0.02658298)
      {
         if(f[23] <= 1.23765634)
         {
            if(f[31] <= 0.36346778)
            {
               return 0.01617995;
            }
            else
            {
               return 0.00088650;
            }
         }
         else
         {
            if(f[30] <= 0.82083541)
            {
               return -0.00755794;
            }
            else
            {
               return 0.01022568;
            }
         }
      }
      else
      {
         return 0.00011364;
      }
   }
   else
   {
      if(f[21] <= 0.09361351)
      {
         if(f[23] <= 0.65969627)
         {
            return 0.00386837;
         }
         else
         {
            if(f[31] <= 0.19603922)
            {
               return -0.00249509;
            }
            else
            {
               return -0.01419729;
            }
         }
      }
      else
      {
         if(f[6] <= 24.70789590)
         {
            if(f[37] <= -0.19509032)
            {
               return -0.01476168;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[31] <= 0.78170963)
            {
               return 0.01325769;
            }
            else
            {
               return -0.00067018;
            }
         }
      }
   }
}

double AQ_Tree_101(const double &f[])
{
   if(f[36] <= 0.02433601)
   {
      if(f[38] <= -0.20576497)
      {
         if(f[6] <= 21.62021145)
         {
            return -0.00842648;
         }
         else
         {
            return 0.00185774;
         }
      }
      else
      {
         if(f[13] <= -1.84863421)
         {
            return -0.00986424;
         }
         else
         {
            if(f[21] <= -0.17017120)
            {
               return -0.00022483;
            }
            else
            {
               return 0.00908544;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 16.79019706)
      {
         if(f[8] <= -0.00000000)
         {
            if(f[6] <= 21.89640176)
            {
               return -0.00168776;
            }
            else
            {
               return 0.01786809;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[12] <= 27.51957754)
         {
            if(f[33] <= 3.64766619)
            {
               return -0.00079460;
            }
            else
            {
               return -0.00510380;
            }
         }
         else
         {
            if(f[33] <= 0.23341107)
            {
               return 0.00371683;
            }
            else
            {
               return -0.00053731;
            }
         }
      }
   }
}

double AQ_Tree_102(const double &f[])
{
   if(f[13] <= 0.41258103)
   {
      if(f[9] <= 13.16880307)
      {
         return -0.01678817;
      }
      else
      {
         if(f[13] <= -1.12125791)
         {
            if(f[23] <= 1.04720788)
            {
               return 0.00338581;
            }
            else
            {
               return -0.00151150;
            }
         }
         else
         {
            if(f[13] <= -0.89569348)
            {
               return -0.00630661;
            }
            else
            {
               return -0.00083221;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.63399831)
      {
         if(f[23] <= 1.17585118)
         {
            if(f[31] <= 0.38057864)
            {
               return 0.00329906;
            }
            else
            {
               return -0.00187052;
            }
         }
         else
         {
            if(f[7] <= -1.63166436)
            {
               return 0.00706183;
            }
            else
            {
               return -0.00550167;
            }
         }
      }
      else
      {
         if(f[9] <= 55.41474451)
         {
            if(f[28] <= 2.35117625)
            {
               return 0.00038828;
            }
            else
            {
               return 0.00541636;
            }
         }
         else
         {
            return -0.00696246;
         }
      }
   }
}

double AQ_Tree_103(const double &f[])
{
   if(f[31] <= -0.65147677)
   {
      if(f[22] <= 0.61513544)
      {
         if(f[20] <= 39.99764989)
         {
            return 0.00251094;
         }
         else
         {
            return 0.01068670;
         }
      }
      else
      {
         if(f[15] <= -4.06450357)
         {
            return -0.01457333;
         }
         else
         {
            return 0.00319455;
         }
      }
   }
   else
   {
      if(f[34] <= 0.02054430)
      {
         if(f[7] <= 0.80952251)
         {
            if(f[34] <= 0.00297196)
            {
               return 0.00229997;
            }
            else
            {
               return -0.01188057;
            }
         }
         else
         {
            if(f[36] <= 0.07769145)
            {
               return 0.01342961;
            }
            else
            {
               return -0.00630417;
            }
         }
      }
      else
      {
         if(f[36] <= 0.02952699)
         {
            if(f[14] <= -0.89875476)
            {
               return -0.00467045;
            }
            else
            {
               return 0.00321907;
            }
         }
         else
         {
            if(f[5] <= -0.00000000)
            {
               return 0.00110953;
            }
            else
            {
               return -0.00149827;
            }
         }
      }
   }
}

double AQ_Tree_104(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[37] <= 0.00000000)
      {
         if(f[19] <= -0.08340671)
         {
            if(f[37] <= -0.13052619)
            {
               return 0.00305015;
            }
            else
            {
               return -0.00880833;
            }
         }
         else
         {
            if(f[36] <= 0.11965812)
            {
               return -0.00128334;
            }
            else
            {
               return -0.00520605;
            }
         }
      }
      else
      {
         if(f[14] <= 0.03572665)
         {
            if(f[12] <= 46.77949997)
            {
               return -0.00338548;
            }
            else
            {
               return 0.00779447;
            }
         }
         else
         {
            if(f[37] <= 0.95032354)
            {
               return 0.00323560;
            }
            else
            {
               return -0.00148756;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.14377407)
      {
         return 0.01372456;
      }
      else
      {
         if(f[12] <= 56.76948102)
         {
            if(f[37] <= 0.23768589)
            {
               return 0.01283709;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00944541;
         }
      }
   }
}

double AQ_Tree_105(const double &f[])
{
   if(f[0] <= 0.86650000)
   {
      if(f[0] <= 0.85450000)
      {
         if(f[36] <= 0.21265823)
         {
            if(f[4] <= 4.50000000)
            {
               return 0.00038330;
            }
            else
            {
               return -0.00180395;
            }
         }
         else
         {
            if(f[22] <= 0.10516857)
            {
               return -0.00837437;
            }
            else
            {
               return -0.00131233;
            }
         }
      }
      else
      {
         return 0.00872706;
      }
   }
   else
   {
      if(f[26] <= 1.46626507)
      {
         if(f[31] <= 0.82032406)
         {
            if(f[31] <= 0.60194348)
            {
               return -0.00630604;
            }
            else
            {
               return 0.00641295;
            }
         }
         else
         {
            if(f[13] <= -0.41822353)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01787775;
            }
         }
      }
      else
      {
         if(f[34] <= 0.76103250)
         {
            if(f[26] <= 1.82148002)
            {
               return 0.00306825;
            }
            else
            {
               return -0.01286638;
            }
         }
         else
         {
            return 0.01247119;
         }
      }
   }
}

double AQ_Tree_106(const double &f[])
{
   if(f[38] <= -0.83146961)
   {
      if(f[37] <= 0.27982901)
      {
         if(f[22] <= 0.36643310)
         {
            return 0.00056447;
         }
         else
         {
            return -0.00395732;
         }
      }
      else
      {
         if(f[35] <= 1.41229372)
         {
            return 0.00000000;
         }
         else
         {
            if(f[15] <= 2.73433889)
            {
               return -0.01243100;
            }
            else
            {
               return 0.00271240;
            }
         }
      }
   }
   else
   {
      if(f[31] <= 1.75434002)
      {
         if(f[31] <= 0.37215341)
         {
            if(f[18] <= 0.11979375)
            {
               return 0.00214296;
            }
            else
            {
               return -0.00151111;
            }
         }
         else
         {
            if(f[31] <= 0.50447874)
            {
               return -0.00567107;
            }
            else
            {
               return -0.00074386;
            }
         }
      }
      else
      {
         if(f[37] <= 0.14132479)
         {
            if(f[22] <= 0.51708149)
            {
               return -0.00435085;
            }
            else
            {
               return 0.01062129;
            }
         }
         else
         {
            return 0.00848613;
         }
      }
   }
}

double AQ_Tree_107(const double &f[])
{
   if(f[7] <= -1.24493781)
   {
      if(f[18] <= 0.09391673)
      {
         if(f[36] <= 0.11814346)
         {
            return -0.00237971;
         }
         else
         {
            return -0.01083476;
         }
      }
      else
      {
         if(f[28] <= 2.13244138)
         {
            return 0.00672908;
         }
         else
         {
            return -0.00081157;
         }
      }
   }
   else
   {
      if(f[7] <= -0.23893013)
      {
         if(f[12] <= 32.38583613)
         {
            if(f[12] <= 19.92660539)
            {
               return 0.00667058;
            }
            else
            {
               return -0.00115745;
            }
         }
         else
         {
            if(f[18] <= 0.31679408)
            {
               return 0.00551938;
            }
            else
            {
               return -0.00304662;
            }
         }
      }
      else
      {
         if(f[12] <= 23.75405421)
         {
            if(f[23] <= 1.16515811)
            {
               return -0.00486308;
            }
            else
            {
               return 0.00250930;
            }
         }
         else
         {
            if(f[12] <= 23.83871354)
            {
               return 0.01801873;
            }
            else
            {
               return 0.00013506;
            }
         }
      }
   }
}

double AQ_Tree_108(const double &f[])
{
   if(f[13] <= -0.20155778)
   {
      if(f[38] <= 0.73727734)
      {
         if(f[12] <= 56.76948102)
         {
            return -0.00292454;
         }
         else
         {
            return 0.00504157;
         }
      }
      else
      {
         if(f[6] <= 20.81019743)
         {
            if(f[24] <= 0.52560983)
            {
               return -0.00500290;
            }
            else
            {
               return 0.01636954;
            }
         }
         else
         {
            return 0.00017352;
         }
      }
   }
   else
   {
      if(f[13] <= -0.01221629)
      {
         if(f[12] <= 25.93027656)
         {
            return -0.00135751;
         }
         else
         {
            if(f[33] <= 2.01890008)
            {
               return 0.01430781;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[23] <= 0.63939914)
         {
            if(f[15] <= 0.28909267)
            {
               return 0.01307292;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[20] <= 16.58302893)
            {
               return 0.00499080;
            }
            else
            {
               return -0.00074188;
            }
         }
      }
   }
}

double AQ_Tree_109(const double &f[])
{
   if(f[22] <= 0.83079966)
   {
      if(f[33] <= 0.23341107)
      {
         if(f[30] <= 0.34706872)
         {
            if(f[22] <= 0.11889428)
            {
               return -0.01029229;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[37] <= -0.22706275)
            {
               return 0.00000548;
            }
            else
            {
               return 0.00452661;
            }
         }
      }
      else
      {
         if(f[24] <= 1.09979925)
         {
            if(f[32] <= -0.28785196)
            {
               return 0.00093223;
            }
            else
            {
               return -0.00232742;
            }
         }
         else
         {
            if(f[6] <= 41.80517473)
            {
               return -0.00017359;
            }
            else
            {
               return 0.00432502;
            }
         }
      }
   }
   else
   {
      return -0.01546482;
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
   if(f[13] <= 0.28734700)
   {
      if(f[38] <= 0.73727734)
      {
         if(f[23] <= 1.16894718)
         {
            if(f[37] <= 0.22706275)
            {
               return -0.29523709;
            }
            else
            {
               return -0.29085074;
            }
         }
         else
         {
            return -0.28924994;
         }
      }
      else
      {
         if(f[13] <= -1.17608864)
         {
            return -0.28171113;
         }
         else
         {
            if(f[22] <= 0.15357228)
            {
               return -0.29675871;
            }
            else
            {
               return -0.28778893;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.28114963)
      {
         if(f[13] <= 0.48163689)
         {
            if(f[21] <= 0.17713236)
            {
               return -0.27749996;
            }
            else
            {
               return -0.29109600;
            }
         }
         else
         {
            if(f[13] <= 0.66749599)
            {
               return -0.29571221;
            }
            else
            {
               return -0.28789684;
            }
         }
      }
      else
      {
         if(f[18] <= -0.41604672)
         {
            return -0.29776372;
         }
         else
         {
            return -0.28137776;
         }
      }
   }
}

double AQ_M1_Tree_1(const double &f[])
{
   if(f[36] <= 0.11682893)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[7] <= 1.16363340)
         {
            if(f[33] <= 0.22161456)
            {
               return 0.00328968;
            }
            else
            {
               return -0.00111693;
            }
         }
         else
         {
            if(f[7] <= 1.45770616)
            {
               return 0.01193825;
            }
            else
            {
               return 0.00007018;
            }
         }
      }
      else
      {
         if(f[7] <= 0.00974111)
         {
            if(f[13] <= -0.98265255)
            {
               return 0.00067089;
            }
            else
            {
               return 0.01174214;
            }
         }
         else
         {
            if(f[34] <= 2.72426304)
            {
               return -0.00182027;
            }
            else
            {
               return 0.01107485;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.44071040)
      {
         if(f[12] <= 58.95030435)
         {
            if(f[20] <= 26.15799868)
            {
               return -0.00896309;
            }
            else
            {
               return -0.00251175;
            }
         }
         else
         {
            return 0.01149981;
         }
      }
      else
      {
         return 0.00141459;
      }
   }
}

double AQ_M1_Tree_2(const double &f[])
{
   if(f[36] <= 0.03580631)
   {
      if(f[15] <= 3.63198416)
      {
         if(f[10] <= 2.37265938)
         {
            if(f[20] <= 23.60415014)
            {
               return 0.00473609;
            }
            else
            {
               return -0.00019605;
            }
         }
         else
         {
            return 0.02038136;
         }
      }
      else
      {
         return 0.01450628;
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[7] <= -1.14824762)
         {
            if(f[20] <= 20.37326883)
            {
               return -0.00905840;
            }
            else
            {
               return -0.00050018;
            }
         }
         else
         {
            if(f[10] <= -2.19944371)
            {
               return 0.01745151;
            }
            else
            {
               return 0.00287635;
            }
         }
      }
      else
      {
         if(f[31] <= -0.65147677)
         {
            if(f[34] <= 0.51175896)
            {
               return 0.01064411;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[19] <= -0.26312997)
            {
               return -0.01396461;
            }
            else
            {
               return -0.00235175;
            }
         }
      }
   }
}

double AQ_M1_Tree_3(const double &f[])
{
   if(f[36] <= 0.02044206)
   {
      if(f[10] <= 1.87678917)
      {
         if(f[33] <= 0.30918515)
         {
            return 0.01014655;
         }
         else
         {
            if(f[6] <= 36.91338564)
            {
               return -0.00102388;
            }
            else
            {
               return 0.00666117;
            }
         }
      }
      else
      {
         if(f[6] <= 48.80234210)
         {
            return 0.02200723;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[19] <= 0.43965255)
      {
         if(f[36] <= 0.11682893)
         {
            if(f[33] <= 1.96911258)
            {
               return 0.00132526;
            }
            else
            {
               return -0.00225756;
            }
         }
         else
         {
            if(f[37] <= -0.31107263)
            {
               return -0.00572859;
            }
            else
            {
               return -0.00042402;
            }
         }
      }
      else
      {
         if(f[37] <= -0.69151306)
         {
            return -0.00407097;
         }
         else
         {
            if(f[10] <= 0.38553676)
            {
               return 0.01369896;
            }
            else
            {
               return 0.00064717;
            }
         }
      }
   }
}

double AQ_M1_Tree_4(const double &f[])
{
   if(f[36] <= 0.11301715)
   {
      if(f[10] <= -2.19944371)
      {
         return -0.00763968;
      }
      else
      {
         if(f[17] <= -0.90182338)
         {
            if(f[10] <= 0.49670746)
            {
               return -0.01884248;
            }
            else
            {
               return 0.00211947;
            }
         }
         else
         {
            if(f[36] <= 0.01697573)
            {
               return 0.00691860;
            }
            else
            {
               return 0.00114184;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 27.33766675)
      {
         if(f[25] <= 0.83606557)
         {
            if(f[26] <= 0.62406781)
            {
               return -0.00392980;
            }
            else
            {
               return 0.00400907;
            }
         }
         else
         {
            return -0.01052515;
         }
      }
      else
      {
         if(f[17] <= 0.31920736)
         {
            if(f[10] <= -0.41863633)
            {
               return -0.00660030;
            }
            else
            {
               return 0.00123705;
            }
         }
         else
         {
            if(f[37] <= -0.48098877)
            {
               return -0.00685521;
            }
            else
            {
               return 0.00944593;
            }
         }
      }
   }
}

double AQ_M1_Tree_5(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.10682947)
      {
         if(f[33] <= 2.01890008)
         {
            if(f[12] <= 28.65508569)
            {
               return -0.00109576;
            }
            else
            {
               return 0.00449214;
            }
         }
         else
         {
            return -0.00322370;
         }
      }
      else
      {
         if(f[9] <= 30.96247161)
         {
            if(f[12] <= 24.88325361)
            {
               return -0.00734442;
            }
            else
            {
               return 0.00008428;
            }
         }
         else
         {
            if(f[19] <= 0.26819313)
            {
               return -0.01090670;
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
      if(f[34] <= 2.14826558)
      {
         if(f[13] <= 0.46752996)
         {
            if(f[12] <= 22.76584970)
            {
               return 0.01744264;
            }
            else
            {
               return 0.00247481;
            }
         }
         else
         {
            if(f[13] <= 1.81038234)
            {
               return -0.00055804;
            }
            else
            {
               return 0.00633887;
            }
         }
      }
      else
      {
         return 0.00597395;
      }
   }
}

double AQ_M1_Tree_6(const double &f[])
{
   if(f[12] <= 27.51957754)
   {
      if(f[6] <= 31.22900316)
      {
         if(f[12] <= 17.47626914)
         {
            return 0.00299075;
         }
         else
         {
            return -0.00364107;
         }
      }
      else
      {
         if(f[24] <= 0.52560983)
         {
            if(f[21] <= -0.10839714)
            {
               return 0.00781238;
            }
            else
            {
               return -0.01229836;
            }
         }
         else
         {
            if(f[12] <= 24.74391322)
            {
               return 0.00494811;
            }
            else
            {
               return -0.00144149;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 1.82211701)
      {
         if(f[12] <= 57.86705489)
         {
            return -0.00055637;
         }
         else
         {
            if(f[15] <= 0.33100251)
            {
               return 0.01169105;
            }
            else
            {
               return -0.00261193;
            }
         }
      }
      else
      {
         if(f[24] <= 0.72261885)
         {
            if(f[37] <= -0.13052619)
            {
               return -0.00866743;
            }
            else
            {
               return 0.00610876;
            }
         }
         else
         {
            return 0.00644787;
         }
      }
   }
}

double AQ_M1_Tree_7(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[17] <= 0.66198405)
      {
         if(f[10] <= 0.95453693)
         {
            if(f[12] <= 19.92660539)
            {
               return 0.00399149;
            }
            else
            {
               return -0.00153328;
            }
         }
         else
         {
            if(f[13] <= -0.41019834)
            {
               return -0.01128987;
            }
            else
            {
               return -0.00120082;
            }
         }
      }
      else
      {
         if(f[37] <= -0.79335334)
         {
            return -0.01248217;
         }
         else
         {
            if(f[20] <= 57.72147887)
            {
               return 0.00656797;
            }
            else
            {
               return 0.02749928;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.14826558)
      {
         if(f[13] <= 0.48163689)
         {
            if(f[12] <= 22.76584970)
            {
               return 0.01827503;
            }
            else
            {
               return 0.00052560;
            }
         }
         else
         {
            if(f[13] <= 0.50379446)
            {
               return -0.01381657;
            }
            else
            {
               return 0.00051002;
            }
         }
      }
      else
      {
         return 0.00529688;
      }
   }
}

double AQ_M1_Tree_8(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[38] <= 0.75894213)
      {
         if(f[23] <= 0.79933957)
         {
            if(f[37] <= 0.69930992)
            {
               return -0.01006146;
            }
            else
            {
               return -0.00043041;
            }
         }
         else
         {
            if(f[12] <= 19.19622945)
            {
               return 0.00542567;
            }
            else
            {
               return -0.00186302;
            }
         }
      }
      else
      {
         if(f[18] <= 0.16581743)
         {
            return -0.00024071;
         }
         else
         {
            if(f[9] <= 31.61024709)
            {
               return 0.01254506;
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
      if(f[34] <= 2.72426304)
      {
         if(f[7] <= -0.23893013)
         {
            return 0.00408557;
         }
         else
         {
            return -0.00014731;
         }
      }
      else
      {
         if(f[18] <= -0.44386161)
         {
            return -0.00709868;
         }
         else
         {
            if(f[37] <= 0.44228869)
            {
               return 0.01100579;
            }
            else
            {
               return 0.00183409;
            }
         }
      }
   }
}

double AQ_M1_Tree_9(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[12] <= 24.88325361)
      {
         if(f[12] <= 19.77613353)
         {
            if(f[5] <= -0.00000000)
            {
               return 0.00678297;
            }
            else
            {
               return -0.00250603;
            }
         }
         else
         {
            if(f[23] <= 1.26930864)
            {
               return -0.00810758;
            }
            else
            {
               return 0.00092048;
            }
         }
      }
      else
      {
         if(f[15] <= -0.79424397)
         {
            return -0.00349734;
         }
         else
         {
            if(f[19] <= 0.03794581)
            {
               return 0.00515981;
            }
            else
            {
               return -0.00082085;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 0.76694485)
      {
         if(f[22] <= 0.29658010)
         {
            return 0.01046114;
         }
         else
         {
            if(f[30] <= 0.96977598)
            {
               return -0.00665939;
            }
            else
            {
               return 0.00806704;
            }
         }
      }
      else
      {
         if(f[34] <= 2.72426304)
         {
            return 0.00029124;
         }
         else
         {
            return 0.00486406;
         }
      }
   }
}

double AQ_M1_Tree_10(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.11682893)
      {
         if(f[20] <= 30.79509583)
         {
            if(f[13] <= 0.07374654)
            {
               return 0.00245348;
            }
            else
            {
               return -0.00569222;
            }
         }
         else
         {
            if(f[12] <= 33.43704083)
            {
               return -0.00461199;
            }
            else
            {
               return 0.00203361;
            }
         }
      }
      else
      {
         if(f[21] <= 0.34160095)
         {
            if(f[10] <= -2.19944371)
            {
               return 0.00467673;
            }
            else
            {
               return -0.00548709;
            }
         }
         else
         {
            return 0.00415755;
         }
      }
   }
   else
   {
      if(f[36] <= 0.01756881)
      {
         if(f[37] <= 0.49049438)
         {
            return 0.01268042;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[10] <= 2.13447869)
         {
            if(f[30] <= 0.63399831)
            {
               return 0.00028787;
            }
            else
            {
               return 0.00381335;
            }
         }
         else
         {
            return -0.00719848;
         }
      }
   }
}

double AQ_M1_Tree_11(const double &f[])
{
   if(f[13] <= 0.32190770)
   {
      if(f[38] <= 0.73727734)
      {
         if(f[37] <= 0.54643492)
         {
            return -0.00345697;
         }
         else
         {
            if(f[19] <= -0.04260805)
            {
               return -0.00511819;
            }
            else
            {
               return 0.00203919;
            }
         }
      }
      else
      {
         if(f[13] <= -1.12125791)
         {
            if(f[23] <= 1.11544644)
            {
               return 0.01310920;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= -1.02186495)
            {
               return -0.01663004;
            }
            else
            {
               return 0.00147074;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.38084722)
      {
         if(f[31] <= 0.37215341)
         {
            return 0.00357606;
         }
         else
         {
            return -0.00112266;
         }
      }
      else
      {
         if(f[18] <= -0.41604672)
         {
            return -0.00739450;
         }
         else
         {
            if(f[7] <= 2.02492933)
            {
               return 0.00875253;
            }
            else
            {
               return -0.00295296;
            }
         }
      }
   }
}

double AQ_M1_Tree_12(const double &f[])
{
   if(f[36] <= 0.03580631)
   {
      if(f[32] <= -1.45024873)
      {
         if(f[9] <= 29.99967004)
         {
            return -0.01071969;
         }
         else
         {
            return 0.00011248;
         }
      }
      else
      {
         if(f[19] <= 0.37522907)
         {
            if(f[30] <= 0.95791486)
            {
               return 0.00378702;
            }
            else
            {
               return -0.00400059;
            }
         }
         else
         {
            return 0.01142813;
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[36] <= 0.10796915)
         {
            return 0.00355400;
         }
         else
         {
            if(f[9] <= 38.67536395)
            {
               return -0.00069649;
            }
            else
            {
               return -0.00933642;
            }
         }
      }
      else
      {
         if(f[37] <= 0.00000000)
         {
            if(f[29] <= -0.58455753)
            {
               return 0.00063466;
            }
            else
            {
               return -0.00593685;
            }
         }
         else
         {
            if(f[16] <= -1.06027115)
            {
               return -0.01070693;
            }
            else
            {
               return 0.00004612;
            }
         }
      }
   }
}

double AQ_M1_Tree_13(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.11433240)
      {
         if(f[20] <= 31.69914329)
         {
            return 0.00115906;
         }
         else
         {
            if(f[9] <= 16.68159278)
            {
               return 0.00853534;
            }
            else
            {
               return -0.00348513;
            }
         }
      }
      else
      {
         if(f[37] <= -0.69930992)
         {
            if(f[30] <= 0.41388308)
            {
               return 0.00155129;
            }
            else
            {
               return -0.01466095;
            }
         }
         else
         {
            if(f[17] <= 0.25309337)
            {
               return -0.00410256;
            }
            else
            {
               return 0.00419488;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01697573)
      {
         if(f[24] <= 0.81072030)
         {
            return 0.00020915;
         }
         else
         {
            return 0.01378759;
         }
      }
      else
      {
         if(f[23] <= 0.76694485)
         {
            if(f[22] <= 0.29658010)
            {
               return 0.00895162;
            }
            else
            {
               return -0.00067723;
            }
         }
         else
         {
            return 0.00075987;
         }
      }
   }
}

double AQ_M1_Tree_14(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[13] <= -0.20155778)
         {
            if(f[36] <= 0.10421836)
            {
               return -0.00065883;
            }
            else
            {
               return -0.00567880;
            }
         }
         else
         {
            if(f[13] <= -0.04800660)
            {
               return 0.00755558;
            }
            else
            {
               return -0.00031470;
            }
         }
      }
      else
      {
         if(f[13] <= -1.17608864)
         {
            if(f[36] <= 0.05401929)
            {
               return 0.00266233;
            }
            else
            {
               return 0.01529523;
            }
         }
         else
         {
            if(f[36] <= 0.18330606)
            {
               return 0.00278088;
            }
            else
            {
               return -0.00601945;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.02267923)
      {
         return 0.01950286;
      }
      else
      {
         if(f[10] <= 1.87678917)
         {
            if(f[38] <= 0.75894213)
            {
               return 0.01361602;
            }
            else
            {
               return -0.00792986;
            }
         }
         else
         {
            return -0.00809450;
         }
      }
   }
}

double AQ_M1_Tree_15(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[13] <= 1.81038234)
      {
         if(f[36] <= 0.11301715)
         {
            if(f[13] <= -2.20184051)
            {
               return -0.01518803;
            }
            else
            {
               return 0.00007810;
            }
         }
         else
         {
            if(f[21] <= 0.35636591)
            {
               return -0.00377606;
            }
            else
            {
               return 0.00381591;
            }
         }
      }
      else
      {
         if(f[13] <= 1.85564864)
         {
            return 0.01606892;
         }
         else
         {
            if(f[36] <= 0.02311366)
            {
               return 0.01670959;
            }
            else
            {
               return -0.00184940;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.44071040)
      {
         if(f[13] <= -1.59202607)
         {
            return 0.00862781;
         }
         else
         {
            if(f[13] <= -1.36383727)
            {
               return -0.01107273;
            }
            else
            {
               return 0.00011935;
            }
         }
      }
      else
      {
         if(f[18] <= -0.35213131)
         {
            return -0.00438812;
         }
         else
         {
            return 0.00767770;
         }
      }
   }
}

double AQ_M1_Tree_16(const double &f[])
{
   if(f[13] <= 0.22362949)
   {
      if(f[36] <= 0.10682947)
      {
         if(f[38] <= -0.97381904)
         {
            return -0.00676924;
         }
         else
         {
            if(f[12] <= 17.17473128)
            {
               return 0.00860731;
            }
            else
            {
               return 0.00020705;
            }
         }
      }
      else
      {
         if(f[10] <= -2.19944371)
         {
            if(f[12] <= 31.79701403)
            {
               return -0.00063534;
            }
            else
            {
               return 0.01449343;
            }
         }
         else
         {
            if(f[38] <= 0.73727734)
            {
               return -0.00647093;
            }
            else
            {
               return 0.00122536;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01697573)
      {
         return 0.00939918;
      }
      else
      {
         if(f[10] <= 2.13447869)
         {
            if(f[30] <= 0.66548047)
            {
               return -0.00011939;
            }
            else
            {
               return 0.00382941;
            }
         }
         else
         {
            if(f[38] <= -0.72236396)
            {
               return -0.01540271;
            }
            else
            {
               return -0.00075702;
            }
         }
      }
   }
}

double AQ_M1_Tree_17(const double &f[])
{
   if(f[36] <= 0.03617571)
   {
      if(f[15] <= 2.84986156)
      {
         if(f[33] <= 2.72617941)
         {
            if(f[38] <= 0.49049438)
            {
               return 0.00054059;
            }
            else
            {
               return 0.00818637;
            }
         }
         else
         {
            return -0.00239491;
         }
      }
      else
      {
         if(f[10] <= 0.02668335)
         {
            return 0.00178338;
         }
         else
         {
            return 0.01336556;
         }
      }
   }
   else
   {
      if(f[16] <= 0.41822864)
      {
         if(f[37] <= -0.98279652)
         {
            return 0.01110717;
         }
         else
         {
            if(f[36] <= 0.10421836)
            {
               return 0.00213526;
            }
            else
            {
               return -0.00242965;
            }
         }
      }
      else
      {
         if(f[37] <= 0.01090744)
         {
            if(f[13] <= 2.12463073)
            {
               return -0.00616538;
            }
            else
            {
               return 0.01431814;
            }
         }
         else
         {
            if(f[34] <= 2.79219430)
            {
               return -0.00044933;
            }
            else
            {
               return 0.00804072;
            }
         }
      }
   }
}

double AQ_M1_Tree_18(const double &f[])
{
   if(f[38] <= 0.78661891)
   {
      if(f[34] <= 0.09682519)
      {
         if(f[33] <= 0.28124006)
         {
            if(f[12] <= 35.57336473)
            {
               return -0.00367911;
            }
            else
            {
               return 0.00895599;
            }
         }
         else
         {
            return -0.00829592;
         }
      }
      else
      {
         if(f[15] <= 3.56262790)
         {
            if(f[33] <= 0.02166589)
            {
               return 0.00677454;
            }
            else
            {
               return -0.00106166;
            }
         }
         else
         {
            return 0.00412957;
         }
      }
   }
   else
   {
      if(f[18] <= 0.14291738)
      {
         if(f[33] <= 4.31841248)
         {
            return 0.00214481;
         }
         else
         {
            if(f[34] <= 4.23751620)
            {
               return -0.01236276;
            }
            else
            {
               return 0.00567482;
            }
         }
      }
      else
      {
         if(f[9] <= 26.09600995)
         {
            if(f[23] <= 0.81687201)
            {
               return 0.02531362;
            }
            else
            {
               return 0.00386364;
            }
         }
         else
         {
            return 0.00109319;
         }
      }
   }
}

double AQ_M1_Tree_19(const double &f[])
{
   if(f[36] <= 0.02433601)
   {
      if(f[16] <= 1.97798172)
      {
         if(f[10] <= 1.25396621)
         {
            if(f[10] <= -2.58713238)
            {
               return -0.01512883;
            }
            else
            {
               return 0.00249349;
            }
         }
         else
         {
            if(f[7] <= 0.71998493)
            {
               return -0.01550083;
            }
            else
            {
               return 0.00718458;
            }
         }
      }
      else
      {
         if(f[23] <= 1.20721476)
         {
            if(f[6] <= 52.89502326)
            {
               return 0.01487300;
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
      if(f[16] <= -12.83896743)
      {
         return 0.01298101;
      }
      else
      {
         if(f[7] <= -1.24493781)
         {
            if(f[12] <= 21.34037924)
            {
               return 0.01035818;
            }
            else
            {
               return -0.00495446;
            }
         }
         else
         {
            if(f[7] <= -0.50414844)
            {
               return 0.00369490;
            }
            else
            {
               return -0.00097569;
            }
         }
      }
   }
}

double AQ_M1_Tree_20(const double &f[])
{
   if(f[13] <= 0.32190770)
   {
      if(f[38] <= 0.73727734)
      {
         if(f[24] <= 1.07041695)
         {
            return -0.00324622;
         }
         else
         {
            if(f[13] <= 0.10668619)
            {
               return 0.00109737;
            }
            else
            {
               return -0.00757565;
            }
         }
      }
      else
      {
         if(f[17] <= -0.35041229)
         {
            return 0.01059612;
         }
         else
         {
            if(f[18] <= 0.16050189)
            {
               return -0.00219515;
            }
            else
            {
               return 0.00671816;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.48163689)
      {
         if(f[12] <= 21.34037924)
         {
            if(f[38] <= -0.71473537)
            {
               return -0.00044001;
            }
            else
            {
               return 0.02373736;
            }
         }
         else
         {
            if(f[6] <= 41.24882842)
            {
               return -0.00022101;
            }
            else
            {
               return 0.02176041;
            }
         }
      }
      else
      {
         if(f[7] <= -0.12251437)
         {
            return 0.00396477;
         }
         else
         {
            return 0.00030865;
         }
      }
   }
}

double AQ_M1_Tree_21(const double &f[])
{
   if(f[13] <= 1.45421147)
   {
      if(f[23] <= 1.47788322)
      {
         if(f[7] <= -0.00963089)
         {
            if(f[7] <= -1.24493781)
            {
               return -0.00241497;
            }
            else
            {
               return 0.00172409;
            }
         }
         else
         {
            if(f[15] <= -0.71572091)
            {
               return -0.00606136;
            }
            else
            {
               return -0.00113506;
            }
         }
      }
      else
      {
         if(f[7] <= -0.55479495)
         {
            if(f[6] <= 43.62497814)
            {
               return -0.00863747;
            }
            else
            {
               return 0.01083113;
            }
         }
         else
         {
            return 0.00899598;
         }
      }
   }
   else
   {
      if(f[6] <= 16.28323424)
      {
         if(f[7] <= 0.66140896)
         {
            return -0.01559791;
         }
         else
         {
            return 0.00862066;
         }
      }
      else
      {
         if(f[12] <= 33.43704083)
         {
            return 0.00838557;
         }
         else
         {
            if(f[12] <= 34.94678224)
            {
               return -0.01373274;
            }
            else
            {
               return 0.00370003;
            }
         }
      }
   }
}

double AQ_M1_Tree_22(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[7] <= 2.54675447)
         {
            if(f[34] <= 0.10333570)
            {
               return -0.00435720;
            }
            else
            {
               return -0.00017503;
            }
         }
         else
         {
            if(f[6] <= 40.51622535)
            {
               return -0.00192930;
            }
            else
            {
               return -0.01836314;
            }
         }
      }
      else
      {
         if(f[13] <= -1.17608864)
         {
            if(f[7] <= -1.22431130)
            {
               return -0.00426604;
            }
            else
            {
               return 0.01178018;
            }
         }
         else
         {
            if(f[36] <= 0.20864382)
            {
               return 0.00184774;
            }
            else
            {
               return -0.00810141;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.26932403)
      {
         if(f[10] <= 0.48764402)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02375435;
         }
      }
      else
      {
         if(f[36] <= 0.14377407)
         {
            return 0.00410766;
         }
         else
         {
            return -0.00974412;
         }
      }
   }
}

double AQ_M1_Tree_23(const double &f[])
{
   if(f[16] <= -12.83896743)
   {
      if(f[36] <= 0.04597701)
      {
         return -0.00371830;
      }
      else
      {
         if(f[35] <= 1.17169274)
         {
            return 0.00000000;
         }
         else
         {
            if(f[13] <= -0.71109874)
            {
               return 0.00626755;
            }
            else
            {
               return 0.03197912;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.11682893)
      {
         if(f[13] <= 2.30209863)
         {
            if(f[13] <= -1.59202607)
            {
               return 0.00460463;
            }
            else
            {
               return 0.00042686;
            }
         }
         else
         {
            if(f[7] <= 1.77281148)
            {
               return 0.01784013;
            }
            else
            {
               return 0.00033080;
            }
         }
      }
      else
      {
         if(f[13] <= 0.42651916)
         {
            if(f[19] <= 0.41548471)
            {
               return -0.00436949;
            }
            else
            {
               return 0.00856133;
            }
         }
         else
         {
            if(f[13] <= 0.46752996)
            {
               return 0.02005792;
            }
            else
            {
               return 0.00107333;
            }
         }
      }
   }
}

double AQ_M1_Tree_24(const double &f[])
{
   if(f[31] <= -0.65147677)
   {
      if(f[19] <= 0.07206579)
      {
         if(f[23] <= 1.25039634)
         {
            return 0.00064797;
         }
         else
         {
            if(f[14] <= -2.57890491)
            {
               return -0.00537059;
            }
            else
            {
               return 0.01292080;
            }
         }
      }
      else
      {
         if(f[23] <= 0.78336898)
         {
            return -0.00343338;
         }
         else
         {
            return 0.01726097;
         }
      }
   }
   else
   {
      if(f[36] <= 0.03580631)
      {
         if(f[29] <= -0.44858498)
         {
            return -0.00323197;
         }
         else
         {
            if(f[19] <= 0.37522907)
            {
               return 0.00253277;
            }
            else
            {
               return 0.00956125;
            }
         }
      }
      else
      {
         if(f[16] <= 0.74992456)
         {
            if(f[12] <= 18.44054523)
            {
               return 0.00987626;
            }
            else
            {
               return -0.00039928;
            }
         }
         else
         {
            if(f[19] <= 0.39263645)
            {
               return -0.00391854;
            }
            else
            {
               return 0.00192491;
            }
         }
      }
   }
}

double AQ_M1_Tree_25(const double &f[])
{
   if(f[33] <= 0.02166589)
   {
      if(f[23] <= 1.17585118)
      {
         if(f[12] <= 20.27198871)
         {
            return -0.00347009;
         }
         else
         {
            if(f[27] <= 0.02953872)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01569895;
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
      if(f[34] <= 2.00209395)
      {
         if(f[36] <= 0.20710059)
         {
            if(f[13] <= -2.20184051)
            {
               return -0.01102424;
            }
            else
            {
               return -0.00046277;
            }
         }
         else
         {
            if(f[6] <= 32.60619382)
            {
               return -0.00699812;
            }
            else
            {
               return 0.00007289;
            }
         }
      }
      else
      {
         if(f[24] <= 0.66029731)
         {
            if(f[29] <= -0.97970375)
            {
               return 0.00900511;
            }
            else
            {
               return -0.00629495;
            }
         }
         else
         {
            if(f[13] <= -0.46976839)
            {
               return -0.00047045;
            }
            else
            {
               return 0.00498399;
            }
         }
      }
   }
}

double AQ_M1_Tree_26(const double &f[])
{
   if(f[36] <= 0.02433601)
   {
      if(f[7] <= 0.70385342)
      {
         if(f[10] <= 1.25396621)
         {
            if(f[10] <= 0.03658595)
            {
               return -0.00052240;
            }
            else
            {
               return 0.00931642;
            }
         }
         else
         {
            return -0.00914527;
         }
      }
      else
      {
         return 0.00960956;
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[7] <= -1.14824762)
         {
            if(f[18] <= 0.09614013)
            {
               return -0.00554174;
            }
            else
            {
               return 0.00120067;
            }
         }
         else
         {
            if(f[37] <= -0.98658463)
            {
               return 0.01513079;
            }
            else
            {
               return 0.00291263;
            }
         }
      }
      else
      {
         if(f[37] <= 0.01090744)
         {
            if(f[23] <= 0.86279849)
            {
               return -0.00736628;
            }
            else
            {
               return -0.00127045;
            }
         }
         else
         {
            if(f[17] <= 0.23596094)
            {
               return -0.00172441;
            }
            else
            {
               return 0.00282722;
            }
         }
      }
   }
}

double AQ_M1_Tree_27(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.10421836)
      {
         if(f[33] <= 1.96911258)
         {
            return 0.00208785;
         }
         else
         {
            if(f[36] <= 0.08129845)
            {
               return -0.00442275;
            }
            else
            {
               return 0.00554294;
            }
         }
      }
      else
      {
         if(f[38] <= 0.77296446)
         {
            if(f[19] <= 0.41548471)
            {
               return -0.00571182;
            }
            else
            {
               return 0.00814467;
            }
         }
         else
         {
            if(f[13] <= -1.17608864)
            {
               return 0.01207894;
            }
            else
            {
               return -0.00180334;
            }
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[16] <= -5.55128982)
         {
            if(f[37] <= -0.66746801)
            {
               return 0.00894221;
            }
            else
            {
               return -0.00431887;
            }
         }
         else
         {
            return 0.00577834;
         }
      }
      else
      {
         if(f[13] <= 2.30209863)
         {
            return 0.00000736;
         }
         else
         {
            return 0.00948210;
         }
      }
   }
}

double AQ_M1_Tree_28(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.10796915)
      {
         if(f[33] <= 1.96911258)
         {
            if(f[12] <= 28.65508569)
            {
               return -0.00111718;
            }
            else
            {
               return 0.00380058;
            }
         }
         else
         {
            if(f[31] <= 1.47515306)
            {
               return -0.00459053;
            }
            else
            {
               return 0.00304213;
            }
         }
      }
      else
      {
         if(f[20] <= 25.54261044)
         {
            if(f[13] <= 0.10668619)
            {
               return -0.00489436;
            }
            else
            {
               return -0.01715228;
            }
         }
         else
         {
            if(f[38] <= 0.78661891)
            {
               return -0.00261909;
            }
            else
            {
               return 0.00629551;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.14826558)
      {
         return 0.00055440;
      }
      else
      {
         if(f[36] <= 0.08383234)
         {
            if(f[12] <= 51.48472459)
            {
               return 0.00797796;
            }
            else
            {
               return -0.00668997;
            }
         }
         else
         {
            return -0.00042506;
         }
      }
   }
}

double AQ_M1_Tree_29(const double &f[])
{
   if(f[36] <= 0.03718459)
   {
      if(f[18] <= -0.05495608)
      {
         if(f[37] <= -0.94331138)
         {
            if(f[10] <= 0.43930595)
            {
               return -0.00197047;
            }
            else
            {
               return 0.01856029;
            }
         }
         else
         {
            return -0.00293000;
         }
      }
      else
      {
         return 0.00418854;
      }
   }
   else
   {
      if(f[32] <= -0.13435701)
      {
         if(f[10] <= 0.61624641)
         {
            if(f[16] <= 7.02555824)
            {
               return 0.00000121;
            }
            else
            {
               return -0.01643510;
            }
         }
         else
         {
            if(f[34] <= 0.10023246)
            {
               return -0.00472872;
            }
            else
            {
               return 0.00577561;
            }
         }
      }
      else
      {
         if(f[37] <= -0.18436925)
         {
            if(f[16] <= -11.68348538)
            {
               return 0.01774139;
            }
            else
            {
               return -0.00522486;
            }
         }
         else
         {
            if(f[19] <= -0.03979394)
            {
               return -0.00912598;
            }
            else
            {
               return 0.00164348;
            }
         }
      }
   }
}

double AQ_M1_Tree_30(const double &f[])
{
   if(f[36] <= 0.20864382)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[33] <= 0.22493399)
         {
            if(f[37] <= -0.15212339)
            {
               return -0.00069794;
            }
            else
            {
               return 0.00402496;
            }
         }
         else
         {
            if(f[34] <= 0.24957120)
            {
               return -0.00405354;
            }
            else
            {
               return -0.00027548;
            }
         }
      }
      else
      {
         if(f[30] <= 0.98613703)
         {
            return 0.00198686;
         }
         else
         {
            if(f[19] <= 0.24363955)
            {
               return 0.02178315;
            }
            else
            {
               return 0.00423504;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 21.80348150)
      {
         return -0.01018946;
      }
      else
      {
         if(f[32] <= 0.45531642)
         {
            if(f[6] <= 26.60750372)
            {
               return 0.00124203;
            }
            else
            {
               return -0.00952199;
            }
         }
         else
         {
            if(f[28] <= 2.34520880)
            {
               return -0.00395648;
            }
            else
            {
               return 0.00614255;
            }
         }
      }
   }
}

double AQ_M1_Tree_31(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[37] <= 0.01090744)
      {
         if(f[19] <= -0.09612919)
         {
            if(f[36] <= 0.14507772)
            {
               return 0.00030299;
            }
            else
            {
               return 0.01008727;
            }
         }
         else
         {
            if(f[36] <= 0.11682893)
            {
               return -0.00082290;
            }
            else
            {
               return -0.00812342;
            }
         }
      }
      else
      {
         if(f[30] <= 0.39436432)
         {
            if(f[7] <= -2.61484297)
            {
               return 0.01334719;
            }
            else
            {
               return -0.00419416;
            }
         }
         else
         {
            if(f[38] <= 0.65106671)
            {
               return 0.00123455;
            }
            else
            {
               return 0.00600910;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.97254732)
      {
         if(f[38] <= 0.80644460)
         {
            return 0.01177684;
         }
         else
         {
            return -0.00670626;
         }
      }
      else
      {
         if(f[36] <= 0.02343949)
         {
            return 0.01223699;
         }
         else
         {
            return -0.01046120;
         }
      }
   }
}

double AQ_M1_Tree_32(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[12] <= 24.88325361)
      {
         if(f[12] <= 19.72522401)
         {
            if(f[7] <= -0.67736863)
            {
               return 0.01132270;
            }
            else
            {
               return -0.00142137;
            }
         }
         else
         {
            if(f[23] <= 1.28343484)
            {
               return -0.00723600;
            }
            else
            {
               return 0.00323503;
            }
         }
      }
      else
      {
         if(f[17] <= 0.66198405)
         {
            if(f[16] <= 7.14084225)
            {
               return 0.00008257;
            }
            else
            {
               return -0.00795516;
            }
         }
         else
         {
            if(f[37] <= -0.45201865)
            {
               return -0.00266821;
            }
            else
            {
               return 0.01515562;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.72426304)
      {
         if(f[13] <= 0.48163689)
         {
            return 0.00579708;
         }
         else
         {
            return -0.00010490;
         }
      }
      else
      {
         if(f[18] <= -0.48041403)
         {
            return -0.00948495;
         }
         else
         {
            return 0.00563069;
         }
      }
   }
}

double AQ_M1_Tree_33(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[14] <= -2.41786999)
      {
         return -0.00605442;
      }
      else
      {
         if(f[0] <= 0.62450000)
         {
            return 0.01405904;
         }
         else
         {
            if(f[20] <= 15.56167628)
            {
               return 0.01465769;
            }
            else
            {
               return 0.00224966;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.39920252)
      {
         if(f[33] <= 1.96911258)
         {
            if(f[16] <= 4.35048064)
            {
               return -0.00054952;
            }
            else
            {
               return 0.00406825;
            }
         }
         else
         {
            if(f[18] <= 0.07135091)
            {
               return -0.00586792;
            }
            else
            {
               return -0.00064028;
            }
         }
      }
      else
      {
         if(f[34] <= 2.49333787)
         {
            if(f[0] <= 0.80050000)
            {
               return -0.00338500;
            }
            else
            {
               return 0.00996300;
            }
         }
         else
         {
            if(f[12] <= 23.14723596)
            {
               return -0.00197095;
            }
            else
            {
               return 0.01109134;
            }
         }
      }
   }
}

double AQ_M1_Tree_34(const double &f[])
{
   if(f[36] <= 0.11433240)
   {
      if(f[34] <= 3.33174910)
      {
         if(f[30] <= 0.26423033)
         {
            return -0.00339330;
         }
         else
         {
            if(f[27] <= 0.35895296)
            {
               return -0.00005507;
            }
            else
            {
               return 0.00320711;
            }
         }
      }
      else
      {
         return 0.00302985;
      }
   }
   else
   {
      if(f[12] <= 26.77492041)
      {
         if(f[37] <= 0.00000000)
         {
            if(f[17] <= -0.08437129)
            {
               return 0.00033292;
            }
            else
            {
               return -0.01362095;
            }
         }
         else
         {
            if(f[27] <= 0.39549007)
            {
               return 0.00132262;
            }
            else
            {
               return -0.00723817;
            }
         }
      }
      else
      {
         if(f[7] <= -1.29053895)
         {
            if(f[7] <= -1.53979498)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01985008;
            }
         }
         else
         {
            if(f[28] <= 3.29761905)
            {
               return 0.00166245;
            }
            else
            {
               return -0.00475213;
            }
         }
      }
   }
}

double AQ_M1_Tree_35(const double &f[])
{
   if(f[13] <= 0.36711461)
   {
      if(f[13] <= -1.52000881)
      {
         if(f[13] <= -1.82018198)
         {
            if(f[7] <= -1.97437148)
            {
               return 0.01099531;
            }
            else
            {
               return -0.00412260;
            }
         }
         else
         {
            if(f[6] <= 19.18920197)
            {
               return 0.01761613;
            }
            else
            {
               return 0.00328452;
            }
         }
      }
      else
      {
         if(f[21] <= 0.46572825)
         {
            if(f[12] <= 48.34517201)
            {
               return -0.00129490;
            }
            else
            {
               return -0.00830277;
            }
         }
         else
         {
            return 0.00685567;
         }
      }
   }
   else
   {
      if(f[34] <= 2.93995335)
      {
         if(f[23] <= 0.64596990)
         {
            return 0.00804069;
         }
         else
         {
            return 0.00042128;
         }
      }
      else
      {
         if(f[37] <= 0.69930992)
         {
            if(f[15] <= 4.80701188)
            {
               return 0.01143775;
            }
            else
            {
               return -0.00481338;
            }
         }
         else
         {
            return -0.00149442;
         }
      }
   }
}

double AQ_M1_Tree_36(const double &f[])
{
   if(f[7] <= -2.61484297)
   {
      if(f[15] <= -0.13585371)
      {
         if(f[30] <= 0.22666667)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01769100;
         }
      }
      else
      {
         if(f[33] <= 0.38839862)
         {
            return -0.01322720;
         }
         else
         {
            return 0.00426591;
         }
      }
   }
   else
   {
      if(f[7] <= -1.24493781)
      {
         if(f[6] <= 51.26950925)
         {
            if(f[16] <= -4.44856144)
            {
               return -0.00752794;
            }
            else
            {
               return -0.00014973;
            }
         }
         else
         {
            if(f[6] <= 58.35053198)
            {
               return 0.00880045;
            }
            else
            {
               return -0.00525934;
            }
         }
      }
      else
      {
         if(f[31] <= -0.65147677)
         {
            if(f[17] <= 0.03471949)
            {
               return 0.00260376;
            }
            else
            {
               return 0.01230358;
            }
         }
         else
         {
            if(f[7] <= -0.50414844)
            {
               return 0.00276357;
            }
            else
            {
               return -0.00073422;
            }
         }
      }
   }
}

double AQ_M1_Tree_37(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[37] <= 0.98990319)
      {
         if(f[10] <= 0.41004071)
         {
            if(f[17] <= -0.90182338)
            {
               return -0.01162538;
            }
            else
            {
               return 0.00296141;
            }
         }
         else
         {
            return 0.00700601;
         }
      }
      else
      {
         return -0.00904805;
      }
   }
   else
   {
      if(f[24] <= 0.45248102)
      {
         if(f[32] <= -0.30503040)
         {
            if(f[10] <= -0.67571884)
            {
               return -0.00514446;
            }
            else
            {
               return 0.01099370;
            }
         }
         else
         {
            if(f[38] <= 0.11969653)
            {
               return 0.00624619;
            }
            else
            {
               return -0.01162988;
            }
         }
      }
      else
      {
         if(f[34] <= 0.04205325)
         {
            if(f[33] <= 0.28124006)
            {
               return 0.00040448;
            }
            else
            {
               return -0.00962494;
            }
         }
         else
         {
            if(f[12] <= 27.51957754)
            {
               return -0.00113476;
            }
            else
            {
               return 0.00145143;
            }
         }
      }
   }
}

double AQ_M1_Tree_38(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[31] <= 1.93866308)
      {
         if(f[9] <= 13.16880307)
         {
            if(f[6] <= 24.34425831)
            {
               return -0.01607580;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[31] <= 0.23796034)
            {
               return 0.00056911;
            }
            else
            {
               return -0.00152723;
            }
         }
      }
      else
      {
         if(f[24] <= 0.55920059)
         {
            return -0.01236439;
         }
         else
         {
            if(f[38] <= -0.50000000)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00827530;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 1.22440311)
      {
         if(f[6] <= 19.86477711)
         {
            return -0.00006132;
         }
         else
         {
            if(f[25] <= 0.90660824)
            {
               return 0.02140149;
            }
            else
            {
               return 0.00227779;
            }
         }
      }
      else
      {
         return -0.00177736;
      }
   }
}

double AQ_M1_Tree_39(const double &f[])
{
   if(f[31] <= 1.25672059)
   {
      if(f[31] <= -0.49228935)
      {
         if(f[17] <= -0.90182338)
         {
            return -0.00795042;
         }
         else
         {
            if(f[2] <= 0.00000000)
            {
               return 0.00460002;
            }
            else
            {
               return -0.00472229;
            }
         }
      }
      else
      {
         if(f[13] <= -0.20155778)
         {
            if(f[13] <= -1.09217120)
            {
               return -0.00029678;
            }
            else
            {
               return -0.00568723;
            }
         }
         else
         {
            if(f[13] <= -0.01221629)
            {
               return 0.00428671;
            }
            else
            {
               return -0.00078231;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.07627944)
      {
         if(f[31] <= 1.32740741)
         {
            return 0.01020560;
         }
         else
         {
            return -0.00154214;
         }
      }
      else
      {
         if(f[38] <= 0.65106671)
         {
            if(f[32] <= 3.37274239)
            {
               return 0.00399809;
            }
            else
            {
               return -0.00908864;
            }
         }
         else
         {
            return 0.01029471;
         }
      }
   }
}

double AQ_M1_Tree_40(const double &f[])
{
   if(f[7] <= 2.43588101)
   {
      if(f[13] <= 1.81038234)
      {
         if(f[37] <= 0.01090744)
         {
            if(f[30] <= 0.43059855)
            {
               return 0.00194242;
            }
            else
            {
               return -0.00280547;
            }
         }
         else
         {
            if(f[14] <= 0.03572665)
            {
               return -0.00239741;
            }
            else
            {
               return 0.00299926;
            }
         }
      }
      else
      {
         if(f[10] <= 1.93744986)
         {
            if(f[12] <= 60.60600335)
            {
               return 0.01214594;
            }
            else
            {
               return -0.01366812;
            }
         }
         else
         {
            if(f[13] <= 2.60983931)
            {
               return -0.00774658;
            }
            else
            {
               return 0.01886660;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 3.99175502)
      {
         if(f[33] <= 1.65063052)
         {
            if(f[33] <= 0.69300879)
            {
               return -0.00973578;
            }
            else
            {
               return 0.00490439;
            }
         }
         else
         {
            return -0.01940194;
         }
      }
      else
      {
         return 0.00322987;
      }
   }
}

double AQ_M1_Tree_41(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[38] <= 0.95688340)
      {
         if(f[31] <= -0.65147677)
         {
            if(f[22] <= 0.42715283)
            {
               return 0.00542771;
            }
            else
            {
               return -0.00187737;
            }
         }
         else
         {
            if(f[36] <= 0.11301715)
            {
               return 0.00021295;
            }
            else
            {
               return -0.00232162;
            }
         }
      }
      else
      {
         if(f[36] <= 0.06851606)
         {
            if(f[25] <= 0.52230872)
            {
               return -0.00917875;
            }
            else
            {
               return 0.00270879;
            }
         }
         else
         {
            if(f[11] <= 0.00000000)
            {
               return 0.01367342;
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
      if(f[31] <= 0.22978494)
      {
         return 0.00074763;
      }
      else
      {
         if(f[16] <= -5.97552621)
         {
            return 0.00766715;
         }
         else
         {
            if(f[15] <= 2.81014868)
            {
               return -0.01167430;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M1_Tree_42(const double &f[])
{
   if(f[33] <= 0.02166589)
   {
      if(f[34] <= 0.49068383)
      {
         if(f[38] <= -0.83146961)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01334743;
         }
      }
      else
      {
         if(f[9] <= 32.44515683)
         {
            return -0.00538869;
         }
         else
         {
            return 0.01096703;
         }
      }
   }
   else
   {
      if(f[34] <= 0.25393232)
      {
         if(f[37] <= 0.07627944)
         {
            if(f[10] <= 0.22957139)
            {
               return -0.00093950;
            }
            else
            {
               return -0.00805512;
            }
         }
         else
         {
            if(f[37] <= 0.99702681)
            {
               return 0.00140423;
            }
            else
            {
               return -0.01065479;
            }
         }
      }
      else
      {
         if(f[10] <= 0.04537003)
         {
            if(f[7] <= 1.67780843)
            {
               return -0.00045830;
            }
            else
            {
               return -0.01518295;
            }
         }
         else
         {
            if(f[7] <= -0.18311701)
            {
               return 0.00564333;
            }
            else
            {
               return 0.00102547;
            }
         }
      }
   }
}

double AQ_M1_Tree_43(const double &f[])
{
   if(f[7] <= -2.61484297)
   {
      if(f[15] <= -0.37397236)
      {
         if(f[32] <= 0.51293704)
         {
            return 0.00634526;
         }
         else
         {
            return 0.02565322;
         }
      }
      else
      {
         if(f[33] <= 0.36067888)
         {
            return -0.01224356;
         }
         else
         {
            return 0.00387745;
         }
      }
   }
   else
   {
      if(f[7] <= -1.24493781)
      {
         if(f[6] <= 52.39213020)
         {
            if(f[16] <= -5.05179435)
            {
               return -0.00798639;
            }
            else
            {
               return -0.00037762;
            }
         }
         else
         {
            if(f[6] <= 60.60401050)
            {
               return 0.00997404;
            }
            else
            {
               return -0.00473457;
            }
         }
      }
      else
      {
         if(f[7] <= -0.33376821)
         {
            if(f[10] <= -0.72109842)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00381379;
            }
         }
         else
         {
            if(f[7] <= 0.82442213)
            {
               return -0.00192046;
            }
            else
            {
               return 0.00125653;
            }
         }
      }
   }
}

double AQ_M1_Tree_44(const double &f[])
{
   if(f[36] <= 0.04794644)
   {
      if(f[17] <= -0.13410183)
      {
         if(f[28] <= 2.94642857)
         {
            if(f[18] <= -0.13455705)
            {
               return -0.00291304;
            }
            else
            {
               return 0.00477173;
            }
         }
         else
         {
            return -0.00677550;
         }
      }
      else
      {
         if(f[9] <= 19.85797567)
         {
            if(f[11] <= -0.00000000)
            {
               return -0.00157863;
            }
            else
            {
               return 0.01538542;
            }
         }
         else
         {
            return 0.00228219;
         }
      }
   }
   else
   {
      if(f[13] <= 1.46698763)
      {
         if(f[13] <= 1.44593941)
         {
            return -0.00136451;
         }
         else
         {
            if(f[12] <= 27.33766675)
            {
               return -0.03049173;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[38] <= 0.74455857)
         {
            if(f[7] <= 0.47645466)
            {
               return 0.01085868;
            }
            else
            {
               return -0.00033531;
            }
         }
         else
         {
            return -0.00578172;
         }
      }
   }
}

double AQ_M1_Tree_45(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[12] <= 33.11974865)
      {
         if(f[12] <= 29.67956370)
         {
            return 0.00157020;
         }
         else
         {
            if(f[27] <= 0.26501400)
            {
               return 0.00218575;
            }
            else
            {
               return -0.00975617;
            }
         }
      }
      else
      {
         if(f[37] <= 0.97381904)
         {
            return 0.00691090;
         }
         else
         {
            return -0.00557781;
         }
      }
   }
   else
   {
      if(f[24] <= 0.37001437)
      {
         if(f[21] <= -0.13748209)
         {
            return 0.00834260;
         }
         else
         {
            if(f[13] <= -0.13708267)
            {
               return -0.01817878;
            }
            else
            {
               return -0.00379333;
            }
         }
      }
      else
      {
         if(f[31] <= 1.16439948)
         {
            if(f[9] <= 13.16880307)
            {
               return -0.01364473;
            }
            else
            {
               return -0.00112161;
            }
         }
         else
         {
            if(f[10] <= -0.57462934)
            {
               return -0.00205356;
            }
            else
            {
               return 0.00328930;
            }
         }
      }
   }
}

double AQ_M1_Tree_46(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[13] <= 2.30209863)
      {
         if(f[34] <= 3.22008240)
         {
            if(f[33] <= 0.22493399)
            {
               return 0.00178877;
            }
            else
            {
               return -0.00126634;
            }
         }
         else
         {
            if(f[33] <= 1.68152478)
            {
               return 0.00550170;
            }
            else
            {
               return 0.00007107;
            }
         }
      }
      else
      {
         if(f[36] <= 0.13592233)
         {
            return 0.01881694;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[6] <= 22.08382045)
      {
         if(f[33] <= 0.45640727)
         {
            return -0.01394796;
         }
         else
         {
            if(f[15] <= -0.02361636)
            {
               return 0.01011466;
            }
            else
            {
               return -0.00644949;
            }
         }
      }
      else
      {
         if(f[36] <= 0.22047244)
         {
            if(f[31] <= 0.81099588)
            {
               return -0.00058176;
            }
            else
            {
               return -0.01846562;
            }
         }
         else
         {
            return 0.00082530;
         }
      }
   }
}

double AQ_M1_Tree_47(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[33] <= 0.01890303)
      {
         return 0.00633762;
      }
      else
      {
         if(f[37] <= 0.00000000)
         {
            if(f[34] <= 0.35433545)
            {
               return -0.00429393;
            }
            else
            {
               return -0.00033497;
            }
         }
         else
         {
            if(f[19] <= -0.03979394)
            {
               return -0.00303042;
            }
            else
            {
               return 0.00126497;
            }
         }
      }
   }
   else
   {
      if(f[18] <= -0.34352766)
      {
         if(f[33] <= 2.15841714)
         {
            if(f[36] <= 0.13592233)
            {
               return 0.00969455;
            }
            else
            {
               return -0.00939230;
            }
         }
         else
         {
            return -0.01187223;
         }
      }
      else
      {
         if(f[24] <= 1.07521285)
         {
            if(f[13] <= 0.68538930)
            {
               return -0.00056045;
            }
            else
            {
               return 0.00562721;
            }
         }
         else
         {
            if(f[26] <= 1.46626507)
            {
               return 0.00866545;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M1_Tree_48(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[0] <= 0.63450000)
      {
         return 0.01208629;
      }
      else
      {
         if(f[35] <= 1.44259311)
         {
            if(f[24] <= 1.47770820)
            {
               return 0.00133854;
            }
            else
            {
               return -0.00558995;
            }
         }
         else
         {
            if(f[23] <= 1.20363602)
            {
               return 0.00159040;
            }
            else
            {
               return 0.01261469;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.02044206)
      {
         if(f[21] <= -0.24664308)
         {
            return -0.00612532;
         }
         else
         {
            if(f[34] <= 0.05340376)
            {
               return -0.00769300;
            }
            else
            {
               return 0.00643922;
            }
         }
      }
      else
      {
         if(f[5] <= -0.00000000)
         {
            if(f[37] <= -0.98990319)
            {
               return 0.01249055;
            }
            else
            {
               return 0.00042494;
            }
         }
         else
         {
            if(f[19] <= 0.39263645)
            {
               return -0.00262960;
            }
            else
            {
               return 0.00237607;
            }
         }
      }
   }
}

double AQ_M1_Tree_49(const double &f[])
{
   if(f[36] <= 0.03580631)
   {
      if(f[29] <= -0.46686483)
      {
         if(f[6] <= 30.14902523)
         {
            return -0.00663160;
         }
         else
         {
            return 0.00204285;
         }
      }
      else
      {
         if(f[7] <= 2.43588101)
         {
            return 0.00394814;
         }
         else
         {
            return -0.01119129;
         }
      }
   }
   else
   {
      if(f[32] <= -0.41739435)
      {
         if(f[18] <= -0.17787182)
         {
            if(f[37] <= -0.54643492)
            {
               return 0.00436300;
            }
            else
            {
               return -0.00348922;
            }
         }
         else
         {
            if(f[6] <= 31.36302695)
            {
               return 0.00719438;
            }
            else
            {
               return 0.00006389;
            }
         }
      }
      else
      {
         if(f[37] <= -0.63435554)
         {
            if(f[6] <= 46.41986907)
            {
               return -0.00675045;
            }
            else
            {
               return 0.00398956;
            }
         }
         else
         {
            if(f[30] <= 0.73615372)
            {
               return -0.00269674;
            }
            else
            {
               return 0.00143524;
            }
         }
      }
   }
}

double AQ_M1_Tree_50(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[13] <= 0.10668619)
      {
         if(f[24] <= 0.90600450)
         {
            if(f[9] <= 20.94629267)
            {
               return -0.00750741;
            }
            else
            {
               return -0.00103157;
            }
         }
         else
         {
            if(f[32] <= -0.20318078)
            {
               return -0.00186334;
            }
            else
            {
               return 0.00222476;
            }
         }
      }
      else
      {
         if(f[27] <= 0.74909670)
         {
            if(f[38] <= 0.49049438)
            {
               return -0.00949402;
            }
            else
            {
               return -0.00008523;
            }
         }
         else
         {
            return 0.00785161;
         }
      }
   }
   else
   {
      if(f[36] <= 0.01885992)
      {
         if(f[24] <= 0.81434891)
         {
            return 0.00069613;
         }
         else
         {
            return 0.01008793;
         }
      }
      else
      {
         if(f[9] <= 61.74244944)
         {
            if(f[5] <= -0.00000000)
            {
               return 0.00333902;
            }
            else
            {
               return 0.00020124;
            }
         }
         else
         {
            return -0.01616990;
         }
      }
   }
}

double AQ_M1_Tree_51(const double &f[])
{
   if(f[31] <= 1.75434002)
   {
      if(f[13] <= 0.28734700)
      {
         if(f[13] <= 0.02876472)
         {
            if(f[16] <= 7.14084225)
            {
               return -0.00021092;
            }
            else
            {
               return -0.00874762;
            }
         }
         else
         {
            if(f[23] <= 0.68106667)
            {
               return 0.00524924;
            }
            else
            {
               return -0.00653405;
            }
         }
      }
      else
      {
         if(f[30] <= 0.66548047)
         {
            return -0.00044760;
         }
         else
         {
            if(f[17] <= 0.22312602)
            {
               return 0.00676793;
            }
            else
            {
               return -0.00047449;
            }
         }
      }
   }
   else
   {
      if(f[10] <= -1.35949568)
      {
         if(f[37] <= 0.54643492)
         {
            return -0.01192078;
         }
         else
         {
            return 0.00506817;
         }
      }
      else
      {
         if(f[24] <= 0.45248102)
         {
            return -0.01062577;
         }
         else
         {
            if(f[38] <= -0.50000000)
            {
               return 0.00130715;
            }
            else
            {
               return 0.00823426;
            }
         }
      }
   }
}

double AQ_M1_Tree_52(const double &f[])
{
   if(f[38] <= 0.78661891)
   {
      if(f[6] <= 31.94661201)
      {
         if(f[16] <= -4.95886750)
         {
            return -0.00737024;
         }
         else
         {
            if(f[31] <= -0.36769890)
            {
               return 0.00267638;
            }
            else
            {
               return -0.00171874;
            }
         }
      }
      else
      {
         if(f[38] <= 0.49049438)
         {
            return 0.00203653;
         }
         else
         {
            if(f[21] <= -0.06948133)
            {
               return 0.00303995;
            }
            else
            {
               return -0.01019065;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 1.10896480)
      {
         if(f[6] <= 20.81019743)
         {
            if(f[36] <= 0.21265823)
            {
               return 0.01244925;
            }
            else
            {
               return -0.00245519;
            }
         }
         else
         {
            return 0.00241296;
         }
      }
      else
      {
         if(f[20] <= 33.31898501)
         {
            if(f[23] <= 1.43343834)
            {
               return -0.00829301;
            }
            else
            {
               return 0.00382958;
            }
         }
         else
         {
            return 0.00398379;
         }
      }
   }
}

double AQ_M1_Tree_53(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[13] <= -0.39232820)
      {
         if(f[10] <= 0.92029449)
         {
            if(f[13] <= -0.46286352)
            {
               return -0.00007591;
            }
            else
            {
               return -0.00912471;
            }
         }
         else
         {
            return -0.00795422;
         }
      }
      else
      {
         if(f[34] <= 0.10023246)
         {
            if(f[22] <= 0.33441724)
            {
               return 0.00030341;
            }
            else
            {
               return -0.01054696;
            }
         }
         else
         {
            if(f[33] <= 2.01890008)
            {
               return 0.00292325;
            }
            else
            {
               return -0.00017176;
            }
         }
      }
   }
   else
   {
      if(f[21] <= 0.09594633)
      {
         if(f[23] <= 0.77659880)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01218731;
         }
      }
      else
      {
         if(f[18] <= 0.04733483)
         {
            if(f[33] <= 4.31841248)
            {
               return 0.01474548;
            }
            else
            {
               return -0.00590948;
            }
         }
         else
         {
            return -0.00342417;
         }
      }
   }
}

double AQ_M1_Tree_54(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[12] <= 18.05630366)
      {
         if(f[7] <= 1.08979161)
         {
            if(f[17] <= -0.41304505)
            {
               return -0.00759243;
            }
            else
            {
               return 0.00793210;
            }
         }
         else
         {
            return -0.00956465;
         }
      }
      else
      {
         if(f[4] <= 2.50000000)
         {
            return -0.00006511;
         }
         else
         {
            if(f[16] <= -11.68348538)
            {
               return 0.01619080;
            }
            else
            {
               return -0.00262743;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.19944418)
      {
         if(f[13] <= -1.62418408)
         {
            return 0.00666149;
         }
         else
         {
            if(f[13] <= -1.36383727)
            {
               return -0.01554841;
            }
            else
            {
               return -0.00046972;
            }
         }
      }
      else
      {
         if(f[26] <= 0.85524930)
         {
            if(f[36] <= 0.02433601)
            {
               return 0.01092124;
            }
            else
            {
               return 0.00072038;
            }
         }
         else
         {
            return 0.01424383;
         }
      }
   }
}

double AQ_M1_Tree_55(const double &f[])
{
   if(f[13] <= 0.66749599)
   {
      if(f[12] <= 33.43704083)
      {
         if(f[12] <= 17.82578029)
         {
            return 0.00414206;
         }
         else
         {
            if(f[31] <= 1.84386554)
            {
               return -0.00288846;
            }
            else
            {
               return 0.00333804;
            }
         }
      }
      else
      {
         if(f[33] <= 0.33366378)
         {
            if(f[7] <= -1.14824762)
            {
               return -0.00284331;
            }
            else
            {
               return 0.00708478;
            }
         }
         else
         {
            if(f[26] <= 0.06982544)
            {
               return 0.00818958;
            }
            else
            {
               return -0.00119337;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 20.48550253)
      {
         if(f[10] <= 1.32650754)
         {
            if(f[13] <= 1.18398412)
            {
               return 0.00093376;
            }
            else
            {
               return -0.01196333;
            }
         }
         else
         {
            return 0.00618193;
         }
      }
      else
      {
         if(f[10] <= 1.02264930)
         {
            return 0.00454036;
         }
         else
         {
            return -0.00015579;
         }
      }
   }
}

double AQ_M1_Tree_56(const double &f[])
{
   if(f[36] <= 0.20378457)
   {
      if(f[13] <= 2.30209863)
      {
         if(f[7] <= -0.30677163)
         {
            if(f[12] <= 35.81867296)
            {
               return 0.00042924;
            }
            else
            {
               return 0.00512661;
            }
         }
         else
         {
            if(f[12] <= 47.58425881)
            {
               return 0.00014330;
            }
            else
            {
               return -0.00498249;
            }
         }
      }
      else
      {
         if(f[10] <= 0.48764402)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01480536;
         }
      }
   }
   else
   {
      if(f[10] <= 0.41004071)
      {
         if(f[18] <= 0.21035251)
         {
            return -0.00801875;
         }
         else
         {
            if(f[29] <= 1.67751522)
            {
               return 0.01316076;
            }
            else
            {
               return -0.00532219;
            }
         }
      }
      else
      {
         if(f[7] <= 0.79515378)
         {
            return -0.00512165;
         }
         else
         {
            if(f[10] <= 1.15332190)
            {
               return 0.01803610;
            }
            else
            {
               return -0.00013074;
            }
         }
      }
   }
}

double AQ_M1_Tree_57(const double &f[])
{
   if(f[23] <= 1.37399552)
   {
      if(f[36] <= 0.01816389)
      {
         if(f[10] <= -2.25119714)
         {
            return -0.01446013;
         }
         else
         {
            if(f[6] <= 35.83260402)
            {
               return 0.00162173;
            }
            else
            {
               return 0.01066916;
            }
         }
      }
      else
      {
         if(f[31] <= 0.06012272)
         {
            if(f[20] <= 23.80673428)
            {
               return 0.00367283;
            }
            else
            {
               return -0.00013424;
            }
         }
         else
         {
            if(f[38] <= 0.78661891)
            {
               return -0.00170341;
            }
            else
            {
               return 0.00169861;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.66548047)
      {
         if(f[31] <= -0.72808767)
         {
            return 0.00826851;
         }
         else
         {
            return -0.00165165;
         }
      }
      else
      {
         if(f[7] <= 2.19703962)
         {
            if(f[20] <= 23.19357453)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01121225;
            }
         }
         else
         {
            return -0.00740188;
         }
      }
   }
}

double AQ_M1_Tree_58(const double &f[])
{
   if(f[33] <= 0.01339963)
   {
      if(f[17] <= -0.18776625)
      {
         return -0.00262638;
      }
      else
      {
         if(f[9] <= 24.95592835)
         {
            return 0.00305967;
         }
         else
         {
            if(f[7] <= -0.58148875)
            {
               return 0.00162487;
            }
            else
            {
               return 0.02376574;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.23356320)
      {
         if(f[28] <= 2.20000000)
         {
            if(f[28] <= 2.17503480)
            {
               return -0.00238897;
            }
            else
            {
               return -0.00971112;
            }
         }
         else
         {
            if(f[31] <= 0.10548402)
            {
               return 0.00177807;
            }
            else
            {
               return -0.00091249;
            }
         }
      }
      else
      {
         if(f[18] <= -0.35213131)
         {
            if(f[33] <= 2.81071597)
            {
               return 0.00143489;
            }
            else
            {
               return -0.01410641;
            }
         }
         else
         {
            if(f[38] <= 0.80644460)
            {
               return 0.00137496;
            }
            else
            {
               return 0.00874162;
            }
         }
      }
   }
}

double AQ_M1_Tree_59(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[21] <= 0.60326722)
      {
         if(f[24] <= 0.37001437)
         {
            if(f[29] <= -0.55103051)
            {
               return 0.00962750;
            }
            else
            {
               return -0.01500642;
            }
         }
         else
         {
            if(f[36] <= 0.08904437)
            {
               return -0.00016453;
            }
            else
            {
               return -0.00256231;
            }
         }
      }
      else
      {
         if(f[13] <= -0.49722983)
         {
            return 0.02076706;
         }
         else
         {
            return 0.00281422;
         }
      }
   }
   else
   {
      if(f[10] <= -2.31220387)
      {
         return -0.01684133;
      }
      else
      {
         if(f[18] <= -0.20521937)
         {
            if(f[10] <= 0.66828398)
            {
               return -0.00703723;
            }
            else
            {
               return 0.00276483;
            }
         }
         else
         {
            if(f[32] <= 0.06986506)
            {
               return 0.00480580;
            }
            else
            {
               return 0.00067444;
            }
         }
      }
   }
}

double AQ_M1_Tree_60(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[10] <= 2.13447869)
      {
         if(f[13] <= 2.07141064)
         {
            if(f[19] <= 0.14716481)
            {
               return -0.00120352;
            }
            else
            {
               return 0.00081982;
            }
         }
         else
         {
            return 0.01228992;
         }
      }
      else
      {
         if(f[29] <= 0.97823093)
         {
            if(f[13] <= 1.24892471)
            {
               return 0.00625966;
            }
            else
            {
               return -0.00828197;
            }
         }
         else
         {
            if(f[7] <= 1.48329399)
            {
               return -0.02167768;
            }
            else
            {
               return -0.00143418;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.22706275)
      {
         if(f[10] <= -0.37072218)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01950799;
         }
      }
      else
      {
         if(f[23] <= 1.25515667)
         {
            if(f[17] <= 0.06775193)
            {
               return 0.00931721;
            }
            else
            {
               return -0.00226478;
            }
         }
         else
         {
            return -0.01375074;
         }
      }
   }
}

double AQ_M1_Tree_61(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[36] <= 0.00914598)
         {
            if(f[6] <= 37.26527220)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01934398;
            }
         }
         else
         {
            if(f[22] <= 0.78774470)
            {
               return -0.00016723;
            }
            else
            {
               return -0.01105916;
            }
         }
      }
      else
      {
         if(f[24] <= 0.59401310)
         {
            if(f[22] <= 0.03839136)
            {
               return -0.01768765;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[18] <= -0.01600047)
            {
               return 0.00031410;
            }
            else
            {
               return 0.00692228;
            }
         }
      }
   }
   else
   {
      if(f[15] <= -2.08943626)
      {
         if(f[24] <= 0.84614535)
         {
            return 0.01903547;
         }
         else
         {
            return -0.00501548;
         }
      }
      else
      {
         if(f[21] <= 0.09594633)
         {
            return -0.00857958;
         }
         else
         {
            return -0.00141023;
         }
      }
   }
}

double AQ_M1_Tree_62(const double &f[])
{
   if(f[38] <= 0.78661891)
   {
      if(f[12] <= 27.51957754)
      {
         if(f[23] <= 1.21125859)
         {
            return -0.00323823;
         }
         else
         {
            if(f[6] <= 20.07679967)
            {
               return 0.00935142;
            }
            else
            {
               return -0.00007657;
            }
         }
      }
      else
      {
         if(f[12] <= 28.07967018)
         {
            if(f[7] <= 0.34062677)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01741540;
            }
         }
         else
         {
            if(f[35] <= 1.50337793)
            {
               return -0.00192263;
            }
            else
            {
               return 0.00144793;
            }
         }
      }
   }
   else
   {
      if(f[33] <= 4.52287436)
      {
         if(f[13] <= -1.17608864)
         {
            if(f[23] <= 0.91125476)
            {
               return 0.01849053;
            }
            else
            {
               return 0.00378288;
            }
         }
         else
         {
            if(f[13] <= -1.02186495)
            {
               return -0.01332765;
            }
            else
            {
               return 0.00278789;
            }
         }
      }
      else
      {
         return -0.00376895;
      }
   }
}

double AQ_M1_Tree_63(const double &f[])
{
   if(f[9] <= 13.16880307)
   {
      if(f[26] <= 0.85524930)
      {
         if(f[34] <= 0.83183857)
         {
            return -0.01979422;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         return 0.00371827;
      }
   }
   else
   {
      if(f[34] <= 2.72426304)
      {
         if(f[33] <= 0.22493399)
         {
            if(f[23] <= 0.99576141)
            {
               return 0.00422249;
            }
            else
            {
               return -0.00010160;
            }
         }
         else
         {
            if(f[38] <= -0.83146961)
            {
               return -0.00327813;
            }
            else
            {
               return -0.00004430;
            }
         }
      }
      else
      {
         if(f[10] <= 0.19944418)
         {
            if(f[9] <= 56.67173159)
            {
               return -0.00088498;
            }
            else
            {
               return 0.01192293;
            }
         }
         else
         {
            if(f[26] <= 0.84737755)
            {
               return 0.00304925;
            }
            else
            {
               return 0.01220648;
            }
         }
      }
   }
}

double AQ_M1_Tree_64(const double &f[])
{
   if(f[13] <= -0.20155778)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[36] <= 0.09744780)
         {
            if(f[36] <= 0.05006347)
            {
               return -0.00247093;
            }
            else
            {
               return 0.00226153;
            }
         }
         else
         {
            if(f[37] <= 0.51877326)
            {
               return -0.00882431;
            }
            else
            {
               return -0.00100907;
            }
         }
      }
      else
      {
         if(f[6] <= 20.81019743)
         {
            return 0.01026561;
         }
         else
         {
            return 0.00047823;
         }
      }
   }
   else
   {
      if(f[13] <= -0.02529290)
      {
         if(f[12] <= 25.93027656)
         {
            return -0.00266656;
         }
         else
         {
            if(f[7] <= 1.35521549)
            {
               return 0.01384552;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[13] <= 0.28734700)
         {
            if(f[18] <= 0.49313889)
            {
               return -0.00307305;
            }
            else
            {
               return 0.01656245;
            }
         }
         else
         {
            return 0.00149012;
         }
      }
   }
}

double AQ_M1_Tree_65(const double &f[])
{
   if(f[13] <= -0.21613106)
   {
      if(f[13] <= -1.59202607)
      {
         if(f[13] <= -1.82018198)
         {
            if(f[12] <= 34.56407174)
            {
               return -0.01218469;
            }
            else
            {
               return 0.00080412;
            }
         }
         else
         {
            if(f[6] <= 19.18920197)
            {
               return 0.01840301;
            }
            else
            {
               return 0.00369271;
            }
         }
      }
      else
      {
         if(f[24] <= 1.10522054)
         {
            if(f[38] <= -0.83743053)
            {
               return -0.01093053;
            }
            else
            {
               return -0.00307077;
            }
         }
         else
         {
            return 0.00085097;
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[18] <= -0.17787182)
         {
            if(f[13] <= 0.00000000)
            {
               return 0.00873941;
            }
            else
            {
               return -0.00538207;
            }
         }
         else
         {
            if(f[9] <= 21.12126247)
            {
               return 0.01033491;
            }
            else
            {
               return 0.00187625;
            }
         }
      }
      else
      {
         return -0.00011193;
      }
   }
}

double AQ_M1_Tree_66(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[36] <= 0.09589041)
      {
         if(f[32] <= -1.31352685)
         {
            return -0.00206859;
         }
         else
         {
            return 0.00123154;
         }
      }
      else
      {
         if(f[10] <= -2.19944371)
         {
            return 0.00595655;
         }
         else
         {
            if(f[31] <= -0.50908477)
            {
               return 0.00264096;
            }
            else
            {
               return -0.00256216;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.93744986)
      {
         if(f[13] <= 2.50439076)
         {
            if(f[38] <= 0.87137608)
            {
               return 0.01246914;
            }
            else
            {
               return -0.00421785;
            }
         }
         else
         {
            return -0.00888767;
         }
      }
      else
      {
         if(f[36] <= 0.02267923)
         {
            if(f[23] <= 1.03975672)
            {
               return 0.02102593;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[30] <= 0.42236062)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01772892;
            }
         }
      }
   }
}

double AQ_M1_Tree_67(const double &f[])
{
   if(f[38] <= -0.83146961)
   {
      if(f[29] <= 2.19309610)
      {
         if(f[25] <= 0.91099612)
         {
            if(f[18] <= 0.21337711)
            {
               return -0.00333206;
            }
            else
            {
               return 0.00265575;
            }
         }
         else
         {
            return 0.00274905;
         }
      }
      else
      {
         if(f[18] <= 0.16852794)
         {
            return 0.00084151;
         }
         else
         {
            return -0.01226988;
         }
      }
   }
   else
   {
      if(f[36] <= 0.20710059)
      {
         if(f[24] <= 0.72745321)
         {
            if(f[29] <= -0.68478250)
            {
               return 0.00836732;
            }
            else
            {
               return -0.00265455;
            }
         }
         else
         {
            if(f[19] <= -0.26312997)
            {
               return -0.00516281;
            }
            else
            {
               return 0.00282365;
            }
         }
      }
      else
      {
         if(f[18] <= 0.17119355)
         {
            if(f[9] <= 51.29137471)
            {
               return -0.00721087;
            }
            else
            {
               return 0.01087609;
            }
         }
         else
         {
            return 0.00271043;
         }
      }
   }
}

double AQ_M1_Tree_68(const double &f[])
{
   if(f[12] <= 17.47626914)
   {
      if(f[20] <= 43.07615288)
      {
         if(f[7] <= 1.04846854)
         {
            return 0.00899177;
         }
         else
         {
            return -0.00250988;
         }
      }
      else
      {
         if(f[6] <= 41.80517473)
         {
            return -0.01287416;
         }
         else
         {
            return 0.00490948;
         }
      }
   }
   else
   {
      if(f[13] <= -0.20155778)
      {
         if(f[13] <= -1.17608864)
         {
            if(f[10] <= 1.10364281)
            {
               return 0.00077129;
            }
            else
            {
               return -0.01202723;
            }
         }
         else
         {
            if(f[9] <= 14.05520645)
            {
               return 0.01399624;
            }
            else
            {
               return -0.00376188;
            }
         }
      }
      else
      {
         if(f[13] <= -0.04800660)
         {
            if(f[12] <= 25.93027656)
            {
               return -0.00486924;
            }
            else
            {
               return 0.01292582;
            }
         }
         else
         {
            if(f[13] <= 0.28734700)
            {
               return -0.00295766;
            }
            else
            {
               return 0.00086607;
            }
         }
      }
   }
}

double AQ_M1_Tree_69(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[37] <= -0.99702681)
      {
         if(f[19] <= 0.21252740)
         {
            return 0.00937126;
         }
         else
         {
            return -0.00711269;
         }
      }
      else
      {
         if(f[38] <= 0.78661891)
         {
            if(f[13] <= -0.20155778)
            {
               return -0.00251636;
            }
            else
            {
               return -0.00006440;
            }
         }
         else
         {
            return 0.00153084;
         }
      }
   }
   else
   {
      if(f[37] <= 0.06540313)
      {
         if(f[9] <= 28.72609636)
         {
            return -0.00553190;
         }
         else
         {
            if(f[13] <= -0.46976839)
            {
               return -0.00838645;
            }
            else
            {
               return 0.01037243;
            }
         }
      }
      else
      {
         if(f[18] <= 0.28741347)
         {
            if(f[38] <= 0.38268343)
            {
               return 0.01833472;
            }
            else
            {
               return 0.00134096;
            }
         }
         else
         {
            if(f[24] <= 1.68358714)
            {
               return -0.00468513;
            }
            else
            {
               return 0.01375989;
            }
         }
      }
   }
}

double AQ_M1_Tree_70(const double &f[])
{
   if(f[34] <= 0.04437188)
   {
      if(f[33] <= 0.31861038)
      {
         if(f[32] <= 0.85860054)
         {
            return -0.00272122;
         }
         else
         {
            return 0.00602243;
         }
      }
      else
      {
         if(f[25] <= 0.69371526)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01031153;
         }
      }
   }
   else
   {
      if(f[24] <= 0.38258755)
      {
         if(f[31] <= 0.37215341)
         {
            if(f[29] <= -0.17579933)
            {
               return 0.00980420;
            }
            else
            {
               return -0.00450970;
            }
         }
         else
         {
            if(f[25] <= 0.95000000)
            {
               return -0.01770621;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[22] <= 0.29658010)
         {
            if(f[0] <= 0.81350000)
            {
               return 0.00148176;
            }
            else
            {
               return -0.00151049;
            }
         }
         else
         {
            if(f[15] <= 3.76136275)
            {
               return -0.00156145;
            }
            else
            {
               return 0.00384653;
            }
         }
      }
   }
}

double AQ_M1_Tree_71(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[33] <= 0.02166589)
      {
         if(f[27] <= 0.12837838)
         {
            if(f[21] <= -0.04310598)
            {
               return -0.01292592;
            }
            else
            {
               return 0.00134402;
            }
         }
         else
         {
            if(f[34] <= 0.30559887)
            {
               return 0.01634517;
            }
            else
            {
               return 0.00286736;
            }
         }
      }
      else
      {
         if(f[10] <= 2.18073108)
         {
            if(f[13] <= -0.20155778)
            {
               return -0.00116405;
            }
            else
            {
               return 0.00067535;
            }
         }
         else
         {
            if(f[21] <= -0.17414448)
            {
               return 0.00835043;
            }
            else
            {
               return -0.00929487;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.48764402)
      {
         if(f[12] <= 58.69248800)
         {
            return 0.00030785;
         }
         else
         {
            return -0.01310414;
         }
      }
      else
      {
         if(f[23] <= 1.25039634)
         {
            return 0.01988893;
         }
         else
         {
            return -0.00499486;
         }
      }
   }
}

double AQ_M1_Tree_72(const double &f[])
{
   if(f[34] <= 0.02054430)
   {
      if(f[7] <= 0.56478037)
      {
         if(f[28] <= 1.89046559)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01286513;
         }
      }
      else
      {
         if(f[36] <= 0.09039548)
         {
            if(f[24] <= 1.04708707)
            {
               return 0.01924061;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00789274;
         }
      }
   }
   else
   {
      if(f[7] <= 2.26308302)
      {
         if(f[36] <= 0.03125872)
         {
            if(f[14] <= -0.92583995)
            {
               return -0.00442157;
            }
            else
            {
               return 0.00363122;
            }
         }
         else
         {
            if(f[5] <= -0.00000000)
            {
               return 0.00092379;
            }
            else
            {
               return -0.00146176;
            }
         }
      }
      else
      {
         if(f[23] <= 0.68586748)
         {
            return 0.01185561;
         }
         else
         {
            if(f[30] <= 0.23605034)
            {
               return 0.00726043;
            }
            else
            {
               return -0.00960763;
            }
         }
      }
   }
}

double AQ_M1_Tree_73(const double &f[])
{
   if(f[12] <= 17.47626914)
   {
      if(f[13] <= 1.02290266)
      {
         if(f[10] <= 0.26097184)
         {
            if(f[13] <= -0.49722983)
            {
               return 0.01242149;
            }
            else
            {
               return -0.00190288;
            }
         }
         else
         {
            if(f[7] <= 0.70385342)
            {
               return 0.02156241;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[23] <= 1.11544644)
         {
            if(f[10] <= 1.13658940)
            {
               return -0.02057764;
            }
            else
            {
               return 0.00061076;
            }
         }
         else
         {
            return 0.00687724;
         }
      }
   }
   else
   {
      if(f[9] <= 13.16880307)
      {
         return -0.01276068;
      }
      else
      {
         if(f[37] <= -0.94331138)
         {
            if(f[17] <= 0.44611355)
            {
               return 0.00399539;
            }
            else
            {
               return -0.00596783;
            }
         }
         else
         {
            if(f[15] <= -1.02055976)
            {
               return -0.00261135;
            }
            else
            {
               return 0.00003542;
            }
         }
      }
   }
}

double AQ_M1_Tree_74(const double &f[])
{
   if(f[34] <= 0.02591974)
   {
      if(f[12] <= 20.06361682)
      {
         return 0.00632370;
      }
      else
      {
         if(f[12] <= 32.88977520)
         {
            if(f[27] <= 0.04666829)
            {
               return 0.00402068;
            }
            else
            {
               return -0.01603506;
            }
         }
         else
         {
            if(f[35] <= 1.41229372)
            {
               return 0.01122505;
            }
            else
            {
               return -0.00637688;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.33346201)
      {
         if(f[13] <= -1.59202607)
         {
            if(f[13] <= -2.20184051)
            {
               return -0.00519117;
            }
            else
            {
               return 0.00439943;
            }
         }
         else
         {
            if(f[22] <= 0.12412791)
            {
               return -0.00539080;
            }
            else
            {
               return -0.00111861;
            }
         }
      }
      else
      {
         if(f[20] <= 60.37439893)
         {
            if(f[31] <= 0.22978494)
            {
               return 0.00234517;
            }
            else
            {
               return -0.00014341;
            }
         }
         else
         {
            return -0.00776336;
         }
      }
   }
}

double AQ_M1_Tree_75(const double &f[])
{
   if(f[22] <= 0.03839136)
   {
      if(f[24] <= 0.53892495)
      {
         if(f[21] <= -0.06948133)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01768543;
         }
      }
      else
      {
         if(f[30] <= 0.36320725)
         {
            if(f[18] <= 0.12436195)
            {
               return -0.01255259;
            }
            else
            {
               return 0.00089316;
            }
         }
         else
         {
            return -0.00043681;
         }
      }
   }
   else
   {
      if(f[22] <= 0.05054152)
      {
         if(f[18] <= -0.07042846)
         {
            return 0.01339927;
         }
         else
         {
            if(f[34] <= 1.19114570)
            {
               return -0.00153982;
            }
            else
            {
               return 0.01049832;
            }
         }
      }
      else
      {
         if(f[19] <= 0.43965255)
         {
            if(f[12] <= 17.17473128)
            {
               return 0.00547656;
            }
            else
            {
               return -0.00039583;
            }
         }
         else
         {
            if(f[12] <= 22.76584970)
            {
               return -0.00259220;
            }
            else
            {
               return 0.00703932;
            }
         }
      }
   }
}

double AQ_M1_Tree_76(const double &f[])
{
   if(f[36] <= 0.02433601)
   {
      if(f[16] <= 2.84223817)
      {
         if(f[29] <= 1.85255355)
         {
            if(f[9] <= 46.53914494)
            {
               return -0.00025520;
            }
            else
            {
               return 0.00847352;
            }
         }
         else
         {
            return -0.01255173;
         }
      }
      else
      {
         if(f[9] <= 32.29546873)
         {
            return 0.01444774;
         }
         else
         {
            if(f[13] <= -1.22825079)
            {
               return -0.01262030;
            }
            else
            {
               return 0.00584393;
            }
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[36] <= 0.10796915)
         {
            if(f[33] <= 1.54160943)
            {
               return 0.00440906;
            }
            else
            {
               return -0.00134444;
            }
         }
         else
         {
            if(f[9] <= 43.71939753)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00838736;
            }
         }
      }
      else
      {
         if(f[16] <= -1.06027115)
         {
            return -0.00662732;
         }
         else
         {
            return -0.00116773;
         }
      }
   }
}

double AQ_M1_Tree_77(const double &f[])
{
   if(f[7] <= 0.79515378)
   {
      if(f[7] <= 0.53964037)
      {
         if(f[37] <= -0.99845357)
         {
            return 0.00834055;
         }
         else
         {
            if(f[12] <= 17.17473128)
            {
               return 0.00586906;
            }
            else
            {
               return -0.00068017;
            }
         }
      }
      else
      {
         if(f[10] <= 1.23587952)
         {
            if(f[23] <= 1.26930864)
            {
               return -0.00442482;
            }
            else
            {
               return 0.00870426;
            }
         }
         else
         {
            return -0.01303893;
         }
      }
   }
   else
   {
      if(f[7] <= 2.02492933)
      {
         if(f[10] <= 1.70408809)
         {
            if(f[24] <= 0.72261885)
            {
               return -0.00349100;
            }
            else
            {
               return 0.00324339;
            }
         }
         else
         {
            return 0.00923173;
         }
      }
      else
      {
         if(f[10] <= 0.06594505)
         {
            return -0.01666920;
         }
         else
         {
            if(f[34] <= 1.17715983)
            {
               return 0.00483744;
            }
            else
            {
               return -0.00628099;
            }
         }
      }
   }
}

double AQ_M1_Tree_78(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[34] <= 2.66367859)
      {
         if(f[4] <= 2.50000000)
         {
            if(f[10] <= 2.13447869)
            {
               return 0.00144408;
            }
            else
            {
               return -0.00600028;
            }
         }
         else
         {
            if(f[7] <= -1.22431130)
            {
               return -0.00651008;
            }
            else
            {
               return -0.00096338;
            }
         }
      }
      else
      {
         if(f[10] <= 0.19944418)
         {
            if(f[17] <= -0.24659703)
            {
               return -0.00291112;
            }
            else
            {
               return 0.00323872;
            }
         }
         else
         {
            if(f[7] <= 2.54675447)
            {
               return 0.00633299;
            }
            else
            {
               return -0.00790697;
            }
         }
      }
   }
   else
   {
      if(f[31] <= 0.11517896)
      {
         return 0.00000000;
      }
      else
      {
         if(f[6] <= 32.31798833)
         {
            return -0.00923771;
         }
         else
         {
            if(f[18] <= 0.17715719)
            {
               return -0.00258612;
            }
            else
            {
               return 0.01051250;
            }
         }
      }
   }
}

double AQ_M1_Tree_79(const double &f[])
{
   if(f[33] <= 2.01890008)
   {
      if(f[12] <= 57.86705489)
      {
         if(f[10] <= 1.10364281)
         {
            if(f[19] <= 0.20767510)
            {
               return 0.00045778;
            }
            else
            {
               return 0.00439838;
            }
         }
         else
         {
            if(f[17] <= 0.24010743)
            {
               return -0.00109050;
            }
            else
            {
               return -0.00940300;
            }
         }
      }
      else
      {
         return 0.00839362;
      }
   }
   else
   {
      if(f[10] <= -0.22920543)
      {
         if(f[10] <= -0.45013522)
         {
            if(f[6] <= 42.93702352)
            {
               return -0.00474271;
            }
            else
            {
               return 0.00311516;
            }
         }
         else
         {
            return -0.01283642;
         }
      }
      else
      {
         if(f[37] <= -0.87137608)
         {
            if(f[12] <= 33.86034274)
            {
               return 0.01234612;
            }
            else
            {
               return -0.00271832;
            }
         }
         else
         {
            if(f[19] <= 0.38604933)
            {
               return -0.00241529;
            }
            else
            {
               return 0.00562354;
            }
         }
      }
   }
}

double AQ_M1_Tree_80(const double &f[])
{
   if(f[18] <= -0.18519412)
   {
      if(f[12] <= 22.55914337)
      {
         if(f[23] <= 1.23765634)
         {
            if(f[12] <= 18.26772869)
            {
               return -0.00151320;
            }
            else
            {
               return -0.01526185;
            }
         }
         else
         {
            if(f[7] <= -0.23893013)
            {
               return -0.00647664;
            }
            else
            {
               return 0.01567179;
            }
         }
      }
      else
      {
         if(f[16] <= -7.24039955)
         {
            return -0.01057429;
         }
         else
         {
            return 0.00046858;
         }
      }
   }
   else
   {
      if(f[32] <= -0.66666667)
      {
         if(f[38] <= -0.65106671)
         {
            return -0.00138244;
         }
         else
         {
            if(f[10] <= -1.39972553)
            {
               return -0.00183360;
            }
            else
            {
               return 0.00884069;
            }
         }
      }
      else
      {
         if(f[24] <= 0.37001437)
         {
            return -0.00586153;
         }
         else
         {
            if(f[31] <= -0.99383742)
            {
               return 0.01099147;
            }
            else
            {
               return 0.00009495;
            }
         }
      }
   }
}

double AQ_M1_Tree_81(const double &f[])
{
   if(f[24] <= 0.45248102)
   {
      if(f[29] <= -0.56749119)
      {
         if(f[36] <= 0.04181185)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01917158;
         }
      }
      else
      {
         if(f[27] <= 0.29180026)
         {
            if(f[13] <= -1.58007714)
            {
               return 0.00592965;
            }
            else
            {
               return -0.01431092;
            }
         }
         else
         {
            if(f[14] <= 0.61249218)
            {
               return 0.00515033;
            }
            else
            {
               return -0.00890682;
            }
         }
      }
   }
   else
   {
      if(f[14] <= -2.79924557)
      {
         if(f[22] <= 0.59930956)
         {
            return 0.00107972;
         }
         else
         {
            return -0.01646451;
         }
      }
      else
      {
         if(f[7] <= 2.26308302)
         {
            if(f[19] <= 0.12888826)
            {
               return -0.00037790;
            }
            else
            {
               return 0.00183132;
            }
         }
         else
         {
            if(f[30] <= 0.20235807)
            {
               return 0.01301583;
            }
            else
            {
               return -0.00718324;
            }
         }
      }
   }
}

double AQ_M1_Tree_82(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[7] <= -0.24885771)
      {
         if(f[37] <= 0.99702681)
         {
            if(f[7] <= -1.24493781)
            {
               return -0.00099675;
            }
            else
            {
               return 0.00273613;
            }
         }
         else
         {
            if(f[6] <= 47.38586290)
            {
               return -0.01151809;
            }
            else
            {
               return 0.00902027;
            }
         }
      }
      else
      {
         if(f[0] <= 0.81650000)
         {
            if(f[26] <= 1.26217812)
            {
               return -0.00087969;
            }
            else
            {
               return 0.00516360;
            }
         }
         else
         {
            if(f[15] <= -1.55159594)
            {
               return -0.01416070;
            }
            else
            {
               return -0.00276810;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.69328938)
      {
         return -0.01263860;
      }
      else
      {
         if(f[37] <= 0.22706275)
         {
            return 0.01700466;
         }
         else
         {
            if(f[28] <= 2.59540862)
            {
               return 0.01048757;
            }
            else
            {
               return -0.00537229;
            }
         }
      }
   }
}

double AQ_M1_Tree_83(const double &f[])
{
   if(f[13] <= -1.59202607)
   {
      if(f[14] <= 1.09657295)
      {
         if(f[36] <= 0.08651766)
         {
            if(f[14] <= -0.92583995)
            {
               return -0.00305978;
            }
            else
            {
               return 0.01330646;
            }
         }
         else
         {
            return 0.00000106;
         }
      }
      else
      {
         return -0.00203497;
      }
   }
   else
   {
      if(f[13] <= 1.82018198)
      {
         if(f[16] <= -12.83896743)
         {
            if(f[10] <= -0.99530844)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02032195;
            }
         }
         else
         {
            if(f[12] <= 17.47626914)
            {
               return 0.00380426;
            }
            else
            {
               return -0.00113248;
            }
         }
      }
      else
      {
         if(f[10] <= 1.93744986)
         {
            if(f[12] <= 54.97707095)
            {
               return 0.01460989;
            }
            else
            {
               return -0.00682408;
            }
         }
         else
         {
            if(f[36] <= 0.02221244)
            {
               return 0.01095905;
            }
            else
            {
               return -0.01173159;
            }
         }
      }
   }
}

double AQ_M1_Tree_84(const double &f[])
{
   if(f[31] <= -0.65147677)
   {
      if(f[17] <= -0.85994240)
      {
         if(f[7] <= -0.94968547)
         {
            return -0.01457572;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[33] <= 2.88599981)
         {
            return 0.00306758;
         }
         else
         {
            return 0.01031732;
         }
      }
   }
   else
   {
      if(f[37] <= -0.98658463)
      {
         if(f[16] <= -0.54285544)
         {
            if(f[28] <= 3.44191153)
            {
               return 0.01460960;
            }
            else
            {
               return -0.00101129;
            }
         }
         else
         {
            if(f[21] <= 0.29127501)
            {
               return 0.00205125;
            }
            else
            {
               return -0.01263884;
            }
         }
      }
      else
      {
         if(f[38] <= 0.78661891)
         {
            if(f[7] <= 3.02170675)
            {
               return -0.00117369;
            }
            else
            {
               return -0.01600583;
            }
         }
         else
         {
            if(f[32] <= 3.11593208)
            {
               return 0.00096478;
            }
            else
            {
               return 0.01367625;
            }
         }
      }
   }
}

double AQ_M1_Tree_85(const double &f[])
{
   if(f[37] <= -0.99702681)
   {
      if(f[17] <= 0.30523150)
      {
         if(f[12] <= 21.92354560)
         {
            return -0.00183991;
         }
         else
         {
            return 0.01262493;
         }
      }
      else
      {
         if(f[6] <= 40.01108332)
         {
            return -0.01608929;
         }
         else
         {
            return 0.00864438;
         }
      }
   }
   else
   {
      if(f[18] <= -0.19347131)
      {
         if(f[12] <= 22.55914337)
         {
            if(f[23] <= 1.25515667)
            {
               return -0.01084280;
            }
            else
            {
               return 0.00485242;
            }
         }
         else
         {
            if(f[7] <= -1.43407662)
            {
               return -0.00836814;
            }
            else
            {
               return 0.00002921;
            }
         }
      }
      else
      {
         if(f[37] <= 0.00000000)
         {
            if(f[18] <= 0.12215768)
            {
               return 0.00088404;
            }
            else
            {
               return -0.00373657;
            }
         }
         else
         {
            if(f[38] <= 0.55557023)
            {
               return 0.00051655;
            }
            else
            {
               return 0.00413163;
            }
         }
      }
   }
}

double AQ_M1_Tree_86(const double &f[])
{
   if(f[24] <= 0.45248102)
   {
      if(f[14] <= -1.29460779)
      {
         return 0.02067899;
      }
      else
      {
         if(f[18] <= -0.01388729)
         {
            if(f[19] <= 0.09175465)
            {
               return 0.00500087;
            }
            else
            {
               return -0.00759235;
            }
         }
         else
         {
            if(f[27] <= 0.36361246)
            {
               return -0.01300829;
            }
            else
            {
               return -0.00101536;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.97381904)
      {
         if(f[17] <= -0.90182338)
         {
            if(f[25] <= 0.89230983)
            {
               return -0.01254126;
            }
            else
            {
               return 0.00471963;
            }
         }
         else
         {
            if(f[31] <= -0.22932944)
            {
               return 0.00263243;
            }
            else
            {
               return 0.00011202;
            }
         }
      }
      else
      {
         if(f[15] <= -0.34804722)
         {
            return -0.00984524;
         }
         else
         {
            if(f[27] <= 0.03939248)
            {
               return -0.00850604;
            }
            else
            {
               return 0.00302637;
            }
         }
      }
   }
}

double AQ_M1_Tree_87(const double &f[])
{
   if(f[24] <= 0.72745321)
   {
      if(f[32] <= -0.43743211)
      {
         if(f[21] <= 0.10313164)
         {
            return 0.00460314;
         }
         else
         {
            return -0.00744194;
         }
      }
      else
      {
         if(f[7] <= -2.75527894)
         {
            return 0.01598118;
         }
         else
         {
            if(f[37] <= -0.61734245)
            {
               return -0.00711408;
            }
            else
            {
               return -0.00176864;
            }
         }
      }
   }
   else
   {
      if(f[4] <= 1.50000000)
      {
         if(f[23] <= 0.69041935)
         {
            return 0.02042074;
         }
         else
         {
            if(f[22] <= 0.46902655)
            {
               return 0.00111655;
            }
            else
            {
               return 0.01185830;
            }
         }
      }
      else
      {
         if(f[14] <= -2.41786999)
         {
            if(f[37] <= -0.17364818)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01405831;
            }
         }
         else
         {
            if(f[37] <= 0.97854064)
            {
               return 0.00059358;
            }
            else
            {
               return -0.00388097;
            }
         }
      }
   }
}

double AQ_M1_Tree_88(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[13] <= 0.11949134)
      {
         if(f[24] <= 1.13245031)
         {
            if(f[12] <= 58.95030435)
            {
               return -0.00207284;
            }
            else
            {
               return 0.00933344;
            }
         }
         else
         {
            if(f[0] <= 0.62750000)
            {
               return -0.00616129;
            }
            else
            {
               return 0.00237822;
            }
         }
      }
      else
      {
         return -0.00547065;
      }
   }
   else
   {
      if(f[13] <= 0.48163689)
      {
         if(f[12] <= 21.34037924)
         {
            if(f[38] <= -0.71473537)
            {
               return -0.00091520;
            }
            else
            {
               return 0.01990279;
            }
         }
         else
         {
            if(f[22] <= 0.45366650)
            {
               return 0.00442271;
            }
            else
            {
               return -0.01282694;
            }
         }
      }
      else
      {
         if(f[13] <= 0.66749599)
         {
            if(f[12] <= 31.79701403)
            {
               return -0.00629889;
            }
            else
            {
               return 0.00395446;
            }
         }
         else
         {
            return 0.00141637;
         }
      }
   }
}

double AQ_M1_Tree_89(const double &f[])
{
   if(f[31] <= 0.21256039)
   {
      if(f[28] <= 1.93857598)
      {
         if(f[25] <= 0.98333333)
         {
            if(f[37] <= -0.14132479)
            {
               return 0.00078193;
            }
            else
            {
               return -0.00824494;
            }
         }
         else
         {
            return 0.01368012;
         }
      }
      else
      {
         if(f[13] <= -0.22495029)
         {
            if(f[13] <= -1.14880048)
            {
               return 0.00376760;
            }
            else
            {
               return -0.00385461;
            }
         }
         else
         {
            if(f[11] <= -0.00000000)
            {
               return 0.01107735;
            }
            else
            {
               return 0.00282550;
            }
         }
      }
   }
   else
   {
      if(f[29] <= 0.26749645)
      {
         return -0.00297124;
      }
      else
      {
         if(f[37] <= -0.18436925)
         {
            if(f[10] <= -1.48287660)
            {
               return -0.01134790;
            }
            else
            {
               return -0.00099426;
            }
         }
         else
         {
            if(f[0] <= 0.63150000)
            {
               return -0.00332527;
            }
            else
            {
               return 0.00233642;
            }
         }
      }
   }
}

double AQ_M1_Tree_90(const double &f[])
{
   if(f[24] <= 0.72261885)
   {
      if(f[15] <= -1.15952767)
      {
         if(f[28] <= 3.01968046)
         {
            if(f[7] <= -1.14824762)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00972891;
            }
         }
         else
         {
            return -0.00308045;
         }
      }
      else
      {
         if(f[23] <= 0.75637395)
         {
            if(f[9] <= 49.72270087)
            {
               return -0.00967881;
            }
            else
            {
               return 0.00621486;
            }
         }
         else
         {
            if(f[21] <= 0.06285961)
            {
               return 0.00170294;
            }
            else
            {
               return -0.00411820;
            }
         }
      }
   }
   else
   {
      if(f[17] <= -0.90182338)
      {
         if(f[25] <= 0.60899780)
         {
            return 0.00306912;
         }
         else
         {
            return -0.01249446;
         }
      }
      else
      {
         if(f[24] <= 0.73593581)
         {
            return 0.00918820;
         }
         else
         {
            if(f[9] <= 32.44515683)
            {
               return 0.00145786;
            }
            else
            {
               return -0.00064442;
            }
         }
      }
   }
}

double AQ_M1_Tree_91(const double &f[])
{
   if(f[31] <= 0.35548528)
   {
      if(f[20] <= 57.72147887)
      {
         if(f[20] <= 35.77757570)
         {
            if(f[26] <= 0.21256245)
            {
               return -0.00134602;
            }
            else
            {
               return 0.00158224;
            }
         }
         else
         {
            if(f[23] <= 0.98379054)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00685243;
            }
         }
      }
      else
      {
         return -0.00635149;
      }
   }
   else
   {
      if(f[24] <= 0.45248102)
      {
         if(f[38] <= 0.24825247)
         {
            return 0.00518002;
         }
         else
         {
            if(f[9] <= 46.53914494)
            {
               return -0.01265642;
            }
            else
            {
               return 0.00180682;
            }
         }
      }
      else
      {
         if(f[20] <= 31.17333818)
         {
            if(f[31] <= 1.04896514)
            {
               return -0.00108207;
            }
            else
            {
               return 0.00259061;
            }
         }
         else
         {
            if(f[0] <= 0.63150000)
            {
               return -0.00751756;
            }
            else
            {
               return -0.00103775;
            }
         }
      }
   }
}

double AQ_M1_Tree_92(const double &f[])
{
   if(f[33] <= 0.15052739)
   {
      if(f[10] <= -1.24300663)
      {
         if(f[16] <= -1.95653561)
         {
            return -0.00062577;
         }
         else
         {
            return 0.01066801;
         }
      }
      else
      {
         if(f[10] <= 1.65088444)
         {
            return 0.00000000;
         }
         else
         {
            return 0.00719375;
         }
      }
   }
   else
   {
      if(f[34] <= 0.24957120)
      {
         if(f[37] <= 0.00000000)
         {
            if(f[10] <= 0.27490236)
            {
               return -0.00123325;
            }
            else
            {
               return -0.00984036;
            }
         }
         else
         {
            if(f[9] <= 19.22942282)
            {
               return 0.00739495;
            }
            else
            {
               return -0.00159104;
            }
         }
      }
      else
      {
         if(f[10] <= 0.04537003)
         {
            if(f[24] <= 1.12655906)
            {
               return -0.00347970;
            }
            else
            {
               return 0.00111155;
            }
         }
         else
         {
            if(f[37] <= -0.87137608)
            {
               return 0.00657076;
            }
            else
            {
               return 0.00064192;
            }
         }
      }
   }
}

double AQ_M1_Tree_93(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[13] <= 0.15152062)
      {
         if(f[38] <= 0.73727734)
         {
            if(f[38] <= 0.50938663)
            {
               return -0.00079265;
            }
            else
            {
               return -0.00638703;
            }
         }
         else
         {
            if(f[6] <= 20.81019743)
            {
               return 0.00803666;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[25] <= 0.81250000)
         {
            return -0.01264610;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[22] <= 0.03330187)
      {
         if(f[23] <= 0.76364862)
         {
            return 0.00731136;
         }
         else
         {
            return -0.00794936;
         }
      }
      else
      {
         if(f[12] <= 24.81637360)
         {
            if(f[30] <= 0.87603306)
            {
               return 0.00631820;
            }
            else
            {
               return -0.00124663;
            }
         }
         else
         {
            if(f[12] <= 26.73400200)
            {
               return -0.00685384;
            }
            else
            {
               return 0.00126036;
            }
         }
      }
   }
}

double AQ_M1_Tree_94(const double &f[])
{
   if(f[13] <= -0.21613106)
   {
      if(f[24] <= 1.07041695)
      {
         if(f[38] <= -0.83146961)
         {
            return -0.00825385;
         }
         else
         {
            if(f[9] <= 28.64223939)
            {
               return -0.00451456;
            }
            else
            {
               return 0.00111472;
            }
         }
      }
      else
      {
         if(f[25] <= 0.95000000)
         {
            if(f[7] <= -1.24493781)
            {
               return -0.00221321;
            }
            else
            {
               return 0.00353385;
            }
         }
         else
         {
            return -0.00421991;
         }
      }
   }
   else
   {
      if(f[11] <= -0.00000000)
      {
         if(f[10] <= -1.80383618)
         {
            return -0.00700514;
         }
         else
         {
            return 0.00849862;
         }
      }
      else
      {
         if(f[23] <= 0.76694485)
         {
            if(f[0] <= 0.69950000)
            {
               return 0.00944193;
            }
            else
            {
               return 0.00063184;
            }
         }
         else
         {
            if(f[30] <= 0.66548047)
            {
               return -0.00196210;
            }
            else
            {
               return 0.00132987;
            }
         }
      }
   }
}

double AQ_M1_Tree_95(const double &f[])
{
   if(f[7] <= 2.54675447)
   {
      if(f[7] <= 0.79515378)
      {
         if(f[16] <= 0.94244482)
         {
            if(f[36] <= 0.21265823)
            {
               return 0.00099261;
            }
            else
            {
               return -0.00428123;
            }
         }
         else
         {
            if(f[36] <= 0.03617571)
            {
               return 0.00320169;
            }
            else
            {
               return -0.00379788;
            }
         }
      }
      else
      {
         if(f[6] <= 48.35243850)
         {
            if(f[36] <= 0.02433601)
            {
               return 0.01142438;
            }
            else
            {
               return 0.00224059;
            }
         }
         else
         {
            if(f[9] <= 34.99112823)
            {
               return 0.00461649;
            }
            else
            {
               return -0.00825244;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.84339145)
      {
         if(f[33] <= 1.06650877)
         {
            if(f[20] <= 27.30903059)
            {
               return -0.00787350;
            }
            else
            {
               return 0.00771627;
            }
         }
         else
         {
            return -0.01610547;
         }
      }
      else
      {
         return 0.00346467;
      }
   }
}

double AQ_M1_Tree_96(const double &f[])
{
   if(f[13] <= -2.44563177)
   {
      if(f[34] <= 1.81711047)
      {
         return -0.01778058;
      }
      else
      {
         return 0.00000000;
      }
   }
   else
   {
      if(f[31] <= 0.35548528)
      {
         if(f[34] <= 0.02591974)
         {
            if(f[27] <= 0.10769231)
            {
               return 0.00870217;
            }
            else
            {
               return -0.01144920;
            }
         }
         else
         {
            if(f[22] <= 0.29658010)
            {
               return 0.00273460;
            }
            else
            {
               return -0.00024869;
            }
         }
      }
      else
      {
         if(f[24] <= 0.45248102)
         {
            if(f[38] <= 0.66746801)
            {
               return -0.00040442;
            }
            else
            {
               return -0.01363235;
            }
         }
         else
         {
            if(f[31] <= 1.22977703)
            {
               return -0.00173596;
            }
            else
            {
               return 0.00199104;
            }
         }
      }
   }
}

double AQ_M1_Tree_97(const double &f[])
{
   if(f[7] <= -2.61484297)
   {
      if(f[19] <= 0.03344220)
      {
         if(f[37] <= -0.68355163)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01722758;
         }
      }
      else
      {
         if(f[33] <= 0.36067888)
         {
            return -0.01499070;
         }
         else
         {
            return 0.00402667;
         }
      }
   }
   else
   {
      if(f[7] <= -1.24493781)
      {
         if(f[7] <= -1.51284343)
         {
            if(f[12] <= 46.35163284)
            {
               return -0.00187738;
            }
            else
            {
               return 0.00858823;
            }
         }
         else
         {
            if(f[38] <= 0.97381904)
            {
               return -0.00897617;
            }
            else
            {
               return 0.00548977;
            }
         }
      }
      else
      {
         if(f[5] <= -0.00000000)
         {
            if(f[24] <= 1.65093201)
            {
               return 0.00137851;
            }
            else
            {
               return 0.00698137;
            }
         }
         else
         {
            if(f[12] <= 23.75405421)
            {
               return -0.00268108;
            }
            else
            {
               return 0.00009253;
            }
         }
      }
   }
}

double AQ_M1_Tree_98(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[22] <= 0.37230103)
      {
         if(f[36] <= 0.05774506)
         {
            if(f[7] <= -0.78818140)
            {
               return 0.00451252;
            }
            else
            {
               return 0.00033806;
            }
         }
         else
         {
            if(f[13] <= 1.63856584)
            {
               return -0.00147113;
            }
            else
            {
               return 0.00680748;
            }
         }
      }
      else
      {
         if(f[21] <= 0.23184486)
         {
            if(f[19] <= 0.21784781)
            {
               return -0.00226338;
            }
            else
            {
               return 0.00468454;
            }
         }
         else
         {
            if(f[28] <= 2.75000000)
            {
               return -0.00770926;
            }
            else
            {
               return 0.00033941;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 28.97637642)
      {
         return 0.00000000;
      }
      else
      {
         if(f[6] <= 58.35053198)
         {
            if(f[13] <= -0.59240662)
            {
               return 0.00144355;
            }
            else
            {
               return 0.01232746;
            }
         }
         else
         {
            return -0.00798700;
         }
      }
   }
}

double AQ_M1_Tree_99(const double &f[])
{
   if(f[36] <= 0.04794644)
   {
      if(f[7] <= 2.02492933)
      {
         if(f[16] <= 6.42030763)
         {
            if(f[7] <= -2.75527894)
            {
               return 0.01313178;
            }
            else
            {
               return 0.00073870;
            }
         }
         else
         {
            return 0.00934005;
         }
      }
      else
      {
         if(f[38] <= -0.24825247)
         {
            return -0.01706129;
         }
         else
         {
            return 0.00082902;
         }
      }
   }
   else
   {
      if(f[12] <= 27.57211071)
      {
         if(f[16] <= 0.84771014)
         {
            if(f[12] <= 19.92660539)
            {
               return 0.00667767;
            }
            else
            {
               return -0.00314788;
            }
         }
         else
         {
            return -0.00421959;
         }
      }
      else
      {
         if(f[7] <= -0.84677350)
         {
            if(f[36] <= 0.11185087)
            {
               return 0.00144440;
            }
            else
            {
               return -0.00633337;
            }
         }
         else
         {
            if(f[7] <= -0.13608683)
            {
               return 0.00483246;
            }
            else
            {
               return -0.00047405;
            }
         }
      }
   }
}

double AQ_M1_Tree_100(const double &f[])
{
   if(f[7] <= 2.26308302)
   {
      if(f[37] <= 0.00000000)
      {
         if(f[29] <= 0.63532297)
         {
            if(f[37] <= -0.25881905)
            {
               return 0.00307414;
            }
            else
            {
               return -0.00318093;
            }
         }
         else
         {
            if(f[36] <= 0.14249364)
            {
               return -0.00102760;
            }
            else
            {
               return -0.00814508;
            }
         }
      }
      else
      {
         if(f[14] <= 0.03572665)
         {
            if(f[9] <= 50.86347881)
            {
               return -0.00274842;
            }
            else
            {
               return 0.01048953;
            }
         }
         else
         {
            if(f[20] <= 35.60598003)
            {
               return 0.00207113;
            }
            else
            {
               return 0.00792493;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.89194179)
      {
         if(f[37] <= -0.64278761)
         {
            return 0.00226700;
         }
         else
         {
            if(f[15] <= 1.87399942)
            {
               return -0.00087420;
            }
            else
            {
               return -0.01894012;
            }
         }
      }
      else
      {
         return 0.00648887;
      }
   }
}

double AQ_M1_Tree_101(const double &f[])
{
   if(f[31] <= -0.63162813)
   {
      if(f[30] <= 0.39436432)
      {
         if(f[24] <= 0.49465457)
         {
            return 0.01425234;
         }
         else
         {
            if(f[22] <= 0.60703344)
            {
               return 0.00103848;
            }
            else
            {
               return -0.00707046;
            }
         }
      }
      else
      {
         return 0.00821446;
      }
   }
   else
   {
      if(f[19] <= 0.38045097)
      {
         if(f[37] <= -0.98658463)
         {
            if(f[19] <= 0.21252740)
            {
               return 0.00816247;
            }
            else
            {
               return -0.00369720;
            }
         }
         else
         {
            if(f[18] <= 0.47658756)
            {
               return -0.00080192;
            }
            else
            {
               return -0.00796324;
            }
         }
      }
      else
      {
         if(f[37] <= -0.64278761)
         {
            if(f[36] <= 0.01756881)
            {
               return 0.01102704;
            }
            else
            {
               return -0.00695342;
            }
         }
         else
         {
            if(f[32] <= 2.80202332)
            {
               return 0.00895132;
            }
            else
            {
               return 0.00029267;
            }
         }
      }
   }
}

double AQ_M1_Tree_102(const double &f[])
{
   if(f[36] <= 0.12377058)
   {
      if(f[22] <= 0.30179517)
      {
         if(f[13] <= 1.94361476)
         {
            return 0.00168955;
         }
         else
         {
            return -0.00837669;
         }
      }
      else
      {
         if(f[16] <= 2.63739299)
         {
            return -0.00272107;
         }
         else
         {
            return 0.00244914;
         }
      }
   }
   else
   {
      if(f[10] <= -0.41863633)
      {
         if(f[10] <= -2.19944371)
         {
            if(f[33] <= 0.29447248)
            {
               return 0.01538254;
            }
            else
            {
               return -0.00188671;
            }
         }
         else
         {
            if(f[38] <= 0.98990319)
            {
               return -0.00627737;
            }
            else
            {
               return 0.00831686;
            }
         }
      }
      else
      {
         if(f[10] <= 2.28550961)
         {
            if(f[38] <= -0.97854064)
            {
               return 0.00762320;
            }
            else
            {
               return -0.00051138;
            }
         }
         else
         {
            if(f[38] <= -0.81279832)
            {
               return 0.00560666;
            }
            else
            {
               return -0.01739692;
            }
         }
      }
   }
}

double AQ_M1_Tree_103(const double &f[])
{
   if(f[36] <= 0.03821221)
   {
      if(f[18] <= -0.06491045)
      {
         if(f[28] <= 2.08114482)
         {
            return -0.00666776;
         }
         else
         {
            if(f[33] <= 0.85303031)
            {
               return 0.00535682;
            }
            else
            {
               return -0.00271919;
            }
         }
      }
      else
      {
         if(f[37] <= 0.00000000)
         {
            if(f[18] <= 0.15770660)
            {
               return 0.00449613;
            }
            else
            {
               return -0.00267233;
            }
         }
         else
         {
            if(f[10] <= 0.98859989)
            {
               return 0.00847872;
            }
            else
            {
               return -0.00056558;
            }
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[37] <= -0.98279652)
         {
            return 0.01102219;
         }
         else
         {
            return 0.00058243;
         }
      }
      else
      {
         if(f[37] <= -0.20576497)
         {
            if(f[19] <= -0.12119390)
            {
               return 0.00450896;
            }
            else
            {
               return -0.00471347;
            }
         }
         else
         {
            return 0.00024376;
         }
      }
   }
}

double AQ_M1_Tree_104(const double &f[])
{
   if(f[36] <= 0.11554333)
   {
      if(f[7] <= -0.33376821)
      {
         if(f[33] <= 1.10995585)
         {
            return 0.00373696;
         }
         else
         {
            return 0.00007498;
         }
      }
      else
      {
         if(f[6] <= 22.76955365)
         {
            if(f[19] <= 0.07645570)
            {
               return -0.00203970;
            }
            else
            {
               return 0.00718362;
            }
         }
         else
         {
            if(f[36] <= 0.02952699)
            {
               return 0.00222436;
            }
            else
            {
               return -0.00276223;
            }
         }
      }
   }
   else
   {
      if(f[25] <= 0.85882353)
      {
         if(f[13] <= -0.09362964)
         {
            if(f[37] <= 0.49049438)
            {
               return -0.00609053;
            }
            else
            {
               return 0.00271989;
            }
         }
         else
         {
            if(f[13] <= 0.10668619)
            {
               return 0.00840808;
            }
            else
            {
               return 0.00040446;
            }
         }
      }
      else
      {
         if(f[12] <= 27.11405673)
         {
            return -0.00791520;
         }
         else
         {
            return -0.00094668;
         }
      }
   }
}

double AQ_M1_Tree_105(const double &f[])
{
   if(f[31] <= -0.65147677)
   {
      if(f[22] <= 0.61513544)
      {
         if(f[0] <= 0.73050000)
         {
            if(f[20] <= 23.70656411)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00858649;
            }
         }
         else
         {
            return -0.00042247;
         }
      }
      else
      {
         if(f[23] <= 1.16894718)
         {
            return -0.01182487;
         }
         else
         {
            return 0.00318719;
         }
      }
   }
   else
   {
      if(f[34] <= 0.02054430)
      {
         if(f[21] <= 0.13296879)
         {
            return -0.00900878;
         }
         else
         {
            if(f[7] <= 0.06593315)
            {
               return -0.00351380;
            }
            else
            {
               return 0.01093878;
            }
         }
      }
      else
      {
         if(f[26] <= 0.03584222)
         {
            if(f[21] <= -0.11238118)
            {
               return 0.01498218;
            }
            else
            {
               return 0.00078998;
            }
         }
         else
         {
            if(f[26] <= 0.09271523)
            {
               return -0.00404631;
            }
            else
            {
               return 0.00045316;
            }
         }
      }
   }
}

double AQ_M1_Tree_106(const double &f[])
{
   if(f[34] <= 0.02332491)
   {
      if(f[12] <= 20.06361682)
      {
         return 0.00648042;
      }
      else
      {
         if(f[12] <= 39.66814546)
         {
            if(f[27] <= 0.19869672)
            {
               return -0.00243108;
            }
            else
            {
               return -0.01612237;
            }
         }
         else
         {
            return 0.00140719;
         }
      }
   }
   else
   {
      if(f[18] <= -0.26132531)
      {
         if(f[12] <= 31.68643554)
         {
            if(f[37] <= -0.87137608)
            {
               return 0.00225374;
            }
            else
            {
               return -0.00577091;
            }
         }
         else
         {
            if(f[33] <= 1.28737372)
            {
               return 0.00603792;
            }
            else
            {
               return -0.00472783;
            }
         }
      }
      else
      {
         if(f[4] <= 1.50000000)
         {
            if(f[24] <= 0.70494823)
            {
               return -0.00344540;
            }
            else
            {
               return 0.00884373;
            }
         }
         else
         {
            if(f[16] <= -12.83896743)
            {
               return 0.01138422;
            }
            else
            {
               return 0.00008430;
            }
         }
      }
   }
}

double AQ_M1_Tree_107(const double &f[])
{
   if(f[38] <= 0.78661891)
   {
      if(f[7] <= 0.79515378)
      {
         if(f[7] <= 0.51566535)
         {
            return -0.00046583;
         }
         else
         {
            if(f[19] <= -0.09298773)
            {
               return 0.00292943;
            }
            else
            {
               return -0.00816989;
            }
         }
      }
      else
      {
         if(f[9] <= 36.94812405)
         {
            if(f[12] <= 27.14763468)
            {
               return -0.00119074;
            }
            else
            {
               return 0.00762337;
            }
         }
         else
         {
            return -0.00117905;
         }
      }
   }
   else
   {
      if(f[13] <= -1.17608864)
      {
         if(f[6] <= 40.01108332)
         {
            return 0.01021958;
         }
         else
         {
            return -0.00173681;
         }
      }
      else
      {
         if(f[28] <= 2.01291713)
         {
            if(f[28] <= 1.52368040)
            {
               return 0.00692414;
            }
            else
            {
               return -0.00740920;
            }
         }
         else
         {
            if(f[9] <= 26.34550429)
            {
               return 0.00561470;
            }
            else
            {
               return -0.00027297;
            }
         }
      }
   }
}

double AQ_M1_Tree_108(const double &f[])
{
   if(f[32] <= 1.03055238)
   {
      if(f[36] <= 0.11682893)
      {
         if(f[26] <= 1.64023669)
         {
            if(f[37] <= -0.75894213)
            {
               return 0.00350533;
            }
            else
            {
               return -0.00043997;
            }
         }
         else
         {
            return -0.01359281;
         }
      }
      else
      {
         if(f[12] <= 51.17108517)
         {
            return -0.00317865;
         }
         else
         {
            return 0.00273426;
         }
      }
   }
   else
   {
      if(f[37] <= -0.64278761)
      {
         if(f[10] <= -1.85114899)
         {
            return -0.02233381;
         }
         else
         {
            if(f[24] <= 0.62057481)
            {
               return -0.00955353;
            }
            else
            {
               return 0.00193702;
            }
         }
      }
      else
      {
         if(f[10] <= 1.05837582)
         {
            if(f[21] <= -0.07879989)
            {
               return 0.01534442;
            }
            else
            {
               return 0.00293557;
            }
         }
         else
         {
            if(f[12] <= 31.30237238)
            {
               return -0.00617804;
            }
            else
            {
               return 0.00186447;
            }
         }
      }
   }
}

double AQ_M1_Tree_109(const double &f[])
{
   if(f[13] <= -0.21613106)
   {
      if(f[38] <= 0.71473537)
      {
         if(f[36] <= 0.09744780)
         {
            return -0.00096419;
         }
         else
         {
            return -0.00430792;
         }
      }
      else
      {
         if(f[6] <= 20.81019743)
         {
            return 0.00912578;
         }
         else
         {
            if(f[6] <= 27.62045739)
            {
               return -0.00552601;
            }
            else
            {
               return 0.00343552;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.01221629)
      {
         if(f[12] <= 25.93027656)
         {
            if(f[19] <= -0.07807560)
            {
               return 0.01265827;
            }
            else
            {
               return -0.00545761;
            }
         }
         else
         {
            if(f[18] <= 0.08258718)
            {
               return 0.00271816;
            }
            else
            {
               return 0.01622626;
            }
         }
      }
      else
      {
         if(f[18] <= -0.43103805)
         {
            return -0.00698310;
         }
         else
         {
            if(f[31] <= 0.35548528)
            {
               return 0.00202157;
            }
            else
            {
               return -0.00076975;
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
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.11682893)
      {
         if(f[33] <= 1.41745449)
         {
            if(f[12] <= 28.65508569)
            {
               return -0.29024437;
            }
            else
            {
               return -0.28534135;
            }
         }
         else
         {
            return -0.29183159;
         }
      }
      else
      {
         if(f[12] <= 58.95030435)
         {
            if(f[37] <= -0.35222909)
            {
               return -0.29914301;
            }
            else
            {
               return -0.29244236;
            }
         }
         else
         {
            return -0.27943201;
         }
      }
   }
   else
   {
      if(f[36] <= 0.03653445)
      {
         if(f[17] <= -0.08883285)
         {
            return -0.28940078;
         }
         else
         {
            return -0.28042638;
         }
      }
      else
      {
         if(f[5] <= -0.00000000)
         {
            if(f[9] <= 40.72041234)
            {
               return -0.28316472;
            }
            else
            {
               return -0.29353627;
            }
         }
         else
         {
            if(f[37] <= 0.01090744)
            {
               return -0.29365772;
            }
            else
            {
               return -0.28742095;
            }
         }
      }
   }
}

double AQ_M2_Tree_1(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[10] <= 0.95453693)
      {
         if(f[24] <= 1.10522054)
         {
            return -0.00244310;
         }
         else
         {
            if(f[13] <= 0.12696574)
            {
               return 0.00192567;
            }
            else
            {
               return -0.00927657;
            }
         }
      }
      else
      {
         if(f[34] <= 0.11345671)
         {
            return -0.01609372;
         }
         else
         {
            if(f[13] <= -0.41019834)
            {
               return -0.00940976;
            }
            else
            {
               return 0.00005232;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.49333787)
      {
         if(f[33] <= 0.06417210)
         {
            if(f[21] <= -0.03196111)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01053096;
            }
         }
         else
         {
            if(f[13] <= 2.30209863)
            {
               return -0.00009871;
            }
            else
            {
               return 0.01087183;
            }
         }
      }
      else
      {
         if(f[32] <= -1.91424741)
         {
            return -0.00023762;
         }
         else
         {
            return 0.00880062;
         }
      }
   }
}

double AQ_M2_Tree_2(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[12] <= 17.17473128)
      {
         if(f[6] <= 27.91245234)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01402997;
         }
      }
      else
      {
         if(f[18] <= 0.17377155)
         {
            if(f[13] <= -1.59202607)
            {
               return 0.00124829;
            }
            else
            {
               return -0.00339524;
            }
         }
         else
         {
            if(f[37] <= 0.00000000)
            {
               return -0.00361837;
            }
            else
            {
               return 0.00486054;
            }
         }
      }
   }
   else
   {
      if(f[38] <= -0.97854064)
      {
         if(f[24] <= 0.84614535)
         {
            return 0.02358344;
         }
         else
         {
            return 0.00369396;
         }
      }
      else
      {
         if(f[6] <= 33.22627950)
         {
            if(f[38] <= 0.30070580)
            {
               return -0.00130375;
            }
            else
            {
               return 0.00336805;
            }
         }
         else
         {
            if(f[7] <= -0.18311701)
            {
               return 0.00786059;
            }
            else
            {
               return 0.00172845;
            }
         }
      }
   }
}

double AQ_M2_Tree_3(const double &f[])
{
   if(f[36] <= 0.10542169)
   {
      if(f[36] <= 0.01697573)
      {
         return 0.00599790;
      }
      else
      {
         if(f[13] <= -0.33346201)
         {
            if(f[0] <= 0.62250000)
            {
               return -0.00779254;
            }
            else
            {
               return 0.00040436;
            }
         }
         else
         {
            return 0.00222013;
         }
      }
   }
   else
   {
      if(f[13] <= 0.42651916)
      {
         if(f[38] <= 0.77296446)
         {
            if(f[37] <= 0.45201865)
            {
               return -0.00851352;
            }
            else
            {
               return -0.00234729;
            }
         }
         else
         {
            if(f[13] <= -1.16249194)
            {
               return 0.01267783;
            }
            else
            {
               return -0.00319566;
            }
         }
      }
      else
      {
         if(f[13] <= 1.81038234)
         {
            if(f[13] <= 0.46752996)
            {
               return 0.01769467;
            }
            else
            {
               return -0.00068945;
            }
         }
         else
         {
            if(f[13] <= 2.50439076)
            {
               return 0.01108202;
            }
            else
            {
               return -0.01210136;
            }
         }
      }
   }
}

double AQ_M2_Tree_4(const double &f[])
{
   if(f[36] <= 0.11682893)
   {
      if(f[38] <= 0.78661891)
      {
         return 0.00032511;
      }
      else
      {
         if(f[6] <= 21.53595717)
         {
            return 0.01046826;
         }
         else
         {
            if(f[7] <= 0.00974111)
            {
               return 0.00601168;
            }
            else
            {
               return -0.00070223;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.00000000)
      {
         if(f[19] <= -0.07807560)
         {
            if(f[38] <= -0.15212339)
            {
               return -0.00428684;
            }
            else
            {
               return 0.01147628;
            }
         }
         else
         {
            if(f[24] <= 0.66923055)
            {
               return -0.01637045;
            }
            else
            {
               return -0.00572866;
            }
         }
      }
      else
      {
         if(f[30] <= 0.62961583)
         {
            if(f[6] <= 37.26527220)
            {
               return -0.00249234;
            }
            else
            {
               return -0.01185077;
            }
         }
         else
         {
            if(f[20] <= 23.80673428)
            {
               return -0.00124722;
            }
            else
            {
               return 0.00632375;
            }
         }
      }
   }
}

double AQ_M2_Tree_5(const double &f[])
{
   if(f[36] <= 0.03617571)
   {
      if(f[15] <= 2.97389392)
      {
         if(f[10] <= 2.37265938)
         {
            if(f[17] <= -0.18776625)
            {
               return -0.00214662;
            }
            else
            {
               return 0.00335708;
            }
         }
         else
         {
            return 0.01822921;
         }
      }
      else
      {
         return 0.01191046;
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[7] <= -1.14824762)
         {
            if(f[12] <= 19.77613353)
            {
               return 0.01568395;
            }
            else
            {
               return -0.00400758;
            }
         }
         else
         {
            if(f[36] <= 0.10796915)
            {
               return 0.00598323;
            }
            else
            {
               return 0.00022851;
            }
         }
      }
      else
      {
         if(f[37] <= 0.03271714)
         {
            if(f[18] <= 0.01787243)
            {
               return -0.00179163;
            }
            else
            {
               return -0.00750307;
            }
         }
         else
         {
            if(f[15] <= -1.61919292)
            {
               return -0.00776876;
            }
            else
            {
               return 0.00145005;
            }
         }
      }
   }
}

double AQ_M2_Tree_6(const double &f[])
{
   if(f[13] <= 0.20991162)
   {
      if(f[36] <= 0.13725490)
      {
         if(f[13] <= 0.12696574)
         {
            if(f[13] <= -0.21613106)
            {
               return -0.00079878;
            }
            else
            {
               return 0.00381823;
            }
         }
         else
         {
            return -0.01040003;
         }
      }
      else
      {
         if(f[37] <= -0.65106671)
         {
            if(f[15] <= -0.71572091)
            {
               return 0.00272498;
            }
            else
            {
               return -0.02054022;
            }
         }
         else
         {
            if(f[10] <= -0.41863633)
            {
               return -0.00629930;
            }
            else
            {
               return 0.00121671;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01697573)
      {
         if(f[24] <= 0.83428146)
         {
            return 0.00102079;
         }
         else
         {
            return 0.01315377;
         }
      }
      else
      {
         if(f[0] <= 0.81750000)
         {
            if(f[10] <= 2.37265938)
            {
               return 0.00250850;
            }
            else
            {
               return -0.00849608;
            }
         }
         else
         {
            return -0.00387900;
         }
      }
   }
}

double AQ_M2_Tree_7(const double &f[])
{
   if(f[36] <= 0.03580631)
   {
      if(f[17] <= 0.37035007)
      {
         if(f[10] <= 2.37265938)
         {
            if(f[33] <= 0.10960431)
            {
               return 0.00800306;
            }
            else
            {
               return 0.00005655;
            }
         }
         else
         {
            return 0.01751061;
         }
      }
      else
      {
         return 0.00943707;
      }
   }
   else
   {
      if(f[38] <= 0.95032354)
      {
         if(f[7] <= -1.14824762)
         {
            if(f[12] <= 19.77613353)
            {
               return 0.01217115;
            }
            else
            {
               return -0.00534127;
            }
         }
         else
         {
            if(f[7] <= -0.24885771)
            {
               return 0.00297442;
            }
            else
            {
               return -0.00190452;
            }
         }
      }
      else
      {
         if(f[22] <= 0.18584071)
         {
            if(f[36] <= 0.14377407)
            {
               return 0.00315955;
            }
            else
            {
               return -0.00974318;
            }
         }
         else
         {
            if(f[7] <= -0.00963089)
            {
               return 0.01326496;
            }
            else
            {
               return 0.00025161;
            }
         }
      }
   }
}

double AQ_M2_Tree_8(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.11185087)
      {
         if(f[33] <= 2.01890008)
         {
            return 0.00128154;
         }
         else
         {
            if(f[18] <= -0.00679363)
            {
               return -0.00798770;
            }
            else
            {
               return -0.00022263;
            }
         }
      }
      else
      {
         if(f[38] <= 0.77296446)
         {
            if(f[10] <= -2.19944371)
            {
               return 0.00672802;
            }
            else
            {
               return -0.00702453;
            }
         }
         else
         {
            if(f[13] <= -1.17608864)
            {
               return 0.01205213;
            }
            else
            {
               return -0.00251394;
            }
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[18] <= -0.18138009)
         {
            return -0.00253991;
         }
         else
         {
            return 0.00663820;
         }
      }
      else
      {
         if(f[18] <= 0.04733483)
         {
            if(f[30] <= 0.82439270)
            {
               return 0.00029558;
            }
            else
            {
               return 0.00897968;
            }
         }
         else
         {
            return -0.00260448;
         }
      }
   }
}

double AQ_M2_Tree_9(const double &f[])
{
   if(f[36] <= 0.11433240)
   {
      if(f[18] <= -0.19347131)
      {
         if(f[12] <= 27.81318897)
         {
            return -0.00593596;
         }
         else
         {
            return 0.00001637;
         }
      }
      else
      {
         if(f[31] <= -0.36769890)
         {
            return 0.00645951;
         }
         else
         {
            return 0.00080157;
         }
      }
   }
   else
   {
      if(f[11] <= 0.00000000)
      {
         if(f[37] <= -0.36243804)
         {
            if(f[14] <= -0.64704780)
            {
               return 0.00570005;
            }
            else
            {
               return -0.01234344;
            }
         }
         else
         {
            if(f[14] <= 1.04543272)
            {
               return -0.00540856;
            }
            else
            {
               return 0.00495304;
            }
         }
      }
      else
      {
         if(f[18] <= 0.00000000)
         {
            if(f[15] <= -1.61919292)
            {
               return -0.00548634;
            }
            else
            {
               return 0.00673370;
            }
         }
         else
         {
            if(f[16] <= -7.42369587)
            {
               return 0.01650039;
            }
            else
            {
               return -0.00350912;
            }
         }
      }
   }
}

double AQ_M2_Tree_10(const double &f[])
{
   if(f[36] <= 0.20710059)
   {
      if(f[13] <= 2.30209863)
      {
         if(f[38] <= 0.78661891)
         {
            if(f[24] <= 0.37001437)
            {
               return -0.00983276;
            }
            else
            {
               return -0.00051492;
            }
         }
         else
         {
            if(f[18] <= 0.16050189)
            {
               return 0.00083407;
            }
            else
            {
               return 0.00854910;
            }
         }
      }
      else
      {
         if(f[36] <= 0.13592233)
         {
            return 0.02024640;
         }
         else
         {
            return 0.00004876;
         }
      }
   }
   else
   {
      if(f[15] <= 2.09914508)
      {
         if(f[31] <= 0.18735365)
         {
            return -0.00081128;
         }
         else
         {
            if(f[18] <= 0.21640716)
            {
               return -0.01444446;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[24] <= 0.74889687)
         {
            return -0.01108484;
         }
         else
         {
            if(f[10] <= -0.96319458)
            {
               return -0.00739284;
            }
            else
            {
               return 0.00927891;
            }
         }
      }
   }
}

double AQ_M2_Tree_11(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[24] <= 0.45248102)
      {
         if(f[15] <= 1.11155491)
         {
            if(f[18] <= -0.01388729)
            {
               return 0.00827865;
            }
            else
            {
               return -0.00689382;
            }
         }
         else
         {
            return -0.02002220;
         }
      }
      else
      {
         if(f[38] <= 0.66746801)
         {
            if(f[23] <= 1.21125859)
            {
               return -0.00323837;
            }
            else
            {
               return 0.00076562;
            }
         }
         else
         {
            if(f[18] <= 0.17377155)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00939349;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.14826558)
      {
         if(f[38] <= -0.98658463)
         {
            return 0.00753732;
         }
         else
         {
            return 0.00005341;
         }
      }
      else
      {
         if(f[18] <= -0.41604672)
         {
            return -0.00968602;
         }
         else
         {
            if(f[37] <= 0.69930992)
            {
               return 0.00988738;
            }
            else
            {
               return 0.00132672;
            }
         }
      }
   }
}

double AQ_M2_Tree_12(const double &f[])
{
   if(f[36] <= 0.03685625)
   {
      if(f[10] <= 0.24638212)
      {
         if(f[14] <= -0.85304939)
         {
            if(f[6] <= 54.65709963)
            {
               return -0.00976913;
            }
            else
            {
               return 0.00866604;
            }
         }
         else
         {
            if(f[33] <= 0.86270121)
            {
               return 0.00561372;
            }
            else
            {
               return -0.00014163;
            }
         }
      }
      else
      {
         if(f[34] <= 2.72426304)
         {
            if(f[7] <= 2.02492933)
            {
               return 0.00458134;
            }
            else
            {
               return -0.00772780;
            }
         }
         else
         {
            return 0.01372914;
         }
      }
   }
   else
   {
      if(f[16] <= -12.83896743)
      {
         return 0.01359753;
      }
      else
      {
         if(f[7] <= -1.14824762)
         {
            if(f[6] <= 36.01368650)
            {
               return -0.00772329;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[31] <= -0.65147677)
            {
               return 0.00469624;
            }
            else
            {
               return -0.00097425;
            }
         }
      }
   }
}

double AQ_M2_Tree_13(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[31] <= 0.22978494)
      {
         if(f[13] <= -0.33346201)
         {
            return -0.00111856;
         }
         else
         {
            return 0.00257021;
         }
      }
      else
      {
         if(f[24] <= 0.45248102)
         {
            return -0.00946418;
         }
         else
         {
            if(f[7] <= -0.45343687)
            {
               return 0.00127711;
            }
            else
            {
               return -0.00230083;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.44071040)
      {
         if(f[13] <= -1.62418408)
         {
            return 0.00731034;
         }
         else
         {
            if(f[13] <= -1.36383727)
            {
               return -0.01093679;
            }
            else
            {
               return 0.00033235;
            }
         }
      }
      else
      {
         if(f[37] <= 0.69930992)
         {
            if(f[7] <= 2.12469238)
            {
               return 0.01151841;
            }
            else
            {
               return -0.00385382;
            }
         }
         else
         {
            if(f[6] <= 49.85568768)
            {
               return 0.00244248;
            }
            else
            {
               return -0.01567008;
            }
         }
      }
   }
}

double AQ_M2_Tree_14(const double &f[])
{
   if(f[36] <= 0.03718459)
   {
      if(f[17] <= -0.13410183)
      {
         if(f[6] <= 50.83409703)
         {
            if(f[8] <= -0.00000000)
            {
               return -0.00712668;
            }
            else
            {
               return 0.00159792;
            }
         }
         else
         {
            return 0.00992480;
         }
      }
      else
      {
         if(f[37] <= 0.00000000)
         {
            return 0.00212881;
         }
         else
         {
            return 0.00712470;
         }
      }
   }
   else
   {
      if(f[13] <= 1.45421147)
      {
         if(f[37] <= -0.69930992)
         {
            if(f[29] <= 0.80787917)
            {
               return -0.00010158;
            }
            else
            {
               return -0.01000821;
            }
         }
         else
         {
            if(f[22] <= 0.15357228)
            {
               return -0.00312277;
            }
            else
            {
               return 0.00017666;
            }
         }
      }
      else
      {
         if(f[30] <= 0.63399831)
         {
            if(f[32] <= 0.13228716)
            {
               return 0.00281759;
            }
            else
            {
               return -0.00901929;
            }
         }
         else
         {
            return 0.00709266;
         }
      }
   }
}

double AQ_M2_Tree_15(const double &f[])
{
   if(f[12] <= 26.77492041)
   {
      if(f[10] <= -1.42637071)
      {
         if(f[6] <= 26.80784633)
         {
            return -0.01540156;
         }
         else
         {
            if(f[23] <= 1.14002358)
            {
               return -0.00915851;
            }
            else
            {
               return 0.01376353;
            }
         }
      }
      else
      {
         if(f[12] <= 18.26772869)
         {
            if(f[20] <= 44.74068141)
            {
               return 0.00565063;
            }
            else
            {
               return -0.00996959;
            }
         }
         else
         {
            return -0.00124633;
         }
      }
   }
   else
   {
      if(f[33] <= 0.23341107)
      {
         if(f[16] <= -4.44856144)
         {
            return -0.00441522;
         }
         else
         {
            return 0.00454389;
         }
      }
      else
      {
         if(f[11] <= 0.00000000)
         {
            if(f[37] <= -0.70710678)
            {
               return -0.00571352;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[33] <= 1.02038356)
            {
               return -0.00083190;
            }
            else
            {
               return 0.00447122;
            }
         }
      }
   }
}

double AQ_M2_Tree_16(const double &f[])
{
   if(f[36] <= 0.03887323)
   {
      if(f[17] <= 0.48905060)
      {
         if(f[33] <= 0.82129299)
         {
            if(f[38] <= 0.45201865)
            {
               return 0.00175389;
            }
            else
            {
               return 0.00958031;
            }
         }
         else
         {
            if(f[11] <= -0.00000000)
            {
               return -0.00442624;
            }
            else
            {
               return 0.00158305;
            }
         }
      }
      else
      {
         return 0.00908036;
      }
   }
   else
   {
      if(f[12] <= 27.51957754)
      {
         if(f[23] <= 1.23765634)
         {
            if(f[38] <= 0.78661891)
            {
               return -0.00415944;
            }
            else
            {
               return 0.00160019;
            }
         }
         else
         {
            return 0.00225061;
         }
      }
      else
      {
         if(f[12] <= 28.07967018)
         {
            if(f[17] <= -0.11269175)
            {
               return -0.00104579;
            }
            else
            {
               return 0.01432414;
            }
         }
         else
         {
            if(f[7] <= -1.10942190)
            {
               return -0.00303624;
            }
            else
            {
               return 0.00102998;
            }
         }
      }
   }
}

double AQ_M2_Tree_17(const double &f[])
{
   if(f[34] <= 2.06979014)
   {
      if(f[16] <= -4.61737515)
      {
         if(f[15] <= -3.48804738)
         {
            return 0.00979747;
         }
         else
         {
            if(f[35] <= 1.51783043)
            {
               return -0.01264644;
            }
            else
            {
               return -0.00160244;
            }
         }
      }
      else
      {
         if(f[5] <= -0.00000000)
         {
            if(f[34] <= 0.98371954)
            {
               return 0.00083267;
            }
            else
            {
               return 0.00789451;
            }
         }
         else
         {
            return -0.00101325;
         }
      }
   }
   else
   {
      if(f[18] <= -0.43103805)
      {
         if(f[33] <= 3.31110922)
         {
            return 0.00205949;
         }
         else
         {
            return -0.01659538;
         }
      }
      else
      {
         if(f[24] <= 1.34813045)
         {
            if(f[11] <= -0.00000000)
            {
               return -0.00161765;
            }
            else
            {
               return 0.00359497;
            }
         }
         else
         {
            if(f[14] <= -0.40425705)
            {
               return 0.00078222;
            }
            else
            {
               return 0.01117612;
            }
         }
      }
   }
}

double AQ_M2_Tree_18(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[36] <= 0.09039548)
      {
         if(f[10] <= -2.19944371)
         {
            if(f[37] <= -0.79335334)
            {
               return -0.02025930;
            }
            else
            {
               return -0.00299487;
            }
         }
         else
         {
            if(f[13] <= -1.59202607)
            {
               return 0.00680974;
            }
            else
            {
               return 0.00077889;
            }
         }
      }
      else
      {
         if(f[21] <= 0.33713331)
         {
            if(f[9] <= 31.10011323)
            {
               return -0.00120628;
            }
            else
            {
               return -0.00521803;
            }
         }
         else
         {
            if(f[6] <= 32.19902898)
            {
               return -0.00066064;
            }
            else
            {
               return 0.01096906;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.02221244)
      {
         return 0.02182132;
      }
      else
      {
         if(f[10] <= 1.87678917)
         {
            if(f[13] <= 2.50439076)
            {
               return 0.01188544;
            }
            else
            {
               return -0.01370382;
            }
         }
         else
         {
            return -0.00812792;
         }
      }
   }
}

double AQ_M2_Tree_19(const double &f[])
{
   if(f[36] <= 0.02433601)
   {
      if(f[7] <= 0.67456547)
      {
         if(f[6] <= 43.62497814)
         {
            return -0.00111747;
         }
         else
         {
            return 0.00909004;
         }
      }
      else
      {
         if(f[23] <= 1.30971425)
         {
            return 0.01392002;
         }
         else
         {
            return -0.00374445;
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[36] <= 0.10796915)
         {
            if(f[12] <= 23.75405421)
            {
               return 0.00703324;
            }
            else
            {
               return 0.00156319;
            }
         }
         else
         {
            if(f[23] <= 0.70976291)
            {
               return 0.00521392;
            }
            else
            {
               return -0.00357449;
            }
         }
      }
      else
      {
         if(f[15] <= 1.56024886)
         {
            if(f[31] <= -0.65147677)
            {
               return 0.00303533;
            }
            else
            {
               return -0.00395032;
            }
         }
         else
         {
            if(f[37] <= -0.18436925)
            {
               return -0.00283684;
            }
            else
            {
               return 0.00248335;
            }
         }
      }
   }
}

double AQ_M2_Tree_20(const double &f[])
{
   if(f[13] <= 0.32190770)
   {
      if(f[36] <= 0.13725490)
      {
         if(f[38] <= -0.62592347)
         {
            if(f[7] <= 1.33111547)
            {
               return -0.00116610;
            }
            else
            {
               return -0.01132137;
            }
         }
         else
         {
            return 0.00125083;
         }
      }
      else
      {
         if(f[38] <= 0.77296446)
         {
            if(f[10] <= -2.19944371)
            {
               return 0.00608412;
            }
            else
            {
               return -0.00738962;
            }
         }
         else
         {
            if(f[13] <= -1.16249194)
            {
               return 0.01098881;
            }
            else
            {
               return -0.00300783;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01697573)
      {
         return 0.00826143;
      }
      else
      {
         if(f[10] <= 2.13447869)
         {
            if(f[9] <= 57.98754986)
            {
               return 0.00206451;
            }
            else
            {
               return -0.01544359;
            }
         }
         else
         {
            if(f[9] <= 54.06345171)
            {
               return -0.00862729;
            }
            else
            {
               return 0.00564576;
            }
         }
      }
   }
}

double AQ_M2_Tree_21(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.13725490)
      {
         return -0.00037320;
      }
      else
      {
         if(f[22] <= 0.11191336)
         {
            if(f[37] <= -0.98658463)
            {
               return 0.00947863;
            }
            else
            {
               return -0.01076287;
            }
         }
         else
         {
            if(f[38] <= 0.73727734)
            {
               return -0.00493043;
            }
            else
            {
               return 0.00366782;
            }
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[37] <= 0.27982901)
         {
            if(f[34] <= 1.06196639)
            {
               return 0.00214099;
            }
            else
            {
               return 0.01270281;
            }
         }
         else
         {
            if(f[9] <= 42.90568069)
            {
               return 0.00200023;
            }
            else
            {
               return -0.01085557;
            }
         }
      }
      else
      {
         if(f[15] <= 3.69132982)
         {
            if(f[31] <= -0.65147677)
            {
               return 0.00701287;
            }
            else
            {
               return -0.00131058;
            }
         }
         else
         {
            return 0.00716242;
         }
      }
   }
}

double AQ_M2_Tree_22(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[33] <= 0.01636671)
      {
         if(f[17] <= -0.18776625)
         {
            return -0.00425513;
         }
         else
         {
            return 0.01153965;
         }
      }
      else
      {
         if(f[19] <= 0.26178723)
         {
            if(f[20] <= 48.93862798)
            {
               return 0.00028665;
            }
            else
            {
               return -0.00451723;
            }
         }
         else
         {
            if(f[12] <= 20.89738663)
            {
               return 0.00228494;
            }
            else
            {
               return -0.00433603;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 4.80701188)
      {
         if(f[7] <= 0.73561961)
         {
            if(f[19] <= 0.53377265)
            {
               return 0.00023989;
            }
            else
            {
               return 0.01437899;
            }
         }
         else
         {
            if(f[15] <= 3.50579227)
            {
               return 0.00019137;
            }
            else
            {
               return 0.01770526;
            }
         }
      }
      else
      {
         if(f[29] <= 2.28131534)
         {
            return 0.00362697;
         }
         else
         {
            return -0.00908923;
         }
      }
   }
}

double AQ_M2_Tree_23(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[37] <= -0.98658463)
      {
         if(f[19] <= 0.20767510)
         {
            if(f[20] <= 45.78916764)
            {
               return 0.01113911;
            }
            else
            {
               return -0.00513346;
            }
         }
         else
         {
            return -0.00708541;
         }
      }
      else
      {
         if(f[38] <= 0.78661891)
         {
            if(f[12] <= 35.57336473)
            {
               return -0.00184507;
            }
            else
            {
               return 0.00071307;
            }
         }
         else
         {
            if(f[15] <= 0.46370900)
            {
               return 0.00392580;
            }
            else
            {
               return -0.00068093;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.16288578)
      {
         if(f[24] <= 0.60027617)
         {
            return -0.01431652;
         }
         else
         {
            if(f[7] <= 0.78064672)
            {
               return -0.00276049;
            }
            else
            {
               return 0.00761215;
            }
         }
      }
      else
      {
         if(f[7] <= 2.07648152)
         {
            return 0.01138461;
         }
         else
         {
            return -0.00368108;
         }
      }
   }
}

double AQ_M2_Tree_24(const double &f[])
{
   if(f[34] <= 2.49333787)
   {
      if(f[34] <= 0.04437188)
      {
         if(f[31] <= -0.87998254)
         {
            return 0.01009734;
         }
         else
         {
            if(f[27] <= 0.10769231)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00873572;
            }
         }
      }
      else
      {
         if(f[24] <= 0.45248102)
         {
            if(f[31] <= 0.38057864)
            {
               return 0.00116223;
            }
            else
            {
               return -0.01329535;
            }
         }
         else
         {
            if(f[38] <= 0.01090744)
            {
               return -0.00115831;
            }
            else
            {
               return 0.00145281;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.19944418)
      {
         if(f[18] <= -0.43103805)
         {
            return -0.01118170;
         }
         else
         {
            if(f[31] <= 0.37215341)
            {
               return 0.00402751;
            }
            else
            {
               return -0.00202164;
            }
         }
      }
      else
      {
         if(f[26] <= 0.85524930)
         {
            return 0.00341455;
         }
         else
         {
            return 0.01265899;
         }
      }
   }
}

double AQ_M2_Tree_25(const double &f[])
{
   if(f[36] <= 0.09039548)
   {
      if(f[9] <= 28.97407702)
      {
         if(f[12] <= 18.44054523)
         {
            return 0.00499991;
         }
         else
         {
            return -0.00124753;
         }
      }
      else
      {
         if(f[25] <= 0.92081271)
         {
            return 0.00352238;
         }
         else
         {
            return -0.00156840;
         }
      }
   }
   else
   {
      if(f[37] <= -0.42261826)
      {
         if(f[17] <= -0.37532020)
         {
            if(f[36] <= 0.14507772)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02066264;
            }
         }
         else
         {
            if(f[31] <= -0.60823297)
            {
               return 0.00474383;
            }
            else
            {
               return -0.00768252;
            }
         }
      }
      else
      {
         if(f[17] <= 0.31013567)
         {
            if(f[9] <= 30.59604970)
            {
               return 0.00045846;
            }
            else
            {
               return -0.00537926;
            }
         }
         else
         {
            if(f[10] <= 1.16890987)
            {
               return 0.00880583;
            }
            else
            {
               return -0.00694600;
            }
         }
      }
   }
}

double AQ_M2_Tree_26(const double &f[])
{
   if(f[13] <= 1.82018198)
   {
      if(f[12] <= 17.47626914)
      {
         if(f[7] <= 1.08979161)
         {
            if(f[13] <= -0.51835783)
            {
               return 0.01314604;
            }
            else
            {
               return 0.00344383;
            }
         }
         else
         {
            if(f[6] <= 34.13791332)
            {
               return -0.01972866;
            }
            else
            {
               return 0.00288784;
            }
         }
      }
      else
      {
         if(f[31] <= -0.36769890)
         {
            if(f[37] <= 0.98990319)
            {
               return 0.00277815;
            }
            else
            {
               return -0.00962463;
            }
         }
         else
         {
            if(f[16] <= -12.83896743)
            {
               return 0.01138028;
            }
            else
            {
               return -0.00105926;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 1.31548878)
      {
         if(f[13] <= 1.85564864)
         {
            return 0.01957844;
         }
         else
         {
            if(f[19] <= 0.43965255)
            {
               return 0.00299470;
            }
            else
            {
               return 0.02626799;
            }
         }
      }
      else
      {
         return -0.00635837;
      }
   }
}

double AQ_M2_Tree_27(const double &f[])
{
   if(f[19] <= 0.43965255)
   {
      if(f[31] <= -0.36769890)
      {
         if(f[30] <= 0.31883269)
         {
            if(f[24] <= 0.61113624)
            {
               return 0.01127086;
            }
            else
            {
               return -0.00252478;
            }
         }
         else
         {
            if(f[24] <= 0.95263853)
            {
               return 0.00233099;
            }
            else
            {
               return 0.00958684;
            }
         }
      }
      else
      {
         if(f[13] <= 0.32190770)
         {
            if(f[12] <= 56.76948102)
            {
               return -0.00229751;
            }
            else
            {
               return 0.00621577;
            }
         }
         else
         {
            if(f[13] <= 0.46752996)
            {
               return 0.00663532;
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
      if(f[38] <= -0.98990319)
      {
         return -0.00827582;
      }
      else
      {
         if(f[12] <= 28.97637642)
         {
            if(f[28] <= 2.97310495)
            {
               return -0.00007062;
            }
            else
            {
               return 0.01790762;
            }
         }
         else
         {
            return 0.01043511;
         }
      }
   }
}

double AQ_M2_Tree_28(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[38] <= 0.75894213)
      {
         if(f[24] <= 0.37001437)
         {
            return -0.01405059;
         }
         else
         {
            if(f[22] <= 0.00968405)
            {
               return 0.00952445;
            }
            else
            {
               return -0.00187243;
            }
         }
      }
      else
      {
         if(f[22] <= 0.14444444)
         {
            if(f[15] <= 0.66619671)
            {
               return -0.00000030;
            }
            else
            {
               return -0.01294136;
            }
         }
         else
         {
            return 0.00540949;
         }
      }
   }
   else
   {
      if(f[23] <= 0.76694485)
      {
         if(f[22] <= 0.29658010)
         {
            return 0.00957753;
         }
         else
         {
            return -0.00090913;
         }
      }
      else
      {
         if(f[16] <= -5.05179435)
         {
            if(f[6] <= 22.97360224)
            {
               return -0.02428423;
            }
            else
            {
               return -0.00197617;
            }
         }
         else
         {
            if(f[31] <= -0.65147677)
            {
               return 0.00888917;
            }
            else
            {
               return 0.00108257;
            }
         }
      }
   }
}

double AQ_M2_Tree_29(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[19] <= 0.38604933)
      {
         if(f[37] <= -0.99512552)
         {
            if(f[19] <= 0.21784781)
            {
               return 0.00919509;
            }
            else
            {
               return -0.00389589;
            }
         }
         else
         {
            if(f[36] <= 0.11814346)
            {
               return 0.00002730;
            }
            else
            {
               return -0.00287970;
            }
         }
      }
      else
      {
         if(f[37] <= -0.64278761)
         {
            if(f[24] <= 0.64018735)
            {
               return -0.01943095;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[9] <= 51.87441656)
            {
               return 0.00825696;
            }
            else
            {
               return -0.00832333;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.14105793)
      {
         if(f[37] <= 0.69930992)
         {
            return 0.02497288;
         }
         else
         {
            return 0.00246153;
         }
      }
      else
      {
         if(f[18] <= -0.02807022)
         {
            return 0.00553367;
         }
         else
         {
            return -0.00629385;
         }
      }
   }
}

double AQ_M2_Tree_30(const double &f[])
{
   if(f[34] <= 2.54574363)
   {
      if(f[24] <= 0.45248102)
      {
         if(f[29] <= -0.55103051)
         {
            return 0.00692687;
         }
         else
         {
            if(f[36] <= 0.12500000)
            {
               return -0.00408164;
            }
            else
            {
               return -0.01714324;
            }
         }
      }
      else
      {
         if(f[38] <= 0.03271714)
         {
            if(f[19] <= -0.01578976)
            {
               return -0.00395166;
            }
            else
            {
               return -0.00015621;
            }
         }
         else
         {
            return 0.00124486;
         }
      }
   }
   else
   {
      if(f[18] <= -0.38097992)
      {
         if(f[6] <= 32.60619382)
         {
            return 0.00116940;
         }
         else
         {
            return -0.01155640;
         }
      }
      else
      {
         if(f[7] <= 0.99524477)
         {
            if(f[7] <= -2.40254072)
            {
               return 0.01222083;
            }
            else
            {
               return 0.00073187;
            }
         }
         else
         {
            if(f[9] <= 40.50555183)
            {
               return 0.01330633;
            }
            else
            {
               return -0.00141676;
            }
         }
      }
   }
}

double AQ_M2_Tree_31(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.11433240)
      {
         if(f[20] <= 31.69914329)
         {
            return 0.00122272;
         }
         else
         {
            if(f[31] <= 0.25629291)
            {
               return 0.00044247;
            }
            else
            {
               return -0.00625906;
            }
         }
      }
      else
      {
         if(f[10] <= -2.19944371)
         {
            if(f[37] <= 0.49049438)
            {
               return -0.00052752;
            }
            else
            {
               return 0.01685650;
            }
         }
         else
         {
            if(f[38] <= 0.73727734)
            {
               return -0.00589167;
            }
            else
            {
               return 0.00081827;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.00209395)
      {
         if(f[13] <= 0.48163689)
         {
            if(f[12] <= 21.34037924)
            {
               return 0.01537873;
            }
            else
            {
               return 0.00183235;
            }
         }
         else
         {
            if(f[13] <= 0.66749599)
            {
               return -0.00651924;
            }
            else
            {
               return 0.00007593;
            }
         }
      }
      else
      {
         return 0.00451446;
      }
   }
}

double AQ_M2_Tree_32(const double &f[])
{
   if(f[36] <= 0.12100259)
   {
      if(f[36] <= 0.00981167)
      {
         return 0.00742359;
      }
      else
      {
         if(f[37] <= -0.99275060)
         {
            if(f[20] <= 41.32143089)
            {
               return 0.01057494;
            }
            else
            {
               return -0.01046416;
            }
         }
         else
         {
            if(f[31] <= 1.17828772)
            {
               return -0.00029846;
            }
            else
            {
               return 0.00253061;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 31.79701403)
      {
         if(f[25] <= 0.83101807)
         {
            if(f[17] <= -0.28674746)
            {
               return 0.00629182;
            }
            else
            {
               return -0.00276618;
            }
         }
         else
         {
            if(f[23] <= 1.25515667)
            {
               return -0.00873193;
            }
            else
            {
               return 0.00015807;
            }
         }
      }
      else
      {
         if(f[12] <= 43.24509277)
         {
            if(f[30] <= 0.53115927)
            {
               return -0.00182739;
            }
            else
            {
               return 0.00540580;
            }
         }
         else
         {
            return -0.00241923;
         }
      }
   }
}

double AQ_M2_Tree_33(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[13] <= 0.10668619)
      {
         if(f[36] <= 0.13725490)
         {
            if(f[6] <= 18.96157269)
            {
               return 0.00479773;
            }
            else
            {
               return -0.00014517;
            }
         }
         else
         {
            if(f[21] <= 0.34160095)
            {
               return -0.00423527;
            }
            else
            {
               return 0.00525490;
            }
         }
      }
      else
      {
         return -0.00616326;
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[18] <= -0.18138009)
         {
            if(f[10] <= 0.03658595)
            {
               return -0.00983129;
            }
            else
            {
               return 0.00278879;
            }
         }
         else
         {
            return 0.00590030;
         }
      }
      else
      {
         if(f[7] <= 0.82442213)
         {
            if(f[10] <= 1.25396621)
            {
               return 0.00045540;
            }
            else
            {
               return -0.00799263;
            }
         }
         else
         {
            if(f[23] <= 1.14557740)
            {
               return 0.00479203;
            }
            else
            {
               return -0.00147403;
            }
         }
      }
   }
}

double AQ_M2_Tree_34(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[36] <= 0.01993041)
      {
         if(f[16] <= -0.22706512)
         {
            if(f[6] <= 40.25949596)
            {
               return -0.00384213;
            }
            else
            {
               return 0.00774294;
            }
         }
         else
         {
            if(f[6] <= 52.89502326)
            {
               return 0.00881093;
            }
            else
            {
               return -0.00648882;
            }
         }
      }
      else
      {
         if(f[5] <= -0.00000000)
         {
            if(f[7] <= -1.14824762)
            {
               return -0.00079497;
            }
            else
            {
               return 0.00294222;
            }
         }
         else
         {
            if(f[31] <= -0.65147677)
            {
               return 0.00370803;
            }
            else
            {
               return -0.00169607;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 21.80348150)
      {
         return -0.01009396;
      }
      else
      {
         if(f[13] <= -0.23905480)
         {
            return -0.00792435;
         }
         else
         {
            if(f[23] <= 0.88074203)
            {
               return 0.00823206;
            }
            else
            {
               return -0.00493642;
            }
         }
      }
   }
}

double AQ_M2_Tree_35(const double &f[])
{
   if(f[36] <= 0.02433601)
   {
      if(f[16] <= 1.97798172)
      {
         if(f[23] <= 1.05316305)
         {
            return -0.00339431;
         }
         else
         {
            return 0.00419529;
         }
      }
      else
      {
         if(f[23] <= 1.32775727)
         {
            return 0.01039481;
         }
         else
         {
            if(f[34] <= 1.96382108)
            {
               return -0.01563578;
            }
            else
            {
               return 0.00715771;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.20155778)
      {
         if(f[13] <= -1.58007714)
         {
            if(f[10] <= -1.94090098)
            {
               return 0.01256275;
            }
            else
            {
               return 0.00027333;
            }
         }
         else
         {
            if(f[24] <= 1.07971604)
            {
               return -0.00530347;
            }
            else
            {
               return -0.00021014;
            }
         }
      }
      else
      {
         if(f[11] <= -0.00000000)
         {
            if(f[10] <= -1.38223714)
            {
               return -0.00281970;
            }
            else
            {
               return 0.01014287;
            }
         }
         else
         {
            return 0.00010143;
         }
      }
   }
}

double AQ_M2_Tree_36(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[13] <= 0.10668619)
      {
         if(f[12] <= 54.97707095)
         {
            if(f[12] <= 48.34517201)
            {
               return -0.00031225;
            }
            else
            {
               return -0.00825936;
            }
         }
         else
         {
            if(f[16] <= 1.49543300)
            {
               return 0.01203156;
            }
            else
            {
               return -0.00844469;
            }
         }
      }
      else
      {
         if(f[34] <= 0.13611255)
         {
            return -0.01716608;
         }
         else
         {
            if(f[9] <= 24.48804599)
            {
               return 0.00223029;
            }
            else
            {
               return -0.00855952;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.48163689)
      {
         if(f[22] <= 0.47721358)
         {
            return 0.00814907;
         }
         else
         {
            return -0.00640595;
         }
      }
      else
      {
         if(f[12] <= 26.73400200)
         {
            if(f[9] <= 28.83642734)
            {
               return 0.00120264;
            }
            else
            {
               return -0.00743404;
            }
         }
         else
         {
            return 0.00245546;
         }
      }
   }
}

double AQ_M2_Tree_37(const double &f[])
{
   if(f[34] <= 2.49333787)
   {
      if(f[33] <= 0.23341107)
      {
         if(f[24] <= 0.45248102)
         {
            return -0.00644301;
         }
         else
         {
            return 0.00239355;
         }
      }
      else
      {
         if(f[34] <= 0.04437188)
         {
            if(f[10] <= 0.46318072)
            {
               return -0.00265577;
            }
            else
            {
               return -0.01468528;
            }
         }
         else
         {
            if(f[13] <= -2.20184051)
            {
               return -0.01161919;
            }
            else
            {
               return -0.00107154;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.44071040)
      {
         if(f[13] <= -1.62418408)
         {
            return 0.00844456;
         }
         else
         {
            if(f[31] <= 1.75434002)
            {
               return -0.00194013;
            }
            else
            {
               return 0.00892958;
            }
         }
      }
      else
      {
         if(f[7] <= 2.12469238)
         {
            if(f[18] <= -0.43103805)
            {
               return -0.00343517;
            }
            else
            {
               return 0.00839959;
            }
         }
         else
         {
            return -0.00631734;
         }
      }
   }
}

double AQ_M2_Tree_38(const double &f[])
{
   if(f[13] <= -0.20155778)
   {
      if(f[24] <= 1.10522054)
      {
         if(f[13] <= -1.17608864)
         {
            return -0.00085907;
         }
         else
         {
            if(f[36] <= 0.03020904)
            {
               return 0.00150041;
            }
            else
            {
               return -0.00716184;
            }
         }
      }
      else
      {
         if(f[6] <= 15.24531933)
         {
            return -0.01102036;
         }
         else
         {
            if(f[6] <= 26.17609874)
            {
               return 0.00400695;
            }
            else
            {
               return -0.00121493;
            }
         }
      }
   }
   else
   {
      if(f[18] <= -0.17787182)
      {
         if(f[37] <= -0.54643492)
         {
            return 0.00445143;
         }
         else
         {
            if(f[36] <= 0.21265823)
            {
               return -0.00427457;
            }
            else
            {
               return -0.01980836;
            }
         }
      }
      else
      {
         if(f[31] <= 0.36346778)
         {
            return 0.00365635;
         }
         else
         {
            if(f[15] <= 3.69132982)
            {
               return -0.00119988;
            }
            else
            {
               return 0.00775572;
            }
         }
      }
   }
}

double AQ_M2_Tree_39(const double &f[])
{
   if(f[13] <= -0.21613106)
   {
      if(f[38] <= 0.73727734)
      {
         if(f[10] <= -1.39972553)
         {
            if(f[6] <= 45.67254595)
            {
               return -0.00115092;
            }
            else
            {
               return 0.01189481;
            }
         }
         else
         {
            if(f[36] <= 0.11301715)
            {
               return -0.00222830;
            }
            else
            {
               return -0.00831942;
            }
         }
      }
      else
      {
         if(f[13] <= -1.17608864)
         {
            return 0.00781734;
         }
         else
         {
            if(f[13] <= -0.98265255)
            {
               return -0.00878813;
            }
            else
            {
               return 0.00250165;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.19128462)
      {
         if(f[37] <= -0.15212339)
         {
            return -0.00171025;
         }
         else
         {
            if(f[15] <= -1.07593300)
            {
               return -0.00374098;
            }
            else
            {
               return 0.00268851;
            }
         }
      }
      else
      {
         if(f[18] <= -0.48041403)
         {
            return -0.00727770;
         }
         else
         {
            return 0.00491614;
         }
      }
   }
}

double AQ_M2_Tree_40(const double &f[])
{
   if(f[38] <= 0.95688340)
   {
      if(f[13] <= 1.81038234)
      {
         if(f[34] <= 3.22008240)
         {
            if(f[33] <= 0.22493399)
            {
               return 0.00117266;
            }
            else
            {
               return -0.00185466;
            }
         }
         else
         {
            if(f[13] <= -0.22495029)
            {
               return -0.00118756;
            }
            else
            {
               return 0.00400939;
            }
         }
      }
      else
      {
         if(f[4] <= 2.50000000)
         {
            return 0.00889029;
         }
         else
         {
            return 0.00018505;
         }
      }
   }
   else
   {
      if(f[13] <= -1.12125791)
      {
         if(f[6] <= 20.39558385)
         {
            return 0.02199589;
         }
         else
         {
            return 0.00637119;
         }
      }
      else
      {
         if(f[30] <= 0.86300732)
         {
            if(f[31] <= -0.28661709)
            {
               return 0.00624840;
            }
            else
            {
               return -0.00381189;
            }
         }
         else
         {
            if(f[6] <= 24.14807333)
            {
               return 0.01545207;
            }
            else
            {
               return 0.00161711;
            }
         }
      }
   }
}

double AQ_M2_Tree_41(const double &f[])
{
   if(f[36] <= 0.01885992)
   {
      if(f[16] <= -0.22706512)
      {
         if(f[6] <= 40.01108332)
         {
            if(f[15] <= -0.71572091)
            {
               return -0.00971738;
            }
            else
            {
               return 0.00173076;
            }
         }
         else
         {
            if(f[22] <= 0.32647456)
            {
               return 0.01600686;
            }
            else
            {
               return -0.00154517;
            }
         }
      }
      else
      {
         return 0.00864803;
      }
   }
   else
   {
      if(f[36] <= 0.21265823)
      {
         if(f[16] <= -0.27546651)
         {
            if(f[17] <= -0.90182338)
            {
               return -0.01129027;
            }
            else
            {
               return 0.00189687;
            }
         }
         else
         {
            if(f[37] <= -0.18436925)
            {
               return -0.00274797;
            }
            else
            {
               return 0.00054149;
            }
         }
      }
      else
      {
         if(f[23] <= 0.87601309)
         {
            return 0.00000000;
         }
         else
         {
            if(f[16] <= -0.04478487)
            {
               return -0.01444826;
            }
            else
            {
               return -0.00232696;
            }
         }
      }
   }
}

double AQ_M2_Tree_42(const double &f[])
{
   if(f[36] <= 0.20864382)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[24] <= 0.37001437)
         {
            if(f[21] <= -0.12617113)
            {
               return 0.00760580;
            }
            else
            {
               return -0.01242263;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[18] <= 0.09391673)
         {
            if(f[15] <= 0.68520813)
            {
               return 0.00327034;
            }
            else
            {
               return -0.00396098;
            }
         }
         else
         {
            if(f[6] <= 51.85033893)
            {
               return 0.00793786;
            }
            else
            {
               return -0.00864025;
            }
         }
      }
   }
   else
   {
      if(f[21] <= 0.09594633)
      {
         if(f[18] <= 0.24537829)
         {
            return -0.00830762;
         }
         else
         {
            return 0.00767241;
         }
      }
      else
      {
         if(f[6] <= 20.71390477)
         {
            return -0.00831717;
         }
         else
         {
            if(f[18] <= 0.29157792)
            {
               return 0.00633482;
            }
            else
            {
               return -0.00581665;
            }
         }
      }
   }
}

double AQ_M2_Tree_43(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[30] <= 0.36320725)
      {
         if(f[28] <= 2.12541208)
         {
            return -0.00222580;
         }
         else
         {
            if(f[34] <= 4.71279496)
            {
               return 0.00015702;
            }
            else
            {
               return 0.01015308;
            }
         }
      }
      else
      {
         if(f[34] <= 0.17004115)
         {
            return 0.00000000;
         }
         else
         {
            return 0.00851497;
         }
      }
   }
   else
   {
      if(f[36] <= 0.03020904)
      {
         if(f[10] <= 2.37265938)
         {
            if(f[32] <= -1.45024873)
            {
               return -0.00791770;
            }
            else
            {
               return 0.00243679;
            }
         }
         else
         {
            return 0.01688125;
         }
      }
      else
      {
         if(f[23] <= 1.37399552)
         {
            if(f[12] <= 17.17473128)
            {
               return 0.00470554;
            }
            else
            {
               return -0.00181145;
            }
         }
         else
         {
            if(f[30] <= 0.61663332)
            {
               return -0.00261132;
            }
            else
            {
               return 0.00785162;
            }
         }
      }
   }
}

double AQ_M2_Tree_44(const double &f[])
{
   if(f[13] <= -0.20155778)
   {
      if(f[13] <= -1.59202607)
      {
         if(f[10] <= 0.86559658)
         {
            return 0.00380694;
         }
         else
         {
            return -0.01189865;
         }
      }
      else
      {
         if(f[24] <= 1.07971604)
         {
            if(f[38] <= -0.83743053)
            {
               return -0.01096199;
            }
            else
            {
               return -0.00266483;
            }
         }
         else
         {
            if(f[20] <= 31.56437237)
            {
               return 0.00256481;
            }
            else
            {
               return -0.00317097;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.04800660)
      {
         if(f[23] <= 0.75273779)
         {
            return -0.00851100;
         }
         else
         {
            if(f[38] <= 0.51877326)
            {
               return 0.01187157;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[13] <= 0.28734700)
         {
            return -0.00275907;
         }
         else
         {
            if(f[23] <= 0.76694485)
            {
               return 0.00513035;
            }
            else
            {
               return 0.00074044;
            }
         }
      }
   }
}

double AQ_M2_Tree_45(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[26] <= 1.10185966)
      {
         if(f[10] <= 0.95453693)
         {
            if(f[13] <= 1.81038234)
            {
               return 0.00001471;
            }
            else
            {
               return 0.01207996;
            }
         }
         else
         {
            if(f[13] <= -0.41019834)
            {
               return -0.01214748;
            }
            else
            {
               return -0.00096297;
            }
         }
      }
      else
      {
         if(f[18] <= -0.22591606)
         {
            if(f[14] <= -0.43814602)
            {
               return 0.00637480;
            }
            else
            {
               return -0.01447847;
            }
         }
         else
         {
            if(f[12] <= 40.08740240)
            {
               return 0.00508017;
            }
            else
            {
               return -0.00136814;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 37.20583311)
      {
         if(f[28] <= 2.49993118)
         {
            if(f[12] <= 56.76948102)
            {
               return 0.01150396;
            }
            else
            {
               return -0.00077116;
            }
         }
         else
         {
            return -0.00786188;
         }
      }
      else
      {
         return 0.01651997;
      }
   }
}

double AQ_M2_Tree_46(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[7] <= -2.61484297)
      {
         if(f[15] <= 0.44340958)
         {
            if(f[24] <= 0.70971197)
            {
               return 0.02465629;
            }
            else
            {
               return 0.00522519;
            }
         }
         else
         {
            if(f[28] <= 2.71617861)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01449605;
            }
         }
      }
      else
      {
         if(f[7] <= -1.14824762)
         {
            if(f[13] <= -1.99137938)
            {
               return -0.01435608;
            }
            else
            {
               return -0.00263655;
            }
         }
         else
         {
            if(f[7] <= -0.30677163)
            {
               return 0.00230015;
            }
            else
            {
               return -0.00109095;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.26932403)
      {
         if(f[9] <= 31.37203247)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02242378;
         }
      }
      else
      {
         if(f[23] <= 1.25039634)
         {
            return 0.00136192;
         }
         else
         {
            return -0.01338020;
         }
      }
   }
}

double AQ_M2_Tree_47(const double &f[])
{
   if(f[13] <= -0.20155778)
   {
      if(f[24] <= 1.10522054)
      {
         if(f[13] <= -1.14880048)
         {
            if(f[38] <= -0.83146961)
            {
               return -0.00686268;
            }
            else
            {
               return 0.00071759;
            }
         }
         else
         {
            if(f[23] <= 0.90887376)
            {
               return -0.00995745;
            }
            else
            {
               return -0.00236104;
            }
         }
      }
      else
      {
         if(f[23] <= 1.52110865)
         {
            return 0.00016713;
         }
         else
         {
            return 0.01307256;
         }
      }
   }
   else
   {
      if(f[13] <= -0.04800660)
      {
         if(f[12] <= 25.93027656)
         {
            if(f[17] <= -0.12959156)
            {
               return 0.01016814;
            }
            else
            {
               return -0.00943419;
            }
         }
         else
         {
            if(f[32] <= 0.36496860)
            {
               return 0.00296299;
            }
            else
            {
               return 0.01954180;
            }
         }
      }
      else
      {
         if(f[13] <= 0.28734700)
         {
            return -0.00215145;
         }
         else
         {
            return 0.00149209;
         }
      }
   }
}

double AQ_M2_Tree_48(const double &f[])
{
   if(f[31] <= 0.01571325)
   {
      if(f[12] <= 40.56370114)
      {
         if(f[26] <= 0.91370212)
         {
            if(f[28] <= 2.20000000)
            {
               return -0.00134825;
            }
            else
            {
               return 0.00243621;
            }
         }
         else
         {
            if(f[13] <= -0.49722983)
            {
               return 0.00177498;
            }
            else
            {
               return -0.00999846;
            }
         }
      }
      else
      {
         return 0.00480744;
      }
   }
   else
   {
      if(f[24] <= 0.38258755)
      {
         if(f[22] <= 0.12577678)
         {
            return -0.01856122;
         }
         else
         {
            if(f[21] <= 0.09853529)
            {
               return 0.00536797;
            }
            else
            {
               return -0.00967880;
            }
         }
      }
      else
      {
         if(f[7] <= 1.89197920)
         {
            if(f[36] <= 0.03580631)
            {
               return 0.00269774;
            }
            else
            {
               return -0.00098011;
            }
         }
         else
         {
            if(f[10] <= 0.12676596)
            {
               return -0.01894647;
            }
            else
            {
               return -0.00373581;
            }
         }
      }
   }
}

double AQ_M2_Tree_49(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[36] <= 0.00914598)
      {
         return 0.00768401;
      }
      else
      {
         if(f[13] <= 1.70579004)
         {
            if(f[37] <= 0.01090744)
            {
               return -0.00141309;
            }
            else
            {
               return 0.00065370;
            }
         }
         else
         {
            if(f[5] <= 0.00000000)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01690864;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.97254732)
      {
         if(f[12] <= 54.97707095)
         {
            if(f[38] <= 0.75894213)
            {
               return 0.01478209;
            }
            else
            {
               return -0.00064203;
            }
         }
         else
         {
            if(f[9] <= 23.45418960)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02107679;
            }
         }
      }
      else
      {
         if(f[36] <= 0.02267923)
         {
            return 0.01241907;
         }
         else
         {
            if(f[29] <= -0.24485677)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01890398;
            }
         }
      }
   }
}

double AQ_M2_Tree_50(const double &f[])
{
   if(f[37] <= 0.01090744)
   {
      if(f[18] <= 0.11979375)
      {
         if(f[16] <= 0.27142433)
         {
            if(f[9] <= 24.01963362)
            {
               return 0.00793329;
            }
            else
            {
               return 0.00044478;
            }
         }
         else
         {
            if(f[36] <= 0.03685625)
            {
               return 0.00472249;
            }
            else
            {
               return -0.00364445;
            }
         }
      }
      else
      {
         if(f[15] <= -4.42538525)
         {
            return 0.02226713;
         }
         else
         {
            return -0.00437248;
         }
      }
   }
   else
   {
      if(f[19] <= -0.08077889)
      {
         if(f[9] <= 52.32273087)
         {
            return -0.00328593;
         }
         else
         {
            return 0.00950525;
         }
      }
      else
      {
         if(f[33] <= 3.52016657)
         {
            if(f[30] <= 0.85281449)
            {
               return 0.00218090;
            }
            else
            {
               return 0.00711107;
            }
         }
         else
         {
            if(f[19] <= 0.39263645)
            {
               return -0.00400307;
            }
            else
            {
               return 0.00824124;
            }
         }
      }
   }
}

double AQ_M2_Tree_51(const double &f[])
{
   if(f[36] <= 0.09589041)
   {
      if(f[33] <= 1.71575532)
      {
         if(f[38] <= -0.46174861)
         {
            if(f[11] <= 0.00000000)
            {
               return 0.00230609;
            }
            else
            {
               return -0.00393695;
            }
         }
         else
         {
            if(f[12] <= 41.45052807)
            {
               return 0.00240218;
            }
            else
            {
               return 0.01025982;
            }
         }
      }
      else
      {
         if(f[10] <= 0.19944418)
         {
            return -0.00329471;
         }
         else
         {
            if(f[34] <= 1.25630095)
            {
               return -0.00448465;
            }
            else
            {
               return 0.00502090;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 20.03022446)
      {
         if(f[16] <= -3.55481000)
         {
            if(f[9] <= 28.54397779)
            {
               return 0.00613359;
            }
            else
            {
               return -0.01965179;
            }
         }
         else
         {
            if(f[32] <= 0.16056781)
            {
               return 0.00309890;
            }
            else
            {
               return -0.00660120;
            }
         }
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_M2_Tree_52(const double &f[])
{
   if(f[12] <= 17.47626914)
   {
      if(f[17] <= -0.41304505)
      {
         if(f[0] <= 0.72250000)
         {
            return 0.00426741;
         }
         else
         {
            return -0.01950193;
         }
      }
      else
      {
         if(f[16] <= -2.46787399)
         {
            return 0.01793694;
         }
         else
         {
            return 0.00511406;
         }
      }
   }
   else
   {
      if(f[12] <= 27.57211071)
      {
         if(f[10] <= -0.98097457)
         {
            if(f[15] <= -2.04894783)
            {
               return 0.00784694;
            }
            else
            {
               return -0.00842247;
            }
         }
         else
         {
            if(f[36] <= 0.18641811)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00621115;
            }
         }
      }
      else
      {
         if(f[15] <= 1.97778728)
         {
            if(f[10] <= -1.18596521)
            {
               return 0.00285323;
            }
            else
            {
               return -0.00106087;
            }
         }
         else
         {
            if(f[24] <= 0.72261885)
            {
               return -0.00427297;
            }
            else
            {
               return 0.00508802;
            }
         }
      }
   }
}

double AQ_M2_Tree_53(const double &f[])
{
   if(f[36] <= 0.03580631)
   {
      if(f[15] <= 3.56262790)
      {
         if(f[32] <= -0.82038214)
         {
            if(f[6] <= 52.39213020)
            {
               return -0.00448744;
            }
            else
            {
               return 0.01050582;
            }
         }
         else
         {
            return 0.00202085;
         }
      }
      else
      {
         return 0.01252006;
      }
   }
   else
   {
      if(f[16] <= 0.79928631)
      {
         if(f[10] <= -0.40841314)
         {
            if(f[36] <= 0.10796915)
            {
               return 0.00175391;
            }
            else
            {
               return -0.00491493;
            }
         }
         else
         {
            if(f[12] <= 52.55556897)
            {
               return 0.00177472;
            }
            else
            {
               return 0.01175087;
            }
         }
      }
      else
      {
         if(f[37] <= -0.18436925)
         {
            if(f[36] <= 0.14249364)
            {
               return -0.00288999;
            }
            else
            {
               return -0.00967754;
            }
         }
         else
         {
            if(f[12] <= 27.51957754)
            {
               return -0.00325794;
            }
            else
            {
               return 0.00188028;
            }
         }
      }
   }
}

double AQ_M2_Tree_54(const double &f[])
{
   if(f[36] <= 0.20864382)
   {
      if(f[33] <= 0.23341107)
      {
         if(f[17] <= 0.14494292)
         {
            if(f[10] <= -1.24300663)
            {
               return 0.00627863;
            }
            else
            {
               return -0.00010938;
            }
         }
         else
         {
            if(f[37] <= -0.20576497)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00928694;
            }
         }
      }
      else
      {
         if(f[38] <= 0.78661891)
         {
            if(f[23] <= 0.96370750)
            {
               return -0.00226327;
            }
            else
            {
               return 0.00042857;
            }
         }
         else
         {
            if(f[33] <= 2.64508725)
            {
               return 0.00410571;
            }
            else
            {
               return -0.00123749;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 0.67534317)
      {
         if(f[15] <= -0.25392229)
         {
            return 0.01521159;
         }
         else
         {
            return -0.00764408;
         }
      }
      else
      {
         if(f[21] <= 0.09594633)
         {
            return -0.00888578;
         }
         else
         {
            return -0.00064324;
         }
      }
   }
}

double AQ_M2_Tree_55(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[22] <= 0.62405267)
      {
         if(f[37] <= 0.96863395)
         {
            if(f[12] <= 32.52874530)
            {
               return 0.00204239;
            }
            else
            {
               return 0.00724247;
            }
         }
         else
         {
            if(f[17] <= -0.19670652)
            {
               return -0.01413791;
            }
            else
            {
               return 0.00608191;
            }
         }
      }
      else
      {
         if(f[15] <= -4.06450357)
         {
            return -0.01415953;
         }
         else
         {
            return 0.00038605;
         }
      }
   }
   else
   {
      if(f[16] <= -12.83896743)
      {
         if(f[17] <= -0.45348420)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01858676;
         }
      }
      else
      {
         if(f[12] <= 17.17473128)
         {
            if(f[7] <= 1.10658217)
            {
               return 0.00777495;
            }
            else
            {
               return -0.00936662;
            }
         }
         else
         {
            if(f[12] <= 27.51957754)
            {
               return -0.00270287;
            }
            else
            {
               return 0.00019240;
            }
         }
      }
   }
}

double AQ_M2_Tree_56(const double &f[])
{
   if(f[38] <= 0.78661891)
   {
      if(f[24] <= 0.37001437)
      {
         if(f[19] <= -0.24518499)
         {
            return 0.00812268;
         }
         else
         {
            return -0.01146632;
         }
      }
      else
      {
         if(f[13] <= 1.81038234)
         {
            return -0.00056410;
         }
         else
         {
            if(f[10] <= 1.93744986)
            {
               return 0.00864415;
            }
            else
            {
               return -0.00341859;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -1.17608864)
      {
         if(f[6] <= 40.25949596)
         {
            return 0.01065156;
         }
         else
         {
            if(f[13] <= -1.65872600)
            {
               return -0.01822752;
            }
            else
            {
               return 0.00534241;
            }
         }
      }
      else
      {
         if(f[10] <= -0.29838517)
         {
            if(f[36] <= 0.13972056)
            {
               return 0.00018291;
            }
            else
            {
               return -0.01084061;
            }
         }
         else
         {
            if(f[9] <= 23.68372234)
            {
               return 0.00720221;
            }
            else
            {
               return 0.00045184;
            }
         }
      }
   }
}

double AQ_M2_Tree_57(const double &f[])
{
   if(f[23] <= 1.52110865)
   {
      if(f[17] <= -0.90182338)
      {
         if(f[10] <= -0.27097960)
         {
            return -0.01820646;
         }
         else
         {
            return 0.00106237;
         }
      }
      else
      {
         if(f[19] <= -0.29062110)
         {
            if(f[18] <= -0.14520639)
            {
               return 0.00036435;
            }
            else
            {
               return 0.00985093;
            }
         }
         else
         {
            if(f[24] <= 0.45248102)
            {
               return -0.00448563;
            }
            else
            {
               return 0.00006740;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.66548047)
      {
         if(f[26] <= 0.15512465)
         {
            return -0.01380059;
         }
         else
         {
            if(f[36] <= 0.08651766)
            {
               return 0.00972211;
            }
            else
            {
               return -0.00415498;
            }
         }
      }
      else
      {
         if(f[16] <= 5.63308549)
         {
            if(f[38] <= -0.89194179)
            {
               return -0.00325495;
            }
            else
            {
               return 0.01710027;
            }
         }
         else
         {
            return -0.00235258;
         }
      }
   }
}

double AQ_M2_Tree_58(const double &f[])
{
   if(f[33] <= 0.02166589)
   {
      if(f[34] <= 0.25393232)
      {
         return 0.01173133;
      }
      else
      {
         if(f[23] <= 1.09962925)
         {
            if(f[26] <= 0.30209219)
            {
               return 0.01548212;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00385034;
         }
      }
   }
   else
   {
      if(f[36] <= 0.00981167)
      {
         if(f[9] <= 39.43227988)
         {
            if(f[29] <= 0.19804246)
            {
               return 0.00876586;
            }
            else
            {
               return -0.00714960;
            }
         }
         else
         {
            if(f[18] <= -0.23062276)
            {
               return -0.00025912;
            }
            else
            {
               return 0.01547776;
            }
         }
      }
      else
      {
         if(f[38] <= -0.83146961)
         {
            if(f[18] <= 0.32186671)
            {
               return -0.00092457;
            }
            else
            {
               return -0.00786103;
            }
         }
         else
         {
            if(f[18] <= -0.18519412)
            {
               return -0.00185202;
            }
            else
            {
               return 0.00108951;
            }
         }
      }
   }
}

double AQ_M2_Tree_59(const double &f[])
{
   if(f[34] <= 2.28114963)
   {
      if(f[37] <= -0.97381904)
      {
         if(f[17] <= 0.28255348)
         {
            if(f[34] <= 0.09306783)
            {
               return -0.00339300;
            }
            else
            {
               return 0.01050747;
            }
         }
         else
         {
            return -0.00354029;
         }
      }
      else
      {
         if(f[13] <= 2.30209863)
         {
            if(f[37] <= 0.00000000)
            {
               return -0.00223927;
            }
            else
            {
               return 0.00029625;
            }
         }
         else
         {
            if(f[37] <= 0.21643961)
            {
               return 0.01880968;
            }
            else
            {
               return -0.00107978;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.19944418)
      {
         return 0.00071764;
      }
      else
      {
         if(f[31] <= 1.47515306)
         {
            if(f[6] <= 25.65041500)
            {
               return 0.01183515;
            }
            else
            {
               return 0.00113138;
            }
         }
         else
         {
            if(f[30] <= 0.54497191)
            {
               return -0.00528413;
            }
            else
            {
               return 0.01677197;
            }
         }
      }
   }
}

double AQ_M2_Tree_60(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[7] <= -0.24885771)
      {
         if(f[12] <= 19.92660539)
         {
            if(f[17] <= -0.57214763)
            {
               return -0.00653958;
            }
            else
            {
               return 0.00776023;
            }
         }
         else
         {
            if(f[12] <= 32.38583613)
            {
               return -0.00157148;
            }
            else
            {
               return 0.00283600;
            }
         }
      }
      else
      {
         if(f[31] <= -0.65147677)
         {
            return 0.00326371;
         }
         else
         {
            if(f[30] <= 0.25487816)
            {
               return -0.00621167;
            }
            else
            {
               return -0.00096655;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 55.78293469)
      {
         if(f[14] <= -0.19297727)
         {
            return 0.00000000;
         }
         else
         {
            if(f[31] <= 0.77334093)
            {
               return 0.01589975;
            }
            else
            {
               return 0.00298594;
            }
         }
      }
      else
      {
         if(f[14] <= 0.08669099)
         {
            return 0.00529354;
         }
         else
         {
            return -0.01117976;
         }
      }
   }
}

double AQ_M2_Tree_61(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[7] <= 2.26308302)
      {
         if(f[36] <= 0.10421836)
         {
            if(f[10] <= -2.19944371)
            {
               return -0.00994762;
            }
            else
            {
               return 0.00103767;
            }
         }
         else
         {
            if(f[7] <= -1.22431130)
            {
               return -0.00647655;
            }
            else
            {
               return -0.00044474;
            }
         }
      }
      else
      {
         if(f[23] <= 1.01866760)
         {
            if(f[37] <= 0.47136869)
            {
               return 0.00680055;
            }
            else
            {
               return -0.00840650;
            }
         }
         else
         {
            if(f[21] <= 0.35636591)
            {
               return -0.01669009;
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
      if(f[10] <= 0.48764402)
      {
         if(f[24] <= 1.13245031)
         {
            return -0.01101348;
         }
         else
         {
            return 0.00546525;
         }
      }
      else
      {
         if(f[23] <= 1.21589833)
         {
            return 0.01887154;
         }
         else
         {
            return -0.00326516;
         }
      }
   }
}

double AQ_M2_Tree_62(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[17] <= -0.90182338)
      {
         if(f[30] <= 0.14942691)
         {
            if(f[24] <= 0.86643986)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01878132;
            }
         }
         else
         {
            return 0.00461755;
         }
      }
      else
      {
         if(f[34] <= 2.23356320)
         {
            if(f[15] <= -3.48804738)
            {
               return 0.01040084;
            }
            else
            {
               return -0.00073048;
            }
         }
         else
         {
            if(f[9] <= 31.10011323)
            {
               return 0.00450914;
            }
            else
            {
               return -0.00024986;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.69328938)
      {
         return -0.00940697;
      }
      else
      {
         if(f[25] <= 0.90660824)
         {
            if(f[35] <= 1.67515688)
            {
               return 0.00391665;
            }
            else
            {
               return 0.02695032;
            }
         }
         else
         {
            if(f[12] <= 56.76948102)
            {
               return 0.00850451;
            }
            else
            {
               return -0.00736200;
            }
         }
      }
   }
}

double AQ_M2_Tree_63(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[13] <= 0.10668619)
      {
         if(f[33] <= 0.12779169)
         {
            return 0.00267369;
         }
         else
         {
            if(f[31] <= 1.93866308)
            {
               return -0.00169585;
            }
            else
            {
               return 0.00414980;
            }
         }
      }
      else
      {
         if(f[23] <= 0.70579781)
         {
            return 0.00519704;
         }
         else
         {
            if(f[9] <= 24.30984529)
            {
               return -0.00056986;
            }
            else
            {
               return -0.01087348;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 0.78022541)
      {
         if(f[22] <= 0.29658010)
         {
            return 0.00914474;
         }
         else
         {
            if(f[13] <= 0.83982571)
            {
               return 0.00760110;
            }
            else
            {
               return -0.00447965;
            }
         }
      }
      else
      {
         if(f[22] <= 0.03188406)
         {
            return -0.00633885;
         }
         else
         {
            if(f[9] <= 16.25695038)
            {
               return -0.00729412;
            }
            else
            {
               return 0.00169941;
            }
         }
      }
   }
}

double AQ_M2_Tree_64(const double &f[])
{
   if(f[13] <= -0.20155778)
   {
      if(f[23] <= 1.52110865)
      {
         if(f[13] <= -1.14880048)
         {
            if(f[10] <= -0.09638990)
            {
               return 0.00121951;
            }
            else
            {
               return -0.00391797;
            }
         }
         else
         {
            if(f[32] <= 0.96456042)
            {
               return -0.00503222;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[9] <= 32.29546873)
         {
            return 0.01163032;
         }
         else
         {
            return -0.00126125;
         }
      }
   }
   else
   {
      if(f[34] <= 2.72426304)
      {
         if(f[22] <= 0.03330187)
         {
            return -0.00516954;
         }
         else
         {
            if(f[10] <= -2.48794930)
            {
               return -0.01664042;
            }
            else
            {
               return 0.00097586;
            }
         }
      }
      else
      {
         if(f[18] <= -0.50195345)
         {
            return -0.00942143;
         }
         else
         {
            if(f[24] <= 0.72261885)
            {
               return -0.00044278;
            }
            else
            {
               return 0.00672311;
            }
         }
      }
   }
}

double AQ_M2_Tree_65(const double &f[])
{
   if(f[37] <= -0.99512552)
   {
      if(f[19] <= 0.21252740)
      {
         if(f[9] <= 20.76842991)
         {
            if(f[0] <= 0.71250000)
            {
               return -0.01118815;
            }
            else
            {
               return 0.00605696;
            }
         }
         else
         {
            if(f[34] <= 0.09682519)
            {
               return -0.00009562;
            }
            else
            {
               return 0.01437779;
            }
         }
      }
      else
      {
         if(f[20] <= 37.74563096)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01761313;
         }
      }
   }
   else
   {
      if(f[13] <= -2.44563177)
      {
         if(f[34] <= 0.84191284)
         {
            return -0.02096770;
         }
         else
         {
            return -0.00005453;
         }
      }
      else
      {
         if(f[13] <= -1.59202607)
         {
            if(f[6] <= 19.42158360)
            {
               return 0.01357023;
            }
            else
            {
               return 0.00156509;
            }
         }
         else
         {
            if(f[13] <= -0.28157929)
            {
               return -0.00213699;
            }
            else
            {
               return 0.00036893;
            }
         }
      }
   }
}

double AQ_M2_Tree_66(const double &f[])
{
   if(f[36] <= 0.01697573)
   {
      if(f[18] <= -0.18519412)
      {
         if(f[6] <= 44.95439968)
         {
            return -0.00718814;
         }
         else
         {
            return 0.00753533;
         }
      }
      else
      {
         if(f[31] <= 1.78128249)
         {
            return 0.00771647;
         }
         else
         {
            return -0.00349401;
         }
      }
   }
   else
   {
      if(f[7] <= -1.26496403)
      {
         if(f[7] <= -1.51284343)
         {
            if(f[12] <= 49.46073703)
            {
               return -0.00245468;
            }
            else
            {
               return 0.01020333;
            }
         }
         else
         {
            if(f[34] <= 0.95699483)
            {
               return -0.01360120;
            }
            else
            {
               return -0.00164897;
            }
         }
      }
      else
      {
         if(f[5] <= -0.00000000)
         {
            if(f[33] <= 2.01890008)
            {
               return 0.00337993;
            }
            else
            {
               return -0.00327475;
            }
         }
         else
         {
            if(f[31] <= -0.65147677)
            {
               return 0.00373198;
            }
            else
            {
               return -0.00159256;
            }
         }
      }
   }
}

double AQ_M2_Tree_67(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[22] <= 0.37230103)
      {
         if(f[37] <= -0.99512552)
         {
            return 0.00864242;
         }
         else
         {
            if(f[34] <= 0.04437188)
            {
               return -0.00496980;
            }
            else
            {
               return 0.00048719;
            }
         }
      }
      else
      {
         if(f[24] <= 1.00266913)
         {
            if(f[29] <= -0.82207171)
            {
               return 0.00400136;
            }
            else
            {
               return -0.00278995;
            }
         }
         else
         {
            if(f[38] <= 0.95688340)
            {
               return -0.00631321;
            }
            else
            {
               return 0.00311707;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.18436925)
      {
         if(f[10] <= 0.68024932)
         {
            if(f[24] <= 0.77092610)
            {
               return -0.01859476;
            }
            else
            {
               return -0.00037245;
            }
         }
         else
         {
            return 0.00716529;
         }
      }
      else
      {
         if(f[32] <= 2.67141366)
         {
            return 0.01601377;
         }
         else
         {
            return 0.00053137;
         }
      }
   }
}

double AQ_M2_Tree_68(const double &f[])
{
   if(f[7] <= -2.61484297)
   {
      if(f[15] <= -0.13585371)
      {
         if(f[9] <= 35.15762336)
         {
            return -0.00349761;
         }
         else
         {
            return 0.01698004;
         }
      }
      else
      {
         if(f[9] <= 36.81078663)
         {
            return 0.01165922;
         }
         else
         {
            return -0.01067358;
         }
      }
   }
   else
   {
      if(f[7] <= -1.24493781)
      {
         if(f[36] <= 0.12633479)
         {
            if(f[10] <= -2.19944371)
            {
               return -0.01655023;
            }
            else
            {
               return 0.00126733;
            }
         }
         else
         {
            if(f[18] <= 0.27117863)
            {
               return -0.01110254;
            }
            else
            {
               return 0.00398784;
            }
         }
      }
      else
      {
         if(f[31] <= -0.63162813)
         {
            if(f[18] <= -0.13846588)
            {
               return 0.00058026;
            }
            else
            {
               return 0.00704088;
            }
         }
         else
         {
            if(f[19] <= 0.39263645)
            {
               return -0.00024840;
            }
            else
            {
               return 0.00356798;
            }
         }
      }
   }
}

double AQ_M2_Tree_69(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[30] <= 0.36320725)
      {
         if(f[17] <= -0.90182338)
         {
            if(f[26] <= 0.13815789)
            {
               return 0.00524723;
            }
            else
            {
               return -0.01453217;
            }
         }
         else
         {
            return 0.00075716;
         }
      }
      else
      {
         return 0.00667489;
      }
   }
   else
   {
      if(f[31] <= 1.25672059)
      {
         if(f[33] <= 2.06201439)
         {
            if(f[38] <= 0.31107263)
            {
               return -0.00153292;
            }
            else
            {
               return 0.00152401;
            }
         }
         else
         {
            if(f[38] <= 0.21643961)
            {
               return -0.00082780;
            }
            else
            {
               return -0.00654617;
            }
         }
      }
      else
      {
         if(f[13] <= -1.84863421)
         {
            if(f[12] <= 54.97707095)
            {
               return -0.01598573;
            }
            else
            {
               return 0.00377268;
            }
         }
         else
         {
            if(f[36] <= 0.03718459)
            {
               return 0.00651490;
            }
            else
            {
               return 0.00127970;
            }
         }
      }
   }
}

double AQ_M2_Tree_70(const double &f[])
{
   if(f[36] <= 0.09039548)
   {
      if(f[28] <= 2.16765851)
      {
         return -0.00131699;
      }
      else
      {
         if(f[31] <= 0.36346778)
         {
            if(f[18] <= 0.31157246)
            {
               return 0.00445569;
            }
            else
            {
               return -0.00625045;
            }
         }
         else
         {
            if(f[24] <= 0.38258755)
            {
               return -0.01137564;
            }
            else
            {
               return 0.00062143;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 27.57211071)
      {
         if(f[37] <= 0.02181489)
         {
            if(f[15] <= -0.87936099)
            {
               return 0.00422662;
            }
            else
            {
               return -0.01009968;
            }
         }
         else
         {
            if(f[10] <= -0.85487096)
            {
               return -0.00778111;
            }
            else
            {
               return 0.00128921;
            }
         }
      }
      else
      {
         if(f[22] <= 0.04199169)
         {
            return -0.00680147;
         }
         else
         {
            if(f[17] <= 0.07571029)
            {
               return -0.00092883;
            }
            else
            {
               return 0.00368115;
            }
         }
      }
   }
}

double AQ_M2_Tree_71(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[4] <= 2.50000000)
      {
         if(f[0] <= 0.86650000)
         {
            if(f[13] <= -2.44563177)
            {
               return -0.01775574;
            }
            else
            {
               return 0.00113084;
            }
         }
         else
         {
            return -0.00500774;
         }
      }
      else
      {
         if(f[31] <= 0.22978494)
         {
            return -0.00009851;
         }
         else
         {
            if(f[27] <= 0.20000000)
            {
               return -0.00114050;
            }
            else
            {
               return -0.00568800;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.04537003)
      {
         if(f[33] <= 1.96911258)
         {
            return 0.00372339;
         }
         else
         {
            if(f[27] <= 0.10416667)
            {
               return -0.01161697;
            }
            else
            {
               return -0.00044668;
            }
         }
      }
      else
      {
         if(f[7] <= 2.12469238)
         {
            if(f[12] <= 22.55914337)
            {
               return -0.00001407;
            }
            else
            {
               return 0.00750833;
            }
         }
         else
         {
            return -0.00414298;
         }
      }
   }
}

double AQ_M2_Tree_72(const double &f[])
{
   if(f[7] <= -2.61484297)
   {
      if(f[24] <= 0.67799430)
      {
         return 0.01932435;
      }
      else
      {
         if(f[38] <= 0.14132479)
         {
            if(f[29] <= 1.60716875)
            {
               return 0.01492964;
            }
            else
            {
               return -0.00195712;
            }
         }
         else
         {
            return -0.00799528;
         }
      }
   }
   else
   {
      if(f[7] <= -1.24493781)
      {
         if(f[7] <= -1.51284343)
         {
            if(f[12] <= 44.90182988)
            {
               return -0.00249068;
            }
            else
            {
               return 0.00786441;
            }
         }
         else
         {
            if(f[13] <= 0.44071040)
            {
               return -0.01147167;
            }
            else
            {
               return 0.00151226;
            }
         }
      }
      else
      {
         if(f[7] <= -0.50414844)
         {
            if(f[33] <= 1.09658103)
            {
               return 0.00454228;
            }
            else
            {
               return -0.00067788;
            }
         }
         else
         {
            if(f[33] <= 0.17802650)
            {
               return 0.00203628;
            }
            else
            {
               return -0.00092215;
            }
         }
      }
   }
}

double AQ_M2_Tree_73(const double &f[])
{
   if(f[33] <= 0.17461879)
   {
      if(f[36] <= 0.20710059)
      {
         return 0.00240453;
      }
      else
      {
         if(f[15] <= 0.00000000)
         {
            return -0.01094400;
         }
         else
         {
            if(f[6] <= 22.67630354)
            {
               return -0.00645716;
            }
            else
            {
               return 0.00906091;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.33346201)
      {
         if(f[20] <= 20.28412952)
         {
            if(f[18] <= 0.11979375)
            {
               return -0.00245755;
            }
            else
            {
               return -0.01141699;
            }
         }
         else
         {
            if(f[20] <= 26.76857253)
            {
               return 0.00235073;
            }
            else
            {
               return -0.00302439;
            }
         }
      }
      else
      {
         if(f[36] <= 0.04874312)
         {
            if(f[7] <= 2.54675447)
            {
               return 0.00285114;
            }
            else
            {
               return -0.01204791;
            }
         }
         else
         {
            if(f[12] <= 27.57211071)
            {
               return -0.00391204;
            }
            else
            {
               return 0.00047163;
            }
         }
      }
   }
}

double AQ_M2_Tree_74(const double &f[])
{
   if(f[37] <= 0.99275060)
   {
      if(f[12] <= 17.17473128)
      {
         if(f[20] <= 43.07615288)
         {
            if(f[10] <= -1.24300663)
            {
               return -0.00595279;
            }
            else
            {
               return 0.00933861;
            }
         }
         else
         {
            return -0.00606898;
         }
      }
      else
      {
         if(f[12] <= 27.51957754)
         {
            if(f[10] <= -0.61906955)
            {
               return -0.00532024;
            }
            else
            {
               return -0.00033563;
            }
         }
         else
         {
            if(f[12] <= 28.07967018)
            {
               return 0.00777713;
            }
            else
            {
               return 0.00063348;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 3.99175502)
      {
         if(f[22] <= 0.10516857)
         {
            if(f[33] <= 0.24096590)
            {
               return 0.01162365;
            }
            else
            {
               return -0.00392468;
            }
         }
         else
         {
            if(f[9] <= 28.64223939)
            {
               return -0.01444084;
            }
            else
            {
               return -0.00289845;
            }
         }
      }
      else
      {
         return 0.01165953;
      }
   }
}

double AQ_M2_Tree_75(const double &f[])
{
   if(f[33] <= 0.02166589)
   {
      if(f[23] <= 1.18516748)
      {
         if(f[9] <= 28.54397779)
         {
            if(f[10] <= -0.82498460)
            {
               return -0.00592897;
            }
            else
            {
               return 0.00720741;
            }
         }
         else
         {
            return 0.01563819;
         }
      }
      else
      {
         if(f[24] <= 0.97287400)
         {
            return -0.01068673;
         }
         else
         {
            return 0.00584015;
         }
      }
   }
   else
   {
      if(f[36] <= 0.02433601)
      {
         if(f[10] <= -2.25119714)
         {
            return -0.01234344;
         }
         else
         {
            if(f[12] <= 33.34450827)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00634063;
            }
         }
      }
      else
      {
         if(f[31] <= 1.75434002)
         {
            if(f[31] <= 0.06924984)
            {
               return 0.00058241;
            }
            else
            {
               return -0.00200549;
            }
         }
         else
         {
            if(f[10] <= -1.35949568)
            {
               return -0.00797092;
            }
            else
            {
               return 0.00459602;
            }
         }
      }
   }
}

double AQ_M2_Tree_76(const double &f[])
{
   if(f[9] <= 13.16880307)
   {
      if(f[13] <= 1.27704126)
      {
         if(f[15] <= -0.76778784)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01906310;
         }
      }
      else
      {
         return 0.00216848;
      }
   }
   else
   {
      if(f[13] <= -1.59202607)
      {
         if(f[13] <= -2.44563177)
         {
            if(f[36] <= 0.14913449)
            {
               return -0.01372561;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[37] <= -0.36243804)
            {
               return -0.00102175;
            }
            else
            {
               return 0.00752941;
            }
         }
      }
      else
      {
         if(f[31] <= 1.17828772)
         {
            if(f[31] <= 0.36346778)
            {
               return 0.00078345;
            }
            else
            {
               return -0.00221890;
            }
         }
         else
         {
            if(f[27] <= 0.07883817)
            {
               return -0.00051360;
            }
            else
            {
               return 0.00373165;
            }
         }
      }
   }
}

double AQ_M2_Tree_77(const double &f[])
{
   if(f[36] <= 0.00981167)
   {
      if(f[6] <= 36.38274929)
      {
         if(f[15] <= 1.15696495)
         {
            return -0.00450406;
         }
         else
         {
            if(f[20] <= 26.26219703)
            {
               return 0.02126326;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[17] <= -0.08437129)
         {
            return 0.02271376;
         }
         else
         {
            return 0.00040771;
         }
      }
   }
   else
   {
      if(f[13] <= -2.20184051)
      {
         if(f[36] <= 0.02433601)
         {
            return -0.02240408;
         }
         else
         {
            if(f[9] <= 46.80529995)
            {
               return -0.00788951;
            }
            else
            {
               return 0.01263930;
            }
         }
      }
      else
      {
         if(f[13] <= -1.59202607)
         {
            if(f[37] <= -0.36243804)
            {
               return -0.00109223;
            }
            else
            {
               return 0.00596585;
            }
         }
         else
         {
            if(f[13] <= -0.33346201)
            {
               return -0.00206185;
            }
            else
            {
               return 0.00063934;
            }
         }
      }
   }
}

double AQ_M2_Tree_78(const double &f[])
{
   if(f[31] <= -0.65147677)
   {
      if(f[7] <= -0.86347924)
      {
         if(f[26] <= 0.17247690)
         {
            return 0.00405759;
         }
         else
         {
            return -0.00749540;
         }
      }
      else
      {
         if(f[24] <= 1.27176176)
         {
            return 0.00813456;
         }
         else
         {
            return 0.00060719;
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[37] <= -0.98279652)
         {
            if(f[23] <= 0.71383628)
            {
               return 0.02295616;
            }
            else
            {
               return 0.00393061;
            }
         }
         else
         {
            if(f[36] <= 0.11301715)
            {
               return 0.00185006;
            }
            else
            {
               return -0.00213125;
            }
         }
      }
      else
      {
         if(f[36] <= 0.02952699)
         {
            if(f[17] <= -0.08045727)
            {
               return -0.00285411;
            }
            else
            {
               return 0.00423405;
            }
         }
         else
         {
            if(f[16] <= -1.10270318)
            {
               return -0.00869140;
            }
            else
            {
               return -0.00172755;
            }
         }
      }
   }
}

double AQ_M2_Tree_79(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[34] <= 0.21224829)
      {
         if(f[33] <= 0.23726377)
         {
            return 0.00341696;
         }
         else
         {
            return -0.00556440;
         }
      }
      else
      {
         if(f[27] <= 0.18270104)
         {
            return 0.00918486;
         }
         else
         {
            if(f[10] <= 0.58796089)
            {
               return 0.00013709;
            }
            else
            {
               return 0.00686194;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.00000000)
      {
         if(f[25] <= 0.54054054)
         {
            return -0.00644703;
         }
         else
         {
            if(f[27] <= 0.03649275)
            {
               return -0.00510464;
            }
            else
            {
               return -0.00012532;
            }
         }
      }
      else
      {
         if(f[19] <= -0.03131358)
         {
            if(f[9] <= 56.67173159)
            {
               return -0.00340576;
            }
            else
            {
               return 0.01279612;
            }
         }
         else
         {
            if(f[33] <= 3.52016657)
            {
               return 0.00348661;
            }
            else
            {
               return -0.00174274;
            }
         }
      }
   }
}

double AQ_M2_Tree_80(const double &f[])
{
   if(f[33] <= 0.02658298)
   {
      if(f[34] <= 0.44710595)
      {
         return 0.00924140;
      }
      else
      {
         if(f[32] <= 1.18099003)
         {
            return 0.00356097;
         }
         else
         {
            if(f[29] <= 1.56676382)
            {
               return -0.02181011;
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
      if(f[34] <= 0.35958935)
      {
         if(f[37] <= 0.03271714)
         {
            if(f[36] <= 0.09441916)
            {
               return -0.00160265;
            }
            else
            {
               return -0.00770262;
            }
         }
         else
         {
            if(f[19] <= 0.14256284)
            {
               return -0.00078646;
            }
            else
            {
               return 0.00507611;
            }
         }
      }
      else
      {
         if(f[32] <= -2.48645766)
         {
            if(f[33] <= 0.99470679)
            {
               return 0.00242535;
            }
            else
            {
               return -0.00828659;
            }
         }
         else
         {
            if(f[16] <= -12.83896743)
            {
               return 0.01190531;
            }
            else
            {
               return 0.00053836;
            }
         }
      }
   }
}

double AQ_M2_Tree_81(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[13] <= 1.81038234)
      {
         if(f[38] <= 0.78661891)
         {
            if(f[37] <= -0.93585025)
            {
               return 0.00181726;
            }
            else
            {
               return -0.00102973;
            }
         }
         else
         {
            if(f[37] <= 0.01090744)
            {
               return -0.00074478;
            }
            else
            {
               return 0.00421318;
            }
         }
      }
      else
      {
         if(f[10] <= 1.93744986)
         {
            if(f[18] <= 0.30176479)
            {
               return 0.01056580;
            }
            else
            {
               return -0.00292530;
            }
         }
         else
         {
            if(f[36] <= 0.02221244)
            {
               return 0.00987042;
            }
            else
            {
               return -0.00836094;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 50.86347881)
      {
         if(f[0] <= 0.61550000)
         {
            return 0.00880150;
         }
         else
         {
            if(f[22] <= 0.10516857)
            {
               return -0.01027169;
            }
            else
            {
               return -0.00279691;
            }
         }
      }
      else
      {
         return 0.00759821;
      }
   }
}

double AQ_M2_Tree_82(const double &f[])
{
   if(f[7] <= 2.26308302)
   {
      if(f[7] <= 0.79515378)
      {
         if(f[10] <= 1.10364281)
         {
            if(f[7] <= -1.26496403)
            {
               return -0.00191809;
            }
            else
            {
               return 0.00100623;
            }
         }
         else
         {
            if(f[13] <= 0.57504621)
            {
               return -0.01050117;
            }
            else
            {
               return -0.00082751;
            }
         }
      }
      else
      {
         if(f[10] <= 1.73113269)
         {
            if(f[24] <= 0.62572104)
            {
               return -0.00510880;
            }
            else
            {
               return 0.00185903;
            }
         }
         else
         {
            if(f[10] <= 2.04730442)
            {
               return 0.01671081;
            }
            else
            {
               return 0.00144152;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.00000000)
      {
         return 0.00005347;
      }
      else
      {
         if(f[17] <= -0.05131020)
         {
            return 0.00080164;
         }
         else
         {
            if(f[31] <= 1.55059735)
            {
               return -0.01807755;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M2_Tree_83(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[37] <= -0.99512552)
      {
         if(f[19] <= 0.21252740)
         {
            return 0.01014191;
         }
         else
         {
            if(f[28] <= 2.63157895)
            {
               return 0.00078371;
            }
            else
            {
               return -0.01991298;
            }
         }
      }
      else
      {
         if(f[33] <= 0.02166589)
         {
            if(f[15] <= 1.06601074)
            {
               return 0.00020019;
            }
            else
            {
               return 0.01316455;
            }
         }
         else
         {
            if(f[38] <= 0.78661891)
            {
               return -0.00120624;
            }
            else
            {
               return 0.00104549;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.16288578)
      {
         if(f[24] <= 0.60027617)
         {
            return -0.01316698;
         }
         else
         {
            if(f[0] <= 0.70050000)
            {
               return -0.00471996;
            }
            else
            {
               return 0.00553141;
            }
         }
      }
      else
      {
         if(f[9] <= 51.87441656)
         {
            return 0.01027489;
         }
         else
         {
            return -0.00652695;
         }
      }
   }
}

double AQ_M2_Tree_84(const double &f[])
{
   if(f[12] <= 16.79019706)
   {
      if(f[13] <= -0.51835783)
      {
         return 0.01186046;
      }
      else
      {
         if(f[38] <= -0.66746801)
         {
            if(f[16] <= 1.49543300)
            {
               return 0.01949088;
            }
            else
            {
               return -0.00220167;
            }
         }
         else
         {
            return -0.00372482;
         }
      }
   }
   else
   {
      if(f[12] <= 27.57211071)
      {
         if(f[10] <= -0.61906955)
         {
            if(f[34] <= 4.43929905)
            {
               return -0.00577826;
            }
            else
            {
               return 0.00426013;
            }
         }
         else
         {
            if(f[9] <= 14.60746556)
            {
               return -0.01655328;
            }
            else
            {
               return 0.00001818;
            }
         }
      }
      else
      {
         if(f[12] <= 28.07967018)
         {
            if(f[13] <= -0.86616292)
            {
               return -0.00884013;
            }
            else
            {
               return 0.01434489;
            }
         }
         else
         {
            if(f[10] <= -0.91188799)
            {
               return 0.00272571;
            }
            else
            {
               return -0.00034964;
            }
         }
      }
   }
}

double AQ_M2_Tree_85(const double &f[])
{
   if(f[24] <= 0.45248102)
   {
      if(f[29] <= 0.14591370)
      {
         if(f[26] <= 0.46248451)
         {
            if(f[31] <= 0.35548528)
            {
               return 0.01197631;
            }
            else
            {
               return -0.00109404;
            }
         }
         else
         {
            return -0.00859223;
         }
      }
      else
      {
         return -0.00950690;
      }
   }
   else
   {
      if(f[34] <= 0.04205325)
      {
         if(f[12] <= 35.57336473)
         {
            if(f[12] <= 27.95967253)
            {
               return -0.00353134;
            }
            else
            {
               return -0.01502859;
            }
         }
         else
         {
            if(f[29] <= -1.01908201)
            {
               return 0.01906676;
            }
            else
            {
               return -0.00055364;
            }
         }
      }
      else
      {
         if(f[27] <= 0.19869672)
         {
            if(f[12] <= 18.05630366)
            {
               return 0.00742629;
            }
            else
            {
               return 0.00114547;
            }
         }
         else
         {
            if(f[7] <= 0.87388232)
            {
               return -0.00141201;
            }
            else
            {
               return 0.00197221;
            }
         }
      }
   }
}

double AQ_M2_Tree_86(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[30] <= 0.36735405)
      {
         if(f[29] <= -1.01908201)
         {
            return 0.00101069;
         }
         else
         {
            if(f[19] <= -0.19644929)
            {
               return 0.00302905;
            }
            else
            {
               return -0.01172583;
            }
         }
      }
      else
      {
         if(f[18] <= 0.34362310)
         {
            return 0.00686751;
         }
         else
         {
            return -0.00988001;
         }
      }
   }
   else
   {
      if(f[10] <= 1.08304761)
      {
         if(f[37] <= 0.01090744)
         {
            return -0.00115729;
         }
         else
         {
            if(f[19] <= 0.43087766)
            {
               return 0.00061663;
            }
            else
            {
               return 0.01016389;
            }
         }
      }
      else
      {
         if(f[10] <= 1.34902156)
         {
            if(f[36] <= 0.01697573)
            {
               return 0.00766963;
            }
            else
            {
               return -0.00876225;
            }
         }
         else
         {
            if(f[6] <= 15.61286557)
            {
               return 0.01387397;
            }
            else
            {
               return -0.00148514;
            }
         }
      }
   }
}

double AQ_M2_Tree_87(const double &f[])
{
   if(f[24] <= 0.72261885)
   {
      if(f[29] <= -0.80639831)
      {
         if(f[36] <= 0.04483874)
         {
            if(f[10] <= 0.19944418)
            {
               return -0.00597986;
            }
            else
            {
               return 0.00765500;
            }
         }
         else
         {
            if(f[24] <= 0.64576822)
            {
               return 0.01612748;
            }
            else
            {
               return -0.00041103;
            }
         }
      }
      else
      {
         if(f[7] <= -2.75527894)
         {
            return 0.01461110;
         }
         else
         {
            if(f[10] <= 1.31347843)
            {
               return -0.00408161;
            }
            else
            {
               return 0.00207380;
            }
         }
      }
   }
   else
   {
      if(f[17] <= -0.04315304)
      {
         return -0.00109381;
      }
      else
      {
         if(f[9] <= 57.05734107)
         {
            if(f[10] <= 2.13447869)
            {
               return 0.00288517;
            }
            else
            {
               return -0.00894198;
            }
         }
         else
         {
            if(f[6] <= 45.67254595)
            {
               return -0.01289817;
            }
            else
            {
               return 0.00324777;
            }
         }
      }
   }
}

double AQ_M2_Tree_88(const double &f[])
{
   if(f[13] <= -0.21613106)
   {
      if(f[38] <= 0.73727734)
      {
         if(f[36] <= 0.09039548)
         {
            return 0.00006585;
         }
         else
         {
            if(f[6] <= 46.41986907)
            {
               return -0.00620830;
            }
            else
            {
               return 0.00515189;
            }
         }
      }
      else
      {
         if(f[6] <= 20.81019743)
         {
            return 0.01129104;
         }
         else
         {
            return -0.00015218;
         }
      }
   }
   else
   {
      if(f[23] <= 0.76694485)
      {
         if(f[21] <= 0.10313164)
         {
            if(f[18] <= -0.27294449)
            {
               return -0.00408722;
            }
            else
            {
               return 0.01068671;
            }
         }
         else
         {
            return -0.00046563;
         }
      }
      else
      {
         if(f[13] <= -0.02529290)
         {
            if(f[12] <= 25.21835005)
            {
               return -0.00321672;
            }
            else
            {
               return 0.01145425;
            }
         }
         else
         {
            if(f[13] <= 0.32190770)
            {
               return -0.00375598;
            }
            else
            {
               return 0.00032687;
            }
         }
      }
   }
}

double AQ_M2_Tree_89(const double &f[])
{
   if(f[12] <= 19.92660539)
   {
      if(f[5] <= -0.00000000)
      {
         if(f[18] <= -0.07042846)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01079314;
         }
      }
      else
      {
         if(f[38] <= -0.49049438)
         {
            return -0.00427553;
         }
         else
         {
            if(f[16] <= 1.87048052)
            {
               return -0.00336576;
            }
            else
            {
               return 0.00839094;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 0.04437188)
      {
         if(f[12] <= 34.94678224)
         {
            if(f[32] <= 0.61202186)
            {
               return -0.01288179;
            }
            else
            {
               return -0.00150643;
            }
         }
         else
         {
            if(f[22] <= 0.15870087)
            {
               return -0.00572537;
            }
            else
            {
               return 0.00828558;
            }
         }
      }
      else
      {
         if(f[22] <= 0.29658010)
         {
            if(f[32] <= -0.68736696)
            {
               return 0.00382638;
            }
            else
            {
               return 0.00007609;
            }
         }
         else
         {
            return -0.00113551;
         }
      }
   }
}

double AQ_M2_Tree_90(const double &f[])
{
   if(f[7] <= 2.26308302)
   {
      if(f[24] <= 0.37001437)
      {
         if(f[17] <= -0.49837153)
         {
            return 0.01654323;
         }
         else
         {
            if(f[10] <= -0.21563006)
            {
               return -0.01400300;
            }
            else
            {
               return -0.00244894;
            }
         }
      }
      else
      {
         if(f[34] <= 0.04437188)
         {
            if(f[10] <= 0.46318072)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00930355;
            }
         }
         else
         {
            if(f[4] <= 1.50000000)
            {
               return 0.00360600;
            }
            else
            {
               return 0.00018868;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.64278761)
      {
         if(f[22] <= 0.14444444)
         {
            return -0.00669980;
         }
         else
         {
            return 0.00617159;
         }
      }
      else
      {
         if(f[29] <= -0.87565132)
         {
            return 0.00362512;
         }
         else
         {
            if(f[28] <= 1.97963202)
            {
               return 0.00071671;
            }
            else
            {
               return -0.01365510;
            }
         }
      }
   }
}

double AQ_M2_Tree_91(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[20] <= 57.72147887)
      {
         if(f[16] <= -0.27546651)
         {
            if(f[9] <= 23.82102208)
            {
               return 0.00260119;
            }
            else
            {
               return -0.00033018;
            }
         }
         else
         {
            if(f[31] <= 0.57539232)
            {
               return 0.00003163;
            }
            else
            {
               return -0.00263417;
            }
         }
      }
      else
      {
         if(f[18] <= -0.05742399)
         {
            return -0.01394474;
         }
         else
         {
            if(f[12] <= 27.63221959)
            {
               return -0.01018864;
            }
            else
            {
               return 0.00945751;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 4.80701188)
      {
         if(f[9] <= 28.64223939)
         {
            if(f[31] <= 1.81301117)
            {
               return -0.00401533;
            }
            else
            {
               return 0.00877739;
            }
         }
         else
         {
            return 0.00991320;
         }
      }
      else
      {
         if(f[20] <= 47.91087674)
         {
            return -0.01003166;
         }
         else
         {
            return 0.00326222;
         }
      }
   }
}

double AQ_M2_Tree_92(const double &f[])
{
   if(f[9] <= 13.16880307)
   {
      if(f[7] <= 0.19068137)
      {
         if(f[14] <= -0.15045957)
         {
            return -0.00137929;
         }
         else
         {
            return -0.02250672;
         }
      }
      else
      {
         return 0.00041023;
      }
   }
   else
   {
      if(f[34] <= 2.72426304)
      {
         if(f[33] <= 3.52016657)
         {
            if(f[16] <= 3.69967101)
            {
               return -0.00027347;
            }
            else
            {
               return 0.00356358;
            }
         }
         else
         {
            if(f[12] <= 57.15400029)
            {
               return -0.00239247;
            }
            else
            {
               return -0.01639479;
            }
         }
      }
      else
      {
         if(f[10] <= 0.19944418)
         {
            if(f[33] <= 2.56265206)
            {
               return 0.00254442;
            }
            else
            {
               return -0.00357132;
            }
         }
         else
         {
            if(f[38] <= 0.89194179)
            {
               return 0.00282034;
            }
            else
            {
               return 0.01253128;
            }
         }
      }
   }
}

double AQ_M2_Tree_93(const double &f[])
{
   if(f[17] <= -0.90182338)
   {
      if(f[37] <= -0.00000000)
      {
         if(f[8] <= -0.00000000)
         {
            return -0.00936099;
         }
         else
         {
            return 0.01071476;
         }
      }
      else
      {
         if(f[18] <= -0.40321910)
         {
            return -0.02096976;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[36] <= 0.21265823)
      {
         if(f[38] <= 0.78661891)
         {
            if(f[13] <= 1.81038234)
            {
               return -0.00023787;
            }
            else
            {
               return 0.00577290;
            }
         }
         else
         {
            if(f[33] <= 4.31841248)
            {
               return 0.00390748;
            }
            else
            {
               return -0.00258896;
            }
         }
      }
      else
      {
         if(f[13] <= -1.16249194)
         {
            if(f[13] <= -1.36383727)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01612981;
            }
         }
         else
         {
            if(f[13] <= -0.18864045)
            {
               return -0.01318240;
            }
            else
            {
               return -0.00289455;
            }
         }
      }
   }
}

double AQ_M2_Tree_94(const double &f[])
{
   if(f[33] <= 0.02166589)
   {
      if(f[34] <= 1.23949618)
      {
         if(f[6] <= 25.65041500)
         {
            return 0.01174430;
         }
         else
         {
            if(f[28] <= 2.54128440)
            {
               return -0.00565377;
            }
            else
            {
               return 0.00895210;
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
      if(f[7] <= -2.61484297)
      {
         if(f[18] <= 0.11277400)
         {
            if(f[37] <= 0.00000000)
            {
               return -0.01251009;
            }
            else
            {
               return 0.00861307;
            }
         }
         else
         {
            if(f[29] <= 1.50015533)
            {
               return 0.02009397;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[9] <= 55.94363744)
         {
            if(f[19] <= 0.39263645)
            {
               return -0.00058224;
            }
            else
            {
               return 0.00309884;
            }
         }
         else
         {
            if(f[10] <= 2.23223811)
            {
               return -0.00772618;
            }
            else
            {
               return 0.00956627;
            }
         }
      }
   }
}

double AQ_M2_Tree_95(const double &f[])
{
   if(f[38] <= -0.83146961)
   {
      if(f[37] <= 0.31107263)
      {
         if(f[24] <= 0.83428146)
         {
            if(f[7] <= -0.74359041)
            {
               return -0.00209087;
            }
            else
            {
               return 0.00990605;
            }
         }
         else
         {
            return -0.00193371;
         }
      }
      else
      {
         if(f[17] <= 0.24827945)
         {
            if(f[29] <= -1.49722395)
            {
               return 0.00361242;
            }
            else
            {
               return -0.01050069;
            }
         }
         else
         {
            if(f[33] <= 4.99928541)
            {
               return 0.01039582;
            }
            else
            {
               return -0.00776798;
            }
         }
      }
   }
   else
   {
      if(f[38] <= -0.56457333)
      {
         if(f[33] <= 1.62134825)
         {
            if(f[38] <= -0.65106671)
            {
               return -0.00066376;
            }
            else
            {
               return 0.00803363;
            }
         }
         else
         {
            if(f[12] <= 53.26105340)
            {
               return 0.00820857;
            }
            else
            {
               return -0.00497219;
            }
         }
      }
      else
      {
         return -0.00003131;
      }
   }
}

double AQ_M2_Tree_96(const double &f[])
{
   if(f[31] <= 0.35548528)
   {
      if(f[17] <= -0.90182338)
      {
         if(f[37] <= -0.00000000)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01488318;
         }
      }
      else
      {
         if(f[20] <= 37.15188552)
         {
            if(f[9] <= 26.34550429)
            {
               return 0.00284186;
            }
            else
            {
               return -0.00102226;
            }
         }
         else
         {
            if(f[23] <= 0.98379054)
            {
               return 0.00037684;
            }
            else
            {
               return 0.00671117;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.38258755)
      {
         if(f[13] <= -1.32838886)
         {
            return 0.00247666;
         }
         else
         {
            return -0.01277005;
         }
      }
      else
      {
         if(f[36] <= 0.20710059)
         {
            if(f[38] <= 0.71473537)
            {
               return -0.00089859;
            }
            else
            {
               return 0.00298372;
            }
         }
         else
         {
            if(f[23] <= 1.40505410)
            {
               return -0.00554082;
            }
            else
            {
               return 0.00938275;
            }
         }
      }
   }
}

double AQ_M2_Tree_97(const double &f[])
{
   if(f[34] <= 0.02054430)
   {
      if(f[33] <= 0.29024170)
      {
         return 0.00000000;
      }
      else
      {
         if(f[10] <= 0.46318072)
         {
            if(f[7] <= 0.13407826)
            {
               return -0.01219805;
            }
            else
            {
               return 0.00930316;
            }
         }
         else
         {
            return -0.02308530;
         }
      }
   }
   else
   {
      if(f[33] <= 2.11139202)
      {
         if(f[37] <= 0.96863395)
         {
            if(f[9] <= 14.60746556)
            {
               return -0.00733887;
            }
            else
            {
               return 0.00123596;
            }
         }
         else
         {
            if(f[32] <= 0.65560715)
            {
               return -0.00792941;
            }
            else
            {
               return 0.00103213;
            }
         }
      }
      else
      {
         if(f[10] <= -0.22920543)
         {
            if(f[10] <= -0.42846849)
            {
               return -0.00212265;
            }
            else
            {
               return -0.01385866;
            }
         }
         else
         {
            if(f[37] <= -0.87137608)
            {
               return 0.00633158;
            }
            else
            {
               return -0.00093962;
            }
         }
      }
   }
}

double AQ_M2_Tree_98(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[12] <= 24.88325361)
      {
         if(f[12] <= 23.97683443)
         {
            if(f[7] <= -0.78818140)
            {
               return 0.00433262;
            }
            else
            {
               return -0.00360264;
            }
         }
         else
         {
            return -0.01092313;
         }
      }
      else
      {
         if(f[9] <= 31.24986754)
         {
            if(f[7] <= -1.20478926)
            {
               return -0.00547067;
            }
            else
            {
               return 0.00334098;
            }
         }
         else
         {
            if(f[6] <= 18.84055998)
            {
               return 0.00824140;
            }
            else
            {
               return -0.00255530;
            }
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[7] <= -0.78818140)
         {
            return 0.00078264;
         }
         else
         {
            return 0.00724945;
         }
      }
      else
      {
         if(f[7] <= 1.16363340)
         {
            return -0.00153026;
         }
         else
         {
            if(f[12] <= 35.05120678)
            {
               return 0.00825687;
            }
            else
            {
               return -0.00077771;
            }
         }
      }
   }
}

double AQ_M2_Tree_99(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[16] <= -12.83896743)
      {
         if(f[29] <= -1.11942196)
         {
            return -0.00595039;
         }
         else
         {
            if(f[13] <= -0.90360016)
            {
               return 0.00143573;
            }
            else
            {
               return 0.02114516;
            }
         }
      }
      else
      {
         if(f[36] <= 0.11682893)
         {
            if(f[10] <= -2.19944371)
            {
               return -0.00684854;
            }
            else
            {
               return 0.00058964;
            }
         }
         else
         {
            if(f[7] <= -1.22431130)
            {
               return -0.00693792;
            }
            else
            {
               return -0.00063517;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.14377407)
      {
         if(f[16] <= 7.14084225)
         {
            return 0.01899306;
         }
         else
         {
            return 0.00141115;
         }
      }
      else
      {
         if(f[20] <= 21.88472399)
         {
            return 0.00950981;
         }
         else
         {
            if(f[12] <= 56.76948102)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01498715;
            }
         }
      }
   }
}

double AQ_M2_Tree_100(const double &f[])
{
   if(f[13] <= 2.60983931)
   {
      if(f[34] <= 0.21224829)
      {
         if(f[10] <= 0.68024932)
         {
            if(f[0] <= 0.62050000)
            {
               return 0.00598722;
            }
            else
            {
               return -0.00129770;
            }
         }
         else
         {
            if(f[19] <= 0.10066319)
            {
               return -0.00233171;
            }
            else
            {
               return -0.01007742;
            }
         }
      }
      else
      {
         if(f[10] <= -0.19727536)
         {
            if(f[17] <= -0.90182338)
            {
               return -0.01367555;
            }
            else
            {
               return -0.00085044;
            }
         }
         else
         {
            if(f[27] <= 0.16668913)
            {
               return 0.00321025;
            }
            else
            {
               return -0.00008807;
            }
         }
      }
   }
   else
   {
      return 0.01711248;
   }
}

double AQ_M2_Tree_101(const double &f[])
{
   if(f[31] <= -0.65147677)
   {
      if(f[0] <= 0.63450000)
      {
         return 0.01336888;
      }
      else
      {
         if(f[37] <= 0.98279652)
         {
            if(f[27] <= 0.16668913)
            {
               return 0.00833769;
            }
            else
            {
               return 0.00147489;
            }
         }
         else
         {
            return -0.00894853;
         }
      }
   }
   else
   {
      if(f[31] <= 1.16439948)
      {
         if(f[10] <= 1.00552722)
         {
            if(f[10] <= 0.75266406)
            {
               return -0.00071097;
            }
            else
            {
               return 0.00568038;
            }
         }
         else
         {
            if(f[37] <= -0.90159026)
            {
               return 0.00375926;
            }
            else
            {
               return -0.00460885;
            }
         }
      }
      else
      {
         if(f[10] <= -0.25616887)
         {
            if(f[36] <= 0.14377407)
            {
               return 0.00025581;
            }
            else
            {
               return -0.00760432;
            }
         }
         else
         {
            if(f[0] <= 0.81350000)
            {
               return 0.00447819;
            }
            else
            {
               return -0.00263147;
            }
         }
      }
   }
}

double AQ_M2_Tree_102(const double &f[])
{
   if(f[7] <= -2.75527894)
   {
      if(f[19] <= 0.11232604)
      {
         if(f[37] <= -0.74455857)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01410442;
         }
      }
      else
      {
         if(f[33] <= 0.81088264)
         {
            return -0.01249811;
         }
         else
         {
            return 0.00410856;
         }
      }
   }
   else
   {
      if(f[7] <= -1.14824762)
      {
         if(f[20] <= 17.33970911)
         {
            if(f[34] <= 1.96382108)
            {
               return -0.01551367;
            }
            else
            {
               return 0.00573843;
            }
         }
         else
         {
            if(f[18] <= 0.05172233)
            {
               return -0.00441150;
            }
            else
            {
               return 0.00179470;
            }
         }
      }
      else
      {
         if(f[7] <= -0.50414844)
         {
            if(f[33] <= 0.86270121)
            {
               return 0.00580807;
            }
            else
            {
               return -0.00016985;
            }
         }
         else
         {
            if(f[31] <= -0.65147677)
            {
               return 0.00367798;
            }
            else
            {
               return -0.00066487;
            }
         }
      }
   }
}

double AQ_M2_Tree_103(const double &f[])
{
   if(f[37] <= -0.99512552)
   {
      if(f[19] <= 0.21784781)
      {
         if(f[31] <= 0.96089871)
         {
            if(f[12] <= 28.40244773)
            {
               return 0.01045709;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.02072117;
         }
      }
      else
      {
         return -0.00718169;
      }
   }
   else
   {
      if(f[37] <= 0.01090744)
      {
         if(f[13] <= 2.30209863)
         {
            if(f[31] <= -0.15623965)
            {
               return 0.00193260;
            }
            else
            {
               return -0.00220140;
            }
         }
         else
         {
            if(f[31] <= 0.72822173)
            {
               return 0.02067919;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[19] <= -0.03979394)
         {
            if(f[12] <= 46.77949997)
            {
               return -0.00353633;
            }
            else
            {
               return 0.00463849;
            }
         }
         else
         {
            if(f[33] <= 0.22493399)
            {
               return 0.00583387;
            }
            else
            {
               return 0.00093428;
            }
         }
      }
   }
}

double AQ_M2_Tree_104(const double &f[])
{
   if(f[5] <= -0.00000000)
   {
      if(f[37] <= -0.98990319)
      {
         return 0.01087583;
      }
      else
      {
         if(f[12] <= 21.20982692)
         {
            if(f[18] <= -0.07042846)
            {
               return -0.00381355;
            }
            else
            {
               return 0.00875238;
            }
         }
         else
         {
            if(f[12] <= 35.81867296)
            {
               return -0.00149108;
            }
            else
            {
               return 0.00261654;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.72261885)
      {
         if(f[10] <= 1.34902156)
         {
            if(f[34] <= 0.83183857)
            {
               return -0.00126247;
            }
            else
            {
               return -0.00893642;
            }
         }
         else
         {
            if(f[19] <= 0.09826211)
            {
               return 0.00870026;
            }
            else
            {
               return -0.00129255;
            }
         }
      }
      else
      {
         if(f[4] <= 1.50000000)
         {
            return 0.00577789;
         }
         else
         {
            if(f[12] <= 35.35314357)
            {
               return 0.00039252;
            }
            else
            {
               return -0.00281884;
            }
         }
      }
   }
}

double AQ_M2_Tree_105(const double &f[])
{
   if(f[7] <= -2.49445745)
   {
      if(f[38] <= -0.56457333)
      {
         if(f[37] <= 0.00000000)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01962697;
         }
      }
      else
      {
         if(f[18] <= 0.13135493)
         {
            return -0.00605955;
         }
         else
         {
            return 0.00908041;
         }
      }
   }
   else
   {
      if(f[7] <= -1.24493781)
      {
         if(f[38] <= 0.96298784)
         {
            if(f[12] <= 46.35163284)
            {
               return -0.00468122;
            }
            else
            {
               return 0.00304024;
            }
         }
         else
         {
            if(f[22] <= 0.21875000)
            {
               return -0.00222680;
            }
            else
            {
               return 0.01484678;
            }
         }
      }
      else
      {
         if(f[7] <= -0.33376821)
         {
            if(f[12] <= 64.39590548)
            {
               return 0.00188662;
            }
            else
            {
               return 0.02252163;
            }
         }
         else
         {
            if(f[7] <= 1.16363340)
            {
               return -0.00137741;
            }
            else
            {
               return 0.00143447;
            }
         }
      }
   }
}

double AQ_M2_Tree_106(const double &f[])
{
   if(f[37] <= -0.99512552)
   {
      if(f[15] <= 2.30194222)
      {
         if(f[12] <= 21.77926418)
         {
            return -0.00259036;
         }
         else
         {
            if(f[28] <= 2.25471015)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01400408;
            }
         }
      }
      else
      {
         return -0.00664399;
      }
   }
   else
   {
      if(f[12] <= 17.47626914)
      {
         if(f[20] <= 40.50744607)
         {
            if(f[23] <= 0.71383628)
            {
               return -0.00429207;
            }
            else
            {
               return 0.00894273;
            }
         }
         else
         {
            if(f[10] <= -0.58877233)
            {
               return 0.00494357;
            }
            else
            {
               return -0.01254628;
            }
         }
      }
      else
      {
         if(f[12] <= 27.51957754)
         {
            if(f[10] <= 1.34902156)
            {
               return -0.00221863;
            }
            else
            {
               return 0.00367194;
            }
         }
         else
         {
            if(f[15] <= -1.39663075)
            {
               return -0.00252018;
            }
            else
            {
               return 0.00107260;
            }
         }
      }
   }
}

double AQ_M2_Tree_107(const double &f[])
{
   if(f[16] <= -12.83896743)
   {
      if(f[20] <= 35.94550094)
      {
         if(f[27] <= 0.40364209)
         {
            return 0.02150899;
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
      if(f[22] <= 0.29902480)
      {
         if(f[24] <= 1.13245031)
         {
            if(f[32] <= -0.23817885)
            {
               return 0.00221428;
            }
            else
            {
               return -0.00175904;
            }
         }
         else
         {
            if(f[17] <= -0.03180695)
            {
               return -0.00005352;
            }
            else
            {
               return 0.00459444;
            }
         }
      }
      else
      {
         if(f[19] <= 0.38045097)
         {
            if(f[33] <= 0.12479572)
            {
               return 0.00246735;
            }
            else
            {
               return -0.00276370;
            }
         }
         else
         {
            if(f[21] <= 0.19652975)
            {
               return 0.01282891;
            }
            else
            {
               return 0.00002630;
            }
         }
      }
   }
}

double AQ_M2_Tree_108(const double &f[])
{
   if(f[37] <= -0.99702681)
   {
      if(f[33] <= 0.32870506)
      {
         return 0.01417488;
      }
      else
      {
         if(f[15] <= 0.66619671)
         {
            if(f[35] <= 1.70616164)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01456185;
            }
         }
         else
         {
            if(f[6] <= 40.51622535)
            {
               return -0.01084100;
            }
            else
            {
               return 0.00455945;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 2.30209863)
      {
         if(f[37] <= 0.00000000)
         {
            if(f[32] <= -0.09967238)
            {
               return 0.00086405;
            }
            else
            {
               return -0.00282411;
            }
         }
         else
         {
            if(f[38] <= 0.99275060)
            {
               return 0.00021103;
            }
            else
            {
               return 0.01508159;
            }
         }
      }
      else
      {
         if(f[37] <= 0.26932403)
         {
            return 0.01268302;
         }
         else
         {
            if(f[23] <= 1.14257787)
            {
               return 0.00725389;
            }
            else
            {
               return -0.00909805;
            }
         }
      }
   }
}

double AQ_M2_Tree_109(const double &f[])
{
   if(f[22] <= 0.02985075)
   {
      if(f[26] <= 1.22679514)
      {
         if(f[18] <= -0.12206814)
         {
            if(f[32] <= 0.22363515)
            {
               return -0.00139931;
            }
            else
            {
               return 0.01595291;
            }
         }
         else
         {
            if(f[15] <= 0.59856835)
            {
               return -0.00410754;
            }
            else
            {
               return -0.01532884;
            }
         }
      }
      else
      {
         return 0.00803447;
      }
   }
   else
   {
      if(f[18] <= -0.26640738)
      {
         if(f[12] <= 31.68643554)
         {
            return -0.00545792;
         }
         else
         {
            if(f[6] <= 35.51641573)
            {
               return 0.00545536;
            }
            else
            {
               return -0.00511078;
            }
         }
      }
      else
      {
         if(f[38] <= 0.60876143)
         {
            if(f[36] <= 0.11814346)
            {
               return 0.00050424;
            }
            else
            {
               return -0.00228727;
            }
         }
         else
         {
            if(f[6] <= 18.84055998)
            {
               return 0.00759465;
            }
            else
            {
               return 0.00095976;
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
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.10421836)
      {
         if(f[33] <= 1.28737372)
         {
            return -0.28773124;
         }
         else
         {
            return -0.29227685;
         }
      }
      else
      {
         if(f[37] <= -0.37256074)
         {
            if(f[17] <= -0.32655224)
            {
               return -0.28350444;
            }
            else
            {
               return -0.30160882;
            }
         }
         else
         {
            if(f[21] <= 0.16378547)
            {
               return -0.29462884;
            }
            else
            {
               return -0.28611040;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.14826558)
      {
         if(f[7] <= -0.24885771)
         {
            if(f[10] <= -0.17962805)
            {
               return -0.28986042;
            }
            else
            {
               return -0.28127647;
            }
         }
         else
         {
            if(f[13] <= 2.30209863)
            {
               return -0.29022174;
            }
            else
            {
               return -0.27587227;
            }
         }
      }
      else
      {
         if(f[28] <= 1.92121855)
         {
            return -0.28940078;
         }
         else
         {
            return -0.28030454;
         }
      }
   }
}

double AQ_M3_Tree_1(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.10796915)
      {
         if(f[33] <= 1.96911258)
         {
            if(f[12] <= 28.65508569)
            {
               return -0.00098915;
            }
            else
            {
               return 0.00321709;
            }
         }
         else
         {
            if(f[36] <= 0.08383234)
            {
               return -0.00370675;
            }
            else
            {
               return 0.00504011;
            }
         }
      }
      else
      {
         if(f[37] <= -0.36243804)
         {
            if(f[17] <= -0.07585227)
            {
               return -0.00085670;
            }
            else
            {
               return -0.01579670;
            }
         }
         else
         {
            if(f[17] <= 0.30523150)
            {
               return -0.00409613;
            }
            else
            {
               return 0.00413859;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01697573)
      {
         return 0.01036542;
      }
      else
      {
         if(f[10] <= 2.37265938)
         {
            if(f[23] <= 0.76694485)
            {
               return 0.00584317;
            }
            else
            {
               return 0.00105635;
            }
         }
         else
         {
            return -0.00725955;
         }
      }
   }
}

double AQ_M3_Tree_2(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[37] <= -0.99512552)
      {
         if(f[19] <= 0.21252740)
         {
            return 0.01027887;
         }
         else
         {
            return -0.00799105;
         }
      }
      else
      {
         if(f[37] <= 0.00000000)
         {
            if(f[30] <= 0.42670599)
            {
               return 0.00132250;
            }
            else
            {
               return -0.00384592;
            }
         }
         else
         {
            if(f[15] <= -0.79424397)
            {
               return -0.00472120;
            }
            else
            {
               return 0.00154483;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.19944418)
      {
         if(f[32] <= -2.48645766)
         {
            return -0.01001956;
         }
         else
         {
            if(f[35] <= 1.75000000)
            {
               return 0.00429948;
            }
            else
            {
               return -0.00272737;
            }
         }
      }
      else
      {
         if(f[26] <= 0.89151409)
         {
            if(f[7] <= 2.54675447)
            {
               return 0.00554776;
            }
            else
            {
               return -0.01134406;
            }
         }
         else
         {
            return 0.01703513;
         }
      }
   }
}

double AQ_M3_Tree_3(const double &f[])
{
   if(f[34] <= 2.28114963)
   {
      if(f[12] <= 27.51957754)
      {
         if(f[23] <= 1.28831741)
         {
            return -0.00323053;
         }
         else
         {
            return 0.00161865;
         }
      }
      else
      {
         if(f[16] <= -4.10552404)
         {
            if(f[6] <= 50.83409703)
            {
               return -0.00676285;
            }
            else
            {
               return 0.00384590;
            }
         }
         else
         {
            if(f[18] <= 0.39503866)
            {
               return 0.00147505;
            }
            else
            {
               return -0.00716693;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 1.45660415)
      {
         if(f[14] <= -2.41786999)
         {
            return -0.00893698;
         }
         else
         {
            if(f[7] <= -2.49445745)
            {
               return 0.01426105;
            }
            else
            {
               return 0.00131459;
            }
         }
      }
      else
      {
         if(f[30] <= 0.41388308)
         {
            return 0.00049199;
         }
         else
         {
            if(f[26] <= 2.40485418)
            {
               return 0.01467890;
            }
            else
            {
               return -0.00249421;
            }
         }
      }
   }
}

double AQ_M3_Tree_4(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[14] <= 2.46108944)
      {
         if(f[13] <= 0.01266959)
         {
            if(f[16] <= 7.14084225)
            {
               return -0.00031889;
            }
            else
            {
               return -0.00855199;
            }
         }
         else
         {
            if(f[27] <= 0.08868915)
            {
               return -0.01216822;
            }
            else
            {
               return -0.00343338;
            }
         }
      }
      else
      {
         return 0.00785548;
      }
   }
   else
   {
      if(f[30] <= 0.66548047)
      {
         if(f[23] <= 1.29794487)
         {
            if(f[13] <= 2.12463073)
            {
               return 0.00093986;
            }
            else
            {
               return 0.01202871;
            }
         }
         else
         {
            if(f[12] <= 20.06361682)
            {
               return 0.01058228;
            }
            else
            {
               return -0.00729706;
            }
         }
      }
      else
      {
         if(f[14] <= 0.64890507)
         {
            return 0.01122458;
         }
         else
         {
            if(f[6] <= 33.22627950)
            {
               return 0.00099661;
            }
            else
            {
               return 0.00681542;
            }
         }
      }
   }
}

double AQ_M3_Tree_5(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.11682893)
      {
         if(f[33] <= 1.44642458)
         {
            if(f[22] <= 0.37230103)
            {
               return 0.00335725;
            }
            else
            {
               return -0.00267076;
            }
         }
         else
         {
            return -0.00217209;
         }
      }
      else
      {
         if(f[19] <= 0.41548471)
         {
            if(f[29] <= -1.22359980)
            {
               return 0.00449526;
            }
            else
            {
               return -0.00602245;
            }
         }
         else
         {
            return 0.01020100;
         }
      }
   }
   else
   {
      if(f[34] <= 2.14826558)
      {
         if(f[13] <= 0.48163689)
         {
            if(f[12] <= 22.76584970)
            {
               return 0.01884900;
            }
            else
            {
               return 0.00012124;
            }
         }
         else
         {
            if(f[13] <= 0.50379446)
            {
               return -0.01552121;
            }
            else
            {
               return 0.00049502;
            }
         }
      }
      else
      {
         if(f[18] <= -0.35213131)
         {
            return -0.00469463;
         }
         else
         {
            return 0.00714754;
         }
      }
   }
}

double AQ_M3_Tree_6(const double &f[])
{
   if(f[36] <= 0.11433240)
   {
      if(f[10] <= 2.28550961)
      {
         if(f[20] <= 26.66897292)
         {
            if(f[31] <= 1.19177622)
            {
               return 0.00098288;
            }
            else
            {
               return 0.00581556;
            }
         }
         else
         {
            return -0.00073348;
         }
      }
      else
      {
         return 0.01107432;
      }
   }
   else
   {
      if(f[37] <= -0.36243804)
      {
         if(f[15] <= -0.84857506)
         {
            if(f[23] <= 0.70112474)
            {
               return 0.01813186;
            }
            else
            {
               return -0.00092154;
            }
         }
         else
         {
            if(f[24] <= 0.71887319)
            {
               return -0.01678205;
            }
            else
            {
               return -0.00422215;
            }
         }
      }
      else
      {
         if(f[30] <= 0.57638889)
         {
            if(f[20] <= 39.11188084)
            {
               return -0.00306033;
            }
            else
            {
               return -0.01369207;
            }
         }
         else
         {
            if(f[20] <= 30.27681413)
            {
               return -0.00029465;
            }
            else
            {
               return 0.00707649;
            }
         }
      }
   }
}

double AQ_M3_Tree_7(const double &f[])
{
   if(f[12] <= 27.51957754)
   {
      if(f[10] <= -1.03332460)
      {
         if(f[23] <= 1.19993124)
         {
            if(f[33] <= 1.28737372)
            {
               return -0.01312654;
            }
            else
            {
               return -0.00216660;
            }
         }
         else
         {
            return 0.00305860;
         }
      }
      else
      {
         if(f[33] <= 1.13964295)
         {
            if(f[12] <= 17.47626914)
            {
               return 0.00847653;
            }
            else
            {
               return 0.00020705;
            }
         }
         else
         {
            if(f[31] <= 1.60877854)
            {
               return -0.00431455;
            }
            else
            {
               return 0.00383694;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 28.07967018)
      {
         if(f[24] <= 1.46719172)
         {
            return 0.01106418;
         }
         else
         {
            return -0.00351310;
         }
      }
      else
      {
         if(f[14] <= 2.41089538)
         {
            if(f[33] <= 0.29447248)
            {
               return 0.00250020;
            }
            else
            {
               return -0.00061736;
            }
         }
         else
         {
            return 0.00708773;
         }
      }
   }
}

double AQ_M3_Tree_8(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.10682947)
      {
         return -0.00007810;
      }
      else
      {
         if(f[19] <= 0.41548471)
         {
            return -0.00464438;
         }
         else
         {
            if(f[9] <= 32.18627546)
            {
               return 0.01693858;
            }
            else
            {
               return -0.00301771;
            }
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[9] <= 40.72041234)
         {
            if(f[18] <= -0.17335334)
            {
               return -0.00105368;
            }
            else
            {
               return 0.00848447;
            }
         }
         else
         {
            if(f[6] <= 40.01108332)
            {
               return -0.00793933;
            }
            else
            {
               return 0.00721788;
            }
         }
      }
      else
      {
         if(f[7] <= 0.85354666)
         {
            if(f[10] <= 1.87678917)
            {
               return -0.00105312;
            }
            else
            {
               return -0.01361074;
            }
         }
         else
         {
            if(f[36] <= 0.02311366)
            {
               return 0.01157379;
            }
            else
            {
               return 0.00177735;
            }
         }
      }
   }
}

double AQ_M3_Tree_9(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[38] <= 0.73727734)
      {
         if(f[31] <= 1.93866308)
         {
            if(f[9] <= 46.80529995)
            {
               return -0.00342677;
            }
            else
            {
               return 0.00227895;
            }
         }
         else
         {
            if(f[10] <= -1.56740503)
            {
               return -0.00742870;
            }
            else
            {
               return 0.00636697;
            }
         }
      }
      else
      {
         if(f[13] <= -1.17608864)
         {
            if(f[18] <= 0.09614013)
            {
               return 0.00268227;
            }
            else
            {
               return 0.01594852;
            }
         }
         else
         {
            if(f[14] <= -1.05599956)
            {
               return 0.01038512;
            }
            else
            {
               return -0.00144629;
            }
         }
      }
   }
   else
   {
      if(f[31] <= 0.22170017)
      {
         return 0.00458334;
      }
      else
      {
         if(f[15] <= 3.63198416)
         {
            return -0.00002039;
         }
         else
         {
            if(f[15] <= 4.65396684)
            {
               return 0.01179999;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M3_Tree_10(const double &f[])
{
   if(f[36] <= 0.11682893)
   {
      if(f[13] <= 2.30209863)
      {
         if(f[5] <= -0.00000000)
         {
            if(f[13] <= 0.28734700)
            {
               return 0.00087316;
            }
            else
            {
               return 0.00628292;
            }
         }
         else
         {
            if(f[36] <= 0.02433601)
            {
               return 0.00440648;
            }
            else
            {
               return -0.00121159;
            }
         }
      }
      else
      {
         return 0.01560914;
      }
   }
   else
   {
      if(f[13] <= 1.46698763)
      {
         if(f[38] <= 0.78661891)
         {
            if(f[34] <= 2.00209395)
            {
               return -0.00549411;
            }
            else
            {
               return 0.00058231;
            }
         }
         else
         {
            if(f[13] <= -1.16249194)
            {
               return 0.01217305;
            }
            else
            {
               return -0.00250544;
            }
         }
      }
      else
      {
         if(f[38] <= 0.80644460)
         {
            if(f[12] <= 57.78704303)
            {
               return 0.00873410;
            }
            else
            {
               return -0.00388082;
            }
         }
         else
         {
            return -0.00633346;
         }
      }
   }
}

double AQ_M3_Tree_11(const double &f[])
{
   if(f[19] <= 0.38045097)
   {
      if(f[33] <= 0.03118207)
      {
         if(f[21] <= 0.00562582)
         {
            return 0.00000000;
         }
         else
         {
            if(f[34] <= 0.35958935)
            {
               return 0.01526960;
            }
            else
            {
               return 0.00116967;
            }
         }
      }
      else
      {
         if(f[37] <= 0.96863395)
         {
            if(f[31] <= -0.63162813)
            {
               return 0.00383059;
            }
            else
            {
               return -0.00060644;
            }
         }
         else
         {
            if(f[30] <= 0.32342332)
            {
               return -0.01371008;
            }
            else
            {
               return -0.00185089;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.06540313)
      {
         return -0.00073336;
      }
      else
      {
         if(f[22] <= 0.42048337)
         {
            if(f[21] <= 0.35136722)
            {
               return 0.01088624;
            }
            else
            {
               return -0.00751183;
            }
         }
         else
         {
            if(f[10] <= 0.35702392)
            {
               return 0.01753945;
            }
            else
            {
               return 0.00621111;
            }
         }
      }
   }
}

double AQ_M3_Tree_12(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[13] <= 1.81038234)
      {
         if(f[16] <= -11.68348538)
         {
            return 0.01378184;
         }
         else
         {
            if(f[33] <= 3.96483665)
            {
               return -0.00075924;
            }
            else
            {
               return -0.00493811;
            }
         }
      }
      else
      {
         if(f[13] <= 1.85564864)
         {
            return 0.01670854;
         }
         else
         {
            if(f[13] <= 2.30209863)
            {
               return -0.00231987;
            }
            else
            {
               return 0.00808408;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.32190770)
      {
         if(f[13] <= -1.62418408)
         {
            return 0.00674644;
         }
         else
         {
            if(f[13] <= -1.35239256)
            {
               return -0.01078599;
            }
            else
            {
               return 0.00050982;
            }
         }
      }
      else
      {
         if(f[7] <= 2.12469238)
         {
            if(f[7] <= 0.78064672)
            {
               return 0.00410019;
            }
            else
            {
               return 0.01449882;
            }
         }
         else
         {
            return -0.00374514;
         }
      }
   }
}

double AQ_M3_Tree_13(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.10421836)
      {
         return 0.00022430;
      }
      else
      {
         if(f[38] <= 0.75894213)
         {
            if(f[14] <= 2.65790188)
            {
               return -0.00649314;
            }
            else
            {
               return 0.00855504;
            }
         }
         else
         {
            if(f[22] <= 0.13578917)
            {
               return -0.00765776;
            }
            else
            {
               return 0.00930952;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.72426304)
      {
         if(f[23] <= 0.63939914)
         {
            if(f[22] <= 0.38440663)
            {
               return 0.01222678;
            }
            else
            {
               return -0.00497581;
            }
         }
         else
         {
            if(f[15] <= -2.39870324)
            {
               return -0.00785123;
            }
            else
            {
               return 0.00119818;
            }
         }
      }
      else
      {
         if(f[18] <= -0.39157105)
         {
            return -0.00593645;
         }
         else
         {
            if(f[6] <= 59.58156902)
            {
               return 0.00912161;
            }
            else
            {
               return -0.00422278;
            }
         }
      }
   }
}

double AQ_M3_Tree_14(const double &f[])
{
   if(f[36] <= 0.11301715)
   {
      if(f[13] <= 2.30209863)
      {
         if(f[5] <= -0.00000000)
         {
            if(f[33] <= 0.39455970)
            {
               return 0.00648272;
            }
            else
            {
               return 0.00109482;
            }
         }
         else
         {
            if(f[36] <= 0.03236901)
            {
               return 0.00378952;
            }
            else
            {
               return -0.00147196;
            }
         }
      }
      else
      {
         return 0.01957037;
      }
   }
   else
   {
      if(f[12] <= 26.73400200)
      {
         if(f[25] <= 0.83606557)
         {
            if(f[36] <= 0.20378457)
            {
               return 0.00007383;
            }
            else
            {
               return -0.00754525;
            }
         }
         else
         {
            return -0.00963972;
         }
      }
      else
      {
         if(f[13] <= -0.28157929)
         {
            if(f[10] <= -2.19944371)
            {
               return 0.01318977;
            }
            else
            {
               return -0.00529776;
            }
         }
         else
         {
            if(f[10] <= 2.18073108)
            {
               return 0.00296723;
            }
            else
            {
               return -0.01292914;
            }
         }
      }
   }
}

double AQ_M3_Tree_15(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[24] <= 0.38258755)
         {
            if(f[15] <= 0.68520813)
            {
               return -0.00062400;
            }
            else
            {
               return -0.02471719;
            }
         }
         else
         {
            return -0.00190814;
         }
      }
      else
      {
         if(f[13] <= -1.17608864)
         {
            return 0.00794302;
         }
         else
         {
            if(f[17] <= -0.31417317)
            {
               return 0.00860433;
            }
            else
            {
               return -0.00342494;
            }
         }
      }
   }
   else
   {
      if(f[31] <= 0.22170017)
      {
         if(f[18] <= -0.17787182)
         {
            if(f[37] <= -0.60003554)
            {
               return 0.00815648;
            }
            else
            {
               return -0.00382276;
            }
         }
         else
         {
            if(f[32] <= -0.09967238)
            {
               return 0.01071820;
            }
            else
            {
               return 0.00279218;
            }
         }
      }
      else
      {
         if(f[34] <= 2.72426304)
         {
            return -0.00088224;
         }
         else
         {
            return 0.00515760;
         }
      }
   }
}

double AQ_M3_Tree_16(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[24] <= 0.72261885)
      {
         if(f[30] <= 0.45290517)
         {
            if(f[24] <= 0.61113624)
            {
               return 0.00431669;
            }
            else
            {
               return -0.00449727;
            }
         }
         else
         {
            if(f[12] <= 16.55358385)
            {
               return 0.01363511;
            }
            else
            {
               return -0.00780924;
            }
         }
      }
      else
      {
         if(f[21] <= 0.09853529)
         {
            return -0.00192418;
         }
         else
         {
            if(f[9] <= 32.57861386)
            {
               return 0.00385556;
            }
            else
            {
               return -0.00115399;
            }
         }
      }
   }
   else
   {
      if(f[17] <= -0.85994240)
      {
         return -0.01147632;
      }
      else
      {
         if(f[5] <= -0.00000000)
         {
            if(f[6] <= 21.22672256)
            {
               return -0.00124275;
            }
            else
            {
               return 0.00649940;
            }
         }
         else
         {
            if(f[7] <= 0.82442213)
            {
               return -0.00088649;
            }
            else
            {
               return 0.00369405;
            }
         }
      }
   }
}

double AQ_M3_Tree_17(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[36] <= 0.09589041)
      {
         if(f[13] <= 2.12463073)
         {
            if(f[10] <= -2.19944371)
            {
               return -0.00699200;
            }
            else
            {
               return 0.00116815;
            }
         }
         else
         {
            if(f[34] <= 0.89731927)
            {
               return -0.02075862;
            }
            else
            {
               return -0.00018951;
            }
         }
      }
      else
      {
         if(f[13] <= 1.81038234)
         {
            if(f[37] <= -0.42261826)
            {
               return -0.00547245;
            }
            else
            {
               return -0.00069261;
            }
         }
         else
         {
            if(f[30] <= 0.34254797)
            {
               return -0.00153099;
            }
            else
            {
               return 0.01414494;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.14377407)
      {
         if(f[37] <= 0.69930992)
         {
            return 0.02232019;
         }
         else
         {
            return 0.00235722;
         }
      }
      else
      {
         if(f[23] <= 0.89604251)
         {
            return 0.01561619;
         }
         else
         {
            return -0.01075660;
         }
      }
   }
}

double AQ_M3_Tree_18(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[17] <= 0.86409002)
      {
         if(f[13] <= -1.17608864)
         {
            if(f[28] <= 3.32149473)
            {
               return 0.00161880;
            }
            else
            {
               return -0.00643545;
            }
         }
         else
         {
            if(f[24] <= 0.38258755)
            {
               return -0.01099146;
            }
            else
            {
               return -0.00207635;
            }
         }
      }
      else
      {
         return 0.01255236;
      }
   }
   else
   {
      if(f[34] <= 2.72426304)
      {
         if(f[13] <= 0.48163689)
         {
            if(f[23] <= 1.04485775)
            {
               return 0.01214795;
            }
            else
            {
               return -0.00340369;
            }
         }
         else
         {
            if(f[13] <= 0.66749599)
            {
               return -0.00455273;
            }
            else
            {
               return 0.00073035;
            }
         }
      }
      else
      {
         if(f[18] <= -0.41604672)
         {
            return -0.00872070;
         }
         else
         {
            if(f[19] <= 0.64118797)
            {
               return 0.00846352;
            }
            else
            {
               return -0.00963721;
            }
         }
      }
   }
}

double AQ_M3_Tree_19(const double &f[])
{
   if(f[36] <= 0.03718459)
   {
      if(f[19] <= -0.06420295)
      {
         if(f[6] <= 51.85033893)
         {
            if(f[37] <= 0.96298784)
            {
               return -0.00225149;
            }
            else
            {
               return -0.01820620;
            }
         }
         else
         {
            if(f[36] <= 0.01885992)
            {
               return 0.02451239;
            }
            else
            {
               return -0.00183467;
            }
         }
      }
      else
      {
         if(f[15] <= 3.63198416)
         {
            if(f[9] <= 19.55891640)
            {
               return 0.01215833;
            }
            else
            {
               return 0.00230479;
            }
         }
         else
         {
            return 0.01323022;
         }
      }
   }
   else
   {
      if(f[31] <= 0.29825021)
      {
         return 0.00029479;
      }
      else
      {
         if(f[37] <= -0.17364818)
         {
            if(f[15] <= -0.39612008)
            {
               return 0.00114036;
            }
            else
            {
               return -0.00663601;
            }
         }
         else
         {
            if(f[15] <= -1.24870057)
            {
               return -0.00769810;
            }
            else
            {
               return 0.00020785;
            }
         }
      }
   }
}

double AQ_M3_Tree_20(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[37] <= 0.00000000)
      {
         if(f[13] <= 2.30209863)
         {
            if(f[30] <= 0.41388308)
            {
               return 0.00107258;
            }
            else
            {
               return -0.00374269;
            }
         }
         else
         {
            return 0.01442201;
         }
      }
      else
      {
         if(f[30] <= 0.39821135)
         {
            return -0.00292868;
         }
         else
         {
            if(f[37] <= 0.99845357)
            {
               return 0.00254419;
            }
            else
            {
               return -0.00748455;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.19944418)
      {
         if(f[18] <= -0.48041403)
         {
            return -0.01201003;
         }
         else
         {
            if(f[10] <= -0.82498460)
            {
               return 0.00386182;
            }
            else
            {
               return -0.00199013;
            }
         }
      }
      else
      {
         if(f[27] <= 0.12837838)
         {
            return 0.01421055;
         }
         else
         {
            if(f[6] <= 25.65041500)
            {
               return 0.01083914;
            }
            else
            {
               return 0.00027680;
            }
         }
      }
   }
}

double AQ_M3_Tree_21(const double &f[])
{
   if(f[36] <= 0.01697573)
   {
      if(f[4] <= 2.50000000)
      {
         return 0.01234287;
      }
      else
      {
         if(f[10] <= 0.21522705)
         {
            if(f[36] <= 0.00914598)
            {
               return 0.00846284;
            }
            else
            {
               return -0.00577501;
            }
         }
         else
         {
            return 0.00731176;
         }
      }
   }
   else
   {
      if(f[36] <= 0.11682893)
      {
         if(f[31] <= -0.36769890)
         {
            if(f[30] <= 0.24590256)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00802372;
            }
         }
         else
         {
            if(f[31] <= 1.93866308)
            {
               return -0.00028881;
            }
            else
            {
               return 0.00541344;
            }
         }
      }
      else
      {
         if(f[13] <= -0.09362964)
         {
            if(f[10] <= -2.19944371)
            {
               return 0.00896472;
            }
            else
            {
               return -0.00607486;
            }
         }
         else
         {
            if(f[10] <= 2.28550961)
            {
               return 0.00065069;
            }
            else
            {
               return -0.00884156;
            }
         }
      }
   }
}

double AQ_M3_Tree_22(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[34] <= 0.09682519)
         {
            if(f[33] <= 0.22493399)
            {
               return 0.00193581;
            }
            else
            {
               return -0.00713095;
            }
         }
         else
         {
            if(f[31] <= -0.63162813)
            {
               return 0.00387691;
            }
            else
            {
               return -0.00014128;
            }
         }
      }
      else
      {
         if(f[33] <= 4.31841248)
         {
            if(f[30] <= 0.99049583)
            {
               return 0.00386840;
            }
            else
            {
               return 0.01577683;
            }
         }
         else
         {
            if(f[31] <= 1.70177257)
            {
               return -0.00540305;
            }
            else
            {
               return 0.00699742;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 39.00942517)
      {
         return -0.00647425;
      }
      else
      {
         if(f[31] <= 1.32740741)
         {
            if(f[29] <= -0.44858498)
            {
               return -0.00825601;
            }
            else
            {
               return 0.01561025;
            }
         }
         else
         {
            return -0.01065336;
         }
      }
   }
}

double AQ_M3_Tree_23(const double &f[])
{
   if(f[19] <= 0.38604933)
   {
      if(f[13] <= 0.28734700)
      {
         if(f[12] <= 60.73836417)
         {
            if(f[12] <= 16.79019706)
            {
               return 0.00640613;
            }
            else
            {
               return -0.00215057;
            }
         }
         else
         {
            if(f[10] <= -2.25119714)
            {
               return -0.00653706;
            }
            else
            {
               return 0.01552649;
            }
         }
      }
      else
      {
         if(f[13] <= 0.48163689)
         {
            if(f[12] <= 21.34037924)
            {
               return 0.01534908;
            }
            else
            {
               return 0.00257667;
            }
         }
         else
         {
            if(f[7] <= 0.03183722)
            {
               return 0.00273837;
            }
            else
            {
               return -0.00097665;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.15212339)
      {
         if(f[23] <= 0.83468717)
         {
            return -0.01245693;
         }
         else
         {
            return 0.00212672;
         }
      }
      else
      {
         if(f[32] <= 2.75745142)
         {
            return 0.01551261;
         }
         else
         {
            return 0.00351722;
         }
      }
   }
}

double AQ_M3_Tree_24(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.11433240)
      {
         if(f[20] <= 31.69914329)
         {
            return 0.00151436;
         }
         else
         {
            if(f[31] <= 0.25629291)
            {
               return 0.00102633;
            }
            else
            {
               return -0.00611766;
            }
         }
      }
      else
      {
         if(f[38] <= 0.77296446)
         {
            if(f[19] <= 0.42350414)
            {
               return -0.00636305;
            }
            else
            {
               return 0.00863846;
            }
         }
         else
         {
            if(f[13] <= -1.16249194)
            {
               return 0.01493742;
            }
            else
            {
               return -0.00298520;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.03718459)
      {
         if(f[15] <= 2.84986156)
         {
            if(f[37] <= 0.71473537)
            {
               return 0.00429726;
            }
            else
            {
               return -0.00486391;
            }
         }
         else
         {
            return 0.01409497;
         }
      }
      else
      {
         if(f[31] <= 0.22170017)
         {
            return 0.00312268;
         }
         else
         {
            return -0.00100733;
         }
      }
   }
}

double AQ_M3_Tree_25(const double &f[])
{
   if(f[36] <= 0.03580631)
   {
      if(f[14] <= -0.74675292)
      {
         return -0.00349856;
      }
      else
      {
         if(f[23] <= 1.27869726)
         {
            if(f[15] <= 2.84986156)
            {
               return 0.00402856;
            }
            else
            {
               return 0.01153495;
            }
         }
         else
         {
            if(f[7] <= 0.56478037)
            {
               return 0.00249891;
            }
            else
            {
               return -0.00873982;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 17.47626914)
      {
         if(f[7] <= -0.96829186)
         {
            return 0.02230838;
         }
         else
         {
            if(f[7] <= 1.08979161)
            {
               return 0.00400031;
            }
            else
            {
               return -0.01504149;
            }
         }
      }
      else
      {
         if(f[12] <= 27.57211071)
         {
            if(f[12] <= 26.00118244)
            {
               return -0.00195619;
            }
            else
            {
               return -0.00625149;
            }
         }
         else
         {
            if(f[13] <= -0.28157929)
            {
               return -0.00228963;
            }
            else
            {
               return 0.00142596;
            }
         }
      }
   }
}

double AQ_M3_Tree_26(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[23] <= 1.24611440)
         {
            return -0.00315864;
         }
         else
         {
            if(f[9] <= 24.38343522)
            {
               return 0.00621072;
            }
            else
            {
               return -0.00100155;
            }
         }
      }
      else
      {
         if(f[13] <= -1.17608864)
         {
            if(f[7] <= -1.22431130)
            {
               return -0.00311523;
            }
            else
            {
               return 0.01128291;
            }
         }
         else
         {
            if(f[22] <= 0.13578917)
            {
               return -0.00683106;
            }
            else
            {
               return 0.00155150;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.66548047)
      {
         if(f[37] <= -0.99702681)
         {
            return 0.01321989;
         }
         else
         {
            if(f[13] <= 0.46752996)
            {
               return 0.00689438;
            }
            else
            {
               return -0.00163739;
            }
         }
      }
      else
      {
         if(f[21] <= 0.09853529)
         {
            return 0.00857562;
         }
         else
         {
            return 0.00153805;
         }
      }
   }
}

double AQ_M3_Tree_27(const double &f[])
{
   if(f[13] <= -0.33346201)
   {
      if(f[38] <= 0.71473537)
      {
         if(f[36] <= 0.10305168)
         {
            if(f[13] <= -1.07273244)
            {
               return 0.00184841;
            }
            else
            {
               return -0.00346290;
            }
         }
         else
         {
            if(f[25] <= 0.98497555)
            {
               return -0.00728841;
            }
            else
            {
               return 0.00466894;
            }
         }
      }
      else
      {
         if(f[11] <= -0.00000000)
         {
            if(f[22] <= 0.11191336)
            {
               return -0.00248111;
            }
            else
            {
               return 0.00736933;
            }
         }
         else
         {
            return -0.01216246;
         }
      }
   }
   else
   {
      if(f[31] <= 0.21256039)
      {
         if(f[18] <= -0.44386161)
         {
            return -0.00633432;
         }
         else
         {
            if(f[24] <= 2.10239985)
            {
               return 0.00436751;
            }
            else
            {
               return -0.00871657;
            }
         }
      }
      else
      {
         if(f[31] <= 1.17828772)
         {
            return -0.00164764;
         }
         else
         {
            return 0.00279344;
         }
      }
   }
}

double AQ_M3_Tree_28(const double &f[])
{
   if(f[36] <= 0.10682947)
   {
      if(f[13] <= 2.30209863)
      {
         if(f[13] <= 1.94361476)
         {
            if(f[30] <= 0.25487816)
            {
               return -0.00200242;
            }
            else
            {
               return 0.00150359;
            }
         }
         else
         {
            if(f[20] <= 39.35595246)
            {
               return -0.01527760;
            }
            else
            {
               return 0.00856314;
            }
         }
      }
      else
      {
         return 0.01429997;
      }
   }
   else
   {
      if(f[13] <= 1.81038234)
      {
         if(f[37] <= -0.35222909)
         {
            if(f[17] <= -0.08437129)
            {
               return 0.00197610;
            }
            else
            {
               return -0.00984254;
            }
         }
         else
         {
            if(f[15] <= -1.33710657)
            {
               return -0.00792532;
            }
            else
            {
               return 0.00091507;
            }
         }
      }
      else
      {
         if(f[38] <= 0.80644460)
         {
            if(f[13] <= 2.50439076)
            {
               return 0.01212929;
            }
            else
            {
               return -0.00728778;
            }
         }
         else
         {
            return -0.01222583;
         }
      }
   }
}

double AQ_M3_Tree_29(const double &f[])
{
   if(f[36] <= 0.03580631)
   {
      if(f[15] <= 2.84986156)
      {
         if(f[33] <= 0.81088264)
         {
            return 0.00367730;
         }
         else
         {
            if(f[28] <= 1.86164162)
            {
               return -0.00992395;
            }
            else
            {
               return 0.00021991;
            }
         }
      }
      else
      {
         if(f[23] <= 1.14557740)
         {
            return 0.01474921;
         }
         else
         {
            if(f[28] <= 2.26819567)
            {
               return -0.00735850;
            }
            else
            {
               return 0.00996726;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 0.09306783)
      {
         if(f[37] <= -0.20576497)
         {
            if(f[8] <= 0.00000000)
            {
               return -0.00131092;
            }
            else
            {
               return -0.01492242;
            }
         }
         else
         {
            return -0.00021368;
         }
      }
      else
      {
         if(f[24] <= 0.44294900)
         {
            if(f[29] <= -0.75297516)
            {
               return 0.01396868;
            }
            else
            {
               return -0.00938458;
            }
         }
         else
         {
            return 0.00008125;
         }
      }
   }
}

double AQ_M3_Tree_30(const double &f[])
{
   if(f[38] <= 0.78661891)
   {
      if(f[13] <= 1.82018198)
      {
         if(f[0] <= 0.86650000)
         {
            if(f[13] <= -0.33346201)
            {
               return -0.00204283;
            }
            else
            {
               return 0.00049135;
            }
         }
         else
         {
            return -0.00662376;
         }
      }
      else
      {
         if(f[7] <= 1.89197920)
         {
            return 0.00872489;
         }
         else
         {
            return -0.00586202;
         }
      }
   }
   else
   {
      if(f[13] <= -1.17608864)
      {
         if(f[7] <= -1.22431130)
         {
            return -0.00066051;
         }
         else
         {
            if(f[6] <= 40.01108332)
            {
               return 0.01414301;
            }
            else
            {
               return -0.00298485;
            }
         }
      }
      else
      {
         if(f[37] <= 0.01090744)
         {
            if(f[14] <= -1.05599956)
            {
               return 0.01176592;
            }
            else
            {
               return -0.00345637;
            }
         }
         else
         {
            if(f[19] <= -0.28321662)
            {
               return -0.01087907;
            }
            else
            {
               return 0.00466483;
            }
         }
      }
   }
}

double AQ_M3_Tree_31(const double &f[])
{
   if(f[36] <= 0.12915129)
   {
      if(f[18] <= -0.19347131)
      {
         if(f[28] <= 2.65614327)
         {
            if(f[25] <= 0.85882353)
            {
               return -0.00642920;
            }
            else
            {
               return 0.00007280;
            }
         }
         else
         {
            return 0.00214490;
         }
      }
      else
      {
         if(f[32] <= -0.66666667)
         {
            if(f[36] <= 0.03402187)
            {
               return -0.00123788;
            }
            else
            {
               return 0.00890667;
            }
         }
         else
         {
            if(f[36] <= 0.03125872)
            {
               return 0.00299224;
            }
            else
            {
               return -0.00021511;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.42088671)
      {
         if(f[29] <= -0.10544348)
         {
            return 0.00734674;
         }
         else
         {
            return -0.02435294;
         }
      }
      else
      {
         if(f[10] <= -0.41863633)
         {
            return -0.00480570;
         }
         else
         {
            if(f[10] <= -0.12075104)
            {
               return 0.00690081;
            }
            else
            {
               return -0.00093852;
            }
         }
      }
   }
}

double AQ_M3_Tree_32(const double &f[])
{
   if(f[36] <= 0.03718459)
   {
      if(f[17] <= -0.15184644)
      {
         if(f[10] <= -0.15203881)
         {
            if(f[10] <= -0.82498460)
            {
               return -0.00045647;
            }
            else
            {
               return -0.01125957;
            }
         }
         else
         {
            return 0.00178855;
         }
      }
      else
      {
         if(f[15] <= 3.99175502)
         {
            return 0.00341206;
         }
         else
         {
            return 0.01355813;
         }
      }
   }
   else
   {
      if(f[16] <= 0.41822864)
      {
         if(f[12] <= 19.92660539)
         {
            return 0.00735234;
         }
         else
         {
            if(f[12] <= 33.69457667)
            {
               return -0.00281633;
            }
            else
            {
               return 0.00316729;
            }
         }
      }
      else
      {
         if(f[9] <= 19.94710645)
         {
            if(f[23] <= 1.00565095)
            {
               return -0.00973495;
            }
            else
            {
               return -0.00086937;
            }
         }
         else
         {
            if(f[16] <= 2.69083750)
            {
               return -0.00392511;
            }
            else
            {
               return 0.00024954;
            }
         }
      }
   }
}

double AQ_M3_Tree_33(const double &f[])
{
   if(f[36] <= 0.20710059)
   {
      if(f[36] <= 0.01938810)
      {
         if(f[10] <= -2.25119714)
         {
            return -0.01335640;
         }
         else
         {
            if(f[12] <= 35.35314357)
            {
               return 0.00161768;
            }
            else
            {
               return 0.00832525;
            }
         }
      }
      else
      {
         if(f[5] <= -0.00000000)
         {
            if(f[16] <= -4.44856144)
            {
               return -0.00121117;
            }
            else
            {
               return 0.00325772;
            }
         }
         else
         {
            if(f[23] <= 1.60062222)
            {
               return -0.00145041;
            }
            else
            {
               return 0.00866975;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 21.02493360)
      {
         return -0.01057700;
      }
      else
      {
         if(f[10] <= -1.80383618)
         {
            if(f[9] <= 33.87882553)
            {
               return -0.02051573;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[36] <= 0.22047244)
            {
               return -0.00537341;
            }
            else
            {
               return 0.00246079;
            }
         }
      }
   }
}

double AQ_M3_Tree_34(const double &f[])
{
   if(f[31] <= 1.25672059)
   {
      if(f[31] <= -0.49228935)
      {
         if(f[30] <= 0.39080460)
         {
            if(f[24] <= 0.56595689)
            {
               return 0.01447539;
            }
            else
            {
               return -0.00093653;
            }
         }
         else
         {
            if(f[33] <= 0.98241086)
            {
               return 0.00204240;
            }
            else
            {
               return 0.01248310;
            }
         }
      }
      else
      {
         if(f[33] <= 2.06201439)
         {
            if(f[10] <= 1.00552722)
            {
               return 0.00021155;
            }
            else
            {
               return -0.00315796;
            }
         }
         else
         {
            if(f[13] <= 0.65354608)
            {
               return -0.00528272;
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
      if(f[37] <= 0.00000000)
      {
         if(f[10] <= -1.45849201)
         {
            return -0.01026742;
         }
         else
         {
            return 0.00060447;
         }
      }
      else
      {
         if(f[14] <= 0.03572665)
         {
            return -0.00550311;
         }
         else
         {
            return 0.00561957;
         }
      }
   }
}

double AQ_M3_Tree_35(const double &f[])
{
   if(f[38] <= 0.78661891)
   {
      if(f[13] <= -0.20155778)
      {
         if(f[36] <= 0.10682947)
         {
            return -0.00002169;
         }
         else
         {
            if(f[10] <= -2.19944371)
            {
               return 0.01063571;
            }
            else
            {
               return -0.00767870;
            }
         }
      }
      else
      {
         if(f[13] <= -0.04800660)
         {
            if(f[12] <= 25.93027656)
            {
               return -0.00299900;
            }
            else
            {
               return 0.01481170;
            }
         }
         else
         {
            return -0.00013405;
         }
      }
   }
   else
   {
      if(f[36] <= 0.20864382)
      {
         if(f[18] <= 0.00880382)
         {
            if(f[33] <= 4.31841248)
            {
               return 0.00251250;
            }
            else
            {
               return -0.00891094;
            }
         }
         else
         {
            if(f[24] <= 0.59401310)
            {
               return -0.00084017;
            }
            else
            {
               return 0.00859029;
            }
         }
      }
      else
      {
         if(f[13] <= -1.16249194)
         {
            return 0.00895327;
         }
         else
         {
            return -0.00850275;
         }
      }
   }
}

double AQ_M3_Tree_36(const double &f[])
{
   if(f[19] <= 0.38045097)
   {
      if(f[33] <= 0.02166589)
      {
         if(f[34] <= 0.40727750)
         {
            return 0.01192958;
         }
         else
         {
            if(f[23] <= 1.00342853)
            {
               return 0.00451346;
            }
            else
            {
               return -0.00821801;
            }
         }
      }
      else
      {
         if(f[38] <= -0.83146961)
         {
            if(f[24] <= 2.23572002)
            {
               return -0.00322204;
            }
            else
            {
               return 0.00506089;
            }
         }
         else
         {
            if(f[37] <= 0.97381904)
            {
               return 0.00041053;
            }
            else
            {
               return -0.00376282;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.43285294)
      {
         return -0.01633978;
      }
      else
      {
         if(f[9] <= 29.08790713)
         {
            if(f[23] <= 1.35961988)
            {
               return -0.00187010;
            }
            else
            {
               return 0.01094040;
            }
         }
         else
         {
            if(f[6] <= 54.65709963)
            {
               return 0.01084978;
            }
            else
            {
               return -0.00377912;
            }
         }
      }
   }
}

double AQ_M3_Tree_37(const double &f[])
{
   if(f[36] <= 0.03751239)
   {
      if(f[17] <= -0.20089687)
      {
         return -0.00172665;
      }
      else
      {
         if(f[7] <= 2.43588101)
         {
            if(f[10] <= -1.91201030)
            {
               return -0.00484611;
            }
            else
            {
               return 0.00477444;
            }
         }
         else
         {
            if(f[38] <= -0.39271506)
            {
               return -0.02071012;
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
      if(f[5] <= -0.00000000)
      {
         if(f[12] <= 19.92660539)
         {
            if(f[10] <= -0.66147167)
            {
               return -0.00036624;
            }
            else
            {
               return 0.01227354;
            }
         }
         else
         {
            if(f[12] <= 30.84126995)
            {
               return -0.00328906;
            }
            else
            {
               return 0.00324333;
            }
         }
      }
      else
      {
         if(f[31] <= -0.69938514)
         {
            return 0.00394284;
         }
         else
         {
            if(f[37] <= 0.54643492)
            {
               return -0.00390946;
            }
            else
            {
               return 0.00021512;
            }
         }
      }
   }
}

double AQ_M3_Tree_38(const double &f[])
{
   if(f[38] <= 0.95032354)
   {
      if(f[7] <= -1.26496403)
      {
         if(f[7] <= -1.51284343)
         {
            if(f[22] <= 0.26427631)
            {
               return 0.00232390;
            }
            else
            {
               return -0.00642320;
            }
         }
         else
         {
            if(f[34] <= 5.00000000)
            {
               return -0.01470714;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[7] <= -0.33376821)
         {
            if(f[37] <= -0.98279652)
            {
               return 0.01334487;
            }
            else
            {
               return 0.00179420;
            }
         }
         else
         {
            if(f[36] <= 0.02433601)
            {
               return 0.00476884;
            }
            else
            {
               return -0.00123342;
            }
         }
      }
   }
   else
   {
      if(f[22] <= 0.02985075)
      {
         if(f[33] <= 0.80184394)
         {
            return -0.01394913;
         }
         else
         {
            return 0.00450058;
         }
      }
      else
      {
         if(f[4] <= 3.50000000)
         {
            return 0.00266132;
         }
         else
         {
            return 0.00948900;
         }
      }
   }
}

double AQ_M3_Tree_39(const double &f[])
{
   if(f[38] <= 0.78661891)
   {
      if(f[13] <= 1.81038234)
      {
         if(f[36] <= 0.08651766)
         {
            if(f[7] <= 2.26308302)
            {
               return 0.00050591;
            }
            else
            {
               return -0.00866047;
            }
         }
         else
         {
            if(f[13] <= -0.20155778)
            {
               return -0.00582688;
            }
            else
            {
               return -0.00070198;
            }
         }
      }
      else
      {
         if(f[13] <= 1.94361476)
         {
            return 0.01221751;
         }
         else
         {
            return 0.00162558;
         }
      }
   }
   else
   {
      if(f[23] <= 1.15191430)
      {
         if(f[13] <= -1.17608864)
         {
            if(f[6] <= 48.35243850)
            {
               return 0.01262258;
            }
            else
            {
               return -0.00753904;
            }
         }
         else
         {
            if(f[34] <= 2.23356320)
            {
               return 0.00039032;
            }
            else
            {
               return 0.00878450;
            }
         }
      }
      else
      {
         if(f[23] <= 1.28831741)
         {
            return -0.00766066;
         }
         else
         {
            return 0.00178639;
         }
      }
   }
}

double AQ_M3_Tree_40(const double &f[])
{
   if(f[37] <= 0.01090744)
   {
      if(f[30] <= 0.41818182)
      {
         if(f[24] <= 1.35679139)
         {
            return 0.00349086;
         }
         else
         {
            return -0.00429703;
         }
      }
      else
      {
         if(f[36] <= 0.14249364)
         {
            return -0.00101389;
         }
         else
         {
            if(f[24] <= 0.74028433)
            {
               return -0.01544852;
            }
            else
            {
               return -0.00120066;
            }
         }
      }
   }
   else
   {
      if(f[14] <= 0.00000000)
      {
         if(f[12] <= 46.77949997)
         {
            if(f[10] <= -1.15332190)
            {
               return 0.00395083;
            }
            else
            {
               return -0.00420663;
            }
         }
         else
         {
            if(f[23] <= 1.08786262)
            {
               return 0.01449955;
            }
            else
            {
               return -0.00152050;
            }
         }
      }
      else
      {
         if(f[12] <= 48.34517201)
         {
            if(f[18] <= 0.05393755)
            {
               return 0.00001387;
            }
            else
            {
               return 0.00596124;
            }
         }
         else
         {
            return -0.00391262;
         }
      }
   }
}

double AQ_M3_Tree_41(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[7] <= 2.54675447)
         {
            if(f[7] <= 0.80952251)
            {
               return -0.00072078;
            }
            else
            {
               return 0.00260109;
            }
         }
         else
         {
            if(f[6] <= 40.51622535)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01796929;
            }
         }
      }
      else
      {
         if(f[6] <= 17.77414221)
         {
            return 0.01058446;
         }
         else
         {
            if(f[31] <= 2.05452288)
            {
               return 0.00133838;
            }
            else
            {
               return 0.01297227;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 2.09914508)
      {
         if(f[31] <= 0.10548402)
         {
            return 0.00000000;
         }
         else
         {
            if(f[15] <= -2.13438698)
            {
               return 0.00461792;
            }
            else
            {
               return -0.01024576;
            }
         }
      }
      else
      {
         if(f[38] <= -0.94331138)
         {
            return 0.02207069;
         }
         else
         {
            return -0.00105740;
         }
      }
   }
}

double AQ_M3_Tree_42(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[34] <= 0.04437188)
      {
         if(f[12] <= 20.06361682)
         {
            if(f[23] <= 0.98379054)
            {
               return -0.00820868;
            }
            else
            {
               return 0.01324627;
            }
         }
         else
         {
            if(f[12] <= 33.64186387)
            {
               return -0.01084201;
            }
            else
            {
               return -0.00004705;
            }
         }
      }
      else
      {
         if(f[24] <= 0.45248102)
         {
            if(f[29] <= -0.71807749)
            {
               return 0.00782742;
            }
            else
            {
               return -0.00734235;
            }
         }
         else
         {
            if(f[36] <= 0.21265823)
            {
               return 0.00066363;
            }
            else
            {
               return -0.00426737;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.14377407)
      {
         if(f[28] <= 2.86126918)
         {
            return 0.02422186;
         }
         else
         {
            return 0.00356532;
         }
      }
      else
      {
         if(f[23] <= 0.89604251)
         {
            return 0.01462970;
         }
         else
         {
            return -0.01067146;
         }
      }
   }
}

double AQ_M3_Tree_43(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[37] <= -0.99512552)
      {
         if(f[19] <= 0.21252740)
         {
            return 0.00949504;
         }
         else
         {
            return -0.00589942;
         }
      }
      else
      {
         if(f[15] <= -1.33710657)
         {
            if(f[26] <= 0.03584222)
            {
               return 0.00714371;
            }
            else
            {
               return -0.00487514;
            }
         }
         else
         {
            if(f[37] <= 0.00000000)
            {
               return -0.00226035;
            }
            else
            {
               return 0.00065977;
            }
         }
      }
   }
   else
   {
      if(f[17] <= -0.90182338)
      {
         if(f[30] <= 0.14942691)
         {
            return -0.01315201;
         }
         else
         {
            return 0.00780083;
         }
      }
      else
      {
         if(f[37] <= -0.70710678)
         {
            if(f[25] <= 0.72222222)
            {
               return -0.00761268;
            }
            else
            {
               return 0.00174190;
            }
         }
         else
         {
            if(f[7] <= -2.49445745)
            {
               return 0.01655004;
            }
            else
            {
               return 0.00296650;
            }
         }
      }
   }
}

double AQ_M3_Tree_44(const double &f[])
{
   if(f[33] <= 0.15652400)
   {
      if(f[9] <= 16.87783446)
      {
         return -0.00507206;
      }
      else
      {
         if(f[15] <= -0.06735675)
         {
            return 0.00000000;
         }
         else
         {
            if(f[37] <= -0.11969653)
            {
               return 0.00064019;
            }
            else
            {
               return 0.00768158;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 0.31088057)
      {
         if(f[23] <= 0.88591375)
         {
            if(f[21] <= 0.24719463)
            {
               return -0.00393672;
            }
            else
            {
               return -0.01347105;
            }
         }
         else
         {
            if(f[26] <= 0.03933690)
            {
               return 0.01000078;
            }
            else
            {
               return -0.00169862;
            }
         }
      }
      else
      {
         if(f[10] <= 0.04537003)
         {
            if(f[37] <= -0.99512552)
            {
               return 0.00712610;
            }
            else
            {
               return -0.00165544;
            }
         }
         else
         {
            if(f[37] <= -0.54643492)
            {
               return 0.00505659;
            }
            else
            {
               return 0.00018355;
            }
         }
      }
   }
}

double AQ_M3_Tree_45(const double &f[])
{
   if(f[36] <= 0.20710059)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[13] <= -0.20155778)
         {
            if(f[13] <= -1.59202607)
            {
               return 0.00212413;
            }
            else
            {
               return -0.00283589;
            }
         }
         else
         {
            if(f[13] <= -0.04800660)
            {
               return 0.00700769;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[18] <= -0.09642824)
         {
            if(f[33] <= 1.89228599)
            {
               return 0.00021383;
            }
            else
            {
               return -0.01079857;
            }
         }
         else
         {
            if(f[9] <= 26.09600995)
            {
               return 0.00892192;
            }
            else
            {
               return 0.00205605;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 50.86347881)
      {
         if(f[21] <= 0.39605562)
         {
            return -0.00595380;
         }
         else
         {
            return 0.00487727;
         }
      }
      else
      {
         if(f[19] <= 0.09388974)
         {
            return 0.01853973;
         }
         else
         {
            return -0.00279428;
         }
      }
   }
}

double AQ_M3_Tree_46(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[14] <= 2.23518959)
      {
         if(f[36] <= 0.10682947)
         {
            if(f[22] <= 0.37230103)
            {
               return 0.00115159;
            }
            else
            {
               return -0.00491069;
            }
         }
         else
         {
            if(f[18] <= 0.22943478)
            {
               return -0.00486111;
            }
            else
            {
               return 0.00310960;
            }
         }
      }
      else
      {
         if(f[18] <= 0.30631939)
         {
            if(f[12] <= 44.90182988)
            {
               return 0.01385409;
            }
            else
            {
               return -0.01066133;
            }
         }
         else
         {
            return -0.00047624;
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[22] <= 0.02817306)
         {
            return -0.00865248;
         }
         else
         {
            if(f[18] <= -0.18519412)
            {
               return -0.00334364;
            }
            else
            {
               return 0.00643479;
            }
         }
      }
      else
      {
         if(f[31] <= -0.67233787)
         {
            return 0.00720736;
         }
         else
         {
            return -0.00049116;
         }
      }
   }
}

double AQ_M3_Tree_47(const double &f[])
{
   if(f[36] <= 0.02433601)
   {
      if(f[7] <= 0.67456547)
      {
         if(f[38] <= -0.06540313)
         {
            if(f[36] <= 0.01053255)
            {
               return 0.00831071;
            }
            else
            {
               return -0.00555805;
            }
         }
         else
         {
            if(f[20] <= 38.62097156)
            {
               return 0.00821034;
            }
            else
            {
               return -0.00520560;
            }
         }
      }
      else
      {
         return 0.00856376;
      }
   }
   else
   {
      if(f[13] <= -0.21613106)
      {
         if(f[13] <= -1.58007714)
         {
            if(f[10] <= -1.94090098)
            {
               return 0.01190199;
            }
            else
            {
               return 0.00092085;
            }
         }
         else
         {
            if(f[24] <= 1.10522054)
            {
               return -0.00535038;
            }
            else
            {
               return -0.00043534;
            }
         }
      }
      else
      {
         if(f[18] <= -0.50195345)
         {
            return -0.01184709;
         }
         else
         {
            if(f[34] <= 0.07930283)
            {
               return -0.00432900;
            }
            else
            {
               return 0.00119837;
            }
         }
      }
   }
}

double AQ_M3_Tree_48(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[30] <= 0.32812500)
      {
         if(f[6] <= 37.68329370)
         {
            if(f[36] <= 0.12633479)
            {
               return -0.00378045;
            }
            else
            {
               return 0.00377408;
            }
         }
         else
         {
            if(f[36] <= 0.07547170)
            {
               return 0.00921224;
            }
            else
            {
               return -0.00164690;
            }
         }
      }
      else
      {
         if(f[31] <= -0.95121911)
         {
            return 0.01418680;
         }
         else
         {
            if(f[27] <= 0.20832061)
            {
               return 0.01019344;
            }
            else
            {
               return 0.00100227;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -12.83896743)
      {
         return 0.01493076;
      }
      else
      {
         if(f[13] <= 0.66749599)
         {
            if(f[37] <= 0.01090744)
            {
               return -0.00324822;
            }
            else
            {
               return 0.00029734;
            }
         }
         else
         {
            if(f[9] <= 35.98390338)
            {
               return 0.00238921;
            }
            else
            {
               return -0.00181217;
            }
         }
      }
   }
}

double AQ_M3_Tree_49(const double &f[])
{
   if(f[34] <= 0.02332491)
   {
      if(f[12] <= 22.23201819)
      {
         return 0.00190603;
      }
      else
      {
         if(f[12] <= 34.94678224)
         {
            if(f[27] <= 0.04537252)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01833429;
            }
         }
         else
         {
            return -0.00009505;
         }
      }
   }
   else
   {
      if(f[36] <= 0.11682893)
      {
         if(f[5] <= -0.00000000)
         {
            if(f[17] <= -0.90182338)
            {
               return -0.01145609;
            }
            else
            {
               return 0.00313884;
            }
         }
         else
         {
            if(f[36] <= 0.02433601)
            {
               return 0.00511868;
            }
            else
            {
               return -0.00100991;
            }
         }
      }
      else
      {
         if(f[10] <= -2.19944371)
         {
            if(f[28] <= 2.78860425)
            {
               return 0.00048187;
            }
            else
            {
               return 0.02049623;
            }
         }
         else
         {
            if(f[10] <= -0.85487096)
            {
               return -0.00589419;
            }
            else
            {
               return -0.00069595;
            }
         }
      }
   }
}

double AQ_M3_Tree_50(const double &f[])
{
   if(f[34] <= 2.49333787)
   {
      if(f[33] <= 0.22493399)
      {
         if(f[30] <= 0.34706872)
         {
            if(f[22] <= 0.11889428)
            {
               return -0.01269157;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[16] <= 0.09378971)
            {
               return 0.00641989;
            }
            else
            {
               return 0.00050949;
            }
         }
      }
      else
      {
         if(f[13] <= -2.09501002)
         {
            return -0.01253709;
         }
         else
         {
            return -0.00102213;
         }
      }
   }
   else
   {
      if(f[10] <= 0.22957139)
      {
         if(f[33] <= 1.96911258)
         {
            if(f[36] <= 0.13592233)
            {
               return 0.00647348;
            }
            else
            {
               return -0.00361571;
            }
         }
         else
         {
            if(f[18] <= -0.03530460)
            {
               return -0.00895408;
            }
            else
            {
               return 0.00116463;
            }
         }
      }
      else
      {
         if(f[36] <= 0.04794644)
         {
            return 0.00891796;
         }
         else
         {
            return 0.00095280;
         }
      }
   }
}

double AQ_M3_Tree_51(const double &f[])
{
   if(f[34] <= 0.02054430)
   {
      if(f[28] <= 2.06699798)
      {
         if(f[25] <= 0.82418807)
         {
            return 0.01485512;
         }
         else
         {
            return -0.00649918;
         }
      }
      else
      {
         if(f[7] <= 0.56478037)
         {
            return -0.01213659;
         }
         else
         {
            return 0.00074508;
         }
      }
   }
   else
   {
      if(f[36] <= 0.03580631)
      {
         if(f[17] <= -0.16885138)
         {
            if(f[8] <= -0.00000000)
            {
               return -0.00454742;
            }
            else
            {
               return 0.00179875;
            }
         }
         else
         {
            if(f[9] <= 19.55891640)
            {
               return 0.01233670;
            }
            else
            {
               return 0.00301086;
            }
         }
      }
      else
      {
         if(f[16] <= 0.46388657)
         {
            if(f[37] <= -0.98658463)
            {
               return 0.01133140;
            }
            else
            {
               return 0.00038819;
            }
         }
         else
         {
            if(f[37] <= -0.18436925)
            {
               return -0.00471951;
            }
            else
            {
               return 0.00020434;
            }
         }
      }
   }
}

double AQ_M3_Tree_52(const double &f[])
{
   if(f[33] <= 0.02166589)
   {
      if(f[31] <= 0.40733667)
      {
         return 0.01225784;
      }
      else
      {
         if(f[24] <= 0.80696809)
         {
            return -0.00691273;
         }
         else
         {
            if(f[10] <= -0.82498460)
            {
               return -0.00327864;
            }
            else
            {
               return 0.01197258;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -1.59202607)
      {
         if(f[10] <= 0.68024932)
         {
            if(f[9] <= 22.31872258)
            {
               return 0.01236554;
            }
            else
            {
               return 0.00257884;
            }
         }
         else
         {
            if(f[24] <= 0.70494823)
            {
               return 0.00484614;
            }
            else
            {
               return -0.01133423;
            }
         }
      }
      else
      {
         if(f[24] <= 0.38258755)
         {
            if(f[31] <= 0.37215341)
            {
               return 0.00020144;
            }
            else
            {
               return -0.01607813;
            }
         }
         else
         {
            if(f[19] <= 0.39263645)
            {
               return -0.00029150;
            }
            else
            {
               return 0.00415483;
            }
         }
      }
   }
}

double AQ_M3_Tree_53(const double &f[])
{
   if(f[16] <= -12.83896743)
   {
      if(f[36] <= 0.04597701)
      {
         return -0.00395061;
      }
      else
      {
         if(f[34] <= 5.00000000)
         {
            return 0.02382667;
         }
         else
         {
            return 0.00051197;
         }
      }
   }
   else
   {
      if(f[13] <= -1.52000881)
      {
         if(f[10] <= 1.08304761)
         {
            if(f[36] <= 0.08651766)
            {
               return 0.00679355;
            }
            else
            {
               return 0.00005798;
            }
         }
         else
         {
            if(f[16] <= 2.89387299)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01941206;
            }
         }
      }
      else
      {
         if(f[13] <= -0.33346201)
         {
            if(f[12] <= 16.79019706)
            {
               return 0.00774935;
            }
            else
            {
               return -0.00263550;
            }
         }
         else
         {
            if(f[31] <= 0.22170017)
            {
               return 0.00208094;
            }
            else
            {
               return -0.00041190;
            }
         }
      }
   }
}

double AQ_M3_Tree_54(const double &f[])
{
   if(f[36] <= 0.11682893)
   {
      if(f[10] <= -2.19944371)
      {
         return -0.00632689;
      }
      else
      {
         if(f[7] <= -0.33376821)
         {
            if(f[12] <= 62.43180126)
            {
               return 0.00241908;
            }
            else
            {
               return 0.02676506;
            }
         }
         else
         {
            if(f[36] <= 0.02433601)
            {
               return 0.00409741;
            }
            else
            {
               return -0.00077372;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.26496403)
      {
         if(f[18] <= 0.24537829)
         {
            return -0.01010729;
         }
         else
         {
            if(f[12] <= 29.73248784)
            {
               return -0.00752419;
            }
            else
            {
               return 0.01460495;
            }
         }
      }
      else
      {
         if(f[13] <= 0.44071040)
         {
            if(f[14] <= -0.72548802)
            {
               return 0.00535744;
            }
            else
            {
               return -0.00362053;
            }
         }
         else
         {
            if(f[38] <= 0.69930992)
            {
               return 0.00454602;
            }
            else
            {
               return -0.00364255;
            }
         }
      }
   }
}

double AQ_M3_Tree_55(const double &f[])
{
   if(f[38] <= 0.78661891)
   {
      if(f[7] <= -2.49445745)
      {
         if(f[6] <= 37.89641518)
         {
            return -0.00209820;
         }
         else
         {
            return 0.01349268;
         }
      }
      else
      {
         if(f[33] <= 0.27697208)
         {
            if(f[16] <= 3.88370718)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00789892;
            }
         }
         else
         {
            if(f[34] <= 0.16216944)
            {
               return -0.00657829;
            }
            else
            {
               return -0.00081441;
            }
         }
      }
   }
   else
   {
      if(f[33] <= 4.31841248)
      {
         if(f[36] <= 0.22273784)
         {
            if(f[29] <= 1.36268732)
            {
               return 0.00295149;
            }
            else
            {
               return 0.00919888;
            }
         }
         else
         {
            if(f[15] <= -0.32282855)
            {
               return 0.00417742;
            }
            else
            {
               return -0.00912390;
            }
         }
      }
      else
      {
         if(f[31] <= 1.70177257)
         {
            return -0.00623017;
         }
         else
         {
            return 0.00497504;
         }
      }
   }
}

double AQ_M3_Tree_56(const double &f[])
{
   if(f[31] <= -0.65147677)
   {
      if(f[22] <= 0.66224086)
      {
         if(f[37] <= 0.97381904)
         {
            return 0.00569273;
         }
         else
         {
            return -0.00489483;
         }
      }
      else
      {
         if(f[31] <= -1.13838280)
         {
            return -0.01612350;
         }
         else
         {
            return 0.00047818;
         }
      }
   }
   else
   {
      if(f[18] <= -0.26640738)
      {
         if(f[33] <= 2.21238954)
         {
            if(f[6] <= 19.06283850)
            {
               return -0.01106124;
            }
            else
            {
               return 0.00024266;
            }
         }
         else
         {
            if(f[35] <= 1.66151299)
            {
               return -0.00477401;
            }
            else
            {
               return -0.01611544;
            }
         }
      }
      else
      {
         if(f[23] <= 0.75994243)
         {
            if(f[0] <= 0.69950000)
            {
               return 0.00657511;
            }
            else
            {
               return -0.00023721;
            }
         }
         else
         {
            if(f[33] <= 0.07075459)
            {
               return 0.00311896;
            }
            else
            {
               return -0.00121394;
            }
         }
      }
   }
}

double AQ_M3_Tree_57(const double &f[])
{
   if(f[31] <= -0.26221006)
   {
      if(f[10] <= -0.19727536)
      {
         return 0.00000000;
      }
      else
      {
         if(f[35] <= 1.38502622)
         {
            if(f[21] <= -0.12235371)
            {
               return 0.00453676;
            }
            else
            {
               return -0.00377683;
            }
         }
         else
         {
            if(f[0] <= 0.75250000)
            {
               return 0.01213561;
            }
            else
            {
               return 0.00089703;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.38045097)
      {
         if(f[7] <= -0.33376821)
         {
            if(f[12] <= 21.20982692)
            {
               return 0.00770186;
            }
            else
            {
               return -0.00038999;
            }
         }
         else
         {
            if(f[7] <= 1.16363340)
            {
               return -0.00295044;
            }
            else
            {
               return 0.00023099;
            }
         }
      }
      else
      {
         if(f[37] <= 0.06540313)
         {
            return -0.00093200;
         }
         else
         {
            if(f[18] <= 0.29671280)
            {
               return 0.01270196;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M3_Tree_58(const double &f[])
{
   if(f[24] <= 0.45248102)
   {
      if(f[17] <= -0.49837153)
      {
         if(f[36] <= 0.03685625)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02526616;
         }
      }
      else
      {
         if(f[23] <= 1.15191430)
         {
            if(f[36] <= 0.11965812)
            {
               return -0.00063530;
            }
            else
            {
               return -0.01142996;
            }
         }
         else
         {
            if(f[32] <= -0.40058645)
            {
               return 0.00063823;
            }
            else
            {
               return -0.02184275;
            }
         }
      }
   }
   else
   {
      if(f[17] <= -0.85994240)
      {
         if(f[15] <= -3.48804738)
         {
            return -0.01118306;
         }
         else
         {
            return 0.00322558;
         }
      }
      else
      {
         if(f[36] <= 0.01885992)
         {
            if(f[4] <= 2.50000000)
            {
               return 0.00889654;
            }
            else
            {
               return 0.00115534;
            }
         }
         else
         {
            if(f[16] <= -12.83896743)
            {
               return 0.01199052;
            }
            else
            {
               return -0.00003930;
            }
         }
      }
   }
}

double AQ_M3_Tree_59(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[30] <= 0.36735405)
      {
         if(f[24] <= 0.63565731)
         {
            return 0.00976517;
         }
         else
         {
            if(f[29] <= -1.01908201)
            {
               return 0.00113583;
            }
            else
            {
               return -0.00724327;
            }
         }
      }
      else
      {
         return 0.00579682;
      }
   }
   else
   {
      if(f[31] <= 1.22977703)
      {
         if(f[33] <= 0.31861038)
         {
            if(f[30] <= 0.88660498)
            {
               return -0.00035801;
            }
            else
            {
               return 0.00571047;
            }
         }
         else
         {
            if(f[28] <= 2.39093327)
            {
               return -0.00424743;
            }
            else
            {
               return -0.00085812;
            }
         }
      }
      else
      {
         if(f[0] <= 0.83850000)
         {
            if(f[10] <= -1.53650946)
            {
               return -0.00388549;
            }
            else
            {
               return 0.00335128;
            }
         }
         else
         {
            if(f[27] <= 0.25000000)
            {
               return -0.00761071;
            }
            else
            {
               return 0.00613452;
            }
         }
      }
   }
}

double AQ_M3_Tree_60(const double &f[])
{
   if(f[38] <= 0.78661891)
   {
      if(f[37] <= -0.99512552)
      {
         if(f[19] <= 0.20767510)
         {
            if(f[28] <= 2.25471015)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01282700;
            }
         }
         else
         {
            return -0.00748506;
         }
      }
      else
      {
         if(f[13] <= -0.22495029)
         {
            if(f[24] <= 1.10522054)
            {
               return -0.00389417;
            }
            else
            {
               return 0.00034519;
            }
         }
         else
         {
            if(f[13] <= -0.01221629)
            {
               return 0.00465090;
            }
            else
            {
               return -0.00061298;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -1.12125791)
      {
         if(f[6] <= 20.59195824)
         {
            return 0.01693388;
         }
         else
         {
            return 0.00318227;
         }
      }
      else
      {
         if(f[13] <= -0.98265255)
         {
            return -0.01483424;
         }
         else
         {
            if(f[15] <= 0.46370900)
            {
               return 0.00398381;
            }
            else
            {
               return -0.00177137;
            }
         }
      }
   }
}

double AQ_M3_Tree_61(const double &f[])
{
   if(f[31] <= -0.65147677)
   {
      if(f[10] <= 0.41004071)
      {
         if(f[31] <= -1.19338005)
         {
            if(f[13] <= 0.00000000)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01187709;
            }
         }
         else
         {
            return 0.00414186;
         }
      }
      else
      {
         return 0.00796630;
      }
   }
   else
   {
      if(f[36] <= 0.02433601)
      {
         if(f[38] <= -0.06540313)
         {
            if(f[6] <= 21.62021145)
            {
               return -0.00843204;
            }
            else
            {
               return 0.00224291;
            }
         }
         else
         {
            if(f[33] <= 1.32760621)
            {
               return 0.01048165;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[5] <= -0.00000000)
         {
            if(f[9] <= 43.71939753)
            {
               return 0.00203615;
            }
            else
            {
               return -0.00398133;
            }
         }
         else
         {
            if(f[13] <= -0.20155778)
            {
               return -0.00352240;
            }
            else
            {
               return -0.00024781;
            }
         }
      }
   }
}

double AQ_M3_Tree_62(const double &f[])
{
   if(f[7] <= -2.61484297)
   {
      if(f[15] <= 0.42066208)
      {
         if(f[37] <= -0.72982065)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01514188;
         }
      }
      else
      {
         if(f[9] <= 37.30227144)
         {
            return 0.00627628;
         }
         else
         {
            return -0.01213461;
         }
      }
   }
   else
   {
      if(f[7] <= -1.24493781)
      {
         if(f[6] <= 52.39213020)
         {
            if(f[16] <= -4.52283990)
            {
               return -0.00616932;
            }
            else
            {
               return 0.00029665;
            }
         }
         else
         {
            if(f[6] <= 60.60401050)
            {
               return 0.00970477;
            }
            else
            {
               return -0.00610767;
            }
         }
      }
      else
      {
         if(f[7] <= -0.33376821)
         {
            if(f[37] <= -0.98279652)
            {
               return 0.01430315;
            }
            else
            {
               return 0.00233756;
            }
         }
         else
         {
            if(f[7] <= 0.79515378)
            {
               return -0.00163022;
            }
            else
            {
               return 0.00153563;
            }
         }
      }
   }
}

double AQ_M3_Tree_63(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[12] <= 17.47626914)
      {
         if(f[13] <= 1.02290266)
         {
            return 0.00835544;
         }
         else
         {
            return -0.00445901;
         }
      }
      else
      {
         if(f[13] <= 0.36711461)
         {
            if(f[12] <= 24.88325361)
            {
               return -0.00408287;
            }
            else
            {
               return -0.00015828;
            }
         }
         else
         {
            return 0.00085735;
         }
      }
   }
   else
   {
      if(f[12] <= 57.15400029)
      {
         if(f[10] <= 1.93744986)
         {
            if(f[35] <= 1.44999761)
            {
               return 0.00034697;
            }
            else
            {
               return 0.01693041;
            }
         }
         else
         {
            if(f[34] <= 1.71259528)
            {
               return -0.01097533;
            }
            else
            {
               return 0.00762252;
            }
         }
      }
      else
      {
         if(f[10] <= 2.37265938)
         {
            if(f[14] <= -0.01286314)
            {
               return 0.00102272;
            }
            else
            {
               return -0.02150708;
            }
         }
         else
         {
            return 0.01465352;
         }
      }
   }
}

double AQ_M3_Tree_64(const double &f[])
{
   if(f[13] <= 2.60983931)
   {
      if(f[37] <= 0.01090744)
      {
         if(f[14] <= -0.20867969)
         {
            if(f[12] <= 32.83948672)
            {
               return -0.00112025;
            }
            else
            {
               return 0.00544737;
            }
         }
         else
         {
            if(f[36] <= 0.14507772)
            {
               return -0.00138816;
            }
            else
            {
               return -0.00614031;
            }
         }
      }
      else
      {
         if(f[14] <= -0.12271748)
         {
            if(f[13] <= -1.59202607)
            {
               return 0.01078428;
            }
            else
            {
               return -0.00364602;
            }
         }
         else
         {
            if(f[9] <= 57.49599743)
            {
               return 0.00238519;
            }
            else
            {
               return -0.00955903;
            }
         }
      }
   }
   else
   {
      return 0.01551177;
   }
}

double AQ_M3_Tree_65(const double &f[])
{
   if(f[31] <= -0.35395353)
   {
      if(f[27] <= 0.20832061)
      {
         return 0.00644429;
      }
      else
      {
         if(f[33] <= 0.02166589)
         {
            return 0.01636409;
         }
         else
         {
            if(f[27] <= 0.27083333)
            {
               return -0.00762763;
            }
            else
            {
               return 0.00098352;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.21265823)
      {
         if(f[31] <= 1.75434002)
         {
            if(f[33] <= 0.31861038)
            {
               return 0.00111533;
            }
            else
            {
               return -0.00144148;
            }
         }
         else
         {
            if(f[27] <= 0.04973738)
            {
               return -0.00219556;
            }
            else
            {
               return 0.00525518;
            }
         }
      }
      else
      {
         if(f[21] <= 0.09594633)
         {
            if(f[23] <= 0.77012127)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01333677;
            }
         }
         else
         {
            if(f[6] <= 21.02493360)
            {
               return -0.00787183;
            }
            else
            {
               return 0.00286462;
            }
         }
      }
   }
}

double AQ_M3_Tree_66(const double &f[])
{
   if(f[37] <= -0.99512552)
   {
      if(f[19] <= 0.21252740)
      {
         if(f[12] <= 21.92354560)
         {
            return 0.00000000;
         }
         else
         {
            if(f[12] <= 28.29389711)
            {
               return 0.02177031;
            }
            else
            {
               return 0.00819341;
            }
         }
      }
      else
      {
         if(f[20] <= 32.26364573)
         {
            return 0.00065554;
         }
         else
         {
            return -0.01368469;
         }
      }
   }
   else
   {
      if(f[38] <= 0.95688340)
      {
         if(f[7] <= -2.61484297)
         {
            if(f[15] <= -0.39612008)
            {
               return 0.01465407;
            }
            else
            {
               return -0.00378290;
            }
         }
         else
         {
            if(f[7] <= -1.24493781)
            {
               return -0.00435319;
            }
            else
            {
               return -0.00012413;
            }
         }
      }
      else
      {
         if(f[27] <= 0.02079262)
         {
            return -0.00510911;
         }
         else
         {
            if(f[7] <= -0.00963089)
            {
               return 0.00641697;
            }
            else
            {
               return 0.00070224;
            }
         }
      }
   }
}

double AQ_M3_Tree_67(const double &f[])
{
   if(f[33] <= 0.22493399)
   {
      if(f[12] <= 29.11393385)
      {
         if(f[10] <= -0.84055691)
         {
            return -0.00688668;
         }
         else
         {
            if(f[6] <= 19.18920197)
            {
               return 0.00893309;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[10] <= -0.87237867)
         {
            if(f[36] <= 0.11433240)
            {
               return 0.01434144;
            }
            else
            {
               return 0.00045038;
            }
         }
         else
         {
            if(f[7] <= -1.14824762)
            {
               return -0.00940757;
            }
            else
            {
               return 0.00306087;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.49333787)
      {
         if(f[22] <= 0.02985075)
         {
            return -0.00756463;
         }
         else
         {
            if(f[4] <= 2.50000000)
            {
               return 0.00005797;
            }
            else
            {
               return -0.00281018;
            }
         }
      }
      else
      {
         if(f[13] <= 0.48163689)
         {
            return -0.00016562;
         }
         else
         {
            return 0.00466202;
         }
      }
   }
}

double AQ_M3_Tree_68(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[36] <= 0.12633479)
      {
         if(f[22] <= 0.45366650)
         {
            if(f[31] <= -0.36769890)
            {
               return 0.00458429;
            }
            else
            {
               return 0.00040714;
            }
         }
         else
         {
            return -0.00273720;
         }
      }
      else
      {
         if(f[31] <= 0.06012272)
         {
            if(f[16] <= 3.56563324)
            {
               return -0.00049967;
            }
            else
            {
               return 0.00804258;
            }
         }
         else
         {
            if(f[15] <= -3.48804738)
            {
               return 0.01057301;
            }
            else
            {
               return -0.00367681;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.69930992)
      {
         if(f[36] <= 0.02803406)
         {
            return 0.00693470;
         }
         else
         {
            return -0.00904492;
         }
      }
      else
      {
         if(f[12] <= 23.28029139)
         {
            return -0.00412947;
         }
         else
         {
            if(f[34] <= 2.23356320)
            {
               return 0.00347437;
            }
            else
            {
               return 0.01326629;
            }
         }
      }
   }
}

double AQ_M3_Tree_69(const double &f[])
{
   if(f[7] <= -2.61484297)
   {
      if(f[15] <= -0.13585371)
      {
         if(f[30] <= 0.29527987)
         {
            return 0.00000000;
         }
         else
         {
            if(f[9] <= 36.81078663)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02527266;
            }
         }
      }
      else
      {
         if(f[9] <= 35.98390338)
         {
            return 0.01340837;
         }
         else
         {
            return -0.00854968;
         }
      }
   }
   else
   {
      if(f[36] <= 0.12915129)
      {
         if(f[20] <= 15.73707095)
         {
            return 0.00449347;
         }
         else
         {
            if(f[7] <= -0.02042003)
            {
               return 0.00133291;
            }
            else
            {
               return -0.00104742;
            }
         }
      }
      else
      {
         if(f[7] <= -1.24493781)
         {
            if(f[18] <= 0.27117863)
            {
               return -0.01107920;
            }
            else
            {
               return 0.00564469;
            }
         }
         else
         {
            if(f[6] <= 22.76955365)
            {
               return -0.00357642;
            }
            else
            {
               return 0.00097620;
            }
         }
      }
   }
}

double AQ_M3_Tree_70(const double &f[])
{
   if(f[12] <= 17.82578029)
   {
      if(f[20] <= 44.74068141)
      {
         if(f[16] <= -2.40191151)
         {
            return 0.01457057;
         }
         else
         {
            if(f[10] <= -1.13546703)
            {
               return -0.01339822;
            }
            else
            {
               return 0.00445671;
            }
         }
      }
      else
      {
         return -0.00484680;
      }
   }
   else
   {
      if(f[37] <= -0.96298784)
      {
         if(f[30] <= 0.41818182)
         {
            if(f[33] <= 0.20368544)
            {
               return 0.01862240;
            }
            else
            {
               return 0.00508648;
            }
         }
         else
         {
            if(f[20] <= 26.76857253)
            {
               return 0.00452361;
            }
            else
            {
               return -0.00409589;
            }
         }
      }
      else
      {
         if(f[12] <= 27.14763468)
         {
            if(f[10] <= -0.99530844)
            {
               return -0.00602734;
            }
            else
            {
               return -0.00086313;
            }
         }
         else
         {
            if(f[12] <= 28.07967018)
            {
               return 0.00551369;
            }
            else
            {
               return 0.00004729;
            }
         }
      }
   }
}

double AQ_M3_Tree_71(const double &f[])
{
   if(f[12] <= 17.17473128)
   {
      if(f[13] <= 0.48163689)
      {
         if(f[13] <= 0.26575449)
         {
            return 0.00524907;
         }
         else
         {
            return 0.02020477;
         }
      }
      else
      {
         if(f[38] <= -0.41268248)
         {
            return 0.01235977;
         }
         else
         {
            if(f[23] <= 1.00814528)
            {
               return -0.02228503;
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
      if(f[26] <= 1.10185966)
      {
         if(f[9] <= 13.16880307)
         {
            return -0.01561559;
         }
         else
         {
            if(f[13] <= -1.59202607)
            {
               return 0.00331844;
            }
            else
            {
               return -0.00072025;
            }
         }
      }
      else
      {
         if(f[12] <= 40.08740240)
         {
            if(f[18] <= -0.26640738)
            {
               return -0.00647393;
            }
            else
            {
               return 0.00503444;
            }
         }
         else
         {
            if(f[31] <= 0.62024616)
            {
               return 0.00706708;
            }
            else
            {
               return -0.00640404;
            }
         }
      }
   }
}

double AQ_M3_Tree_72(const double &f[])
{
   if(f[31] <= 1.20520141)
   {
      if(f[31] <= 0.36346778)
      {
         if(f[20] <= 58.99301834)
         {
            if(f[28] <= 1.93857598)
            {
               return -0.00343488;
            }
            else
            {
               return 0.00097394;
            }
         }
         else
         {
            return -0.00778140;
         }
      }
      else
      {
         if(f[24] <= 1.42751835)
         {
            return -0.00330286;
         }
         else
         {
            return 0.00154222;
         }
      }
   }
   else
   {
      if(f[36] <= 0.04640884)
      {
         if(f[34] <= 2.28114963)
         {
            if(f[29] <= 1.79957719)
            {
               return 0.00690845;
            }
            else
            {
               return -0.00282648;
            }
         }
         else
         {
            return 0.01099429;
         }
      }
      else
      {
         if(f[6] <= 32.19902898)
         {
            if(f[24] <= 1.54717781)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00680875;
            }
         }
         else
         {
            if(f[34] <= 4.04529026)
            {
               return 0.00593478;
            }
            else
            {
               return -0.00575393;
            }
         }
      }
   }
}

double AQ_M3_Tree_73(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[38] <= 0.95688340)
      {
         if(f[7] <= -1.24493781)
         {
            if(f[12] <= 52.15322498)
            {
               return -0.00367243;
            }
            else
            {
               return 0.00608457;
            }
         }
         else
         {
            if(f[7] <= -0.24885771)
            {
               return 0.00228521;
            }
            else
            {
               return -0.00084300;
            }
         }
      }
      else
      {
         if(f[22] <= 0.02985075)
         {
            return -0.00871815;
         }
         else
         {
            if(f[13] <= -1.12125791)
            {
               return 0.00945391;
            }
            else
            {
               return 0.00197559;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.87137608)
      {
         if(f[25] <= 0.89230983)
         {
            if(f[18] <= 0.32710252)
            {
               return 0.01179679;
            }
            else
            {
               return -0.00265930;
            }
         }
         else
         {
            if(f[7] <= -0.75734726)
            {
               return 0.01072228;
            }
            else
            {
               return -0.00423081;
            }
         }
      }
      else
      {
         return -0.00706180;
      }
   }
}

double AQ_M3_Tree_74(const double &f[])
{
   if(f[31] <= -0.63162813)
   {
      if(f[22] <= 0.61513544)
      {
         if(f[37] <= 0.98279652)
         {
            if(f[20] <= 37.74563096)
            {
               return 0.00270678;
            }
            else
            {
               return 0.00998687;
            }
         }
         else
         {
            return -0.00743478;
         }
      }
      else
      {
         return -0.00570547;
      }
   }
   else
   {
      if(f[37] <= 0.01090744)
      {
         if(f[13] <= 2.12463073)
         {
            if(f[30] <= 0.41388308)
            {
               return 0.00125246;
            }
            else
            {
               return -0.00263973;
            }
         }
         else
         {
            if(f[20] <= 23.70656411)
            {
               return 0.02125491;
            }
            else
            {
               return 0.00154142;
            }
         }
      }
      else
      {
         if(f[19] <= -0.03131358)
         {
            if(f[13] <= -1.59202607)
            {
               return 0.00784654;
            }
            else
            {
               return -0.00375041;
            }
         }
         else
         {
            if(f[18] <= 0.06231783)
            {
               return -0.00016221;
            }
            else
            {
               return 0.00422966;
            }
         }
      }
   }
}

double AQ_M3_Tree_75(const double &f[])
{
   if(f[7] <= 2.26308302)
   {
      if(f[16] <= 2.74311988)
      {
         if(f[37] <= 0.97854064)
         {
            if(f[7] <= 0.53964037)
            {
               return 0.00038666;
            }
            else
            {
               return -0.00405162;
            }
         }
         else
         {
            if(f[22] <= 0.16286762)
            {
               return 0.00136592;
            }
            else
            {
               return -0.00984148;
            }
         }
      }
      else
      {
         if(f[37] <= -0.17364818)
         {
            if(f[36] <= 0.03125872)
            {
               return 0.00631765;
            }
            else
            {
               return -0.00336387;
            }
         }
         else
         {
            if(f[28] <= 3.23566879)
            {
               return 0.00344051;
            }
            else
            {
               return 0.01123462;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 1.00085170)
      {
         return 0.00142682;
      }
      else
      {
         if(f[32] <= -0.51940574)
         {
            return 0.00000000;
         }
         else
         {
            if(f[31] <= 1.44006745)
            {
               return -0.01974811;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M3_Tree_76(const double &f[])
{
   if(f[38] <= -0.83146961)
   {
      if(f[16] <= 5.03680647)
      {
         if(f[33] <= 0.08082227)
         {
            return 0.00380645;
         }
         else
         {
            return -0.00397264;
         }
      }
      else
      {
         if(f[9] <= 38.39714312)
         {
            if(f[7] <= 0.78064672)
            {
               return -0.00396745;
            }
            else
            {
               return 0.01186527;
            }
         }
         else
         {
            if(f[13] <= -0.18864045)
            {
               return -0.02024317;
            }
            else
            {
               return 0.00038807;
            }
         }
      }
   }
   else
   {
      if(f[31] <= 0.07901496)
      {
         if(f[18] <= 0.12215768)
         {
            return 0.00321308;
         }
         else
         {
            return -0.00230338;
         }
      }
      else
      {
         if(f[37] <= 0.01090744)
         {
            if(f[38] <= 0.43245348)
            {
               return -0.00006401;
            }
            else
            {
               return -0.00544558;
            }
         }
         else
         {
            if(f[7] <= 2.43588101)
            {
               return 0.00158641;
            }
            else
            {
               return -0.01199642;
            }
         }
      }
   }
}

double AQ_M3_Tree_77(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[31] <= -0.36769890)
      {
         if(f[7] <= -1.45755600)
         {
            if(f[34] <= 1.48574841)
            {
               return -0.01010645;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[18] <= -0.14861997)
            {
               return 0.00087337;
            }
            else
            {
               return 0.00584040;
            }
         }
      }
      else
      {
         if(f[10] <= 2.13447869)
         {
            if(f[13] <= -0.28157929)
            {
               return -0.00203409;
            }
            else
            {
               return 0.00056221;
            }
         }
         else
         {
            if(f[12] <= 33.61227059)
            {
               return 0.00108096;
            }
            else
            {
               return -0.01686923;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.26932403)
      {
         if(f[10] <= -0.37072218)
         {
            return 0.00000000;
         }
         else
         {
            if(f[32] <= 1.85163486)
            {
               return 0.02586790;
            }
            else
            {
               return 0.00166147;
            }
         }
      }
      else
      {
         return -0.00004694;
      }
   }
}

double AQ_M3_Tree_78(const double &f[])
{
   if(f[4] <= 1.50000000)
   {
      if(f[24] <= 0.76262798)
      {
         if(f[32] <= -0.28785196)
         {
            if(f[23] <= 0.81106937)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02073020;
            }
         }
         else
         {
            if(f[27] <= 0.16321100)
            {
               return 0.00023264;
            }
            else
            {
               return -0.01033508;
            }
         }
      }
      else
      {
         if(f[38] <= -0.92794370)
         {
            return -0.00150838;
         }
         else
         {
            return 0.01098088;
         }
      }
   }
   else
   {
      if(f[36] <= 0.01697573)
      {
         if(f[26] <= 0.43128869)
         {
            return 0.00777944;
         }
         else
         {
            return 0.00036952;
         }
      }
      else
      {
         if(f[37] <= -0.99702681)
         {
            if(f[19] <= 0.21252740)
            {
               return 0.00877644;
            }
            else
            {
               return -0.00512246;
            }
         }
         else
         {
            if(f[36] <= 0.20378457)
            {
               return -0.00046970;
            }
            else
            {
               return -0.00386070;
            }
         }
      }
   }
}

double AQ_M3_Tree_79(const double &f[])
{
   if(f[13] <= 0.41258103)
   {
      if(f[12] <= 35.81867296)
      {
         if(f[23] <= 1.28343484)
         {
            if(f[12] <= 16.79019706)
            {
               return 0.00538681;
            }
            else
            {
               return -0.00288002;
            }
         }
         else
         {
            if(f[10] <= 0.37174789)
            {
               return 0.00502419;
            }
            else
            {
               return -0.00349442;
            }
         }
      }
      else
      {
         if(f[37] <= -0.50000000)
         {
            if(f[16] <= 3.27329309)
            {
               return 0.00048788;
            }
            else
            {
               return -0.01680837;
            }
         }
         else
         {
            if(f[15] <= 1.68714179)
            {
               return 0.00171759;
            }
            else
            {
               return 0.00932550;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.48163689)
      {
         if(f[23] <= 1.04238363)
         {
            return 0.01769417;
         }
         else
         {
            if(f[10] <= 0.46318072)
            {
               return 0.00603960;
            }
            else
            {
               return -0.01607435;
            }
         }
      }
      else
      {
         return 0.00131260;
      }
   }
}

double AQ_M3_Tree_80(const double &f[])
{
   if(f[9] <= 13.16880307)
   {
      if(f[7] <= 0.19068137)
      {
         if(f[19] <= -0.05053488)
         {
            return -0.00224751;
         }
         else
         {
            return -0.02280610;
         }
      }
      else
      {
         if(f[7] <= 0.47645466)
         {
            return 0.01110561;
         }
         else
         {
            return -0.00944858;
         }
      }
   }
   else
   {
      if(f[7] <= 2.26308302)
      {
         if(f[19] <= 0.39263645)
         {
            if(f[33] <= 4.31841248)
            {
               return 0.00058411;
            }
            else
            {
               return -0.00268266;
            }
         }
         else
         {
            if(f[37] <= 0.18436925)
            {
               return -0.00073706;
            }
            else
            {
               return 0.00939645;
            }
         }
      }
      else
      {
         if(f[37] <= 0.00000000)
         {
            if(f[16] <= 8.96525829)
            {
               return -0.00716829;
            }
            else
            {
               return 0.00589150;
            }
         }
         else
         {
            if(f[16] <= 5.90599542)
            {
               return 0.00339006;
            }
            else
            {
               return -0.01282707;
            }
         }
      }
   }
}

double AQ_M3_Tree_81(const double &f[])
{
   if(f[23] <= 1.52110865)
   {
      if(f[36] <= 0.21265823)
      {
         if(f[38] <= 0.78661891)
         {
            if(f[6] <= 31.79769794)
            {
               return -0.00123370;
            }
            else
            {
               return 0.00101212;
            }
         }
         else
         {
            if(f[23] <= 1.17585118)
            {
               return 0.00342721;
            }
            else
            {
               return -0.00311748;
            }
         }
      }
      else
      {
         if(f[21] <= 0.39605562)
         {
            if(f[6] <= 22.58378180)
            {
               return -0.01019392;
            }
            else
            {
               return -0.00161200;
            }
         }
         else
         {
            return 0.00941569;
         }
      }
   }
   else
   {
      if(f[10] <= 1.76255422)
      {
         if(f[20] <= 36.95493853)
         {
            if(f[25] <= 0.62962963)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01316515;
            }
         }
         else
         {
            return 0.00014698;
         }
      }
      else
      {
         if(f[7] <= 1.28553211)
         {
            return -0.01713311;
         }
         else
         {
            return 0.00290057;
         }
      }
   }
}

double AQ_M3_Tree_82(const double &f[])
{
   if(f[19] <= 0.43965255)
   {
      if(f[7] <= -0.02042003)
      {
         if(f[7] <= -1.24493781)
         {
            if(f[6] <= 51.85033893)
            {
               return -0.00331618;
            }
            else
            {
               return 0.00420840;
            }
         }
         else
         {
            return 0.00173930;
         }
      }
      else
      {
         if(f[6] <= 33.95340399)
         {
            if(f[6] <= 33.34782393)
            {
               return -0.00056437;
            }
            else
            {
               return 0.01186330;
            }
         }
         else
         {
            return -0.00367054;
         }
      }
   }
   else
   {
      if(f[9] <= 28.64223939)
      {
         if(f[37] <= 0.06540313)
         {
            return -0.00770932;
         }
         else
         {
            if(f[27] <= 0.16128271)
            {
               return 0.01455479;
            }
            else
            {
               return -0.00324664;
            }
         }
      }
      else
      {
         if(f[27] <= 0.04666829)
         {
            return -0.00300134;
         }
         else
         {
            if(f[19] <= 0.58562617)
            {
               return 0.01533885;
            }
            else
            {
               return -0.00013477;
            }
         }
      }
   }
}

double AQ_M3_Tree_83(const double &f[])
{
   if(f[13] <= -1.59202607)
   {
      if(f[13] <= -1.82018198)
      {
         if(f[7] <= -1.53979498)
         {
            return 0.00752024;
         }
         else
         {
            if(f[7] <= -1.16869733)
            {
               return -0.02544031;
            }
            else
            {
               return -0.00021315;
            }
         }
      }
      else
      {
         if(f[16] <= 0.14415334)
         {
            return 0.01147703;
         }
         else
         {
            if(f[28] <= 3.28339895)
            {
               return 0.00448031;
            }
            else
            {
               return -0.01655821;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.28157929)
      {
         if(f[32] <= 0.62573260)
         {
            if(f[32] <= -0.47769869)
            {
               return -0.00078615;
            }
            else
            {
               return -0.00639138;
            }
         }
         else
         {
            return 0.00008526;
         }
      }
      else
      {
         if(f[34] <= 2.79219430)
         {
            return -0.00038506;
         }
         else
         {
            if(f[18] <= -0.50195345)
            {
               return -0.01098220;
            }
            else
            {
               return 0.00412082;
            }
         }
      }
   }
}

double AQ_M3_Tree_84(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[37] <= 0.01090744)
      {
         if(f[30] <= 0.42670599)
         {
            if(f[24] <= 0.62572104)
            {
               return 0.00615378;
            }
            else
            {
               return -0.00054793;
            }
         }
         else
         {
            if(f[36] <= 0.12100259)
            {
               return -0.00070912;
            }
            else
            {
               return -0.00626710;
            }
         }
      }
      else
      {
         if(f[30] <= 0.79518072)
         {
            if(f[38] <= 0.99512552)
            {
               return -0.00090939;
            }
            else
            {
               return 0.01655258;
            }
         }
         else
         {
            if(f[9] <= 34.64269030)
            {
               return 0.00560767;
            }
            else
            {
               return -0.00013023;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.14377407)
      {
         if(f[31] <= 0.72822173)
         {
            return 0.02006479;
         }
         else
         {
            return 0.00364751;
         }
      }
      else
      {
         if(f[37] <= 0.22706275)
         {
            return 0.00540678;
         }
         else
         {
            return -0.00655075;
         }
      }
   }
}

double AQ_M3_Tree_85(const double &f[])
{
   if(f[9] <= 15.09624117)
   {
      if(f[26] <= 0.83388484)
      {
         if(f[10] <= -0.12075104)
         {
            return 0.00000000;
         }
         else
         {
            if(f[12] <= 31.68643554)
            {
               return -0.01919081;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         return 0.00366208;
      }
   }
   else
   {
      if(f[13] <= -0.20155778)
      {
         if(f[20] <= 31.97612391)
         {
            if(f[36] <= 0.08782936)
            {
               return 0.00232013;
            }
            else
            {
               return -0.00294065;
            }
         }
         else
         {
            if(f[10] <= -1.24300663)
            {
               return 0.00234622;
            }
            else
            {
               return -0.00580498;
            }
         }
      }
      else
      {
         if(f[34] <= 0.11345671)
         {
            if(f[13] <= -0.11893592)
            {
               return 0.01201912;
            }
            else
            {
               return -0.00412294;
            }
         }
         else
         {
            if(f[12] <= 27.57211071)
            {
               return -0.00002307;
            }
            else
            {
               return 0.00257909;
            }
         }
      }
   }
}

double AQ_M3_Tree_86(const double &f[])
{
   if(f[36] <= 0.09039548)
   {
      if(f[10] <= -2.25119714)
      {
         if(f[7] <= -2.01835431)
         {
            return 0.00076953;
         }
         else
         {
            return -0.01339414;
         }
      }
      else
      {
         if(f[9] <= 35.61888580)
         {
            if(f[7] <= 1.16363340)
            {
               return -0.00040249;
            }
            else
            {
               return 0.00667330;
            }
         }
         else
         {
            if(f[7] <= 1.89197920)
            {
               return 0.00429789;
            }
            else
            {
               return -0.00360594;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 20.03022446)
      {
         if(f[7] <= -1.14824762)
         {
            return -0.01362420;
         }
         else
         {
            if(f[29] <= -0.00000000)
            {
               return 0.00457989;
            }
            else
            {
               return -0.00481068;
            }
         }
      }
      else
      {
         if(f[13] <= 0.44071040)
         {
            if(f[38] <= 0.78661891)
            {
               return -0.00288398;
            }
            else
            {
               return 0.00446652;
            }
         }
         else
         {
            return 0.00169088;
         }
      }
   }
}

double AQ_M3_Tree_87(const double &f[])
{
   if(f[33] <= 0.02166589)
   {
      if(f[32] <= 1.21344060)
      {
         if(f[30] <= 0.71516525)
         {
            if(f[38] <= -0.14132479)
            {
               return -0.00151827;
            }
            else
            {
               return 0.00936667;
            }
         }
         else
         {
            return 0.02082340;
         }
      }
      else
      {
         if(f[34] <= 0.32772317)
         {
            return 0.00410501;
         }
         else
         {
            return -0.00890388;
         }
      }
   }
   else
   {
      if(f[13] <= -0.33346201)
      {
         if(f[21] <= 0.60326722)
         {
            if(f[36] <= 0.00914598)
            {
               return 0.00953685;
            }
            else
            {
               return -0.00233136;
            }
         }
         else
         {
            return 0.01965417;
         }
      }
      else
      {
         if(f[36] <= 0.04838988)
         {
            if(f[6] <= 22.19274854)
            {
               return -0.00232108;
            }
            else
            {
               return 0.00372081;
            }
         }
         else
         {
            if(f[16] <= -11.68348538)
            {
               return 0.01813207;
            }
            else
            {
               return -0.00109295;
            }
         }
      }
   }
}

double AQ_M3_Tree_88(const double &f[])
{
   if(f[13] <= -0.33346201)
   {
      if(f[10] <= 0.95453693)
      {
         if(f[13] <= -0.46286352)
         {
            if(f[37] <= 0.98990319)
            {
               return 0.00011052;
            }
            else
            {
               return -0.00854250;
            }
         }
         else
         {
            if(f[38] <= 0.05451126)
            {
               return -0.00125925;
            }
            else
            {
               return -0.01468205;
            }
         }
      }
      else
      {
         if(f[31] <= 1.02439024)
         {
            return -0.01103339;
         }
         else
         {
            return 0.00292517;
         }
      }
   }
   else
   {
      if(f[27] <= 0.00729999)
      {
         if(f[0] <= 0.70850000)
         {
            return 0.00065502;
         }
         else
         {
            if(f[18] <= -0.19744448)
            {
               return -0.01971452;
            }
            else
            {
               return -0.00419681;
            }
         }
      }
      else
      {
         if(f[23] <= 0.53201190)
         {
            return 0.01424117;
         }
         else
         {
            if(f[13] <= -0.04800660)
            {
               return 0.00387803;
            }
            else
            {
               return 0.00013563;
            }
         }
      }
   }
}

double AQ_M3_Tree_89(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[5] <= -0.00000000)
      {
         if(f[9] <= 24.70898933)
         {
            if(f[23] <= 0.73043195)
            {
               return 0.01147923;
            }
            else
            {
               return 0.00223103;
            }
         }
         else
         {
            if(f[36] <= 0.00837271)
            {
               return 0.01603595;
            }
            else
            {
               return -0.00059753;
            }
         }
      }
      else
      {
         if(f[31] <= -0.65147677)
         {
            return 0.00458561;
         }
         else
         {
            if(f[7] <= 0.79515378)
            {
               return -0.00274481;
            }
            else
            {
               return 0.00008650;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.70710678)
      {
         if(f[24] <= 0.60027617)
         {
            return -0.01884881;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[32] <= 2.14997947)
         {
            return 0.01147158;
         }
         else
         {
            if(f[36] <= 0.03508222)
            {
               return 0.00971524;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M3_Tree_90(const double &f[])
{
   if(f[38] <= -0.83146961)
   {
      if(f[37] <= 0.31107263)
      {
         if(f[24] <= 0.82208350)
         {
            if(f[19] <= -0.07546291)
            {
               return -0.00259735;
            }
            else
            {
               return 0.01088134;
            }
         }
         else
         {
            if(f[12] <= 49.46073703)
            {
               return -0.00220424;
            }
            else
            {
               return 0.00530856;
            }
         }
      }
      else
      {
         if(f[25] <= 0.70149254)
         {
            return 0.00000000;
         }
         else
         {
            return -0.00871223;
         }
      }
   }
   else
   {
      if(f[25] <= 0.92081271)
      {
         if(f[25] <= 0.91666667)
         {
            if(f[24] <= 0.37001437)
            {
               return -0.00566390;
            }
            else
            {
               return 0.00152323;
            }
         }
         else
         {
            return 0.01307075;
         }
      }
      else
      {
         if(f[38] <= -0.64278761)
         {
            if(f[7] <= -0.78818140)
            {
               return 0.00418126;
            }
            else
            {
               return -0.01026441;
            }
         }
         else
         {
            return -0.00046465;
         }
      }
   }
}

double AQ_M3_Tree_91(const double &f[])
{
   if(f[9] <= 13.16880307)
   {
      if(f[6] <= 24.05707406)
      {
         if(f[16] <= 1.21713722)
         {
            return -0.02370598;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         return 0.00012898;
      }
   }
   else
   {
      if(f[23] <= 1.57726108)
      {
         if(f[12] <= 18.26772869)
         {
            if(f[16] <= -1.24786170)
            {
               return 0.00846467;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[34] <= 0.09682519)
            {
               return -0.00308614;
            }
            else
            {
               return -0.00010614;
            }
         }
      }
      else
      {
         if(f[22] <= 0.31124784)
         {
            if(f[25] <= 0.62962963)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01467990;
            }
         }
         else
         {
            if(f[10] <= 0.80491867)
            {
               return 0.00345404;
            }
            else
            {
               return -0.01048046;
            }
         }
      }
   }
}

double AQ_M3_Tree_92(const double &f[])
{
   if(f[7] <= -1.14824762)
   {
      if(f[34] <= 1.13092217)
      {
         if(f[35] <= 1.66421262)
         {
            if(f[6] <= 47.89979898)
            {
               return -0.01258624;
            }
            else
            {
               return 0.00420792;
            }
         }
         else
         {
            return -0.00107227;
         }
      }
      else
      {
         if(f[27] <= 0.05714286)
         {
            return -0.00612504;
         }
         else
         {
            return 0.00222693;
         }
      }
   }
   else
   {
      if(f[7] <= -0.30677163)
      {
         if(f[33] <= 0.91090100)
         {
            if(f[10] <= -0.61906955)
            {
               return 0.00028492;
            }
            else
            {
               return 0.00692013;
            }
         }
         else
         {
            return -0.00048570;
         }
      }
      else
      {
         if(f[7] <= 0.79515378)
         {
            if(f[10] <= 1.05837582)
            {
               return -0.00036539;
            }
            else
            {
               return -0.00494408;
            }
         }
         else
         {
            if(f[23] <= 1.14557740)
            {
               return 0.00290485;
            }
            else
            {
               return -0.00182035;
            }
         }
      }
   }
}

double AQ_M3_Tree_93(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[38] <= -0.83146961)
      {
         if(f[36] <= 0.06692694)
         {
            return -0.00010772;
         }
         else
         {
            if(f[33] <= 0.10666199)
            {
               return 0.00446298;
            }
            else
            {
               return -0.00567395;
            }
         }
      }
      else
      {
         if(f[31] <= 0.10548402)
         {
            if(f[24] <= 0.24571353)
            {
               return 0.01479507;
            }
            else
            {
               return 0.00155533;
            }
         }
         else
         {
            if(f[24] <= 0.45248102)
            {
               return -0.00745836;
            }
            else
            {
               return 0.00017395;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.87137608)
      {
         if(f[12] <= 55.78293469)
         {
            if(f[10] <= 1.97254732)
            {
               return 0.01399543;
            }
            else
            {
               return -0.00312656;
            }
         }
         else
         {
            if(f[10] <= 2.37265938)
            {
               return -0.00975392;
            }
            else
            {
               return 0.01431268;
            }
         }
      }
      else
      {
         return -0.00785860;
      }
   }
}

double AQ_M3_Tree_94(const double &f[])
{
   if(f[14] <= -3.12959189)
   {
      if(f[12] <= 31.19739744)
      {
         return -0.01831338;
      }
      else
      {
         return -0.00054166;
      }
   }
   else
   {
      if(f[34] <= 3.22008240)
      {
         if(f[16] <= -11.68348538)
         {
            if(f[36] <= 0.06342734)
            {
               return -0.00020209;
            }
            else
            {
               return 0.01561410;
            }
         }
         else
         {
            if(f[23] <= 1.44357093)
            {
               return -0.00062295;
            }
            else
            {
               return 0.00345708;
            }
         }
      }
      else
      {
         if(f[26] <= 0.79057988)
         {
            if(f[0] <= 0.63050000)
            {
               return -0.00359166;
            }
            else
            {
               return 0.00199607;
            }
         }
         else
         {
            if(f[27] <= 0.00729999)
            {
               return -0.00747268;
            }
            else
            {
               return 0.00754325;
            }
         }
      }
   }
}

double AQ_M3_Tree_95(const double &f[])
{
   if(f[18] <= -0.50195345)
   {
      if(f[23] <= 0.63335019)
      {
         return -0.02303304;
      }
      else
      {
         if(f[37] <= -0.87137608)
         {
            return 0.00740855;
         }
         else
         {
            if(f[13] <= -0.17266774)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01059714;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.86534543)
      {
         if(f[33] <= 4.31841248)
         {
            if(f[16] <= 3.45309558)
            {
               return -0.00027474;
            }
            else
            {
               return 0.00386421;
            }
         }
         else
         {
            if(f[12] <= 41.08141787)
            {
               return -0.00127666;
            }
            else
            {
               return -0.00815735;
            }
         }
      }
      else
      {
         if(f[13] <= -0.22495029)
         {
            if(f[13] <= -1.59202607)
            {
               return 0.00657267;
            }
            else
            {
               return -0.00205552;
            }
         }
         else
         {
            if(f[37] <= 0.39271506)
            {
               return 0.00646372;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M3_Tree_96(const double &f[])
{
   if(f[24] <= 0.37001437)
   {
      if(f[21] <= -0.08526811)
      {
         return 0.00735447;
      }
      else
      {
         if(f[23] <= 1.10572367)
         {
            if(f[36] <= 0.05774506)
            {
               return 0.00292169;
            }
            else
            {
               return -0.01324433;
            }
         }
         else
         {
            return -0.02116885;
         }
      }
   }
   else
   {
      if(f[18] <= -0.19347131)
      {
         if(f[28] <= 2.65016551)
         {
            if(f[31] <= 0.65584380)
            {
               return -0.00212414;
            }
            else
            {
               return -0.01046425;
            }
         }
         else
         {
            if(f[26] <= 0.18368303)
            {
               return 0.01150156;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[23] <= 0.75273779)
         {
            if(f[17] <= -0.09319427)
            {
               return 0.01018933;
            }
            else
            {
               return 0.00050341;
            }
         }
         else
         {
            if(f[0] <= 0.59500000)
            {
               return -0.00712487;
            }
            else
            {
               return 0.00045699;
            }
         }
      }
   }
}

double AQ_M3_Tree_97(const double &f[])
{
   if(f[7] <= -2.61484297)
   {
      if(f[15] <= 0.44340958)
      {
         if(f[21] <= -0.06371946)
         {
            return 0.00265601;
         }
         else
         {
            return 0.01632564;
         }
      }
      else
      {
         if(f[33] <= 0.71931438)
         {
            return -0.01437426;
         }
         else
         {
            return 0.00465272;
         }
      }
   }
   else
   {
      if(f[13] <= 0.28734700)
      {
         if(f[13] <= 0.10668619)
         {
            if(f[12] <= 16.79019706)
            {
               return 0.00733385;
            }
            else
            {
               return -0.00063079;
            }
         }
         else
         {
            if(f[27] <= 0.76086957)
            {
               return -0.00833429;
            }
            else
            {
               return 0.01121738;
            }
         }
      }
      else
      {
         if(f[16] <= -0.31370982)
         {
            if(f[18] <= -0.17787182)
            {
               return -0.00189499;
            }
            else
            {
               return 0.00435757;
            }
         }
         else
         {
            if(f[15] <= 1.53527088)
            {
               return -0.00261545;
            }
            else
            {
               return 0.00212700;
            }
         }
      }
   }
}

double AQ_M3_Tree_98(const double &f[])
{
   if(f[31] <= -0.65147677)
   {
      if(f[7] <= -0.86347924)
      {
         if(f[37] <= 0.72982065)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01328467;
         }
      }
      else
      {
         if(f[30] <= 0.26865740)
         {
            return 0.00178110;
         }
         else
         {
            if(f[18] <= 0.08485760)
            {
               return 0.01432723;
            }
            else
            {
               return 0.00103209;
            }
         }
      }
   }
   else
   {
      if(f[35] <= 1.51600777)
      {
         if(f[37] <= 0.96298784)
         {
            return -0.00129765;
         }
         else
         {
            if(f[9] <= 17.71881229)
            {
               return 0.01030047;
            }
            else
            {
               return -0.00873081;
            }
         }
      }
      else
      {
         if(f[36] <= 0.03580631)
         {
            if(f[15] <= 2.89386248)
            {
               return 0.00125717;
            }
            else
            {
               return 0.00862024;
            }
         }
         else
         {
            if(f[16] <= -14.69049154)
            {
               return 0.01691945;
            }
            else
            {
               return -0.00039959;
            }
         }
      }
   }
}

double AQ_M3_Tree_99(const double &f[])
{
   if(f[13] <= -2.44563177)
   {
      if(f[23] <= 0.87328494)
      {
         return 0.00442142;
      }
      else
      {
         if(f[0] <= 0.65550000)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01730135;
         }
      }
   }
   else
   {
      if(f[38] <= 0.95032354)
      {
         if(f[19] <= 0.39263645)
         {
            if(f[32] <= -0.13435701)
            {
               return 0.00081132;
            }
            else
            {
               return -0.00099882;
            }
         }
         else
         {
            if(f[28] <= 2.65614327)
            {
               return 0.00055806;
            }
            else
            {
               return 0.01089454;
            }
         }
      }
      else
      {
         if(f[13] <= -1.17608864)
         {
            if(f[36] <= 0.06070241)
            {
               return 0.00108549;
            }
            else
            {
               return 0.01910185;
            }
         }
         else
         {
            if(f[36] <= 0.16892911)
            {
               return 0.00271140;
            }
            else
            {
               return -0.00585790;
            }
         }
      }
   }
}

double AQ_M3_Tree_100(const double &f[])
{
   if(f[0] <= 0.86650000)
   {
      if(f[18] <= -0.19347131)
      {
         if(f[16] <= -5.14778309)
         {
            if(f[7] <= -0.61039153)
            {
               return -0.00903421;
            }
            else
            {
               return 0.00743643;
            }
         }
         else
         {
            if(f[14] <= 0.99210223)
            {
               return 0.00005896;
            }
            else
            {
               return -0.00845186;
            }
         }
      }
      else
      {
         if(f[32] <= -0.28785196)
         {
            if(f[23] <= 0.72622820)
            {
               return 0.01087544;
            }
            else
            {
               return 0.00190596;
            }
         }
         else
         {
            if(f[35] <= 1.52774874)
            {
               return -0.00230667;
            }
            else
            {
               return 0.00097802;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 19.27292129)
      {
         return 0.00027841;
      }
      else
      {
         if(f[7] <= 1.40508840)
         {
            if(f[27] <= 0.23255814)
            {
               return -0.00016613;
            }
            else
            {
               return -0.01138333;
            }
         }
         else
         {
            return -0.01891867;
         }
      }
   }
}

double AQ_M3_Tree_101(const double &f[])
{
   if(f[9] <= 13.16880307)
   {
      if(f[16] <= 2.12129361)
      {
         if(f[6] <= 20.71390477)
         {
            return -0.02093746;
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
      if(f[37] <= 0.96298784)
      {
         if(f[26] <= 0.03584222)
         {
            if(f[21] <= -0.11925285)
            {
               return 0.01245107;
            }
            else
            {
               return 0.00036464;
            }
         }
         else
         {
            if(f[15] <= -1.71890743)
            {
               return -0.00189955;
            }
            else
            {
               return 0.00073178;
            }
         }
      }
      else
      {
         if(f[24] <= 1.06636360)
         {
            if(f[16] <= 3.69967101)
            {
               return -0.00813327;
            }
            else
            {
               return 0.00174720;
            }
         }
         else
         {
            if(f[20] <= 20.74976705)
            {
               return -0.00645607;
            }
            else
            {
               return 0.00237587;
            }
         }
      }
   }
}

double AQ_M3_Tree_102(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[12] <= 17.47626914)
      {
         if(f[37] <= -0.90159026)
         {
            if(f[36] <= 0.05668016)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01516823;
            }
         }
         else
         {
            if(f[20] <= 41.86457029)
            {
               return 0.00837535;
            }
            else
            {
               return -0.00469324;
            }
         }
      }
      else
      {
         if(f[13] <= -0.21613106)
         {
            if(f[12] <= 56.76948102)
            {
               return -0.00161109;
            }
            else
            {
               return 0.00636505;
            }
         }
         else
         {
            if(f[10] <= 2.13447869)
            {
               return 0.00089132;
            }
            else
            {
               return -0.00562274;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.48764402)
      {
         if(f[24] <= 1.02465317)
         {
            return -0.01108966;
         }
         else
         {
            return 0.00435659;
         }
      }
      else
      {
         if(f[24] <= 1.13245031)
         {
            return 0.02151665;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M3_Tree_103(const double &f[])
{
   if(f[31] <= -0.49228935)
   {
      if(f[22] <= 0.61513544)
      {
         if(f[0] <= 0.81750000)
         {
            return 0.00457500;
         }
         else
         {
            return -0.00201210;
         }
      }
      else
      {
         if(f[31] <= -1.13838280)
         {
            return -0.01186379;
         }
         else
         {
            return 0.00124280;
         }
      }
   }
   else
   {
      if(f[31] <= 1.93866308)
      {
         if(f[33] <= 1.41745449)
         {
            if(f[38] <= -0.72982065)
            {
               return -0.00206680;
            }
            else
            {
               return 0.00075963;
            }
         }
         else
         {
            if(f[24] <= 1.38204943)
            {
               return -0.00314441;
            }
            else
            {
               return 0.00170980;
            }
         }
      }
      else
      {
         if(f[27] <= 0.04537252)
         {
            if(f[34] <= 0.34363252)
            {
               return -0.01316858;
            }
            else
            {
               return 0.00100544;
            }
         }
         else
         {
            if(f[20] <= 31.02181250)
            {
               return 0.00859530;
            }
            else
            {
               return 0.00019762;
            }
         }
      }
   }
}

double AQ_M3_Tree_104(const double &f[])
{
   if(f[36] <= 0.20710059)
   {
      if(f[13] <= 2.30209863)
      {
         if(f[33] <= 0.23341107)
         {
            if(f[19] <= 0.19289750)
            {
               return 0.00087310;
            }
            else
            {
               return 0.00591998;
            }
         }
         else
         {
            if(f[34] <= 0.30074434)
            {
               return -0.00315877;
            }
            else
            {
               return 0.00064231;
            }
         }
      }
      else
      {
         if(f[36] <= 0.14377407)
         {
            return 0.01396261;
         }
         else
         {
            return -0.00043213;
         }
      }
   }
   else
   {
      if(f[7] <= -0.89816568)
      {
         if(f[23] <= 0.75273779)
         {
            return 0.00042335;
         }
         else
         {
            return -0.01368959;
         }
      }
      else
      {
         if(f[6] <= 22.67630354)
         {
            if(f[9] <= 35.51337214)
            {
               return -0.00872935;
            }
            else
            {
               return 0.01157160;
            }
         }
         else
         {
            if(f[6] <= 23.47564897)
            {
               return 0.01538996;
            }
            else
            {
               return 0.00018992;
            }
         }
      }
   }
}

double AQ_M3_Tree_105(const double &f[])
{
   if(f[22] <= 0.11718405)
   {
      if(f[24] <= 0.47017021)
      {
         if(f[31] <= 0.14285714)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01475320;
         }
      }
      else
      {
         if(f[30] <= 0.35904576)
         {
            if(f[37] <= -0.94331138)
            {
               return 0.00497129;
            }
            else
            {
               return -0.00780870;
            }
         }
         else
         {
            if(f[36] <= 0.06554077)
            {
               return 0.00230863;
            }
            else
            {
               return -0.00213086;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.95032354)
      {
         if(f[15] <= 4.80701188)
         {
            return 0.00085313;
         }
         else
         {
            if(f[20] <= 54.85381109)
            {
               return -0.01185358;
            }
            else
            {
               return 0.00630358;
            }
         }
      }
      else
      {
         if(f[36] <= 0.18181818)
         {
            return -0.00126386;
         }
         else
         {
            if(f[10] <= 0.97196391)
            {
               return -0.00408415;
            }
            else
            {
               return -0.02368318;
            }
         }
      }
   }
}

double AQ_M3_Tree_106(const double &f[])
{
   if(f[36] <= 0.00914598)
   {
      if(f[16] <= -1.75428075)
      {
         if(f[9] <= 33.40034114)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01949080;
         }
      }
      else
      {
         if(f[17] <= 0.38072107)
         {
            if(f[1] <= 0.00000000)
            {
               return -0.01137624;
            }
            else
            {
               return 0.00283670;
            }
         }
         else
         {
            return 0.01261265;
         }
      }
   }
   else
   {
      if(f[31] <= -0.36769890)
      {
         if(f[20] <= 16.58302893)
         {
            return 0.01083075;
         }
         else
         {
            if(f[37] <= -0.47136869)
            {
               return 0.00369785;
            }
            else
            {
               return -0.00040103;
            }
         }
      }
      else
      {
         if(f[37] <= 0.01090744)
         {
            if(f[36] <= 0.11965812)
            {
               return -0.00038139;
            }
            else
            {
               return -0.00491434;
            }
         }
         else
         {
            if(f[37] <= 0.18436925)
            {
               return 0.00634443;
            }
            else
            {
               return 0.00004608;
            }
         }
      }
   }
}

double AQ_M3_Tree_107(const double &f[])
{
   if(f[34] <= 2.86534543)
   {
      if(f[33] <= 4.31841248)
      {
         if(f[34] <= 0.02054430)
         {
            return -0.00649757;
         }
         else
         {
            if(f[15] <= 1.04387006)
            {
               return -0.00061584;
            }
            else
            {
               return 0.00182029;
            }
         }
      }
      else
      {
         if(f[38] <= 0.84339145)
         {
            if(f[17] <= 0.60453870)
            {
               return -0.00059963;
            }
            else
            {
               return -0.00973849;
            }
         }
         else
         {
            if(f[18] <= 0.14760872)
            {
               return -0.01533564;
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
      if(f[10] <= 1.67250399)
      {
         if(f[18] <= -0.33633413)
         {
            return -0.00391185;
         }
         else
         {
            return 0.00201412;
         }
      }
      else
      {
         if(f[37] <= 0.41268248)
         {
            return 0.01589152;
         }
         else
         {
            if(f[9] <= 32.77809901)
            {
               return 0.01187219;
            }
            else
            {
               return -0.01007593;
            }
         }
      }
   }
}

double AQ_M3_Tree_108(const double &f[])
{
   if(f[23] <= 1.37399552)
   {
      if(f[18] <= -0.50195345)
      {
         if(f[6] <= 34.47876878)
         {
            return -0.00108279;
         }
         else
         {
            return -0.01454107;
         }
      }
      else
      {
         if(f[26] <= 1.10185966)
         {
            if(f[31] <= 0.10548402)
            {
               return 0.00076103;
            }
            else
            {
               return -0.00146906;
            }
         }
         else
         {
            if(f[26] <= 1.69476153)
            {
               return 0.00397366;
            }
            else
            {
               return -0.00426370;
            }
         }
      }
   }
   else
   {
      if(f[1] <= 0.00000000)
      {
         if(f[24] <= 1.43616790)
         {
            if(f[13] <= -1.59202607)
            {
               return 0.00716259;
            }
            else
            {
               return -0.00565579;
            }
         }
         else
         {
            if(f[6] <= 31.79769794)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01265104;
            }
         }
      }
      else
      {
         if(f[12] <= 25.29479020)
         {
            return 0.01130409;
         }
         else
         {
            return 0.00239043;
         }
      }
   }
}

double AQ_M3_Tree_109(const double &f[])
{
   if(f[36] <= 0.03653445)
   {
      if(f[15] <= 2.89386248)
      {
         return 0.00042076;
      }
      else
      {
         if(f[28] <= 2.47416463)
         {
            return 0.00143282;
         }
         else
         {
            if(f[6] <= 50.83409703)
            {
               return 0.01825675;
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
      if(f[16] <= 0.56721877)
      {
         if(f[9] <= 24.01963362)
         {
            if(f[15] <= -0.34804722)
            {
               return 0.00525376;
            }
            else
            {
               return -0.00108075;
            }
         }
         else
         {
            if(f[21] <= 0.34160095)
            {
               return -0.00145334;
            }
            else
            {
               return 0.00734521;
            }
         }
      }
      else
      {
         if(f[7] <= 0.79515378)
         {
            if(f[16] <= 5.19658829)
            {
               return -0.00276346;
            }
            else
            {
               return -0.01141887;
            }
         }
         else
         {
            if(f[9] <= 34.37027405)
            {
               return 0.00247283;
            }
            else
            {
               return -0.00278084;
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
   if(f[36] <= 0.06692694)
   {
      if(f[10] <= 2.28550961)
      {
         if(f[24] <= 0.45248102)
         {
            if(f[24] <= 0.24571353)
            {
               return -0.28244392;
            }
            else
            {
               return -0.29716220;
            }
         }
         else
         {
            if(f[10] <= -2.14827389)
            {
               return -0.29662973;
            }
            else
            {
               return -0.28735093;
            }
         }
      }
      else
      {
         if(f[38] <= -0.49049438)
         {
            return -0.29338809;
         }
         else
         {
            return -0.26467582;
         }
      }
   }
   else
   {
      if(f[19] <= 0.39263645)
      {
         if(f[11] <= 0.00000000)
         {
            if(f[38] <= 0.75894213)
            {
               return -0.29513984;
            }
            else
            {
               return -0.28700306;
            }
         }
         else
         {
            if(f[12] <= 27.63221959)
            {
               return -0.29343664;
            }
            else
            {
               return -0.28757551;
            }
         }
      }
      else
      {
         if(f[37] <= -0.50000000)
         {
            return -0.29726688;
         }
         else
         {
            return -0.27967668;
         }
      }
   }
}

double AQ_M4_Tree_1(const double &f[])
{
   if(f[19] <= 0.43965255)
   {
      if(f[31] <= -0.49228935)
      {
         if(f[7] <= -1.26496403)
         {
            return -0.00338719;
         }
         else
         {
            if(f[2] <= 0.00000000)
            {
               return 0.00556496;
            }
            else
            {
               return -0.00188249;
            }
         }
      }
      else
      {
         if(f[7] <= -0.23893013)
         {
            if(f[8] <= -0.00000000)
            {
               return -0.00058702;
            }
            else
            {
               return 0.00394335;
            }
         }
         else
         {
            if(f[37] <= -0.19509032)
            {
               return -0.00401474;
            }
            else
            {
               return -0.00034865;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.03271714)
      {
         if(f[9] <= 29.08790713)
         {
            if(f[0] <= 0.80350000)
            {
               return -0.01284806;
            }
            else
            {
               return 0.00360822;
            }
         }
         else
         {
            return 0.00810165;
         }
      }
      else
      {
         if(f[22] <= 0.43094886)
         {
            return -0.00121579;
         }
         else
         {
            return 0.01352089;
         }
      }
   }
}

double AQ_M4_Tree_2(const double &f[])
{
   if(f[36] <= 0.03854802)
   {
      if(f[17] <= -0.20645033)
      {
         if(f[8] <= -0.00000000)
         {
            if(f[9] <= 43.92306419)
            {
               return -0.00741641;
            }
            else
            {
               return 0.00399967;
            }
         }
         else
         {
            if(f[36] <= 0.02343949)
            {
               return 0.01134192;
            }
            else
            {
               return -0.00205686;
            }
         }
      }
      else
      {
         if(f[34] <= 2.72426304)
         {
            return 0.00344233;
         }
         else
         {
            return 0.00940503;
         }
      }
   }
   else
   {
      if(f[34] <= 0.04437188)
      {
         if(f[33] <= 0.29024170)
         {
            return 0.00015368;
         }
         else
         {
            return -0.01174462;
         }
      }
      else
      {
         if(f[12] <= 27.51957754)
         {
            if(f[10] <= -1.03332460)
            {
               return -0.00787422;
            }
            else
            {
               return -0.00099348;
            }
         }
         else
         {
            if(f[10] <= 2.43556976)
            {
               return 0.00086675;
            }
            else
            {
               return -0.01331986;
            }
         }
      }
   }
}

double AQ_M4_Tree_3(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.11433240)
      {
         return -0.00003561;
      }
      else
      {
         if(f[37] <= -0.69930992)
         {
            if(f[17] <= -0.37532020)
            {
               return 0.00834379;
            }
            else
            {
               return -0.01526396;
            }
         }
         else
         {
            if(f[17] <= 0.23210272)
            {
               return -0.00558985;
            }
            else
            {
               return 0.00304904;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.72426304)
      {
         if(f[13] <= 0.48163689)
         {
            if(f[38] <= 0.13052619)
            {
               return 0.00105269;
            }
            else
            {
               return 0.01557646;
            }
         }
         else
         {
            if(f[36] <= 0.03367003)
            {
               return 0.00452528;
            }
            else
            {
               return -0.00132349;
            }
         }
      }
      else
      {
         if(f[37] <= 0.69930992)
         {
            if(f[28] <= 1.80635971)
            {
               return -0.00257181;
            }
            else
            {
               return 0.01181024;
            }
         }
         else
         {
            return 0.00006715;
         }
      }
   }
}

double AQ_M4_Tree_4(const double &f[])
{
   if(f[12] <= 27.57211071)
   {
      if(f[10] <= -1.03332460)
      {
         if(f[15] <= -1.18861796)
         {
            return 0.00324062;
         }
         else
         {
            if(f[23] <= 1.40505410)
            {
               return -0.01120368;
            }
            else
            {
               return 0.00623796;
            }
         }
      }
      else
      {
         if(f[7] <= -0.22747329)
         {
            if(f[18] <= -0.20148387)
            {
               return -0.00656604;
            }
            else
            {
               return 0.00430030;
            }
         }
         else
         {
            return -0.00268174;
         }
      }
   }
   else
   {
      if(f[19] <= 0.39263645)
      {
         if(f[12] <= 28.07967018)
         {
            return 0.00858608;
         }
         else
         {
            if(f[33] <= 0.23341107)
            {
               return 0.00296301;
            }
            else
            {
               return -0.00043422;
            }
         }
      }
      else
      {
         if(f[37] <= -0.53729961)
         {
            return -0.00325376;
         }
         else
         {
            if(f[9] <= 50.86347881)
            {
               return 0.01255240;
            }
            else
            {
               return -0.00430380;
            }
         }
      }
   }
}

double AQ_M4_Tree_5(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.11433240)
      {
         if(f[13] <= -0.00506915)
         {
            if(f[13] <= -0.22495029)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00756330;
            }
         }
         else
         {
            if(f[36] <= 0.04440920)
            {
               return 0.00044778;
            }
            else
            {
               return -0.00679389;
            }
         }
      }
      else
      {
         if(f[37] <= -0.69930992)
         {
            if(f[14] <= -0.70566802)
            {
               return 0.00567236;
            }
            else
            {
               return -0.01500734;
            }
         }
         else
         {
            if(f[21] <= 0.34160095)
            {
               return -0.00450136;
            }
            else
            {
               return 0.00704504;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01885992)
      {
         return 0.00879372;
      }
      else
      {
         if(f[22] <= 0.03330187)
         {
            return -0.00414792;
         }
         else
         {
            if(f[13] <= 0.46752996)
            {
               return 0.00698146;
            }
            else
            {
               return 0.00111239;
            }
         }
      }
   }
}

double AQ_M4_Tree_6(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.10421836)
      {
         if(f[20] <= 30.79509583)
         {
            return 0.00190049;
         }
         else
         {
            return -0.00235291;
         }
      }
      else
      {
         if(f[38] <= 0.73727734)
         {
            if(f[10] <= -2.19944371)
            {
               return 0.00817715;
            }
            else
            {
               return -0.00739030;
            }
         }
         else
         {
            if(f[22] <= 0.13578917)
            {
               return -0.00660175;
            }
            else
            {
               return 0.00713260;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 3.69132982)
      {
         if(f[5] <= -0.00000000)
         {
            if(f[9] <= 40.72041234)
            {
               return 0.00655752;
            }
            else
            {
               return -0.00461591;
            }
         }
         else
         {
            if(f[18] <= 0.08741741)
            {
               return 0.00183028;
            }
            else
            {
               return -0.00332371;
            }
         }
      }
      else
      {
         if(f[36] <= 0.04794644)
         {
            return 0.01485278;
         }
         else
         {
            return 0.00099059;
         }
      }
   }
}

double AQ_M4_Tree_7(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.13307985)
      {
         if(f[20] <= 31.69914329)
         {
            return 0.00073993;
         }
         else
         {
            return -0.00260448;
         }
      }
      else
      {
         if(f[24] <= 0.83428146)
         {
            if(f[17] <= -0.28674746)
            {
               return 0.00355064;
            }
            else
            {
               return -0.01329596;
            }
         }
         else
         {
            if(f[18] <= 0.17377155)
            {
               return -0.00423726;
            }
            else
            {
               return 0.00333070;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.14826558)
      {
         if(f[13] <= 0.48163689)
         {
            if(f[12] <= 21.20982692)
            {
               return 0.02073610;
            }
            else
            {
               return 0.00221557;
            }
         }
         else
         {
            if(f[13] <= 2.30209863)
            {
               return -0.00092632;
            }
            else
            {
               return 0.01043558;
            }
         }
      }
      else
      {
         if(f[18] <= -0.41604672)
         {
            return -0.00808439;
         }
         else
         {
            return 0.00668789;
         }
      }
   }
}

double AQ_M4_Tree_8(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[13] <= -1.59202607)
      {
         if(f[13] <= -1.82018198)
         {
            if(f[7] <= -2.18234398)
            {
               return 0.01378093;
            }
            else
            {
               return -0.00503090;
            }
         }
         else
         {
            if(f[6] <= 19.18920197)
            {
               return 0.01884962;
            }
            else
            {
               return 0.00442168;
            }
         }
      }
      else
      {
         if(f[19] <= 0.41548471)
         {
            if(f[26] <= 0.04703457)
            {
               return 0.00456090;
            }
            else
            {
               return -0.00319815;
            }
         }
         else
         {
            return 0.00477332;
         }
      }
   }
   else
   {
      if(f[30] <= 0.67352190)
      {
         if(f[6] <= 21.32280516)
         {
            return -0.00389418;
         }
         else
         {
            return 0.00177121;
         }
      }
      else
      {
         if(f[21] <= 0.16378547)
         {
            return 0.00805515;
         }
         else
         {
            if(f[34] <= 2.28114963)
            {
               return -0.00055805;
            }
            else
            {
               return 0.00775028;
            }
         }
      }
   }
}

double AQ_M4_Tree_9(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.10421836)
      {
         if(f[33] <= 1.44642458)
         {
            if(f[12] <= 37.94966033)
            {
               return -0.00000363;
            }
            else
            {
               return 0.00684470;
            }
         }
         else
         {
            if(f[23] <= 1.16894718)
            {
               return -0.00473419;
            }
            else
            {
               return 0.00165355;
            }
         }
      }
      else
      {
         if(f[21] <= 0.17435954)
         {
            if(f[32] <= -0.57731959)
            {
               return -0.00154720;
            }
            else
            {
               return -0.00806808;
            }
         }
         else
         {
            if(f[37] <= -0.63435554)
            {
               return -0.00956297;
            }
            else
            {
               return 0.00422260;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01697573)
      {
         return 0.00811132;
      }
      else
      {
         if(f[23] <= 0.78022541)
         {
            if(f[22] <= 0.29658010)
            {
               return 0.00846582;
            }
            else
            {
               return -0.00012118;
            }
         }
         else
         {
            return 0.00058893;
         }
      }
   }
}

double AQ_M4_Tree_10(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[37] <= 0.00000000)
      {
         if(f[30] <= 0.41388308)
         {
            if(f[0] <= 0.81150000)
            {
               return 0.00345130;
            }
            else
            {
               return -0.00846139;
            }
         }
         else
         {
            if(f[24] <= 0.62572104)
            {
               return -0.01118571;
            }
            else
            {
               return -0.00348202;
            }
         }
      }
      else
      {
         if(f[32] <= 0.58304666)
         {
            if(f[17] <= 0.25722030)
            {
               return -0.00359960;
            }
            else
            {
               return 0.01092141;
            }
         }
         else
         {
            if(f[7] <= 2.26308302)
            {
               return 0.00380464;
            }
            else
            {
               return -0.01392204;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 2.89386248)
      {
         if(f[5] <= -0.00000000)
         {
            if(f[18] <= -0.17787182)
            {
               return -0.00313449;
            }
            else
            {
               return 0.00515928;
            }
         }
         else
         {
            return -0.00077355;
         }
      }
      else
      {
         return 0.00573857;
      }
   }
}

double AQ_M4_Tree_11(const double &f[])
{
   if(f[34] <= 2.49333787)
   {
      if(f[36] <= 0.01697573)
      {
         if(f[4] <= 2.50000000)
         {
            return 0.00921066;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[5] <= -0.00000000)
         {
            if(f[36] <= 0.10796915)
            {
               return 0.00258916;
            }
            else
            {
               return -0.00257824;
            }
         }
         else
         {
            if(f[31] <= -0.65147677)
            {
               return 0.00425306;
            }
            else
            {
               return -0.00264002;
            }
         }
      }
   }
   else
   {
      if(f[17] <= -0.90182338)
      {
         if(f[30] <= 0.14942691)
         {
            return -0.01396035;
         }
         else
         {
            return 0.00541647;
         }
      }
      else
      {
         if(f[17] <= 0.67954045)
         {
            if(f[9] <= 20.35001499)
            {
               return 0.00755493;
            }
            else
            {
               return 0.00117781;
            }
         }
         else
         {
            if(f[12] <= 23.28029139)
            {
               return -0.00688446;
            }
            else
            {
               return 0.01436382;
            }
         }
      }
   }
}

double AQ_M4_Tree_12(const double &f[])
{
   if(f[36] <= 0.03718459)
   {
      if(f[17] <= -0.21209318)
      {
         if(f[6] <= 52.39213020)
         {
            if(f[10] <= 0.22957139)
            {
               return -0.00658596;
            }
            else
            {
               return 0.00316110;
            }
         }
         else
         {
            return 0.01132520;
         }
      }
      else
      {
         if(f[34] <= 2.72426304)
         {
            return 0.00329714;
         }
         else
         {
            return 0.00988230;
         }
      }
   }
   else
   {
      if(f[16] <= 0.79928631)
      {
         if(f[37] <= -0.98990319)
         {
            return 0.01183627;
         }
         else
         {
            if(f[36] <= 0.10682947)
            {
               return 0.00249073;
            }
            else
            {
               return -0.00231095;
            }
         }
      }
      else
      {
         if(f[37] <= 0.01090744)
         {
            if(f[36] <= 0.14249364)
            {
               return -0.00292496;
            }
            else
            {
               return -0.01000292;
            }
         }
         else
         {
            if(f[7] <= 0.79515378)
            {
               return -0.00249779;
            }
            else
            {
               return 0.00285491;
            }
         }
      }
   }
}

double AQ_M4_Tree_13(const double &f[])
{
   if(f[38] <= 0.78661891)
   {
      if(f[7] <= 0.84097650)
      {
         if(f[12] <= 35.35314357)
         {
            if(f[12] <= 17.47626914)
            {
               return 0.00485027;
            }
            else
            {
               return -0.00309006;
            }
         }
         else
         {
            if(f[12] <= 40.08740240)
            {
               return 0.00642944;
            }
            else
            {
               return -0.00180161;
            }
         }
      }
      else
      {
         if(f[7] <= 2.54675447)
         {
            if(f[34] <= 2.72426304)
            {
               return 0.00066373;
            }
            else
            {
               return 0.00813513;
            }
         }
         else
         {
            return -0.00801460;
         }
      }
   }
   else
   {
      if(f[37] <= 0.01090744)
      {
         if(f[7] <= -0.00963089)
         {
            if(f[29] <= -0.10544348)
            {
               return 0.01312706;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00401868;
         }
      }
      else
      {
         if(f[10] <= -0.29838517)
         {
            return 0.00020276;
         }
         else
         {
            return 0.00934953;
         }
      }
   }
}

double AQ_M4_Tree_14(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.11682893)
      {
         if(f[22] <= 0.36935866)
         {
            if(f[7] <= -2.61484297)
            {
               return 0.01517362;
            }
            else
            {
               return 0.00093995;
            }
         }
         else
         {
            return -0.00274958;
         }
      }
      else
      {
         if(f[7] <= -1.26496403)
         {
            if(f[7] <= -1.53979498)
            {
               return -0.00513902;
            }
            else
            {
               return -0.02132827;
            }
         }
         else
         {
            if(f[37] <= -0.36243804)
            {
               return -0.00743754;
            }
            else
            {
               return -0.00029049;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.68355163)
      {
         if(f[6] <= 22.58378180)
         {
            return -0.00001995;
         }
         else
         {
            return 0.00711579;
         }
      }
      else
      {
         if(f[18] <= -0.15847899)
         {
            return -0.00412910;
         }
         else
         {
            if(f[0] <= 0.81850000)
            {
               return 0.00276749;
            }
            else
            {
               return -0.00331340;
            }
         }
      }
   }
}

double AQ_M4_Tree_15(const double &f[])
{
   if(f[36] <= 0.03125872)
   {
      if(f[10] <= 2.37265938)
      {
         if(f[32] <= -1.45024873)
         {
            if(f[6] <= 44.62484897)
            {
               return -0.00792055;
            }
            else
            {
               return 0.00361749;
            }
         }
         else
         {
            if(f[28] <= 2.84045086)
            {
               return 0.00545403;
            }
            else
            {
               return -0.00002846;
            }
         }
      }
      else
      {
         return 0.01924768;
      }
   }
   else
   {
      if(f[31] <= -0.63162813)
      {
         if(f[30] <= 0.28672725)
         {
            if(f[24] <= 0.86643986)
            {
               return 0.00824790;
            }
            else
            {
               return -0.00278994;
            }
         }
         else
         {
            if(f[23] <= 0.98379054)
            {
               return 0.00221335;
            }
            else
            {
               return 0.01374093;
            }
         }
      }
      else
      {
         if(f[16] <= -12.83896743)
         {
            return 0.01392756;
         }
         else
         {
            if(f[37] <= -0.16288578)
            {
               return -0.00300695;
            }
            else
            {
               return -0.00000358;
            }
         }
      }
   }
}

double AQ_M4_Tree_16(const double &f[])
{
   if(f[36] <= 0.20710059)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[7] <= -2.61484297)
         {
            if(f[15] <= -0.13585371)
            {
               return 0.01463848;
            }
            else
            {
               return -0.00197524;
            }
         }
         else
         {
            if(f[16] <= -4.95886750)
            {
               return -0.00386524;
            }
            else
            {
               return 0.00006179;
            }
         }
      }
      else
      {
         if(f[14] <= 2.46108944)
         {
            if(f[15] <= 1.94843350)
            {
               return 0.00410948;
            }
            else
            {
               return -0.00279703;
            }
         }
         else
         {
            return 0.01748317;
         }
      }
   }
   else
   {
      if(f[15] <= 1.82211701)
      {
         if(f[18] <= 0.17715719)
         {
            if(f[14] <= -0.05246386)
            {
               return -0.00171737;
            }
            else
            {
               return -0.01456496;
            }
         }
         else
         {
            return 0.00182029;
         }
      }
      else
      {
         if(f[24] <= 0.79879193)
         {
            return -0.01025919;
         }
         else
         {
            return 0.00646417;
         }
      }
   }
}

double AQ_M4_Tree_17(const double &f[])
{
   if(f[19] <= 0.38045097)
   {
      if(f[33] <= 4.31841248)
      {
         if(f[12] <= 35.57336473)
         {
            if(f[7] <= -1.38130923)
            {
               return -0.00502077;
            }
            else
            {
               return 0.00006727;
            }
         }
         else
         {
            if(f[7] <= -0.03277006)
            {
               return 0.00477304;
            }
            else
            {
               return -0.00079453;
            }
         }
      }
      else
      {
         if(f[18] <= 0.06476907)
         {
            if(f[20] <= 25.54261044)
            {
               return -0.01057587;
            }
            else
            {
               return -0.00174179;
            }
         }
         else
         {
            if(f[19] <= 0.29452049)
            {
               return 0.00345783;
            }
            else
            {
               return -0.00604014;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.45248102)
      {
         return -0.01708054;
      }
      else
      {
         if(f[21] <= 0.19652975)
         {
            return 0.01733436;
         }
         else
         {
            if(f[9] <= 28.72609636)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00731713;
            }
         }
      }
   }
}

double AQ_M4_Tree_18(const double &f[])
{
   if(f[36] <= 0.08383234)
   {
      if(f[33] <= 1.96911258)
      {
         if(f[38] <= -0.50000000)
         {
            return 0.00000000;
         }
         else
         {
            return 0.00389950;
         }
      }
      else
      {
         if(f[13] <= 0.66749599)
         {
            if(f[7] <= -1.84698391)
            {
               return 0.00658721;
            }
            else
            {
               return -0.00500327;
            }
         }
         else
         {
            if(f[34] <= 1.23949618)
            {
               return -0.00265150;
            }
            else
            {
               return 0.00819404;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.32190770)
      {
         if(f[38] <= 0.73727734)
         {
            return -0.00450316;
         }
         else
         {
            if(f[13] <= -1.16249194)
            {
               return 0.01314026;
            }
            else
            {
               return -0.00114947;
            }
         }
      }
      else
      {
         if(f[16] <= -7.81171574)
         {
            return 0.01759359;
         }
         else
         {
            if(f[15] <= -1.45782945)
            {
               return -0.00703218;
            }
            else
            {
               return 0.00199911;
            }
         }
      }
   }
}

double AQ_M4_Tree_19(const double &f[])
{
   if(f[36] <= 0.01993041)
   {
      if(f[16] <= -0.09157339)
      {
         if(f[29] <= 1.53919244)
         {
            if(f[7] <= -0.35597470)
            {
               return 0.00778736;
            }
            else
            {
               return -0.00617354;
            }
         }
         else
         {
            return -0.01361310;
         }
      }
      else
      {
         if(f[6] <= 52.89502326)
         {
            return 0.01055829;
         }
         else
         {
            return -0.00890919;
         }
      }
   }
   else
   {
      if(f[31] <= -0.65147677)
      {
         if(f[7] <= -1.26496403)
         {
            return -0.00526448;
         }
         else
         {
            if(f[17] <= -0.37532020)
            {
               return 0.00072820;
            }
            else
            {
               return 0.00790138;
            }
         }
      }
      else
      {
         if(f[34] <= 0.04724665)
         {
            if(f[12] <= 19.92660539)
            {
               return 0.00624645;
            }
            else
            {
               return -0.00775477;
            }
         }
         else
         {
            if(f[5] <= -0.00000000)
            {
               return 0.00087449;
            }
            else
            {
               return -0.00145964;
            }
         }
      }
   }
}

double AQ_M4_Tree_20(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[31] <= -0.63162813)
         {
            if(f[7] <= -0.80466215)
            {
               return -0.00305136;
            }
            else
            {
               return 0.00604115;
            }
         }
         else
         {
            if(f[7] <= 2.54675447)
            {
               return -0.00046169;
            }
            else
            {
               return -0.01022731;
            }
         }
      }
      else
      {
         if(f[14] <= 2.46108944)
         {
            if(f[6] <= 17.77414221)
            {
               return 0.00896700;
            }
            else
            {
               return 0.00108090;
            }
         }
         else
         {
            return 0.01906435;
         }
      }
   }
   else
   {
      if(f[6] <= 21.80348150)
      {
         if(f[20] <= 33.48437390)
         {
            if(f[31] <= -0.35395353)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01637640;
            }
         }
         else
         {
            return 0.00154286;
         }
      }
      else
      {
         if(f[38] <= -0.32143947)
         {
            return 0.00406724;
         }
         else
         {
            return -0.00436942;
         }
      }
   }
}

double AQ_M4_Tree_21(const double &f[])
{
   if(f[36] <= 0.01697573)
   {
      if(f[16] <= 0.09378971)
      {
         if(f[6] <= 40.01108332)
         {
            if(f[33] <= 0.15972641)
            {
               return 0.01070224;
            }
            else
            {
               return -0.00757792;
            }
         }
         else
         {
            return 0.01150364;
         }
      }
      else
      {
         if(f[6] <= 52.89502326)
         {
            return 0.01270371;
         }
         else
         {
            return -0.00360090;
         }
      }
   }
   else
   {
      if(f[13] <= 1.45421147)
      {
         if(f[38] <= 0.78661891)
         {
            if(f[36] <= 0.09039548)
            {
               return -0.00033989;
            }
            else
            {
               return -0.00316364;
            }
         }
         else
         {
            if(f[13] <= -1.17608864)
            {
               return 0.00809067;
            }
            else
            {
               return 0.00015698;
            }
         }
      }
      else
      {
         if(f[10] <= 1.93744986)
         {
            if(f[6] <= 16.28323424)
            {
               return -0.00929443;
            }
            else
            {
               return 0.00606744;
            }
         }
         else
         {
            return -0.00646944;
         }
      }
   }
}

double AQ_M4_Tree_22(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[12] <= 17.17473128)
      {
         if(f[37] <= -0.90159026)
         {
            if(f[13] <= -0.04912971)
            {
               return 0.00307158;
            }
            else
            {
               return -0.01749446;
            }
         }
         else
         {
            if(f[22] <= 0.05054152)
            {
               return -0.00167182;
            }
            else
            {
               return 0.00918397;
            }
         }
      }
      else
      {
         if(f[12] <= 27.57211071)
         {
            if(f[36] <= 0.05496717)
            {
               return 0.00011063;
            }
            else
            {
               return -0.00430879;
            }
         }
         else
         {
            if(f[37] <= -0.18436925)
            {
               return -0.00081102;
            }
            else
            {
               return 0.00177276;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 21.69328938)
      {
         return -0.00461256;
      }
      else
      {
         if(f[6] <= 56.12716912)
         {
            if(f[8] <= -0.00000000)
            {
               return 0.00069364;
            }
            else
            {
               return 0.02138658;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M4_Tree_23(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[36] <= 0.09039548)
      {
         if(f[33] <= 1.96911258)
         {
            if(f[38] <= -0.50000000)
            {
               return -0.00072127;
            }
            else
            {
               return 0.00316558;
            }
         }
         else
         {
            if(f[13] <= 0.20991162)
            {
               return -0.00495781;
            }
            else
            {
               return 0.00080602;
            }
         }
      }
      else
      {
         if(f[13] <= 1.81038234)
         {
            if(f[25] <= 0.81597853)
            {
               return -0.00105469;
            }
            else
            {
               return -0.00521163;
            }
         }
         else
         {
            if(f[38] <= 0.80644460)
            {
               return 0.01205180;
            }
            else
            {
               return -0.01136294;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.57805553)
      {
         return -0.00798807;
      }
      else
      {
         if(f[32] <= 2.67141366)
         {
            return 0.01061963;
         }
         else
         {
            if(f[31] <= 1.72733818)
            {
               return -0.00219824;
            }
            else
            {
               return 0.00690101;
            }
         }
      }
   }
}

double AQ_M4_Tree_24(const double &f[])
{
   if(f[36] <= 0.10421836)
   {
      if(f[5] <= -0.00000000)
      {
         if(f[22] <= 0.36935866)
         {
            if(f[12] <= 35.81867296)
            {
               return 0.00296014;
            }
            else
            {
               return 0.00849704;
            }
         }
         else
         {
            return -0.00181104;
         }
      }
      else
      {
         if(f[36] <= 0.02433601)
         {
            return 0.00483686;
         }
         else
         {
            if(f[13] <= 1.94361476)
            {
               return -0.00104158;
            }
            else
            {
               return -0.01630591;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 1.46698763)
      {
         if(f[9] <= 30.59604970)
         {
            if(f[37] <= -0.69930992)
            {
               return -0.00630869;
            }
            else
            {
               return 0.00111777;
            }
         }
         else
         {
            if(f[15] <= 1.29751055)
            {
               return -0.00857836;
            }
            else
            {
               return 0.00053889;
            }
         }
      }
      else
      {
         if(f[22] <= 0.37509150)
         {
            return 0.00684071;
         }
         else
         {
            return -0.00370760;
         }
      }
   }
}

double AQ_M4_Tree_25(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[36] <= 0.10305168)
      {
         if(f[33] <= 0.16813482)
         {
            return 0.00385458;
         }
         else
         {
            if(f[34] <= 2.49333787)
            {
               return -0.00082766;
            }
            else
            {
               return 0.00233925;
            }
         }
      }
      else
      {
         if(f[10] <= -2.19944371)
         {
            if(f[37] <= 0.50938663)
            {
               return -0.00011220;
            }
            else
            {
               return 0.01814429;
            }
         }
         else
         {
            if(f[10] <= -0.41863633)
            {
               return -0.00598687;
            }
            else
            {
               return -0.00112078;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.02267923)
      {
         return 0.01716124;
      }
      else
      {
         if(f[10] <= 1.93744986)
         {
            if(f[38] <= 0.72236396)
            {
               return 0.01065901;
            }
            else
            {
               return -0.00429308;
            }
         }
         else
         {
            if(f[17] <= -0.29184054)
            {
               return 0.00617397;
            }
            else
            {
               return -0.01442105;
            }
         }
      }
   }
}

double AQ_M4_Tree_26(const double &f[])
{
   if(f[36] <= 0.11682893)
   {
      if(f[18] <= -0.26640738)
      {
         if(f[28] <= 2.36913713)
         {
            return -0.00570159;
         }
         else
         {
            return 0.00260208;
         }
      }
      else
      {
         if(f[31] <= -0.36769890)
         {
            return 0.00534967;
         }
         else
         {
            if(f[9] <= 14.05520645)
            {
               return -0.01267152;
            }
            else
            {
               return 0.00097769;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.44071040)
      {
         if(f[38] <= 0.77296446)
         {
            if(f[10] <= -2.19944371)
            {
               return 0.00998816;
            }
            else
            {
               return -0.00652751;
            }
         }
         else
         {
            if(f[13] <= -1.16249194)
            {
               return 0.01303797;
            }
            else
            {
               return -0.00189570;
            }
         }
      }
      else
      {
         if(f[13] <= 0.46752996)
         {
            return 0.02143611;
         }
         else
         {
            if(f[31] <= 0.30600362)
            {
               return 0.00478325;
            }
            else
            {
               return -0.00257962;
            }
         }
      }
   }
}

double AQ_M4_Tree_27(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[38] <= 0.73727734)
      {
         if(f[23] <= 1.24611440)
         {
            if(f[12] <= 24.88325361)
            {
               return -0.00576644;
            }
            else
            {
               return -0.00179600;
            }
         }
         else
         {
            if(f[6] <= 23.47564897)
            {
               return 0.00829945;
            }
            else
            {
               return -0.00081874;
            }
         }
      }
      else
      {
         if(f[16] <= 4.87988483)
         {
            return 0.00373953;
         }
         else
         {
            if(f[32] <= 1.39344172)
            {
               return -0.01197834;
            }
            else
            {
               return 0.00373770;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.14826558)
      {
         if(f[23] <= 0.64596990)
         {
            return 0.00760922;
         }
         else
         {
            if(f[30] <= 0.66548047)
            {
               return -0.00218738;
            }
            else
            {
               return 0.00161055;
            }
         }
      }
      else
      {
         if(f[18] <= -0.48041403)
         {
            return -0.00948758;
         }
         else
         {
            return 0.00537083;
         }
      }
   }
}

double AQ_M4_Tree_28(const double &f[])
{
   if(f[13] <= 0.32190770)
   {
      if(f[36] <= 0.13725490)
      {
         if(f[33] <= 0.16813482)
         {
            return 0.00377260;
         }
         else
         {
            return -0.00109487;
         }
      }
      else
      {
         if(f[22] <= 0.12230216)
         {
            if(f[20] <= 25.54261044)
            {
               return -0.01353387;
            }
            else
            {
               return -0.00073230;
            }
         }
         else
         {
            if(f[38] <= 0.91959551)
            {
               return -0.00397545;
            }
            else
            {
               return 0.00844318;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.28114963)
      {
         if(f[13] <= 0.48163689)
         {
            if(f[19] <= 0.27442048)
            {
               return 0.01011310;
            }
            else
            {
               return -0.00526223;
            }
         }
         else
         {
            if(f[13] <= 0.50379446)
            {
               return -0.01312749;
            }
            else
            {
               return 0.00016124;
            }
         }
      }
      else
      {
         if(f[18] <= -0.05742399)
         {
            return 0.00212032;
         }
         else
         {
            return 0.00977492;
         }
      }
   }
}

double AQ_M4_Tree_29(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[13] <= -1.59202607)
      {
         if(f[0] <= 0.81150000)
         {
            if(f[13] <= -1.82018198)
            {
               return 0.00010939;
            }
            else
            {
               return 0.00749034;
            }
         }
         else
         {
            return -0.00659146;
         }
      }
      else
      {
         if(f[31] <= 1.67905405)
         {
            if(f[36] <= 0.11185087)
            {
               return -0.00154861;
            }
            else
            {
               return -0.00514594;
            }
         }
         else
         {
            if(f[37] <= 0.19509032)
            {
               return -0.00094683;
            }
            else
            {
               return 0.00759123;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01885992)
      {
         return 0.00706806;
      }
      else
      {
         if(f[10] <= 2.13447869)
         {
            if(f[9] <= 57.98754986)
            {
               return 0.00189829;
            }
            else
            {
               return -0.01521773;
            }
         }
         else
         {
            if(f[9] <= 54.06345171)
            {
               return -0.01066732;
            }
            else
            {
               return 0.00660305;
            }
         }
      }
   }
}

double AQ_M4_Tree_30(const double &f[])
{
   if(f[36] <= 0.03580631)
   {
      if(f[15] <= 2.89386248)
      {
         if(f[22] <= 0.45366650)
         {
            if(f[7] <= 2.54675447)
            {
               return 0.00227797;
            }
            else
            {
               return -0.01083953;
            }
         }
         else
         {
            return -0.00397129;
         }
      }
      else
      {
         return 0.00960241;
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[12] <= 19.92660539)
         {
            if(f[20] <= 47.91087674)
            {
               return 0.01055311;
            }
            else
            {
               return -0.00644060;
            }
         }
         else
         {
            if(f[38] <= 0.96298784)
            {
               return -0.00108057;
            }
            else
            {
               return 0.00883161;
            }
         }
      }
      else
      {
         if(f[37] <= 0.01090744)
         {
            if(f[32] <= -0.30503040)
            {
               return 0.00127674;
            }
            else
            {
               return -0.00558410;
            }
         }
         else
         {
            if(f[19] <= 0.34880678)
            {
               return -0.00128657;
            }
            else
            {
               return 0.00579393;
            }
         }
      }
   }
}

double AQ_M4_Tree_31(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[13] <= 0.10668619)
      {
         if(f[24] <= 1.13245031)
         {
            if(f[12] <= 58.95030435)
            {
               return -0.00215970;
            }
            else
            {
               return 0.00832005;
            }
         }
         else
         {
            return 0.00213646;
         }
      }
      else
      {
         if(f[7] <= -1.84698391)
         {
            return 0.00667601;
         }
         else
         {
            if(f[9] <= 24.21786641)
            {
               return -0.00005834;
            }
            else
            {
               return -0.01450474;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01697573)
      {
         if(f[24] <= 0.81434891)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01222388;
         }
      }
      else
      {
         if(f[23] <= 0.76694485)
         {
            if(f[22] <= 0.29658010)
            {
               return 0.00923443;
            }
            else
            {
               return -0.00301357;
            }
         }
         else
         {
            if(f[9] <= 51.87441656)
            {
               return 0.00085733;
            }
            else
            {
               return -0.00597551;
            }
         }
      }
   }
}

double AQ_M4_Tree_32(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.11185087)
      {
         return -0.00002733;
      }
      else
      {
         if(f[21] <= 0.18835224)
         {
            if(f[31] <= -0.31053763)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00739023;
            }
         }
         else
         {
            if(f[24] <= 0.67799430)
            {
               return -0.01499133;
            }
            else
            {
               return 0.00378529;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.72426304)
      {
         if(f[23] <= 0.76694485)
         {
            if(f[10] <= 1.05837582)
            {
               return 0.00826892;
            }
            else
            {
               return -0.00132473;
            }
         }
         else
         {
            if(f[16] <= -5.76827128)
            {
               return -0.01478527;
            }
            else
            {
               return 0.00024811;
            }
         }
      }
      else
      {
         if(f[18] <= -0.44386161)
         {
            return -0.00888373;
         }
         else
         {
            if(f[15] <= 4.80701188)
            {
               return 0.00731270;
            }
            else
            {
               return -0.00463037;
            }
         }
      }
   }
}

double AQ_M4_Tree_33(const double &f[])
{
   if(f[38] <= 0.78661891)
   {
      if(f[7] <= 2.54675447)
      {
         if(f[34] <= 0.09682519)
         {
            if(f[33] <= 0.28124006)
            {
               return 0.00005362;
            }
            else
            {
               return -0.00742774;
            }
         }
         else
         {
            if(f[18] <= 0.35729300)
            {
               return 0.00074480;
            }
            else
            {
               return -0.00448812;
            }
         }
      }
      else
      {
         if(f[16] <= 6.21358469)
         {
            return 0.00704886;
         }
         else
         {
            return -0.01505088;
         }
      }
   }
   else
   {
      if(f[34] <= 2.23356320)
      {
         if(f[33] <= 4.31841248)
         {
            return 0.00249397;
         }
         else
         {
            if(f[18] <= 0.04733483)
            {
               return -0.01648803;
            }
            else
            {
               return 0.00004396;
            }
         }
      }
      else
      {
         if(f[14] <= -2.27568486)
         {
            return -0.00989736;
         }
         else
         {
            if(f[10] <= -1.35949568)
            {
               return -0.00293366;
            }
            else
            {
               return 0.00981471;
            }
         }
      }
   }
}

double AQ_M4_Tree_34(const double &f[])
{
   if(f[36] <= 0.03718459)
   {
      if(f[18] <= -0.05495608)
      {
         return -0.00078311;
      }
      else
      {
         if(f[25] <= 0.89826023)
         {
            return 0.00549522;
         }
         else
         {
            if(f[9] <= 30.15134115)
            {
               return 0.00769764;
            }
            else
            {
               return -0.00688075;
            }
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[7] <= -1.14824762)
         {
            if(f[20] <= 20.03022446)
            {
               return -0.00911423;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[37] <= -0.97381904)
            {
               return 0.01388312;
            }
            else
            {
               return 0.00263772;
            }
         }
      }
      else
      {
         if(f[37] <= 0.01090744)
         {
            if(f[32] <= -0.04933303)
            {
               return 0.00016774;
            }
            else
            {
               return -0.00541761;
            }
         }
         else
         {
            if(f[14] <= 1.04543272)
            {
               return -0.00197868;
            }
            else
            {
               return 0.00319932;
            }
         }
      }
   }
}

double AQ_M4_Tree_35(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[7] <= 0.79515378)
         {
            if(f[37] <= -0.99702681)
            {
               return 0.00684508;
            }
            else
            {
               return -0.00130696;
            }
         }
         else
         {
            if(f[9] <= 36.94812405)
            {
               return 0.00426947;
            }
            else
            {
               return -0.00081269;
            }
         }
      }
      else
      {
         if(f[32] <= 3.11593208)
         {
            if(f[28] <= 2.10335932)
            {
               return -0.00216054;
            }
            else
            {
               return 0.00340190;
            }
         }
         else
         {
            if(f[18] <= 0.34362310)
            {
               return -0.00093931;
            }
            else
            {
               return 0.02025329;
            }
         }
      }
   }
   else
   {
      if(f[10] <= -1.42637071)
      {
         if(f[15] <= -0.25392229)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01918349;
         }
      }
      else
      {
         if(f[25] <= 0.39525949)
         {
            return -0.01750220;
         }
         else
         {
            return -0.00113592;
         }
      }
   }
}

double AQ_M4_Tree_36(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[36] <= 0.11814346)
      {
         if(f[10] <= -2.25119714)
         {
            return -0.00731389;
         }
         else
         {
            if(f[7] <= -0.29451069)
            {
               return 0.00233829;
            }
            else
            {
               return -0.00053058;
            }
         }
      }
      else
      {
         if(f[37] <= -0.42261826)
         {
            if(f[17] <= -0.36320867)
            {
               return 0.01015712;
            }
            else
            {
               return -0.00938959;
            }
         }
         else
         {
            if(f[30] <= 0.59025788)
            {
               return -0.00455658;
            }
            else
            {
               return 0.00231557;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.93744986)
      {
         if(f[12] <= 54.97707095)
         {
            if(f[22] <= 0.13432836)
            {
               return 0.02414112;
            }
            else
            {
               return 0.00863846;
            }
         }
         else
         {
            return -0.00764840;
         }
      }
      else
      {
         if(f[36] <= 0.02311366)
         {
            return 0.01293011;
         }
         else
         {
            return -0.01124442;
         }
      }
   }
}

double AQ_M4_Tree_37(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[10] <= -0.05081748)
      {
         if(f[17] <= -0.90182338)
         {
            return -0.01247192;
         }
         else
         {
            if(f[0] <= 0.68650000)
            {
               return 0.00823212;
            }
            else
            {
               return -0.00004010;
            }
         }
      }
      else
      {
         if(f[24] <= 1.20036864)
         {
            return 0.00903052;
         }
         else
         {
            return -0.00032402;
         }
      }
   }
   else
   {
      if(f[31] <= 1.25672059)
      {
         if(f[12] <= 27.06366238)
         {
            if(f[12] <= 25.54218431)
            {
               return -0.00155465;
            }
            else
            {
               return -0.00678545;
            }
         }
         else
         {
            if(f[10] <= 1.02264930)
            {
               return 0.00154198;
            }
            else
            {
               return -0.00370985;
            }
         }
      }
      else
      {
         if(f[24] <= 0.45248102)
         {
            return -0.01546536;
         }
         else
         {
            if(f[10] <= -1.48287660)
            {
               return -0.00358435;
            }
            else
            {
               return 0.00342684;
            }
         }
      }
   }
}

double AQ_M4_Tree_38(const double &f[])
{
   if(f[24] <= 0.37001437)
   {
      if(f[29] <= -0.71807749)
      {
         return 0.01144655;
      }
      else
      {
         if(f[27] <= 0.29180026)
         {
            return -0.01357159;
         }
         else
         {
            if(f[14] <= 1.20920416)
            {
               return 0.00163561;
            }
            else
            {
               return -0.01528296;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.24493781)
      {
         if(f[7] <= -2.61484297)
         {
            if(f[15] <= 0.44340958)
            {
               return 0.00940617;
            }
            else
            {
               return -0.00502662;
            }
         }
         else
         {
            if(f[12] <= 22.19178734)
            {
               return 0.00535439;
            }
            else
            {
               return -0.00417106;
            }
         }
      }
      else
      {
         if(f[7] <= -0.33376821)
         {
            if(f[37] <= -0.98279652)
            {
               return 0.01373245;
            }
            else
            {
               return 0.00239640;
            }
         }
         else
         {
            if(f[19] <= 0.14256284)
            {
               return -0.00116055;
            }
            else
            {
               return 0.00121386;
            }
         }
      }
   }
}

double AQ_M4_Tree_39(const double &f[])
{
   if(f[13] <= -0.21613106)
   {
      if(f[38] <= 0.73727734)
      {
         if(f[36] <= 0.09744780)
         {
            if(f[13] <= -1.59202607)
            {
               return 0.00430578;
            }
            else
            {
               return -0.00217245;
            }
         }
         else
         {
            if(f[10] <= -2.19944371)
            {
               return 0.01026603;
            }
            else
            {
               return -0.00702688;
            }
         }
      }
      else
      {
         if(f[13] <= -1.17608864)
         {
            if(f[18] <= 0.01787243)
            {
               return 0.00194675;
            }
            else
            {
               return 0.01332577;
            }
         }
         else
         {
            if(f[29] <= -0.78775400)
            {
               return 0.00812195;
            }
            else
            {
               return -0.00383330;
            }
         }
      }
   }
   else
   {
      if(f[18] <= -0.50195345)
      {
         return -0.00899741;
      }
      else
      {
         if(f[11] <= -0.00000000)
         {
            if(f[36] <= 0.16374269)
            {
               return 0.01012555;
            }
            else
            {
               return -0.00321022;
            }
         }
         else
         {
            return 0.00115692;
         }
      }
   }
}

double AQ_M4_Tree_40(const double &f[])
{
   if(f[34] <= 0.02332491)
   {
      if(f[33] <= 0.29024170)
      {
         if(f[1] <= 0.00000000)
         {
            return 0.01033508;
         }
         else
         {
            return -0.00676416;
         }
      }
      else
      {
         if(f[22] <= 0.44574599)
         {
            return -0.01364006;
         }
         else
         {
            return 0.00339315;
         }
      }
   }
   else
   {
      if(f[12] <= 27.57211071)
      {
         if(f[10] <= -0.98097457)
         {
            if(f[33] <= 0.71931438)
            {
               return -0.00961168;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[33] <= 0.02658298)
            {
               return 0.00879772;
            }
            else
            {
               return -0.00018519;
            }
         }
      }
      else
      {
         if(f[12] <= 28.07967018)
         {
            if(f[28] <= 2.31960177)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01318604;
            }
         }
         else
         {
            if(f[10] <= -1.24300663)
            {
               return 0.00429436;
            }
            else
            {
               return 0.00015093;
            }
         }
      }
   }
}

double AQ_M4_Tree_41(const double &f[])
{
   if(f[13] <= -0.33346201)
   {
      if(f[38] <= 0.75894213)
      {
         if(f[36] <= 0.13725490)
         {
            return -0.00139738;
         }
         else
         {
            if(f[13] <= -0.59240662)
            {
               return -0.00409313;
            }
            else
            {
               return -0.01704191;
            }
         }
      }
      else
      {
         if(f[13] <= -1.12125791)
         {
            if(f[7] <= -1.22431130)
            {
               return -0.00524834;
            }
            else
            {
               return 0.01133898;
            }
         }
         else
         {
            return -0.00116675;
         }
      }
   }
   else
   {
      if(f[36] <= 0.04838988)
      {
         if(f[16] <= -6.22895159)
         {
            return -0.00810223;
         }
         else
         {
            if(f[7] <= 2.02492933)
            {
               return 0.00494776;
            }
            else
            {
               return -0.00594090;
            }
         }
      }
      else
      {
         if(f[16] <= -9.42198882)
         {
            return 0.01611236;
         }
         else
         {
            if(f[12] <= 27.51957754)
            {
               return -0.00291990;
            }
            else
            {
               return 0.00161843;
            }
         }
      }
   }
}

double AQ_M4_Tree_42(const double &f[])
{
   if(f[24] <= 0.38258755)
   {
      if(f[29] <= -0.56749119)
      {
         if(f[36] <= 0.06554077)
         {
            if(f[24] <= 0.24571353)
            {
               return 0.01444089;
            }
            else
            {
               return -0.00942792;
            }
         }
         else
         {
            return 0.01952060;
         }
      }
      else
      {
         if(f[36] <= 0.12915129)
         {
            return -0.00571860;
         }
         else
         {
            return -0.01850236;
         }
      }
   }
   else
   {
      if(f[13] <= 1.81038234)
      {
         if(f[38] <= 0.78661891)
         {
            if(f[13] <= -0.20155778)
            {
               return -0.00189499;
            }
            else
            {
               return 0.00036676;
            }
         }
         else
         {
            if(f[32] <= 2.37210100)
            {
               return 0.00148981;
            }
            else
            {
               return 0.01044604;
            }
         }
      }
      else
      {
         if(f[36] <= 0.02221244)
         {
            return 0.01578475;
         }
         else
         {
            if(f[10] <= 1.87678917)
            {
               return 0.00819652;
            }
            else
            {
               return -0.00827764;
            }
         }
      }
   }
}

double AQ_M4_Tree_43(const double &f[])
{
   if(f[7] <= -1.29053895)
   {
      if(f[7] <= -1.51284343)
      {
         if(f[7] <= -2.61484297)
         {
            if(f[22] <= 0.27777778)
            {
               return 0.01038115;
            }
            else
            {
               return -0.00186144;
            }
         }
         else
         {
            if(f[16] <= -4.52283990)
            {
               return -0.00353255;
            }
            else
            {
               return 0.00344034;
            }
         }
      }
      else
      {
         return -0.00922794;
      }
   }
   else
   {
      if(f[31] <= -0.49228935)
      {
         if(f[22] <= 0.61513544)
         {
            if(f[20] <= 37.15188552)
            {
               return 0.00218328;
            }
            else
            {
               return 0.01022012;
            }
         }
         else
         {
            return -0.00525293;
         }
      }
      else
      {
         if(f[7] <= -0.50414844)
         {
            if(f[33] <= 1.09658103)
            {
               return 0.00457069;
            }
            else
            {
               return -0.00165910;
            }
         }
         else
         {
            if(f[10] <= -1.80383618)
            {
               return 0.00651042;
            }
            else
            {
               return -0.00094417;
            }
         }
      }
   }
}

double AQ_M4_Tree_44(const double &f[])
{
   if(f[36] <= 0.02433601)
   {
      if(f[7] <= 0.67456547)
      {
         if(f[6] <= 44.95439968)
         {
            if(f[15] <= -2.86769268)
            {
               return -0.01153474;
            }
            else
            {
               return 0.00102032;
            }
         }
         else
         {
            return 0.00926671;
         }
      }
      else
      {
         if(f[23] <= 0.86818965)
         {
            return 0.02172024;
         }
         else
         {
            return 0.00512749;
         }
      }
   }
   else
   {
      if(f[5] <= -0.00000000)
      {
         if(f[7] <= -1.14824762)
         {
            if(f[12] <= 19.77613353)
            {
               return 0.01110241;
            }
            else
            {
               return -0.00299858;
            }
         }
         else
         {
            if(f[10] <= -2.19944371)
            {
               return 0.01552380;
            }
            else
            {
               return 0.00254062;
            }
         }
      }
      else
      {
         if(f[19] <= 0.39263645)
         {
            return -0.00199939;
         }
         else
         {
            if(f[37] <= -0.69930992)
            {
               return -0.00677612;
            }
            else
            {
               return 0.00586891;
            }
         }
      }
   }
}

double AQ_M4_Tree_45(const double &f[])
{
   if(f[38] <= 0.78661891)
   {
      if(f[13] <= -0.20155778)
      {
         if(f[36] <= 0.09039548)
         {
            if(f[24] <= 0.38258755)
            {
               return -0.01267850;
            }
            else
            {
               return 0.00001972;
            }
         }
         else
         {
            if(f[24] <= 1.10522054)
            {
               return -0.00813104;
            }
            else
            {
               return -0.00110659;
            }
         }
      }
      else
      {
         if(f[13] <= -0.04800660)
         {
            if(f[12] <= 25.21835005)
            {
               return -0.00375708;
            }
            else
            {
               return 0.01401379;
            }
         }
         else
         {
            if(f[13] <= 0.22362949)
            {
               return -0.00380357;
            }
            else
            {
               return 0.00113534;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 1.15191430)
      {
         if(f[13] <= -1.17608864)
         {
            return 0.01150869;
         }
         else
         {
            if(f[36] <= 0.17732749)
            {
               return 0.00388551;
            }
            else
            {
               return -0.00435730;
            }
         }
      }
      else
      {
         return -0.00160892;
      }
   }
}

double AQ_M4_Tree_46(const double &f[])
{
   if(f[30] <= 1.04637723)
   {
      if(f[22] <= 0.62405267)
      {
         if(f[7] <= -1.24493781)
         {
            if(f[6] <= 46.89799198)
            {
               return -0.00455839;
            }
            else
            {
               return 0.00294149;
            }
         }
         else
         {
            if(f[5] <= -0.00000000)
            {
               return 0.00222325;
            }
            else
            {
               return -0.00078112;
            }
         }
      }
      else
      {
         if(f[9] <= 37.91013107)
         {
            return -0.00814925;
         }
         else
         {
            if(f[23] <= 1.17219228)
            {
               return 0.01001690;
            }
            else
            {
               return -0.00563029;
            }
         }
      }
   }
   else
   {
      if(f[38] <= -0.70710678)
      {
         return -0.00154565;
      }
      else
      {
         if(f[36] <= 0.12765957)
         {
            if(f[10] <= -1.35949568)
            {
               return -0.00541845;
            }
            else
            {
               return 0.01263088;
            }
         }
         else
         {
            if(f[22] <= 0.42048337)
            {
               return -0.00714091;
            }
            else
            {
               return 0.00773978;
            }
         }
      }
   }
}

double AQ_M4_Tree_47(const double &f[])
{
   if(f[34] <= 2.28114963)
   {
      if(f[33] <= 0.22493399)
      {
         if(f[37] <= -0.18436925)
         {
            if(f[37] <= -0.91959551)
            {
               return 0.00467484;
            }
            else
            {
               return -0.00313173;
            }
         }
         else
         {
            if(f[17] <= -0.13873914)
            {
               return -0.00138844;
            }
            else
            {
               return 0.00579083;
            }
         }
      }
      else
      {
         if(f[34] <= 0.04437188)
         {
            return -0.00617417;
         }
         else
         {
            return -0.00073189;
         }
      }
   }
   else
   {
      if(f[10] <= 0.04537003)
      {
         if(f[32] <= -2.48645766)
         {
            return -0.00905850;
         }
         else
         {
            if(f[24] <= 1.09442088)
            {
               return -0.00253722;
            }
            else
            {
               return 0.00595923;
            }
         }
      }
      else
      {
         if(f[31] <= 1.47515306)
         {
            if(f[17] <= -0.42059271)
            {
               return 0.00846733;
            }
            else
            {
               return 0.00064174;
            }
         }
         else
         {
            return 0.01506592;
         }
      }
   }
}

double AQ_M4_Tree_48(const double &f[])
{
   if(f[13] <= 1.81038234)
   {
      if(f[22] <= 0.03839136)
      {
         if(f[9] <= 44.11074624)
         {
            if(f[18] <= -0.12206814)
            {
               return 0.00062833;
            }
            else
            {
               return -0.00782478;
            }
         }
         else
         {
            if(f[13] <= -0.62835008)
            {
               return 0.01347217;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[23] <= 1.37399552)
         {
            if(f[20] <= 51.85792345)
            {
               return 0.00013467;
            }
            else
            {
               return -0.00524659;
            }
         }
         else
         {
            if(f[30] <= 0.66548047)
            {
               return -0.00096928;
            }
            else
            {
               return 0.00777611;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.87137608)
      {
         if(f[25] <= 0.88020722)
         {
            return 0.01121122;
         }
         else
         {
            return 0.00112519;
         }
      }
      else
      {
         if(f[7] <= 0.68836251)
         {
            return -0.01365583;
         }
         else
         {
            return 0.00063642;
         }
      }
   }
}

double AQ_M4_Tree_49(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[12] <= 40.56370114)
      {
         if(f[34] <= 0.06937937)
         {
            if(f[23] <= 1.16894718)
            {
               return -0.01384780;
            }
            else
            {
               return 0.00316481;
            }
         }
         else
         {
            if(f[37] <= -0.20576497)
            {
               return 0.00528705;
            }
            else
            {
               return -0.00007008;
            }
         }
      }
      else
      {
         return 0.00748067;
      }
   }
   else
   {
      if(f[36] <= 0.03020904)
      {
         if(f[14] <= -0.87605521)
         {
            return -0.00646870;
         }
         else
         {
            if(f[19] <= 0.37522907)
            {
               return 0.00222236;
            }
            else
            {
               return 0.01016134;
            }
         }
      }
      else
      {
         if(f[5] <= -0.00000000)
         {
            if(f[12] <= 19.92660539)
            {
               return 0.00884206;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[37] <= -0.20576497)
            {
               return -0.00425570;
            }
            else
            {
               return -0.00031496;
            }
         }
      }
   }
}

double AQ_M4_Tree_50(const double &f[])
{
   if(f[13] <= -0.20155778)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[12] <= 56.76948102)
         {
            return -0.00305916;
         }
         else
         {
            return 0.00419286;
         }
      }
      else
      {
         if(f[13] <= -1.17608864)
         {
            if(f[18] <= 0.14060370)
            {
               return 0.00165965;
            }
            else
            {
               return 0.01490787;
            }
         }
         else
         {
            return -0.00108073;
         }
      }
   }
   else
   {
      if(f[30] <= 0.63399831)
      {
         if(f[31] <= 0.35548528)
         {
            if(f[23] <= 0.67534317)
            {
               return 0.01034514;
            }
            else
            {
               return 0.00028760;
            }
         }
         else
         {
            return -0.00359190;
         }
      }
      else
      {
         if(f[12] <= 26.77492041)
         {
            if(f[36] <= 0.05496717)
            {
               return 0.00498620;
            }
            else
            {
               return -0.00389705;
            }
         }
         else
         {
            if(f[13] <= -0.13708267)
            {
               return 0.02601554;
            }
            else
            {
               return 0.00401324;
            }
         }
      }
   }
}

double AQ_M4_Tree_51(const double &f[])
{
   if(f[36] <= 0.20864382)
   {
      if(f[13] <= 2.30209863)
      {
         if(f[37] <= 0.00000000)
         {
            if(f[18] <= 0.05393755)
            {
               return 0.00076512;
            }
            else
            {
               return -0.00334308;
            }
         }
         else
         {
            if(f[15] <= -0.82298366)
            {
               return -0.00192626;
            }
            else
            {
               return 0.00234963;
            }
         }
      }
      else
      {
         if(f[36] <= 0.14377407)
         {
            return 0.01677022;
         }
         else
         {
            return -0.00387751;
         }
      }
   }
   else
   {
      if(f[9] <= 35.51337214)
      {
         if(f[23] <= 0.88074203)
         {
            if(f[15] <= -0.54323286)
            {
               return 0.00338880;
            }
            else
            {
               return -0.00635940;
            }
         }
         else
         {
            if(f[23] <= 1.42309555)
            {
               return -0.01154502;
            }
            else
            {
               return 0.00532478;
            }
         }
      }
      else
      {
         if(f[31] <= 1.34132715)
         {
            return 0.00508477;
         }
         else
         {
            return -0.00999286;
         }
      }
   }
}

double AQ_M4_Tree_52(const double &f[])
{
   if(f[37] <= -0.99512552)
   {
      if(f[19] <= 0.21784781)
      {
         if(f[12] <= 21.92354560)
         {
            return 0.00000000;
         }
         else
         {
            if(f[7] <= 0.21343548)
            {
               return 0.01714362;
            }
            else
            {
               return 0.00319605;
            }
         }
      }
      else
      {
         if(f[6] <= 40.01108332)
         {
            return -0.01297580;
         }
         else
         {
            return 0.00753949;
         }
      }
   }
   else
   {
      if(f[24] <= 0.45248102)
      {
         if(f[29] <= -0.56749119)
         {
            return 0.00922061;
         }
         else
         {
            if(f[27] <= 0.36361246)
            {
               return -0.01089577;
            }
            else
            {
               return -0.00026366;
            }
         }
      }
      else
      {
         if(f[17] <= 0.66198405)
         {
            if(f[33] <= 2.15841714)
            {
               return 0.00067358;
            }
            else
            {
               return -0.00195684;
            }
         }
         else
         {
            if(f[30] <= 0.87603306)
            {
               return -0.00659675;
            }
            else
            {
               return 0.00783384;
            }
         }
      }
   }
}

double AQ_M4_Tree_53(const double &f[])
{
   if(f[24] <= 0.38258755)
   {
      if(f[17] <= -0.41304505)
      {
         return 0.01333719;
      }
      else
      {
         if(f[10] <= -0.27097960)
         {
            return -0.01439277;
         }
         else
         {
            if(f[22] <= 0.04029304)
            {
               return -0.01818885;
            }
            else
            {
               return -0.00044013;
            }
         }
      }
   }
   else
   {
      if(f[33] <= 0.22493399)
      {
         if(f[30] <= 0.74772708)
         {
            if(f[36] <= 0.04440920)
            {
               return 0.00544335;
            }
            else
            {
               return -0.00122585;
            }
         }
         else
         {
            if(f[22] <= 0.17689531)
            {
               return 0.00921381;
            }
            else
            {
               return 0.00207878;
            }
         }
      }
      else
      {
         if(f[33] <= 0.53633209)
         {
            if(f[7] <= 0.96119104)
            {
               return -0.00352544;
            }
            else
            {
               return 0.00380747;
            }
         }
         else
         {
            if(f[18] <= 0.06476907)
            {
               return -0.00100944;
            }
            else
            {
               return 0.00235105;
            }
         }
      }
   }
}

double AQ_M4_Tree_54(const double &f[])
{
   if(f[34] <= 0.30074434)
   {
      if(f[33] <= 0.07378869)
      {
         if(f[21] <= 0.04316048)
         {
            return -0.00195806;
         }
         else
         {
            return 0.00810653;
         }
      }
      else
      {
         if(f[10] <= 0.90375515)
         {
            return -0.00108511;
         }
         else
         {
            if(f[13] <= 1.46698763)
            {
               return -0.00942444;
            }
            else
            {
               return 0.00281603;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.07764777)
      {
         if(f[13] <= -1.55241709)
         {
            if(f[37] <= -0.15212339)
            {
               return -0.00155400;
            }
            else
            {
               return 0.00757354;
            }
         }
         else
         {
            if(f[24] <= 1.07971604)
            {
               return -0.00335344;
            }
            else
            {
               return 0.00058803;
            }
         }
      }
      else
      {
         if(f[37] <= -0.87137608)
         {
            return 0.00686368;
         }
         else
         {
            if(f[18] <= -0.34352766)
            {
               return -0.00618773;
            }
            else
            {
               return 0.00202011;
            }
         }
      }
   }
}

double AQ_M4_Tree_55(const double &f[])
{
   if(f[34] <= 2.28114963)
   {
      if(f[37] <= 0.99845357)
      {
         if(f[7] <= -1.22431130)
         {
            if(f[12] <= 21.34037924)
            {
               return 0.01278786;
            }
            else
            {
               return -0.00454052;
            }
         }
         else
         {
            if(f[7] <= -0.24885771)
            {
               return 0.00269704;
            }
            else
            {
               return -0.00103889;
            }
         }
      }
      else
      {
         return -0.00822219;
      }
   }
   else
   {
      if(f[10] <= 0.04537003)
      {
         if(f[33] <= 1.96911258)
         {
            return 0.00262104;
         }
         else
         {
            if(f[10] <= -0.85487096)
            {
               return 0.00047271;
            }
            else
            {
               return -0.00750404;
            }
         }
      }
      else
      {
         if(f[6] <= 25.65041500)
         {
            if(f[26] <= 0.12669683)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01373754;
            }
         }
         else
         {
            if(f[27] <= 0.12837838)
            {
               return 0.00849387;
            }
            else
            {
               return -0.00002519;
            }
         }
      }
   }
}

double AQ_M4_Tree_56(const double &f[])
{
   if(f[13] <= -0.28157929)
   {
      if(f[13] <= -1.12125791)
      {
         if(f[10] <= 1.10364281)
         {
            if(f[23] <= 1.02925838)
            {
               return 0.00330536;
            }
            else
            {
               return -0.00136017;
            }
         }
         else
         {
            return -0.01153402;
         }
      }
      else
      {
         if(f[23] <= 0.90352268)
         {
            if(f[12] <= 19.97610043)
            {
               return 0.00216022;
            }
            else
            {
               return -0.00929923;
            }
         }
         else
         {
            if(f[6] <= 35.64305081)
            {
               return 0.00116883;
            }
            else
            {
               return -0.00678397;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.72426304)
      {
         if(f[37] <= 0.00000000)
         {
            if(f[13] <= 2.30209863)
            {
               return -0.00192611;
            }
            else
            {
               return 0.01284408;
            }
         }
         else
         {
            if(f[13] <= 0.00000000)
            {
               return 0.00902735;
            }
            else
            {
               return 0.00034726;
            }
         }
      }
      else
      {
         return 0.00415461;
      }
   }
}

double AQ_M4_Tree_57(const double &f[])
{
   if(f[9] <= 13.16880307)
   {
      if(f[7] <= 0.19068137)
      {
         return -0.02098348;
      }
      else
      {
         if(f[7] <= 0.47645466)
         {
            return 0.01135731;
         }
         else
         {
            return -0.00336109;
         }
      }
   }
   else
   {
      if(f[38] <= 0.95688340)
      {
         if(f[33] <= 0.23341107)
         {
            if(f[16] <= 3.94514596)
            {
               return 0.00065977;
            }
            else
            {
               return 0.00783650;
            }
         }
         else
         {
            if(f[9] <= 17.18425405)
            {
               return 0.00344856;
            }
            else
            {
               return -0.00090314;
            }
         }
      }
      else
      {
         if(f[24] <= 0.50292915)
         {
            if(f[9] <= 23.38518298)
            {
               return 0.00208573;
            }
            else
            {
               return -0.01112019;
            }
         }
         else
         {
            if(f[27] <= 0.02799414)
            {
               return -0.00323194;
            }
            else
            {
               return 0.00562295;
            }
         }
      }
   }
}

double AQ_M4_Tree_58(const double &f[])
{
   if(f[34] <= 3.33174910)
   {
      if(f[37] <= 0.00000000)
      {
         if(f[36] <= 0.12100259)
         {
            return -0.00050440;
         }
         else
         {
            if(f[15] <= -0.66728815)
            {
               return 0.00221070;
            }
            else
            {
               return -0.00689707;
            }
         }
      }
      else
      {
         if(f[14] <= 0.03572665)
         {
            return -0.00281232;
         }
         else
         {
            if(f[33] <= 4.31841248)
            {
               return 0.00331030;
            }
            else
            {
               return -0.00232777;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.22495029)
      {
         if(f[13] <= -1.59202607)
         {
            return 0.00663371;
         }
         else
         {
            if(f[13] <= -1.36383727)
            {
               return -0.01143253;
            }
            else
            {
               return -0.00028361;
            }
         }
      }
      else
      {
         if(f[18] <= -0.39157105)
         {
            return -0.00416722;
         }
         else
         {
            if(f[7] <= 2.02492933)
            {
               return 0.00689709;
            }
            else
            {
               return -0.00363702;
            }
         }
      }
   }
}

double AQ_M4_Tree_59(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[13] <= 0.10668619)
      {
         if(f[36] <= 0.13972056)
         {
            return 0.00000000;
         }
         else
         {
            return -0.00318617;
         }
      }
      else
      {
         if(f[23] <= 0.70112474)
         {
            return 0.00577797;
         }
         else
         {
            return -0.00834441;
         }
      }
   }
   else
   {
      if(f[7] <= -0.23893013)
      {
         if(f[12] <= 31.03426428)
         {
            if(f[12] <= 24.51403756)
            {
               return 0.00607159;
            }
            else
            {
               return -0.00405241;
            }
         }
         else
         {
            if(f[37] <= -0.41268248)
            {
               return 0.01650835;
            }
            else
            {
               return 0.00314746;
            }
         }
      }
      else
      {
         if(f[7] <= 1.16363340)
         {
            if(f[18] <= 0.16050189)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00620615;
            }
         }
         else
         {
            if(f[12] <= 35.05120678)
            {
               return 0.00723106;
            }
            else
            {
               return -0.00043583;
            }
         }
      }
   }
}

double AQ_M4_Tree_60(const double &f[])
{
   if(f[38] <= -0.83146961)
   {
      if(f[33] <= 0.08749214)
      {
         if(f[23] <= 1.09054072)
         {
            return 0.00823166;
         }
         else
         {
            if(f[14] <= 0.41515229)
            {
               return -0.01264742;
            }
            else
            {
               return 0.00308697;
            }
         }
      }
      else
      {
         return -0.00274448;
      }
   }
   else
   {
      if(f[31] <= 0.37215341)
      {
         if(f[20] <= 57.72147887)
         {
            if(f[18] <= 0.12215768)
            {
               return 0.00328151;
            }
            else
            {
               return -0.00075205;
            }
         }
         else
         {
            if(f[18] <= -0.06255623)
            {
               return -0.01364775;
            }
            else
            {
               return 0.00542154;
            }
         }
      }
      else
      {
         if(f[24] <= 0.37001437)
         {
            if(f[25] <= 0.91666667)
            {
               return -0.01811530;
            }
            else
            {
               return -0.00016902;
            }
         }
         else
         {
            if(f[31] <= 1.78128249)
            {
               return -0.00089918;
            }
            else
            {
               return 0.00387738;
            }
         }
      }
   }
}

double AQ_M4_Tree_61(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[16] <= -12.83896743)
      {
         if(f[0] <= 0.75050000)
         {
            return 0.02084689;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[16] <= -3.34815743)
         {
            if(f[36] <= 0.10542169)
            {
               return -0.00052658;
            }
            else
            {
               return -0.00723262;
            }
         }
         else
         {
            if(f[7] <= -0.23893013)
            {
               return 0.00245449;
            }
            else
            {
               return -0.00121784;
            }
         }
      }
   }
   else
   {
      if(f[18] <= -0.37157270)
      {
         if(f[36] <= 0.14659686)
         {
            return -0.00072238;
         }
         else
         {
            return -0.01319121;
         }
      }
      else
      {
         if(f[7] <= 2.12469238)
         {
            if(f[7] <= 0.94154217)
            {
               return 0.00195188;
            }
            else
            {
               return 0.00953386;
            }
         }
         else
         {
            if(f[23] <= 1.30395206)
            {
               return -0.00024441;
            }
            else
            {
               return -0.01906008;
            }
         }
      }
   }
}

double AQ_M4_Tree_62(const double &f[])
{
   if(f[36] <= 0.00981167)
   {
      if(f[12] <= 30.58575920)
      {
         return -0.00122592;
      }
      else
      {
         if(f[18] <= -0.16974808)
         {
            return 0.00000000;
         }
         else
         {
            if(f[13] <= 1.37892138)
            {
               return 0.01803434;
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
      if(f[33] <= 0.02658298)
      {
         if(f[34] <= 0.46959023)
         {
            if(f[27] <= 0.02953872)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01184669;
            }
         }
         else
         {
            if(f[32] <= 1.18099003)
            {
               return 0.00277931;
            }
            else
            {
               return -0.01215983;
            }
         }
      }
      else
      {
         if(f[19] <= 0.40733469)
         {
            if(f[22] <= 0.45762926)
            {
               return -0.00039804;
            }
            else
            {
               return -0.00369291;
            }
         }
         else
         {
            if(f[12] <= 22.74083160)
            {
               return -0.00435386;
            }
            else
            {
               return 0.00535262;
            }
         }
      }
   }
}

double AQ_M4_Tree_63(const double &f[])
{
   if(f[38] <= 0.95688340)
   {
      if(f[12] <= 28.65508569)
      {
         if(f[31] <= 0.03275616)
         {
            if(f[18] <= -0.19744448)
            {
               return -0.00196685;
            }
            else
            {
               return 0.00293534;
            }
         }
         else
         {
            if(f[23] <= 1.26930864)
            {
               return -0.00356457;
            }
            else
            {
               return 0.00193661;
            }
         }
      }
      else
      {
         if(f[33] <= 0.29873174)
         {
            if(f[35] <= 1.51600777)
            {
               return -0.00104230;
            }
            else
            {
               return 0.00599421;
            }
         }
         else
         {
            if(f[33] <= 0.58096053)
            {
               return -0.00322292;
            }
            else
            {
               return 0.00048229;
            }
         }
      }
   }
   else
   {
      if(f[32] <= 2.37210100)
      {
         if(f[22] <= 0.02985075)
         {
            return -0.00482079;
         }
         else
         {
            return 0.00338851;
         }
      }
      else
      {
         if(f[6] <= 29.31938387)
         {
            return 0.01867110;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M4_Tree_64(const double &f[])
{
   if(f[33] <= 0.02166589)
   {
      if(f[34] <= 0.49068383)
      {
         if(f[27] <= 0.02953872)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01345190;
         }
      }
      else
      {
         if(f[32] <= 1.23102362)
         {
            return 0.00569520;
         }
         else
         {
            return -0.01038873;
         }
      }
   }
   else
   {
      if(f[26] <= 1.10185966)
      {
         if(f[13] <= -0.20155778)
         {
            if(f[13] <= -1.58007714)
            {
               return 0.00113766;
            }
            else
            {
               return -0.00323177;
            }
         }
         else
         {
            if(f[13] <= -0.04800660)
            {
               return 0.00607936;
            }
            else
            {
               return -0.00056685;
            }
         }
      }
      else
      {
         if(f[18] <= -0.24468449)
         {
            if(f[29] <= -1.05764425)
            {
               return 0.00196039;
            }
            else
            {
               return -0.01321390;
            }
         }
         else
         {
            if(f[37] <= 0.03271714)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00722192;
            }
         }
      }
   }
}

double AQ_M4_Tree_65(const double &f[])
{
   if(f[13] <= -0.33346201)
   {
      if(f[10] <= 0.95453693)
      {
         if(f[38] <= 0.73727734)
         {
            if(f[36] <= 0.00914598)
            {
               return 0.01066630;
            }
            else
            {
               return -0.00171940;
            }
         }
         else
         {
            if(f[36] <= 0.06197295)
            {
               return -0.00069373;
            }
            else
            {
               return 0.00761361;
            }
         }
      }
      else
      {
         return -0.00831855;
      }
   }
   else
   {
      if(f[34] <= 2.14826558)
      {
         if(f[9] <= 21.22620913)
         {
            if(f[36] <= 0.05717436)
            {
               return 0.00795829;
            }
            else
            {
               return 0.00055118;
            }
         }
         else
         {
            if(f[13] <= 2.30209863)
            {
               return -0.00117918;
            }
            else
            {
               return 0.01046905;
            }
         }
      }
      else
      {
         if(f[18] <= -0.43103805)
         {
            return -0.00615099;
         }
         else
         {
            if(f[9] <= 51.29137471)
            {
               return 0.00569131;
            }
            else
            {
               return -0.00539238;
            }
         }
      }
   }
}

double AQ_M4_Tree_66(const double &f[])
{
   if(f[37] <= -0.99512552)
   {
      if(f[14] <= 1.40159678)
      {
         if(f[12] <= 21.77926418)
         {
            return -0.00098830;
         }
         else
         {
            if(f[12] <= 28.29389711)
            {
               return 0.01874922;
            }
            else
            {
               return 0.00481378;
            }
         }
      }
      else
      {
         if(f[28] <= 2.36295998)
         {
            return 0.00095155;
         }
         else
         {
            return -0.01459216;
         }
      }
   }
   else
   {
      if(f[13] <= 2.30209863)
      {
         if(f[23] <= 1.43343834)
         {
            if(f[26] <= 1.82148002)
            {
               return -0.00041342;
            }
            else
            {
               return -0.00713993;
            }
         }
         else
         {
            if(f[10] <= 2.04730442)
            {
               return 0.00445461;
            }
            else
            {
               return -0.01181854;
            }
         }
      }
      else
      {
         if(f[36] <= 0.13592233)
         {
            return 0.01884081;
         }
         else
         {
            if(f[23] <= 0.89366249)
            {
               return 0.01146388;
            }
            else
            {
               return -0.01051249;
            }
         }
      }
   }
}

double AQ_M4_Tree_67(const double &f[])
{
   if(f[33] <= 0.02166589)
   {
      if(f[17] <= -0.18776625)
      {
         return 0.00000000;
      }
      else
      {
         if(f[25] <= 0.69371526)
         {
            return 0.00038789;
         }
         else
         {
            if(f[17] <= 0.01570294)
            {
               return 0.02416326;
            }
            else
            {
               return 0.00511276;
            }
         }
      }
   }
   else
   {
      if(f[26] <= 1.07972306)
      {
         if(f[26] <= 0.86947333)
         {
            if(f[37] <= 0.95032354)
            {
               return 0.00000391;
            }
            else
            {
               return -0.00375843;
            }
         }
         else
         {
            if(f[9] <= 21.79548721)
            {
               return 0.00191434;
            }
            else
            {
               return -0.00531208;
            }
         }
      }
      else
      {
         if(f[37] <= 0.03271714)
         {
            if(f[18] <= 0.18299746)
            {
               return 0.00104927;
            }
            else
            {
               return -0.00515851;
            }
         }
         else
         {
            if(f[18] <= -0.22199958)
            {
               return -0.00628567;
            }
            else
            {
               return 0.00568509;
            }
         }
      }
   }
}

double AQ_M4_Tree_68(const double &f[])
{
   if(f[36] <= 0.11814346)
   {
      if(f[13] <= 2.30209863)
      {
         if(f[18] <= 0.32710252)
         {
            if(f[21] <= 0.37851455)
            {
               return 0.00140421;
            }
            else
            {
               return -0.00420721;
            }
         }
         else
         {
            if(f[32] <= 2.58145569)
            {
               return -0.00850511;
            }
            else
            {
               return 0.00212895;
            }
         }
      }
      else
      {
         return 0.01271943;
      }
   }
   else
   {
      if(f[7] <= -1.26496403)
      {
         if(f[10] <= -0.27994262)
         {
            if(f[7] <= -1.66968011)
            {
               return -0.00451895;
            }
            else
            {
               return -0.01721252;
            }
         }
         else
         {
            if(f[9] <= 43.71939753)
            {
               return 0.00814561;
            }
            else
            {
               return -0.01552200;
            }
         }
      }
      else
      {
         if(f[10] <= -2.19944371)
         {
            return 0.01122121;
         }
         else
         {
            if(f[13] <= 0.44071040)
            {
               return -0.00246765;
            }
            else
            {
               return 0.00185599;
            }
         }
      }
   }
}

double AQ_M4_Tree_69(const double &f[])
{
   if(f[31] <= 0.23796034)
   {
      if(f[14] <= -2.41786999)
      {
         if(f[26] <= 0.13815789)
         {
            return 0.00380652;
         }
         else
         {
            return -0.01031025;
         }
      }
      else
      {
         if(f[38] <= -0.83146961)
         {
            if(f[7] <= -0.27229177)
            {
               return 0.00426482;
            }
            else
            {
               return -0.00417535;
            }
         }
         else
         {
            if(f[7] <= -1.14824762)
            {
               return -0.00055762;
            }
            else
            {
               return 0.00337917;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.37001437)
      {
         if(f[30] <= 0.42236062)
         {
            return 0.00034511;
         }
         else
         {
            return -0.01416561;
         }
      }
      else
      {
         if(f[32] <= 0.68550864)
         {
            if(f[12] <= 26.59098609)
            {
               return -0.00492785;
            }
            else
            {
               return -0.00018865;
            }
         }
         else
         {
            if(f[36] <= 0.03685625)
            {
               return 0.00355731;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M4_Tree_70(const double &f[])
{
   if(f[7] <= -2.61484297)
   {
      if(f[15] <= -0.13585371)
      {
         if(f[30] <= 0.22666667)
         {
            return -0.00117209;
         }
         else
         {
            if(f[9] <= 35.61888580)
            {
               return -0.00115265;
            }
            else
            {
               return 0.02339583;
            }
         }
      }
      else
      {
         if(f[9] <= 35.98390338)
         {
            return 0.01464232;
         }
         else
         {
            return -0.00837781;
         }
      }
   }
   else
   {
      if(f[7] <= -1.22431130)
      {
         if(f[36] <= 0.13307985)
         {
            if(f[10] <= -2.19944371)
            {
               return -0.01300113;
            }
            else
            {
               return 0.00049505;
            }
         }
         else
         {
            if(f[18] <= 0.24537829)
            {
               return -0.01141822;
            }
            else
            {
               return 0.00009056;
            }
         }
      }
      else
      {
         if(f[7] <= -0.24885771)
         {
            return 0.00206847;
         }
         else
         {
            if(f[34] <= 2.72426304)
            {
               return -0.00088377;
            }
            else
            {
               return 0.00329767;
            }
         }
      }
   }
}

double AQ_M4_Tree_71(const double &f[])
{
   if(f[31] <= -0.65147677)
   {
      if(f[30] <= 0.27371030)
      {
         if(f[24] <= 0.86643986)
         {
            if(f[25] <= 0.77698342)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01441527;
            }
         }
         else
         {
            return -0.00160350;
         }
      }
      else
      {
         if(f[23] <= 1.08786262)
         {
            return 0.00237016;
         }
         else
         {
            return 0.01279881;
         }
      }
   }
   else
   {
      if(f[24] <= 0.38258755)
      {
         if(f[10] <= -0.22920543)
         {
            return -0.01271645;
         }
         else
         {
            if(f[17] <= -0.19247852)
            {
               return 0.01097124;
            }
            else
            {
               return -0.00374802;
            }
         }
      }
      else
      {
         if(f[0] <= 0.63750000)
         {
            if(f[23] <= 0.76694485)
            {
               return 0.00468331;
            }
            else
            {
               return -0.00374752;
            }
         }
         else
         {
            if(f[34] <= 0.37651579)
            {
               return -0.00139109;
            }
            else
            {
               return 0.00103322;
            }
         }
      }
   }
}

double AQ_M4_Tree_72(const double &f[])
{
   if(f[27] <= 0.19869672)
   {
      if(f[7] <= 2.07648152)
      {
         if(f[31] <= -0.36769890)
         {
            if(f[32] <= -2.26757950)
            {
               return -0.00305777;
            }
            else
            {
               return 0.00868354;
            }
         }
         else
         {
            if(f[37] <= -0.16288578)
            {
               return -0.00062243;
            }
            else
            {
               return 0.00233560;
            }
         }
      }
      else
      {
         if(f[20] <= 30.91092160)
         {
            return -0.01069716;
         }
         else
         {
            return 0.00091760;
         }
      }
   }
   else
   {
      if(f[6] <= 30.43414756)
      {
         if(f[37] <= -0.99845357)
         {
            return 0.00910775;
         }
         else
         {
            return -0.00252580;
         }
      }
      else
      {
         if(f[15] <= -1.71890743)
         {
            if(f[37] <= -0.10886687)
            {
               return 0.00138928;
            }
            else
            {
               return -0.00541265;
            }
         }
         else
         {
            if(f[20] <= 39.11188084)
            {
               return 0.00070717;
            }
            else
            {
               return 0.00827154;
            }
         }
      }
   }
}

double AQ_M4_Tree_73(const double &f[])
{
   if(f[26] <= 1.69476153)
   {
      if(f[13] <= 2.60983931)
      {
         if(f[7] <= 2.26308302)
         {
            if(f[33] <= 0.23341107)
            {
               return 0.00198824;
            }
            else
            {
               return -0.00014039;
            }
         }
         else
         {
            if(f[30] <= 0.23143398)
            {
               return 0.01062966;
            }
            else
            {
               return -0.00735524;
            }
         }
      }
      else
      {
         return 0.01704279;
      }
   }
   else
   {
      if(f[9] <= 17.33209471)
      {
         return 0.00966459;
      }
      else
      {
         if(f[27] <= 0.08033641)
         {
            if(f[23] <= 1.38906026)
            {
               return -0.01292922;
            }
            else
            {
               return 0.00025513;
            }
         }
         else
         {
            if(f[18] <= 0.19176206)
            {
               return 0.00765697;
            }
            else
            {
               return -0.00707865;
            }
         }
      }
   }
}

double AQ_M4_Tree_74(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[23] <= 1.46513670)
      {
         if(f[13] <= -2.09501002)
         {
            return -0.00850054;
         }
         else
         {
            if(f[4] <= 2.50000000)
            {
               return 0.00059109;
            }
            else
            {
               return -0.00176960;
            }
         }
      }
      else
      {
         if(f[15] <= 1.50779528)
         {
            return 0.00841957;
         }
         else
         {
            if(f[9] <= 33.14818112)
            {
               return 0.00400680;
            }
            else
            {
               return -0.01224476;
            }
         }
      }
   }
   else
   {
      if(f[18] <= -0.05742399)
      {
         if(f[33] <= 0.98241086)
         {
            return 0.00549400;
         }
         else
         {
            return -0.00322854;
         }
      }
      else
      {
         if(f[32] <= -0.27141785)
         {
            if(f[13] <= 0.55190844)
            {
               return 0.00520008;
            }
            else
            {
               return 0.02255235;
            }
         }
         else
         {
            if(f[7] <= 0.74907283)
            {
               return -0.00072842;
            }
            else
            {
               return 0.00857797;
            }
         }
      }
   }
}

double AQ_M4_Tree_75(const double &f[])
{
   if(f[31] <= -0.36769890)
   {
      if(f[30] <= 0.31883269)
      {
         if(f[24] <= 0.64576822)
         {
            if(f[36] <= 0.06692694)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01969622;
            }
         }
         else
         {
            if(f[37] <= 0.98279652)
            {
               return -0.00018671;
            }
            else
            {
               return -0.01340509;
            }
         }
      }
      else
      {
         if(f[36] <= 0.05214153)
         {
            return 0.01126212;
         }
         else
         {
            if(f[12] <= 34.56407174)
            {
               return -0.00122756;
            }
            else
            {
               return 0.01003923;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.02181815)
      {
         if(f[23] <= 0.87328494)
         {
            return 0.01116218;
         }
         else
         {
            if(f[15] <= 3.56262790)
            {
               return -0.00018290;
            }
            else
            {
               return 0.01216136;
            }
         }
      }
      else
      {
         if(f[36] <= 0.20710059)
         {
            return -0.00026070;
         }
         else
         {
            return -0.00408449;
         }
      }
   }
}

double AQ_M4_Tree_76(const double &f[])
{
   if(f[17] <= -0.90182338)
   {
      if(f[30] <= 0.14942691)
      {
         if(f[24] <= 0.80696809)
         {
            return 0.00042297;
         }
         else
         {
            if(f[7] <= 0.06593315)
            {
               return -0.02217694;
            }
            else
            {
               return -0.00052488;
            }
         }
      }
      else
      {
         return 0.00319113;
      }
   }
   else
   {
      if(f[38] <= 0.71473537)
      {
         if(f[13] <= 0.66749599)
         {
            if(f[12] <= 16.79019706)
            {
               return 0.00591485;
            }
            else
            {
               return -0.00162918;
            }
         }
         else
         {
            if(f[16] <= 0.74992456)
            {
               return 0.00388253;
            }
            else
            {
               return -0.00005809;
            }
         }
      }
      else
      {
         if(f[13] <= -1.17608864)
         {
            if(f[18] <= 0.09176526)
            {
               return 0.00174024;
            }
            else
            {
               return 0.01263128;
            }
         }
         else
         {
            if(f[12] <= 22.74083160)
            {
               return 0.00587399;
            }
            else
            {
               return -0.00041387;
            }
         }
      }
   }
}

double AQ_M4_Tree_77(const double &f[])
{
   if(f[36] <= 0.20710059)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[13] <= 1.81038234)
         {
            if(f[26] <= 1.09113253)
            {
               return -0.00098377;
            }
            else
            {
               return 0.00285864;
            }
         }
         else
         {
            if(f[36] <= 0.10796915)
            {
               return 0.00103880;
            }
            else
            {
               return 0.01246523;
            }
         }
      }
      else
      {
         if(f[28] <= 2.18135368)
         {
            if(f[13] <= -0.71109874)
            {
               return 0.00629261;
            }
            else
            {
               return -0.00355659;
            }
         }
         else
         {
            if(f[15] <= 0.46370900)
            {
               return 0.00706115;
            }
            else
            {
               return 0.00149037;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 22.67630354)
      {
         return -0.00784242;
      }
      else
      {
         if(f[34] <= 0.30559887)
         {
            return 0.00468371;
         }
         else
         {
            if(f[13] <= -0.23905480)
            {
               return -0.01192798;
            }
            else
            {
               return 0.00022063;
            }
         }
      }
   }
}

double AQ_M4_Tree_78(const double &f[])
{
   if(f[31] <= 1.22977703)
   {
      if(f[31] <= 0.36346778)
      {
         if(f[13] <= 0.17970909)
         {
            return -0.00132846;
         }
         else
         {
            if(f[18] <= -0.17787182)
            {
               return -0.00117426;
            }
            else
            {
               return 0.00348901;
            }
         }
      }
      else
      {
         if(f[13] <= -1.58007714)
         {
            if(f[10] <= -0.27994262)
            {
               return 0.00628394;
            }
            else
            {
               return -0.00434279;
            }
         }
         else
         {
            if(f[26] <= 1.15226932)
            {
               return -0.00364285;
            }
            else
            {
               return 0.00153124;
            }
         }
      }
   }
   else
   {
      if(f[22] <= 0.16286762)
      {
         if(f[18] <= -0.23062276)
         {
            return -0.01036889;
         }
         else
         {
            return 0.00589392;
         }
      }
      else
      {
         if(f[22] <= 0.55077694)
         {
            if(f[31] <= 1.32740741)
            {
               return 0.00619056;
            }
            else
            {
               return -0.00243584;
            }
         }
         else
         {
            return 0.00610270;
         }
      }
   }
}

double AQ_M4_Tree_79(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[34] <= 3.03437658)
      {
         if(f[17] <= -0.44576791)
         {
            if(f[24] <= 0.70494823)
            {
               return 0.00259723;
            }
            else
            {
               return -0.00738780;
            }
         }
         else
         {
            if(f[24] <= 0.45248102)
            {
               return -0.00517407;
            }
            else
            {
               return -0.00026766;
            }
         }
      }
      else
      {
         if(f[10] <= 0.19944418)
         {
            if(f[33] <= 1.96911258)
            {
               return 0.00361968;
            }
            else
            {
               return -0.00472857;
            }
         }
         else
         {
            if(f[16] <= -3.90078807)
            {
               return 0.01102480;
            }
            else
            {
               return 0.00158852;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.48764402)
      {
         return -0.00338657;
      }
      else
      {
         if(f[35] <= 1.56116981)
         {
            return 0.00000000;
         }
         else
         {
            if(f[25] <= 0.90000000)
            {
               return 0.02439588;
            }
            else
            {
               return 0.00009196;
            }
         }
      }
   }
}

double AQ_M4_Tree_80(const double &f[])
{
   if(f[31] <= -0.63162813)
   {
      if(f[15] <= 0.92812279)
      {
         if(f[24] <= 0.87063339)
         {
            if(f[15] <= -0.84857506)
            {
               return 0.01075087;
            }
            else
            {
               return -0.00006260;
            }
         }
         else
         {
            return -0.00037968;
         }
      }
      else
      {
         return 0.01018885;
      }
   }
   else
   {
      if(f[24] <= 0.37001437)
      {
         if(f[10] <= -0.29838517)
         {
            if(f[21] <= -0.08212926)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01871493;
            }
         }
         else
         {
            if(f[29] <= 0.14591370)
            {
               return 0.00669744;
            }
            else
            {
               return -0.00630853;
            }
         }
      }
      else
      {
         if(f[16] <= -12.83896743)
         {
            if(f[9] <= 44.91985300)
            {
               return 0.02014594;
            }
            else
            {
               return -0.00194950;
            }
         }
         else
         {
            if(f[37] <= 0.00000000)
            {
               return -0.00134136;
            }
            else
            {
               return 0.00073778;
            }
         }
      }
   }
}

double AQ_M4_Tree_81(const double &f[])
{
   if(f[17] <= -0.90182338)
   {
      if(f[10] <= -0.32621814)
      {
         if(f[22] <= 0.59930956)
         {
            return -0.00155432;
         }
         else
         {
            return -0.02161250;
         }
      }
      else
      {
         if(f[37] <= -0.50000000)
         {
            return 0.01507651;
         }
         else
         {
            return -0.00796720;
         }
      }
   }
   else
   {
      if(f[16] <= -11.68348538)
      {
         if(f[36] <= 0.04597701)
         {
            return -0.00092679;
         }
         else
         {
            if(f[34] <= 5.00000000)
            {
               return 0.02011139;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[12] <= 17.17473128)
         {
            if(f[13] <= -0.49722983)
            {
               return 0.01195106;
            }
            else
            {
               return 0.00175338;
            }
         }
         else
         {
            if(f[31] <= 0.14285714)
            {
               return 0.00111924;
            }
            else
            {
               return -0.00101478;
            }
         }
      }
   }
}

double AQ_M4_Tree_82(const double &f[])
{
   if(f[38] <= -0.83146961)
   {
      if(f[33] <= 0.08082227)
      {
         if(f[22] <= 0.20698416)
         {
            if(f[38] <= -0.98279652)
            {
               return 0.01378276;
            }
            else
            {
               return -0.00549213;
            }
         }
         else
         {
            return 0.01173386;
         }
      }
      else
      {
         if(f[37] <= 0.31107263)
         {
            if(f[34] <= 1.13092217)
            {
               return -0.00303948;
            }
            else
            {
               return 0.00172969;
            }
         }
         else
         {
            if(f[25] <= 0.69657926)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00986998;
            }
         }
      }
   }
   else
   {
      if(f[25] <= 0.92081271)
      {
         if(f[25] <= 0.91666667)
         {
            if(f[24] <= 0.71435582)
            {
               return -0.00076538;
            }
            else
            {
               return 0.00202705;
            }
         }
         else
         {
            return 0.01163267;
         }
      }
      else
      {
         if(f[0] <= 0.86650000)
         {
            return -0.00028002;
         }
         else
         {
            return -0.00877500;
         }
      }
   }
}

double AQ_M4_Tree_83(const double &f[])
{
   if(f[36] <= 0.21472393)
   {
      if(f[24] <= 1.07521285)
      {
         if(f[24] <= 1.01573623)
         {
            return -0.00004773;
         }
         else
         {
            if(f[15] <= -0.08848092)
            {
               return -0.01074276;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[21] <= -0.32777454)
         {
            return -0.00328195;
         }
         else
         {
            if(f[38] <= -0.65106671)
            {
               return -0.00006109;
            }
            else
            {
               return 0.00382698;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 2.03852489)
      {
         if(f[31] <= 0.16936706)
         {
            return 0.00000000;
         }
         else
         {
            if(f[15] <= -2.13438698)
            {
               return 0.00503309;
            }
            else
            {
               return -0.01046306;
            }
         }
      }
      else
      {
         if(f[37] <= -0.32143947)
         {
            return -0.01080557;
         }
         else
         {
            if(f[10] <= -0.85487096)
            {
               return -0.00187268;
            }
            else
            {
               return 0.01490056;
            }
         }
      }
   }
}

double AQ_M4_Tree_84(const double &f[])
{
   if(f[5] <= -0.00000000)
   {
      if(f[7] <= -1.14824762)
      {
         if(f[7] <= -2.49445745)
         {
            return 0.00429314;
         }
         else
         {
            if(f[34] <= 1.16087289)
            {
               return -0.00510698;
            }
            else
            {
               return 0.00037796;
            }
         }
      }
      else
      {
         if(f[9] <= 13.16880307)
         {
            return -0.01543269;
         }
         else
         {
            if(f[23] <= 0.82598793)
            {
               return 0.00619365;
            }
            else
            {
               return 0.00155278;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -1.10270318)
      {
         if(f[7] <= 0.51566535)
         {
            return -0.01070934;
         }
         else
         {
            return 0.00182536;
         }
      }
      else
      {
         if(f[7] <= 0.79515378)
         {
            if(f[23] <= 0.84907701)
            {
               return -0.00525309;
            }
            else
            {
               return -0.00024940;
            }
         }
         else
         {
            if(f[6] <= 17.52019526)
            {
               return 0.01061947;
            }
            else
            {
               return 0.00025740;
            }
         }
      }
   }
}

double AQ_M4_Tree_85(const double &f[])
{
   if(f[34] <= 0.02332491)
   {
      if(f[32] <= 2.11904762)
      {
         if(f[7] <= 0.79515378)
         {
            if(f[12] <= 23.83871354)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01417083;
            }
         }
         else
         {
            return 0.00046101;
         }
      }
      else
      {
         return 0.00753333;
      }
   }
   else
   {
      if(f[36] <= 0.21265823)
      {
         if(f[37] <= -0.98658463)
         {
            if(f[19] <= 0.21252740)
            {
               return 0.00986014;
            }
            else
            {
               return -0.00793056;
            }
         }
         else
         {
            if(f[18] <= -0.17787182)
            {
               return -0.00125664;
            }
            else
            {
               return 0.00100495;
            }
         }
      }
      else
      {
         if(f[9] <= 39.24956480)
         {
            if(f[21] <= 0.39605562)
            {
               return -0.00687981;
            }
            else
            {
               return 0.00599527;
            }
         }
         else
         {
            if(f[0] <= 0.71450000)
            {
               return 0.00975137;
            }
            else
            {
               return -0.00191258;
            }
         }
      }
   }
}

double AQ_M4_Tree_86(const double &f[])
{
   if(f[13] <= 2.60983931)
   {
      if(f[38] <= 0.95688340)
      {
         if(f[7] <= -1.24493781)
         {
            if(f[34] <= 1.06196639)
            {
               return -0.00629445;
            }
            else
            {
               return -0.00009522;
            }
         }
         else
         {
            if(f[7] <= -0.30677163)
            {
               return 0.00155699;
            }
            else
            {
               return -0.00068545;
            }
         }
      }
      else
      {
         if(f[13] <= -1.12125791)
         {
            if(f[6] <= 47.38586290)
            {
               return 0.01037430;
            }
            else
            {
               return -0.00568093;
            }
         }
         else
         {
            if(f[13] <= -0.98265255)
            {
               return -0.01592379;
            }
            else
            {
               return 0.00144739;
            }
         }
      }
   }
   else
   {
      return 0.01793410;
   }
}

double AQ_M4_Tree_87(const double &f[])
{
   if(f[13] <= -0.21613106)
   {
      if(f[24] <= 1.10522054)
      {
         if(f[38] <= -0.83146961)
         {
            return -0.00845268;
         }
         else
         {
            if(f[6] <= 15.77509369)
            {
               return 0.00901889;
            }
            else
            {
               return -0.00174852;
            }
         }
      }
      else
      {
         if(f[23] <= 1.57726108)
         {
            if(f[22] <= 0.36643310)
            {
               return 0.00252810;
            }
            else
            {
               return -0.00363193;
            }
         }
         else
         {
            return 0.01285800;
         }
      }
   }
   else
   {
      if(f[11] <= -0.00000000)
      {
         if(f[24] <= 0.85013629)
         {
            if(f[21] <= 0.04046131)
            {
               return 0.00609883;
            }
            else
            {
               return -0.01130316;
            }
         }
         else
         {
            if(f[12] <= 26.41315456)
            {
               return 0.00277973;
            }
            else
            {
               return 0.01621096;
            }
         }
      }
      else
      {
         if(f[13] <= 0.28734700)
         {
            return -0.00127571;
         }
         else
         {
            return 0.00164440;
         }
      }
   }
}

double AQ_M4_Tree_88(const double &f[])
{
   if(f[31] <= -0.49228935)
   {
      if(f[30] <= 0.36320725)
      {
         if(f[14] <= -0.74675292)
         {
            return 0.00177767;
         }
         else
         {
            if(f[13] <= -0.03594206)
            {
               return -0.01372053;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[18] <= 0.31679408)
         {
            return 0.00810463;
         }
         else
         {
            return -0.00517642;
         }
      }
   }
   else
   {
      if(f[35] <= 1.51783043)
      {
         if(f[7] <= 2.43588101)
         {
            if(f[7] <= 1.16363340)
            {
               return -0.00207958;
            }
            else
            {
               return 0.00295731;
            }
         }
         else
         {
            return -0.01437309;
         }
      }
      else
      {
         if(f[18] <= -0.18944472)
         {
            if(f[33] <= 2.49729720)
            {
               return -0.00081153;
            }
            else
            {
               return -0.00903274;
            }
         }
         else
         {
            if(f[13] <= 1.79682795)
            {
               return 0.00065113;
            }
            else
            {
               return 0.00701012;
            }
         }
      }
   }
}

double AQ_M4_Tree_89(const double &f[])
{
   if(f[36] <= 0.03125872)
   {
      if(f[32] <= -0.79511396)
      {
         if(f[23] <= 1.03717695)
         {
            return -0.00858014;
         }
         else
         {
            if(f[6] <= 50.83409703)
            {
               return -0.00134223;
            }
            else
            {
               return 0.01750810;
            }
         }
      }
      else
      {
         if(f[27] <= 0.00729999)
         {
            return -0.00824975;
         }
         else
         {
            if(f[23] <= 1.22440311)
            {
               return 0.00559215;
            }
            else
            {
               return -0.00056355;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 1.80690276)
      {
         if(f[32] <= -0.13435701)
         {
            if(f[7] <= -1.38130923)
            {
               return -0.00473855;
            }
            else
            {
               return 0.00248818;
            }
         }
         else
         {
            if(f[37] <= -0.18436925)
            {
               return -0.00339304;
            }
            else
            {
               return 0.00094501;
            }
         }
      }
      else
      {
         if(f[9] <= 36.94812405)
         {
            return 0.00071849;
         }
         else
         {
            return -0.00723183;
         }
      }
   }
}

double AQ_M4_Tree_90(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[13] <= 0.10668619)
      {
         if(f[13] <= -0.21613106)
         {
            if(f[13] <= -1.12125791)
            {
               return 0.00050712;
            }
            else
            {
               return -0.00291490;
            }
         }
         else
         {
            if(f[38] <= -0.18436925)
            {
               return 0.00634361;
            }
            else
            {
               return -0.00131988;
            }
         }
      }
      else
      {
         if(f[7] <= -1.84698391)
         {
            return 0.01008170;
         }
         else
         {
            if(f[27] <= 0.74909670)
            {
               return -0.00977437;
            }
            else
            {
               return 0.00950214;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 0.53201190)
      {
         return 0.01550043;
      }
      else
      {
         if(f[28] <= 2.20000000)
         {
            if(f[6] <= 25.35198725)
            {
               return -0.00513596;
            }
            else
            {
               return 0.00112047;
            }
         }
         else
         {
            if(f[13] <= 0.92866142)
            {
               return 0.00481931;
            }
            else
            {
               return 0.00070728;
            }
         }
      }
   }
}

double AQ_M4_Tree_91(const double &f[])
{
   if(f[12] <= 17.17473128)
   {
      if(f[20] <= 42.76505879)
      {
         if(f[7] <= 1.02967526)
         {
            if(f[38] <= -0.07627944)
            {
               return 0.01473551;
            }
            else
            {
               return 0.00299118;
            }
         }
         else
         {
            return -0.00544702;
         }
      }
      else
      {
         return -0.00674047;
      }
   }
   else
   {
      if(f[19] <= 0.40733469)
      {
         if(f[12] <= 51.17108517)
         {
            if(f[15] <= 3.84463964)
            {
               return -0.00045480;
            }
            else
            {
               return -0.00809061;
            }
         }
         else
         {
            if(f[15] <= 0.33100251)
            {
               return 0.00608408;
            }
            else
            {
               return -0.00124648;
            }
         }
      }
      else
      {
         if(f[31] <= 1.70177257)
         {
            if(f[12] <= 23.14723596)
            {
               return -0.01483428;
            }
            else
            {
               return 0.00309795;
            }
         }
         else
         {
            if(f[29] <= 2.13805351)
            {
               return 0.01894587;
            }
            else
            {
               return 0.00340991;
            }
         }
      }
   }
}

double AQ_M4_Tree_92(const double &f[])
{
   if(f[33] <= 0.01076049)
   {
      if(f[15] <= 0.02099036)
      {
         if(f[34] <= 0.27207983)
         {
            return 0.00940981;
         }
         else
         {
            return -0.00730554;
         }
      }
      else
      {
         if(f[10] <= -0.75078272)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01742977;
         }
      }
   }
   else
   {
      if(f[7] <= -1.14824762)
      {
         if(f[6] <= 46.89799198)
         {
            if(f[12] <= 21.34037924)
            {
               return 0.00838175;
            }
            else
            {
               return -0.00495195;
            }
         }
         else
         {
            if(f[12] <= 35.81867296)
            {
               return -0.00151053;
            }
            else
            {
               return 0.01036034;
            }
         }
      }
      else
      {
         if(f[7] <= -0.33376821)
         {
            if(f[30] <= 1.31376936)
            {
               return 0.00303158;
            }
            else
            {
               return -0.01660836;
            }
         }
         else
         {
            if(f[36] <= 0.02433601)
            {
               return 0.00314596;
            }
            else
            {
               return -0.00097715;
            }
         }
      }
   }
}

double AQ_M4_Tree_93(const double &f[])
{
   if(f[12] <= 17.47626914)
   {
      if(f[23] <= 1.18516748)
      {
         if(f[13] <= -0.49722983)
         {
            return 0.01192642;
         }
         else
         {
            if(f[10] <= -0.29838517)
            {
               return -0.01971592;
            }
            else
            {
               return 0.00144347;
            }
         }
      }
      else
      {
         return 0.01158897;
      }
   }
   else
   {
      if(f[13] <= -1.59202607)
      {
         if(f[14] <= 0.91565843)
         {
            if(f[6] <= 17.29674046)
            {
               return 0.01759310;
            }
            else
            {
               return 0.00361559;
            }
         }
         else
         {
            if(f[23] <= 0.75273779)
            {
               return 0.01110134;
            }
            else
            {
               return -0.00487883;
            }
         }
      }
      else
      {
         if(f[13] <= 0.32190770)
         {
            if(f[23] <= 1.21125859)
            {
               return -0.00231229;
            }
            else
            {
               return 0.00104855;
            }
         }
         else
         {
            if(f[23] <= 0.53201190)
            {
               return 0.01617885;
            }
            else
            {
               return 0.00017862;
            }
         }
      }
   }
}

double AQ_M4_Tree_94(const double &f[])
{
   if(f[33] <= 0.02166589)
   {
      if(f[27] <= 0.13461538)
      {
         return -0.00024196;
      }
      else
      {
         if(f[25] <= 0.72889235)
         {
            if(f[31] <= 0.61163799)
            {
               return 0.00926006;
            }
            else
            {
               return -0.00979964;
            }
         }
         else
         {
            return 0.01453513;
         }
      }
   }
   else
   {
      if(f[34] <= 2.72426304)
      {
         if(f[4] <= 2.50000000)
         {
            if(f[37] <= 0.00000000)
            {
               return -0.00123151;
            }
            else
            {
               return 0.00196225;
            }
         }
         else
         {
            if(f[37] <= -0.97381904)
            {
               return 0.00574207;
            }
            else
            {
               return -0.00248823;
            }
         }
      }
      else
      {
         if(f[6] <= 25.53836711)
         {
            if(f[16] <= -5.55128982)
            {
               return -0.00824263;
            }
            else
            {
               return 0.01004187;
            }
         }
         else
         {
            if(f[13] <= -0.23905480)
            {
               return -0.00164440;
            }
            else
            {
               return 0.00219698;
            }
         }
      }
   }
}

double AQ_M4_Tree_95(const double &f[])
{
   if(f[36] <= 0.01697573)
   {
      if(f[9] <= 44.11074624)
      {
         if(f[36] <= 0.01356839)
         {
            return -0.00213467;
         }
         else
         {
            return 0.00697132;
         }
      }
      else
      {
         if(f[28] <= 1.93857598)
         {
            return -0.00521689;
         }
         else
         {
            return 0.01148134;
         }
      }
   }
   else
   {
      if(f[7] <= -1.14824762)
      {
         if(f[12] <= 52.15322498)
         {
            if(f[12] <= 21.34037924)
            {
               return 0.00621955;
            }
            else
            {
               return -0.00396561;
            }
         }
         else
         {
            if(f[7] <= -1.51284343)
            {
               return 0.01216765;
            }
            else
            {
               return -0.00169582;
            }
         }
      }
      else
      {
         if(f[31] <= -0.65147677)
         {
            if(f[31] <= -1.19338005)
            {
               return -0.00097047;
            }
            else
            {
               return 0.00628879;
            }
         }
         else
         {
            if(f[7] <= -0.50414844)
            {
               return 0.00221916;
            }
            else
            {
               return -0.00090288;
            }
         }
      }
   }
}

double AQ_M4_Tree_96(const double &f[])
{
   if(f[36] <= 0.21265823)
   {
      if(f[13] <= 2.30209863)
      {
         if(f[33] <= 0.17461879)
         {
            if(f[13] <= -1.18204791)
            {
               return 0.00765536;
            }
            else
            {
               return 0.00098002;
            }
         }
         else
         {
            if(f[0] <= 0.86450000)
            {
               return -0.00035498;
            }
            else
            {
               return -0.00589063;
            }
         }
      }
      else
      {
         if(f[10] <= -0.27994262)
         {
            return -0.00426865;
         }
         else
         {
            if(f[37] <= 0.22706275)
            {
               return 0.02129663;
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
      if(f[24] <= 1.00681942)
      {
         if(f[17] <= -0.05537358)
         {
            if(f[37] <= 0.56457333)
            {
               return 0.01099028;
            }
            else
            {
               return -0.00666894;
            }
         }
         else
         {
            if(f[24] <= 0.65068961)
            {
               return -0.01502846;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         return -0.00705581;
      }
   }
}

double AQ_M4_Tree_97(const double &f[])
{
   if(f[37] <= -0.98658463)
   {
      if(f[19] <= 0.21784781)
      {
         if(f[34] <= 0.10333570)
         {
            return -0.00095153;
         }
         else
         {
            return 0.01118606;
         }
      }
      else
      {
         if(f[7] <= 1.24333008)
         {
            return -0.01227914;
         }
         else
         {
            return 0.00363529;
         }
      }
   }
   else
   {
      if(f[19] <= 0.39263645)
      {
         if(f[33] <= 4.31841248)
         {
            if(f[37] <= 0.96863395)
            {
               return 0.00030138;
            }
            else
            {
               return -0.00387826;
            }
         }
         else
         {
            if(f[37] <= 0.13052619)
            {
               return 0.00029222;
            }
            else
            {
               return -0.00617222;
            }
         }
      }
      else
      {
         if(f[37] <= 0.16288578)
         {
            if(f[36] <= 0.03161341)
            {
               return 0.00661178;
            }
            else
            {
               return -0.00414587;
            }
         }
         else
         {
            if(f[4] <= 2.50000000)
            {
               return 0.01249312;
            }
            else
            {
               return 0.00230422;
            }
         }
      }
   }
}

double AQ_M4_Tree_98(const double &f[])
{
   if(f[22] <= 0.29902480)
   {
      if(f[12] <= 17.47626914)
      {
         if(f[13] <= 1.02290266)
         {
            if(f[12] <= 13.03408317)
            {
               return -0.00814887;
            }
            else
            {
               return 0.01259228;
            }
         }
         else
         {
            if(f[23] <= 1.11544644)
            {
               return -0.01202796;
            }
            else
            {
               return 0.00750778;
            }
         }
      }
      else
      {
         return 0.00046480;
      }
   }
   else
   {
      if(f[15] <= 1.46172814)
      {
         if(f[37] <= -0.97854064)
         {
            if(f[36] <= 0.16489988)
            {
               return 0.00015291;
            }
            else
            {
               return 0.02350681;
            }
         }
         else
         {
            return -0.00296113;
         }
      }
      else
      {
         if(f[37] <= -0.26932403)
         {
            if(f[36] <= 0.14775726)
            {
               return -0.00037268;
            }
            else
            {
               return -0.01389770;
            }
         }
         else
         {
            if(f[21] <= 0.21330439)
            {
               return 0.00744479;
            }
            else
            {
               return 0.00043491;
            }
         }
      }
   }
}

double AQ_M4_Tree_99(const double &f[])
{
   if(f[36] <= 0.20378457)
   {
      if(f[38] <= 0.78661891)
      {
         if(f[7] <= 0.79515378)
         {
            if(f[16] <= 1.07732797)
            {
               return -0.00007020;
            }
            else
            {
               return -0.00320250;
            }
         }
         else
         {
            if(f[9] <= 36.94812405)
            {
               return 0.00438625;
            }
            else
            {
               return -0.00106703;
            }
         }
      }
      else
      {
         if(f[18] <= 0.09391673)
         {
            if(f[21] <= 0.22837946)
            {
               return 0.00167571;
            }
            else
            {
               return -0.00989031;
            }
         }
         else
         {
            if(f[24] <= 0.71435582)
            {
               return -0.00013056;
            }
            else
            {
               return 0.00833145;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 22.67630354)
      {
         if(f[16] <= -1.20191022)
         {
            return 0.00000000;
         }
         else
         {
            if(f[9] <= 36.59091252)
            {
               return -0.01385291;
            }
            else
            {
               return 0.00725061;
            }
         }
      }
      else
      {
         return -0.00112398;
      }
   }
}

double AQ_M4_Tree_100(const double &f[])
{
   if(f[7] <= -2.61484297)
   {
      if(f[15] <= -0.13585371)
      {
         if(f[21] <= 0.08328256)
         {
            return 0.00678819;
         }
         else
         {
            return 0.02678378;
         }
      }
      else
      {
         if(f[10] <= -1.67833956)
         {
            return -0.01360033;
         }
         else
         {
            return 0.00122262;
         }
      }
   }
   else
   {
      if(f[13] <= 0.28734700)
      {
         if(f[13] <= -0.01221629)
         {
            if(f[13] <= -0.20155778)
            {
               return -0.00108652;
            }
            else
            {
               return 0.00468579;
            }
         }
         else
         {
            if(f[31] <= 1.20520141)
            {
               return -0.00576340;
            }
            else
            {
               return 0.00022309;
            }
         }
      }
      else
      {
         if(f[20] <= 16.58302893)
         {
            if(f[14] <= 0.12462673)
            {
               return 0.01472207;
            }
            else
            {
               return 0.00070781;
            }
         }
         else
         {
            if(f[30] <= 0.63399831)
            {
               return -0.00118058;
            }
            else
            {
               return 0.00219987;
            }
         }
      }
   }
}

double AQ_M4_Tree_101(const double &f[])
{
   if(f[12] <= 17.47626914)
   {
      if(f[7] <= 0.96119104)
      {
         if(f[22] <= 0.27999814)
         {
            return 0.01056752;
         }
         else
         {
            return 0.00045206;
         }
      }
      else
      {
         if(f[16] <= 5.90599542)
         {
            return -0.02009366;
         }
         else
         {
            return 0.00250883;
         }
      }
   }
   else
   {
      if(f[7] <= 0.79515378)
      {
         if(f[7] <= -0.00963089)
         {
            if(f[37] <= 0.99702681)
            {
               return 0.00070900;
            }
            else
            {
               return -0.00777635;
            }
         }
         else
         {
            if(f[12] <= 20.73284434)
            {
               return -0.00759570;
            }
            else
            {
               return -0.00218083;
            }
         }
      }
      else
      {
         if(f[7] <= 1.57480605)
         {
            if(f[13] <= 1.45421147)
            {
               return 0.00218302;
            }
            else
            {
               return 0.00997318;
            }
         }
         else
         {
            if(f[8] <= 0.00000000)
            {
               return -0.01228177;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M4_Tree_102(const double &f[])
{
   if(f[7] <= 2.43588101)
   {
      if(f[13] <= 2.60983931)
      {
         if(f[7] <= -2.61484297)
         {
            if(f[15] <= -0.39612008)
            {
               return 0.01168604;
            }
            else
            {
               return -0.00128238;
            }
         }
         else
         {
            if(f[13] <= -2.20184051)
            {
               return -0.00759550;
            }
            else
            {
               return 0.00003417;
            }
         }
      }
      else
      {
         return 0.02050272;
      }
   }
   else
   {
      if(f[23] <= 1.02129437)
      {
         if(f[37] <= 0.35222909)
         {
            if(f[37] <= -0.07627944)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01547609;
            }
         }
         else
         {
            if(f[9] <= 40.72041234)
            {
               return -0.01752356;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[16] <= 5.81298480)
         {
            return 0.00000000;
         }
         else
         {
            if(f[38] <= 0.84339145)
            {
               return -0.01994932;
            }
            else
            {
               return -0.00149737;
            }
         }
      }
   }
}

double AQ_M4_Tree_103(const double &f[])
{
   if(f[34] <= 2.72426304)
   {
      if(f[33] <= 0.32870506)
      {
         if(f[16] <= -5.05179435)
         {
            return -0.01015272;
         }
         else
         {
            if(f[31] <= -0.84656870)
            {
               return 0.00933378;
            }
            else
            {
               return 0.00126119;
            }
         }
      }
      else
      {
         if(f[34] <= 0.02054430)
         {
            return -0.00978517;
         }
         else
         {
            if(f[16] <= -12.83896743)
            {
               return 0.01219520;
            }
            else
            {
               return -0.00129157;
            }
         }
      }
   }
   else
   {
      if(f[18] <= -0.34352766)
      {
         if(f[33] <= 1.96911258)
         {
            if(f[36] <= 0.05774506)
            {
               return 0.01248153;
            }
            else
            {
               return -0.00411773;
            }
         }
         else
         {
            return -0.00855067;
         }
      }
      else
      {
         if(f[34] <= 3.88942603)
         {
            if(f[24] <= 0.72745321)
            {
               return -0.00449886;
            }
            else
            {
               return 0.01115254;
            }
         }
         else
         {
            return 0.00131660;
         }
      }
   }
}

double AQ_M4_Tree_104(const double &f[])
{
   if(f[13] <= 2.30209863)
   {
      if(f[38] <= -0.83146961)
      {
         if(f[16] <= 4.95194367)
         {
            if(f[7] <= -0.56815556)
            {
               return -0.00009421;
            }
            else
            {
               return -0.00467624;
            }
         }
         else
         {
            if(f[12] <= 26.77492041)
            {
               return -0.00704559;
            }
            else
            {
               return 0.00699597;
            }
         }
      }
      else
      {
         if(f[6] <= 16.90312896)
         {
            if(f[38] <= -0.36243804)
            {
               return -0.00281805;
            }
            else
            {
               return 0.00747399;
            }
         }
         else
         {
            if(f[33] <= 0.01636671)
            {
               return 0.00728427;
            }
            else
            {
               return -0.00033890;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.48764402)
      {
         return -0.00321960;
      }
      else
      {
         if(f[24] <= 1.13245031)
         {
            if(f[30] <= 0.90948326)
            {
               return 0.02371820;
            }
            else
            {
               return 0.00023497;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M4_Tree_105(const double &f[])
{
   if(f[7] <= 2.26308302)
   {
      if(f[7] <= 0.79515378)
      {
         if(f[16] <= 5.11892352)
         {
            if(f[13] <= -2.44563177)
            {
               return -0.01137576;
            }
            else
            {
               return 0.00010602;
            }
         }
         else
         {
            if(f[10] <= 1.23587952)
            {
               return -0.00366562;
            }
            else
            {
               return -0.02283941;
            }
         }
      }
      else
      {
         if(f[20] <= 18.00992051)
         {
            if(f[33] <= 0.44312102)
            {
               return 0.01473868;
            }
            else
            {
               return 0.00296955;
            }
         }
         else
         {
            if(f[36] <= 0.02433601)
            {
               return 0.00936242;
            }
            else
            {
               return -0.00006667;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 44.91985300)
      {
         if(f[30] <= 0.46954963)
         {
            return 0.00000000;
         }
         else
         {
            if(f[12] <= 38.85297489)
            {
               return -0.01714981;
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

double AQ_M4_Tree_106(const double &f[])
{
   if(f[13] <= 0.28734700)
   {
      if(f[36] <= 0.00914598)
      {
         return 0.01014590;
      }
      else
      {
         if(f[32] <= 1.04342448)
         {
            if(f[36] <= 0.11682893)
            {
               return -0.00106165;
            }
            else
            {
               return -0.00473335;
            }
         }
         else
         {
            if(f[24] <= 0.61113624)
            {
               return -0.00858111;
            }
            else
            {
               return 0.00209075;
            }
         }
      }
   }
   else
   {
      if(f[31] <= 0.36346778)
      {
         if(f[24] <= 0.29439331)
         {
            return 0.01644479;
         }
         else
         {
            if(f[10] <= -0.78685711)
            {
               return 0.00852619;
            }
            else
            {
               return 0.00119209;
            }
         }
      }
      else
      {
         if(f[36] <= 0.03653445)
         {
            if(f[0] <= 0.62950000)
            {
               return -0.00521676;
            }
            else
            {
               return 0.00451679;
            }
         }
         else
         {
            if(f[23] <= 0.79933957)
            {
               return 0.00268748;
            }
            else
            {
               return -0.00338655;
            }
         }
      }
   }
}

double AQ_M4_Tree_107(const double &f[])
{
   if(f[33] <= 0.02658298)
   {
      if(f[23] <= 1.24154642)
      {
         if(f[31] <= 0.36346778)
         {
            return 0.01376035;
         }
         else
         {
            if(f[12] <= 37.22191723)
            {
               return -0.00087907;
            }
            else
            {
               return 0.01133868;
            }
         }
      }
      else
      {
         if(f[30] <= 0.82083541)
         {
            return -0.00738671;
         }
         else
         {
            return 0.00744778;
         }
      }
   }
   else
   {
      if(f[22] <= 0.03499208)
      {
         if(f[26] <= 1.22679514)
         {
            if(f[22] <= 0.01162177)
            {
               return 0.00031201;
            }
            else
            {
               return -0.00632005;
            }
         }
         else
         {
            return 0.00860902;
         }
      }
      else
      {
         if(f[26] <= 1.69476153)
         {
            if(f[31] <= 1.93866308)
            {
               return 0.00020558;
            }
            else
            {
               return 0.00501025;
            }
         }
         else
         {
            if(f[28] <= 1.95480226)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00893907;
            }
         }
      }
   }
}

double AQ_M4_Tree_108(const double &f[])
{
   if(f[19] <= 0.39263645)
   {
      if(f[31] <= 0.23796034)
      {
         if(f[18] <= 0.39503866)
         {
            if(f[24] <= 1.84082515)
            {
               return 0.00170262;
            }
            else
            {
               return -0.00322651;
            }
         }
         else
         {
            return -0.01075843;
         }
      }
      else
      {
         if(f[33] <= 3.96483665)
         {
            if(f[24] <= 0.45248102)
            {
               return -0.00668418;
            }
            else
            {
               return -0.00006267;
            }
         }
         else
         {
            if(f[23] <= 0.68106667)
            {
               return 0.00517479;
            }
            else
            {
               return -0.00560308;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.03271714)
      {
         if(f[24] <= 0.60027617)
         {
            return -0.01352409;
         }
         else
         {
            return 0.00103308;
         }
      }
      else
      {
         if(f[18] <= 0.28741347)
         {
            return 0.01416349;
         }
         else
         {
            if(f[24] <= 1.63474595)
            {
               return -0.00503127;
            }
            else
            {
               return 0.01370916;
            }
         }
      }
   }
}

double AQ_M4_Tree_109(const double &f[])
{
   if(f[31] <= 0.23796034)
   {
      if(f[24] <= 0.24571353)
      {
         if(f[36] <= 0.10682947)
         {
            return 0.01585752;
         }
         else
         {
            return -0.00125687;
         }
      }
      else
      {
         if(f[0] <= 0.62450000)
         {
            if(f[24] <= 0.51038839)
            {
               return -0.00559158;
            }
            else
            {
               return 0.00822114;
            }
         }
         else
         {
            if(f[18] <= 0.39503866)
            {
               return 0.00086770;
            }
            else
            {
               return -0.00971364;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.37001437)
      {
         if(f[21] <= -0.08526811)
         {
            return 0.00085682;
         }
         else
         {
            return -0.01245885;
         }
      }
      else
      {
         if(f[21] <= -0.04310598)
         {
            if(f[18] <= 0.07352850)
            {
               return -0.00444585;
            }
            else
            {
               return 0.00167666;
            }
         }
         else
         {
            if(f[16] <= -11.68348538)
            {
               return 0.01685475;
            }
            else
            {
               return 0.00000000;
            }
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
