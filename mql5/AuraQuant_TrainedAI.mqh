//+------------------------------------------------------------------+
//|                                      AuraQuant_TrainedAI.mqh     |
//|  Auto-generated 5-Seed Bagged LightGBM v5.0 trained on MT5 bars  |
//+------------------------------------------------------------------+
#ifndef __AURAQUANT_TRAINED_AI_MQH__
#define __AURAQUANT_TRAINED_AI_MQH__

#define AQ_AI_TRAINED_AT      "2026-12-14 12:23 UTC"
#define AQ_AI_TRAIN_SAMPLES   40219
#define AQ_AI_OOS_SAMPLES     13461
#define AQ_AI_OOS_RAW_WR      0.4317
#define AQ_AI_OOS_AI_WR       0.5576
#define AQ_AI_OOS_AI_PF       1.5510
#define AQ_AI_THR_GRADE_B     0.472290
#define AQ_AI_THR_GRADE_A     0.494732
#define AQ_AI_THR_GRADE_AP    0.523026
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
   if(f[38] <= 0.86046864)
   {
      if(f[7] <= 0.97388978)
      {
         if(f[6] <= 60.68036220)
         {
            if(f[38] <= 0.24825247)
            {
               return -0.28810970;
            }
            else
            {
               return -0.28469505;
            }
         }
         else
         {
            return -0.26787877;
         }
      }
      else
      {
         if(f[7] <= 1.39919395)
         {
            if(f[24] <= 0.87961727)
            {
               return -0.28663787;
            }
            else
            {
               return -0.27318489;
            }
         }
         else
         {
            if(f[20] <= 19.74455233)
            {
               return -0.29352611;
            }
            else
            {
               return -0.28285611;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.59722222)
      {
         if(f[31] <= 0.65728560)
         {
            return -0.28400310;
         }
         else
         {
            return -0.29601120;
         }
      }
      else
      {
         if(f[12] <= 45.62266191)
         {
            if(f[36] <= 0.03483885)
            {
               return -0.28983213;
            }
            else
            {
               return -0.30161032;
            }
         }
         else
         {
            return -0.27304100;
         }
      }
   }
}

double AQ_Tree_1(const double &f[])
{
   if(f[13] <= 1.22965803)
   {
      if(f[38] <= 0.94331138)
      {
         if(f[7] <= 2.20508582)
         {
            if(f[7] <= 0.99186397)
            {
               return -0.00057833;
            }
            else
            {
               return 0.00321108;
            }
         }
         else
         {
            if(f[21] <= -0.06398105)
            {
               return 0.00714854;
            }
            else
            {
               return -0.01385159;
            }
         }
      }
      else
      {
         if(f[30] <= 0.65095266)
         {
            return -0.00088538;
         }
         else
         {
            if(f[37] <= 0.23768589)
            {
               return -0.01757696;
            }
            else
            {
               return -0.00345471;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.71000739)
      {
         return -0.00409469;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[28] <= 2.67739721)
            {
               return 0.00644803;
            }
            else
            {
               return 0.01673894;
            }
         }
         else
         {
            if(f[28] <= 2.80159711)
            {
               return 0.00857317;
            }
            else
            {
               return -0.00367924;
            }
         }
      }
   }
}

double AQ_Tree_2(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[38] <= 0.87137608)
      {
         if(f[36] <= 0.00708686)
         {
            return 0.01108376;
         }
         else
         {
            return -0.00128564;
         }
      }
      else
      {
         if(f[30] <= 0.25506473)
         {
            return 0.00682664;
         }
         else
         {
            if(f[37] <= 0.23768589)
            {
               return -0.01434086;
            }
            else
            {
               return -0.00167380;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.29026741)
      {
         if(f[23] <= 0.91198305)
         {
            if(f[21] <= 0.11401391)
            {
               return 0.02242391;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[18] <= 0.06316118)
            {
               return 0.00756778;
            }
            else
            {
               return -0.00061976;
            }
         }
      }
      else
      {
         if(f[13] <= 0.61538914)
         {
            if(f[20] <= 21.65162550)
            {
               return 0.01220283;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00082138;
         }
      }
   }
}

double AQ_Tree_3(const double &f[])
{
   if(f[13] <= 1.16663775)
   {
      if(f[31] <= -0.81916801)
      {
         if(f[8] <= -0.00000000)
         {
            return -0.00088362;
         }
         else
         {
            return 0.00969684;
         }
      }
      else
      {
         if(f[37] <= 0.30070580)
         {
            if(f[13] <= 0.28664224)
            {
               return -0.00398039;
            }
            else
            {
               return 0.00069395;
            }
         }
         else
         {
            if(f[10] <= 0.94427728)
            {
               return 0.00170601;
            }
            else
            {
               return -0.00517927;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.29026741)
      {
         if(f[7] <= 0.69284555)
         {
            if(f[7] <= -0.04356518)
            {
               return 0.01026751;
            }
            else
            {
               return -0.00203857;
            }
         }
         else
         {
            if(f[6] <= 35.80217091)
            {
               return 0.02252768;
            }
            else
            {
               return 0.00267257;
            }
         }
      }
      else
      {
         if(f[19] <= -0.12936815)
         {
            return -0.00565220;
         }
         else
         {
            return 0.00415690;
         }
      }
   }
}

double AQ_Tree_4(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[7] <= 2.20508582)
      {
         if(f[38] <= 0.95032354)
         {
            if(f[15] <= 3.36557217)
            {
               return -0.00032802;
            }
            else
            {
               return 0.00470705;
            }
         }
         else
         {
            if(f[15] <= 1.31456226)
            {
               return -0.00094148;
            }
            else
            {
               return -0.01495034;
            }
         }
      }
      else
      {
         if(f[13] <= 0.53092353)
         {
            if(f[21] <= -0.07269774)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02223606;
            }
         }
         else
         {
            return 0.00192368;
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[9] <= 17.19652695)
         {
            return -0.00343293;
         }
         else
         {
            if(f[23] <= 1.21000865)
            {
               return 0.01704001;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[37] <= 0.90159026)
         {
            return -0.00264289;
         }
         else
         {
            return 0.01028140;
         }
      }
   }
}

double AQ_Tree_5(const double &f[])
{
   if(f[36] <= 0.01882683)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[36] <= 0.00708686)
         {
            return 0.01200154;
         }
         else
         {
            if(f[32] <= -1.60663499)
            {
               return -0.01125461;
            }
            else
            {
               return 0.00011112;
            }
         }
      }
      else
      {
         if(f[23] <= 1.20587731)
         {
            if(f[33] <= 0.23797528)
            {
               return -0.00089227;
            }
            else
            {
               return 0.01042246;
            }
         }
         else
         {
            return -0.00055675;
         }
      }
   }
   else
   {
      if(f[38] <= 0.96298784)
      {
         if(f[26] <= 0.98417367)
         {
            return -0.00077734;
         }
         else
         {
            if(f[38] <= 0.52803643)
            {
               return 0.00122146;
            }
            else
            {
               return 0.00848564;
            }
         }
      }
      else
      {
         if(f[30] <= 0.59722222)
         {
            if(f[36] <= 0.05634555)
            {
               return -0.00765764;
            }
            else
            {
               return 0.00547409;
            }
         }
         else
         {
            return -0.01431374;
         }
      }
   }
}

double AQ_Tree_6(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[38] <= 0.87137608)
      {
         if(f[7] <= 2.28156961)
         {
            if(f[19] <= 0.39247719)
            {
               return -0.00020799;
            }
            else
            {
               return 0.00500127;
            }
         }
         else
         {
            return -0.01128599;
         }
      }
      else
      {
         if(f[30] <= 0.64178681)
         {
            if(f[13] <= -0.29727415)
            {
               return -0.00731220;
            }
            else
            {
               return 0.00452268;
            }
         }
         else
         {
            if(f[37] <= 0.24825247)
            {
               return -0.01727049;
            }
            else
            {
               return -0.00077038;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00671424;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[7] <= -0.68032368)
            {
               return 0.02955328;
            }
            else
            {
               return 0.00988488;
            }
         }
         else
         {
            if(f[37] <= 0.87137608)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01472109;
            }
         }
      }
   }
}

double AQ_Tree_7(const double &f[])
{
   if(f[38] <= 0.94331138)
   {
      if(f[36] <= 0.00708686)
      {
         if(f[16] <= -1.65833538)
         {
            return 0.01717689;
         }
         else
         {
            return 0.00266505;
         }
      }
      else
      {
         if(f[32] <= 1.08761820)
         {
            if(f[38] <= 0.17364818)
            {
               return -0.00161080;
            }
            else
            {
               return 0.00121886;
            }
         }
         else
         {
            if(f[37] <= -0.07627944)
            {
               return -0.00060642;
            }
            else
            {
               return 0.00429450;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.13600791)
      {
         if(f[14] <= -1.10005100)
         {
            return 0.01057466;
         }
         else
         {
            if(f[6] <= 21.87972854)
            {
               return 0.00097737;
            }
            else
            {
               return -0.00787858;
            }
         }
      }
      else
      {
         if(f[36] <= 0.02272749)
         {
            return 0.00000000;
         }
         else
         {
            if(f[16] <= 1.72455445)
            {
               return -0.00583182;
            }
            else
            {
               return -0.02406128;
            }
         }
      }
   }
}

double AQ_Tree_8(const double &f[])
{
   if(f[38] <= 0.94331138)
   {
      if(f[36] <= 0.00708686)
      {
         if(f[35] <= 1.74998988)
         {
            return 0.00080618;
         }
         else
         {
            return 0.01673168;
         }
      }
      else
      {
         if(f[12] <= 21.79987856)
         {
            if(f[9] <= 19.97278156)
            {
               return 0.00116135;
            }
            else
            {
               return -0.00346740;
            }
         }
         else
         {
            if(f[32] <= 0.83138863)
            {
               return -0.00002538;
            }
            else
            {
               return 0.00347481;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.64178681)
      {
         if(f[36] <= 0.05572078)
         {
            return -0.00365740;
         }
         else
         {
            if(f[30] <= 0.21124560)
            {
               return 0.02313998;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[36] <= 0.02141979)
         {
            return 0.00257184;
         }
         else
         {
            if(f[23] <= 0.68848747)
            {
               return 0.00177925;
            }
            else
            {
               return -0.01616729;
            }
         }
      }
   }
}

double AQ_Tree_9(const double &f[])
{
   if(f[7] <= 1.02781443)
   {
      if(f[6] <= 63.20385272)
      {
         if(f[7] <= 0.37427134)
         {
            if(f[36] <= 0.01530846)
            {
               return 0.00433125;
            }
            else
            {
               return -0.00054558;
            }
         }
         else
         {
            if(f[15] <= 4.08078691)
            {
               return -0.00460199;
            }
            else
            {
               return 0.01060753;
            }
         }
      }
      else
      {
         return 0.02616393;
      }
   }
   else
   {
      if(f[7] <= 2.14023067)
      {
         if(f[7] <= 1.32769285)
         {
            if(f[24] <= 0.65553847)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01219696;
            }
         }
         else
         {
            if(f[9] <= 32.83396526)
            {
               return -0.00125688;
            }
            else
            {
               return 0.00923653;
            }
         }
      }
      else
      {
         if(f[21] <= -0.06681051)
         {
            return 0.00570201;
         }
         else
         {
            if(f[36] <= 0.01591036)
            {
               return 0.00220070;
            }
            else
            {
               return -0.01337271;
            }
         }
      }
   }
}

double AQ_Tree_10(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[7] <= 2.20508582)
      {
         if(f[37] <= 0.07627944)
         {
            if(f[38] <= 0.78661891)
            {
               return -0.00078998;
            }
            else
            {
               return -0.00678987;
            }
         }
         else
         {
            if(f[14] <= 1.11577196)
            {
               return -0.00068611;
            }
            else
            {
               return 0.00438995;
            }
         }
      }
      else
      {
         if(f[30] <= 0.23667585)
         {
            return 0.00537569;
         }
         else
         {
            if(f[13] <= 0.52047627)
            {
               return -0.01777058;
            }
            else
            {
               return -0.00104681;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01811530;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[7] <= 0.77636624)
            {
               return 0.00817435;
            }
            else
            {
               return 0.01981021;
            }
         }
         else
         {
            if(f[22] <= 0.17895914)
            {
               return 0.00878405;
            }
            else
            {
               return -0.00202329;
            }
         }
      }
   }
}

double AQ_Tree_11(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[38] <= 0.87137608)
      {
         if(f[36] <= 0.05164941)
         {
            if(f[10] <= -2.32619852)
            {
               return -0.01399303;
            }
            else
            {
               return 0.00120323;
            }
         }
         else
         {
            if(f[13] <= 0.20570843)
            {
               return -0.00175309;
            }
            else
            {
               return -0.01030590;
            }
         }
      }
      else
      {
         if(f[30] <= 0.64705882)
         {
            if(f[13] <= -0.31421840)
            {
               return -0.00857897;
            }
            else
            {
               return 0.00920207;
            }
         }
         else
         {
            if(f[25] <= 0.63888889)
            {
               return -0.00032851;
            }
            else
            {
               return -0.01631838;
            }
         }
      }
   }
   else
   {
      if(f[22] <= 0.17142857)
      {
         if(f[13] <= 1.40971230)
         {
            if(f[27] <= 0.10714286)
            {
               return 0.00813741;
            }
            else
            {
               return 0.00091593;
            }
         }
         else
         {
            return 0.01025595;
         }
      }
      else
      {
         return 0.00066121;
      }
   }
}

double AQ_Tree_12(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[23] <= 1.08154697)
      {
         if(f[37] <= 0.13052619)
         {
            if(f[13] <= -0.08541882)
            {
               return -0.00635886;
            }
            else
            {
               return -0.00002727;
            }
         }
         else
         {
            if(f[15] <= -0.61923989)
            {
               return -0.00298896;
            }
            else
            {
               return 0.00188975;
            }
         }
      }
      else
      {
         if(f[7] <= -0.92943836)
         {
            return -0.00222233;
         }
         else
         {
            if(f[16] <= -0.27104509)
            {
               return 0.00729841;
            }
            else
            {
               return 0.00081744;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00775534;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[23] <= 0.86655549)
            {
               return 0.02635674;
            }
            else
            {
               return 0.00762800;
            }
         }
         else
         {
            if(f[20] <= 13.81571272)
            {
               return 0.02207415;
            }
            else
            {
               return 0.00056081;
            }
         }
      }
   }
}

double AQ_Tree_13(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[23] <= 1.12483567)
      {
         if(f[38] <= 0.71473537)
         {
            if(f[33] <= 1.78178356)
            {
               return 0.00023241;
            }
            else
            {
               return -0.00247551;
            }
         }
         else
         {
            if(f[29] <= -0.57250252)
            {
               return 0.00379077;
            }
            else
            {
               return -0.00658058;
            }
         }
      }
      else
      {
         if(f[15] <= -3.19591672)
         {
            return -0.00506607;
         }
         else
         {
            if(f[34] <= 3.08511127)
            {
               return 0.00068377;
            }
            else
            {
               return 0.00802774;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.02134087;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[9] <= 15.62478124)
            {
               return -0.00671671;
            }
            else
            {
               return 0.01402972;
            }
         }
         else
         {
            if(f[13] <= 1.46488066)
            {
               return 0.01960698;
            }
            else
            {
               return 0.00027242;
            }
         }
      }
   }
}

double AQ_Tree_14(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[38] <= 0.97854064)
      {
         if(f[13] <= 0.38285103)
         {
            if(f[10] <= 1.03211200)
            {
               return -0.00043110;
            }
            else
            {
               return -0.00692576;
            }
         }
         else
         {
            if(f[20] <= 18.86015009)
            {
               return 0.00596892;
            }
            else
            {
               return 0.00022964;
            }
         }
      }
      else
      {
         if(f[30] <= 0.59722222)
         {
            if(f[33] <= 0.43980330)
            {
               return -0.01578855;
            }
            else
            {
               return 0.00111579;
            }
         }
         else
         {
            return -0.01463698;
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01655054;
      }
      else
      {
         if(f[10] <= 2.02018216)
         {
            if(f[1] <= 0.00000000)
            {
               return 0.00474362;
            }
            else
            {
               return 0.01308437;
            }
         }
         else
         {
            if(f[36] <= 0.01833117)
            {
               return 0.01273047;
            }
            else
            {
               return -0.01449478;
            }
         }
      }
   }
}

double AQ_Tree_15(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[30] <= 0.60663004)
         {
            if(f[38] <= -0.33172980)
            {
               return -0.00204672;
            }
            else
            {
               return 0.00291580;
            }
         }
         else
         {
            if(f[38] <= 0.81279832)
            {
               return -0.00145962;
            }
            else
            {
               return -0.01484451;
            }
         }
      }
      else
      {
         if(f[12] <= 35.07261059)
         {
            if(f[12] <= 33.10289945)
            {
               return 0.00106690;
            }
            else
            {
               return -0.00649385;
            }
         }
         else
         {
            if(f[21] <= 0.04199666)
            {
               return -0.00149415;
            }
            else
            {
               return 0.01299434;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00645607;
      }
      else
      {
         if(f[23] <= 1.20587731)
         {
            if(f[37] <= -0.00000000)
            {
               return 0.01471976;
            }
            else
            {
               return 0.00464923;
            }
         }
         else
         {
            return -0.00598372;
         }
      }
   }
}

double AQ_Tree_16(const double &f[])
{
   if(f[13] <= 1.03827987)
   {
      if(f[37] <= 0.00000000)
      {
         if(f[30] <= 0.62382810)
         {
            if(f[10] <= 1.28789162)
            {
               return -0.00122443;
            }
            else
            {
               return 0.01166499;
            }
         }
         else
         {
            if(f[38] <= 0.81279832)
            {
               return -0.00350836;
            }
            else
            {
               return -0.01173924;
            }
         }
      }
      else
      {
         if(f[10] <= 0.96178985)
         {
            if(f[21] <= -0.11486654)
            {
               return -0.00134485;
            }
            else
            {
               return 0.00339414;
            }
         }
         else
         {
            return -0.00559599;
         }
      }
   }
   else
   {
      if(f[9] <= 17.36841455)
      {
         if(f[6] <= 16.75406599)
         {
            return 0.00671905;
         }
         else
         {
            return -0.00771700;
         }
      }
      else
      {
         if(f[10] <= 1.03211200)
         {
            if(f[33] <= 2.41955020)
            {
               return 0.00419536;
            }
            else
            {
               return 0.01897281;
            }
         }
         else
         {
            return 0.00178137;
         }
      }
   }
}

double AQ_Tree_17(const double &f[])
{
   if(f[38] <= 0.95032354)
   {
      if(f[10] <= -2.25349377)
      {
         if(f[21] <= -0.11486654)
         {
            return 0.00571743;
         }
         else
         {
            return -0.01372684;
         }
      }
      else
      {
         if(f[7] <= 2.20508582)
         {
            if(f[7] <= 1.02781443)
            {
               return 0.00034902;
            }
            else
            {
               return 0.00567184;
            }
         }
         else
         {
            if(f[38] <= 0.79989897)
            {
               return -0.01061783;
            }
            else
            {
               return 0.00496245;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.68784870)
      {
         if(f[31] <= 0.50973098)
         {
            if(f[23] <= 0.76842880)
            {
               return 0.01308964;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00795448;
         }
      }
      else
      {
         if(f[7] <= 0.24296137)
         {
            if(f[9] <= 32.50570829)
            {
               return 0.00120055;
            }
            else
            {
               return -0.01761834;
            }
         }
         else
         {
            return -0.01830433;
         }
      }
   }
}

double AQ_Tree_18(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[13] <= -0.10180113)
      {
         if(f[20] <= 12.88141537)
         {
            if(f[12] <= 37.81989636)
            {
               return -0.01487820;
            }
            else
            {
               return 0.00336321;
            }
         }
         else
         {
            if(f[37] <= 0.06540313)
            {
               return -0.00325175;
            }
            else
            {
               return 0.00132346;
            }
         }
      }
      else
      {
         if(f[34] <= 2.14525923)
         {
            if(f[20] <= 11.93463240)
            {
               return 0.00766556;
            }
            else
            {
               return -0.00142454;
            }
         }
         else
         {
            if(f[13] <= 0.78932483)
            {
               return 0.00605900;
            }
            else
            {
               return -0.00018842;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00458835;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[10] <= 2.02018216)
            {
               return 0.01440949;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00228625;
         }
      }
   }
}

double AQ_Tree_19(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[16] <= 7.51429181)
      {
         if(f[24] <= 1.36815179)
         {
            if(f[38] <= -0.84915166)
            {
               return 0.00267256;
            }
            else
            {
               return -0.00316494;
            }
         }
         else
         {
            if(f[38] <= -0.27982901)
            {
               return -0.00019173;
            }
            else
            {
               return 0.00598839;
            }
         }
      }
      else
      {
         if(f[34] <= 4.45042774)
         {
            return -0.01809273;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= 0.55689596)
         {
            if(f[16] <= -7.88477586)
            {
               return 0.00994624;
            }
            else
            {
               return 0.00107370;
            }
         }
         else
         {
            return -0.00555656;
         }
      }
      else
      {
         if(f[6] <= 44.95373185)
         {
            if(f[34] <= 0.98446288)
            {
               return 0.00031036;
            }
            else
            {
               return 0.01028545;
            }
         }
         else
         {
            return -0.00318803;
         }
      }
   }
}

double AQ_Tree_20(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[16] <= 7.51429181)
      {
         if(f[20] <= 12.88141537)
         {
            if(f[12] <= 37.89944450)
            {
               return -0.01157333;
            }
            else
            {
               return 0.00724244;
            }
         }
         else
         {
            if(f[23] <= 1.23482765)
            {
               return -0.00118654;
            }
            else
            {
               return 0.00607777;
            }
         }
      }
      else
      {
         if(f[20] <= 33.57577135)
         {
            return -0.02094219;
         }
         else
         {
            return -0.00284189;
         }
      }
   }
   else
   {
      if(f[20] <= 12.20827858)
      {
         if(f[12] <= 36.66004948)
         {
            return 0.01244211;
         }
         else
         {
            return -0.00276493;
         }
      }
      else
      {
         if(f[36] <= 0.01967232)
         {
            if(f[6] <= 37.06223619)
            {
               return 0.00704835;
            }
            else
            {
               return -0.00299341;
            }
         }
         else
         {
            if(f[7] <= 1.02781443)
            {
               return -0.00092490;
            }
            else
            {
               return 0.00411628;
            }
         }
      }
   }
}

double AQ_Tree_21(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[16] <= 7.80828422)
      {
         if(f[20] <= 13.13358353)
         {
            if(f[12] <= 37.89944450)
            {
               return -0.01255614;
            }
            else
            {
               return 0.01041541;
            }
         }
         else
         {
            if(f[12] <= 48.63393147)
            {
               return -0.00075219;
            }
            else
            {
               return 0.01058681;
            }
         }
      }
      else
      {
         return -0.01567277;
      }
   }
   else
   {
      if(f[34] <= 2.38036153)
      {
         if(f[12] <= 18.81097431)
         {
            if(f[10] <= 0.61572545)
            {
               return -0.00037256;
            }
            else
            {
               return -0.00804167;
            }
         }
         else
         {
            if(f[23] <= 1.17126763)
            {
               return 0.00276512;
            }
            else
            {
               return -0.00470653;
            }
         }
      }
      else
      {
         if(f[37] <= -0.81279832)
         {
            if(f[18] <= 0.16956537)
            {
               return 0.01547425;
            }
            else
            {
               return -0.00168114;
            }
         }
         else
         {
            return 0.00294651;
         }
      }
   }
}

double AQ_Tree_22(const double &f[])
{
   if(f[13] <= 0.28664224)
   {
      if(f[7] <= 2.01885379)
      {
         if(f[6] <= 60.68036220)
         {
            if(f[7] <= 0.90395663)
            {
               return -0.00193372;
            }
            else
            {
               return 0.00279064;
            }
         }
         else
         {
            return 0.02111210;
         }
      }
      else
      {
         return -0.01140586;
      }
   }
   else
   {
      if(f[34] <= 0.81368640)
      {
         if(f[20] <= 14.03453870)
         {
            if(f[34] <= 0.48763404)
            {
               return 0.01442678;
            }
            else
            {
               return -0.00047449;
            }
         }
         else
         {
            if(f[10] <= 2.17559729)
            {
               return -0.00368086;
            }
            else
            {
               return 0.00933833;
            }
         }
      }
      else
      {
         if(f[13] <= 0.58340023)
         {
            if(f[20] <= 26.93692872)
            {
               return 0.01194584;
            }
            else
            {
               return 0.00080788;
            }
         }
         else
         {
            if(f[13] <= 1.45371158)
            {
               return 0.00016814;
            }
            else
            {
               return 0.00598150;
            }
         }
      }
   }
}

double AQ_Tree_23(const double &f[])
{
   if(f[31] <= -0.81916801)
   {
      if(f[7] <= -0.91567426)
      {
         return -0.00257258;
      }
      else
      {
         if(f[25] <= 0.64516129)
         {
            if(f[33] <= 0.70374394)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01895661;
            }
         }
         else
         {
            return 0.00344715;
         }
      }
   }
   else
   {
      if(f[38] <= 0.73727734)
      {
         if(f[7] <= 2.28156961)
         {
            if(f[19] <= -0.06040892)
            {
               return -0.00225769;
            }
            else
            {
               return 0.00091598;
            }
         }
         else
         {
            if(f[19] <= 0.41701500)
            {
               return -0.01328906;
            }
            else
            {
               return 0.00320242;
            }
         }
      }
      else
      {
         if(f[19] <= 0.02312105)
         {
            if(f[10] <= 1.44492369)
            {
               return -0.00114915;
            }
            else
            {
               return 0.01204330;
            }
         }
         else
         {
            if(f[12] <= 45.58187941)
            {
               return -0.00757023;
            }
            else
            {
               return 0.00752192;
            }
         }
      }
   }
}

double AQ_Tree_24(const double &f[])
{
   if(f[13] <= 0.30752835)
   {
      if(f[36] <= 0.04376253)
      {
         if(f[9] <= 23.87988366)
         {
            if(f[15] <= -0.04151285)
            {
               return -0.00501829;
            }
            else
            {
               return 0.00067959;
            }
         }
         else
         {
            return 0.00308233;
         }
      }
      else
      {
         if(f[13] <= 0.20570843)
         {
            if(f[7] <= -1.03467021)
            {
               return -0.00707639;
            }
            else
            {
               return -0.00094299;
            }
         }
         else
         {
            if(f[23] <= 0.82216259)
            {
               return 0.00627239;
            }
            else
            {
               return -0.01578703;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 0.32706307)
      {
         if(f[27] <= 0.08783784)
         {
            return 0.00821443;
         }
         else
         {
            return 0.00172373;
         }
      }
      else
      {
         if(f[7] <= 1.02781443)
         {
            return -0.00343636;
         }
         else
         {
            if(f[6] <= 27.33579534)
            {
               return 0.00976863;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_Tree_25(const double &f[])
{
   if(f[13] <= 1.15316143)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[30] <= 0.65095266)
         {
            if(f[38] <= -0.96298784)
            {
               return -0.00586778;
            }
            else
            {
               return 0.00166312;
            }
         }
         else
         {
            if(f[38] <= 0.79989897)
            {
               return -0.00322753;
            }
            else
            {
               return -0.01399107;
            }
         }
      }
      else
      {
         if(f[12] <= 21.79987856)
         {
            if(f[32] <= -0.20018529)
            {
               return 0.00279400;
            }
            else
            {
               return -0.00368687;
            }
         }
         else
         {
            if(f[32] <= 0.05457774)
            {
               return -0.00158186;
            }
            else
            {
               return 0.00517637;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.26932403)
      {
         if(f[12] <= 48.63393147)
         {
            if(f[28] <= 1.90140845)
            {
               return -0.00368269;
            }
            else
            {
               return 0.00993603;
            }
         }
         else
         {
            return -0.00548449;
         }
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_Tree_26(const double &f[])
{
   if(f[13] <= 1.15316143)
   {
      if(f[13] <= 1.12638495)
      {
         if(f[37] <= 0.99940512)
         {
            if(f[37] <= 0.13052619)
            {
               return -0.00143464;
            }
            else
            {
               return 0.00115513;
            }
         }
         else
         {
            if(f[21] <= 0.16834804)
            {
               return -0.00256135;
            }
            else
            {
               return -0.01807889;
            }
         }
      }
      else
      {
         return -0.01919106;
      }
   }
   else
   {
      if(f[37] <= -0.33172980)
      {
         if(f[12] <= 48.15532722)
         {
            if(f[12] <= 17.07206358)
            {
               return -0.00489843;
            }
            else
            {
               return 0.01064121;
            }
         }
         else
         {
            return -0.00028810;
         }
      }
      else
      {
         if(f[36] <= 0.02032601)
         {
            if(f[18] <= -0.07894488)
            {
               return -0.00435012;
            }
            else
            {
               return 0.01269760;
            }
         }
         else
         {
            if(f[10] <= 1.20769091)
            {
               return 0.00260151;
            }
            else
            {
               return -0.00700383;
            }
         }
      }
   }
}

double AQ_Tree_27(const double &f[])
{
   if(f[36] <= 0.01899735)
   {
      if(f[15] <= -0.61923989)
      {
         if(f[16] <= -2.91186744)
         {
            return 0.00155099;
         }
         else
         {
            if(f[12] <= 36.42427672)
            {
               return -0.01133259;
            }
            else
            {
               return 0.01424994;
            }
         }
      }
      else
      {
         if(f[23] <= 1.00884822)
         {
            if(f[16] <= -1.50606052)
            {
               return -0.00121988;
            }
            else
            {
               return 0.01231885;
            }
         }
         else
         {
            return 0.00240379;
         }
      }
   }
   else
   {
      if(f[31] <= -0.60888020)
      {
         if(f[7] <= 0.95367719)
         {
            return 0.00105650;
         }
         else
         {
            return 0.01352759;
         }
      }
      else
      {
         if(f[26] <= 1.00111806)
         {
            if(f[12] <= 21.79987856)
            {
               return -0.00379758;
            }
            else
            {
               return -0.00059872;
            }
         }
         else
         {
            if(f[9] <= 31.40003624)
            {
               return 0.00397141;
            }
            else
            {
               return -0.00294933;
            }
         }
      }
   }
}

double AQ_Tree_28(const double &f[])
{
   if(f[38] <= 0.99275060)
   {
      if(f[13] <= -0.08541882)
      {
         if(f[20] <= 13.02001877)
         {
            if(f[29] <= 1.22773396)
            {
               return -0.00579198;
            }
            else
            {
               return -0.01899801;
            }
         }
         else
         {
            if(f[6] <= 60.68036220)
            {
               return -0.00053328;
            }
            else
            {
               return 0.01626097;
            }
         }
      }
      else
      {
         if(f[7] <= 1.04740386)
         {
            if(f[7] <= 0.60612856)
            {
               return 0.00192959;
            }
            else
            {
               return -0.00541745;
            }
         }
         else
         {
            if(f[6] <= 55.48705103)
            {
               return 0.00668751;
            }
            else
            {
               return -0.00669162;
            }
         }
      }
   }
   else
   {
      if(f[17] <= -0.40965043)
      {
         return 0.00474347;
      }
      else
      {
         if(f[31] <= -0.39707621)
         {
            return 0.00052407;
         }
         else
         {
            if(f[23] <= 0.68848747)
            {
               return 0.00060232;
            }
            else
            {
               return -0.01501272;
            }
         }
      }
   }
}

double AQ_Tree_29(const double &f[])
{
   if(f[36] <= 0.01571114)
   {
      if(f[21] <= 0.15207565)
      {
         if(f[12] <= 38.98257459)
         {
            if(f[7] <= 0.04943940)
            {
               return 0.00274384;
            }
            else
            {
               return -0.00643862;
            }
         }
         else
         {
            if(f[21] <= -0.01879866)
            {
               return 0.01721958;
            }
            else
            {
               return -0.00144331;
            }
         }
      }
      else
      {
         if(f[30] <= 1.07038715)
         {
            return 0.01243356;
         }
         else
         {
            return -0.00501821;
         }
      }
   }
   else
   {
      if(f[38] <= 0.97854064)
      {
         if(f[7] <= 1.04740386)
         {
            if(f[12] <= 11.39908445)
            {
               return 0.00296802;
            }
            else
            {
               return -0.00107703;
            }
         }
         else
         {
            if(f[7] <= 2.14023067)
            {
               return 0.00458748;
            }
            else
            {
               return -0.00669150;
            }
         }
      }
      else
      {
         if(f[30] <= 0.64178681)
         {
            return 0.00039988;
         }
         else
         {
            return -0.01384616;
         }
      }
   }
}

double AQ_Tree_30(const double &f[])
{
   if(f[13] <= 0.32622588)
   {
      if(f[37] <= 0.06540313)
      {
         if(f[38] <= 0.74455857)
         {
            return -0.00108746;
         }
         else
         {
            if(f[30] <= 0.65095266)
            {
               return -0.00162849;
            }
            else
            {
               return -0.01406086;
            }
         }
      }
      else
      {
         if(f[12] <= 35.07261059)
         {
            if(f[12] <= 33.10289945)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01255088;
            }
         }
         else
         {
            if(f[17] <= 0.04593949)
            {
               return 0.00063909;
            }
            else
            {
               return 0.01265525;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 10.02298372)
      {
         return 0.01600692;
      }
      else
      {
         if(f[12] <= 19.17110839)
         {
            if(f[33] <= 2.02524040)
            {
               return -0.00087335;
            }
            else
            {
               return -0.01176982;
            }
         }
         else
         {
            if(f[12] <= 23.16461169)
            {
               return 0.00825925;
            }
            else
            {
               return 0.00104072;
            }
         }
      }
   }
}

double AQ_Tree_31(const double &f[])
{
   if(f[24] <= 0.82157323)
   {
      if(f[32] <= -0.13422167)
      {
         if(f[23] <= 0.89531636)
         {
            return -0.00205467;
         }
         else
         {
            if(f[38] <= 0.24825247)
            {
               return -0.00117095;
            }
            else
            {
               return 0.00874265;
            }
         }
      }
      else
      {
         if(f[13] <= -0.08541882)
         {
            if(f[7] <= -0.41155376)
            {
               return -0.00138651;
            }
            else
            {
               return -0.00907591;
            }
         }
         else
         {
            if(f[23] <= 0.80565534)
            {
               return 0.00611015;
            }
            else
            {
               return -0.00256334;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.28156961)
      {
         if(f[7] <= 0.99186397)
         {
            return 0.00074391;
         }
         else
         {
            if(f[7] <= 1.39919395)
            {
               return 0.00801617;
            }
            else
            {
               return 0.00069051;
            }
         }
      }
      else
      {
         if(f[20] <= 22.81758134)
         {
            return -0.01655100;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_Tree_32(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[13] <= -0.27731988)
         {
            if(f[36] <= 0.07697216)
            {
               return -0.00221218;
            }
            else
            {
               return -0.01088584;
            }
         }
         else
         {
            if(f[30] <= 0.84013249)
            {
               return 0.00132337;
            }
            else
            {
               return -0.00357121;
            }
         }
      }
      else
      {
         if(f[10] <= 0.99996663)
         {
            if(f[15] <= -0.19686591)
            {
               return -0.00094626;
            }
            else
            {
               return 0.00401318;
            }
         }
         else
         {
            if(f[23] <= 0.97829634)
            {
               return -0.00898155;
            }
            else
            {
               return 0.00147717;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01929916;
      }
      else
      {
         if(f[23] <= 1.04532072)
         {
            if(f[13] <= 1.76223043)
            {
               return 0.01397143;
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

double AQ_Tree_33(const double &f[])
{
   if(f[12] <= 21.79987856)
   {
      if(f[7] <= -1.76225446)
      {
         return 0.00757600;
      }
      else
      {
         if(f[9] <= 20.78705049)
         {
            if(f[7] <= -0.05390597)
            {
               return 0.00288012;
            }
            else
            {
               return -0.00285118;
            }
         }
         else
         {
            if(f[10] <= -0.10028054)
            {
               return -0.00873386;
            }
            else
            {
               return -0.00084296;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.13280531)
      {
         if(f[19] <= 0.29969778)
         {
            if(f[9] <= 47.12180802)
            {
               return 0.00003140;
            }
            else
            {
               return -0.01141437;
            }
         }
         else
         {
            return -0.01702485;
         }
      }
      else
      {
         if(f[7] <= -0.30494578)
         {
            if(f[36] <= 0.08189085)
            {
               return 0.00801857;
            }
            else
            {
               return -0.00076504;
            }
         }
         else
         {
            if(f[7] <= 0.95367719)
            {
               return -0.00124655;
            }
            else
            {
               return 0.00393616;
            }
         }
      }
   }
}

double AQ_Tree_34(const double &f[])
{
   if(f[36] <= 0.01899735)
   {
      if(f[15] <= 0.25110805)
      {
         if(f[18] <= -0.07654671)
         {
            return -0.00466242;
         }
         else
         {
            return 0.00216016;
         }
      }
      else
      {
         if(f[23] <= 1.00884822)
         {
            if(f[29] <= 1.96388427)
            {
               return 0.01295790;
            }
            else
            {
               return -0.00187637;
            }
         }
         else
         {
            return 0.00264872;
         }
      }
   }
   else
   {
      if(f[7] <= 2.14023067)
      {
         if(f[7] <= 1.02781443)
         {
            if(f[10] <= 0.98492147)
            {
               return -0.00001095;
            }
            else
            {
               return -0.00487459;
            }
         }
         else
         {
            if(f[13] <= -0.05926684)
            {
               return -0.00164179;
            }
            else
            {
               return 0.00629660;
            }
         }
      }
      else
      {
         if(f[9] <= 44.89271797)
         {
            if(f[15] <= 0.29596216)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01637851;
            }
         }
         else
         {
            return 0.00599539;
         }
      }
   }
}

double AQ_Tree_35(const double &f[])
{
   if(f[24] <= 0.82157323)
   {
      if(f[32] <= -0.13422167)
      {
         if(f[37] <= -0.26932403)
         {
            return 0.00570778;
         }
         else
         {
            if(f[37] <= 0.05451126)
            {
               return -0.00608127;
            }
            else
            {
               return 0.00218526;
            }
         }
      }
      else
      {
         if(f[18] <= 0.27453776)
         {
            if(f[12] <= 40.03281267)
            {
               return -0.00560292;
            }
            else
            {
               return 0.00218848;
            }
         }
         else
         {
            return 0.00372173;
         }
      }
   }
   else
   {
      if(f[32] <= 0.83138863)
      {
         if(f[32] <= 0.72947329)
         {
            return 0.00009283;
         }
         else
         {
            if(f[29] <= 0.89864746)
            {
               return 0.00236856;
            }
            else
            {
               return -0.01442785;
            }
         }
      }
      else
      {
         if(f[28] <= 1.86526660)
         {
            return -0.00344774;
         }
         else
         {
            if(f[10] <= 2.06721518)
            {
               return 0.00434197;
            }
            else
            {
               return -0.00602580;
            }
         }
      }
   }
}

double AQ_Tree_36(const double &f[])
{
   if(f[26] <= 1.00111806)
   {
      if(f[31] <= 0.26355141)
      {
         if(f[7] <= 0.97388978)
         {
            if(f[7] <= -0.23720363)
            {
               return 0.00135606;
            }
            else
            {
               return -0.00233900;
            }
         }
         else
         {
            if(f[30] <= 0.65095266)
            {
               return 0.00840409;
            }
            else
            {
               return -0.00208975;
            }
         }
      }
      else
      {
         if(f[13] <= -1.71210744)
         {
            if(f[10] <= -0.27181935)
            {
               return 0.01200748;
            }
            else
            {
               return -0.00557356;
            }
         }
         else
         {
            if(f[7] <= 2.20508582)
            {
               return -0.00174247;
            }
            else
            {
               return -0.01228104;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 55.50570857)
      {
         if(f[23] <= 1.21484384)
         {
            if(f[10] <= -0.10028054)
            {
               return 0.00058173;
            }
            else
            {
               return 0.00607761;
            }
         }
         else
         {
            return -0.00304476;
         }
      }
      else
      {
         return -0.01341076;
      }
   }
}

double AQ_Tree_37(const double &f[])
{
   if(f[34] <= 3.60290252)
   {
      if(f[13] <= 2.19131746)
      {
         if(f[7] <= 2.14023067)
         {
            if(f[12] <= 21.79987856)
            {
               return -0.00181643;
            }
            else
            {
               return 0.00075433;
            }
         }
         else
         {
            if(f[10] <= 1.85258284)
            {
               return -0.01304472;
            }
            else
            {
               return 0.00087827;
            }
         }
      }
      else
      {
         return 0.01948345;
      }
   }
   else
   {
      if(f[37] <= 0.58244304)
      {
         if(f[13] <= -0.45227088)
         {
            if(f[37] <= 0.00000000)
            {
               return -0.00412693;
            }
            else
            {
               return 0.00920676;
            }
         }
         else
         {
            if(f[25] <= 0.98823529)
            {
               return 0.00764026;
            }
            else
            {
               return -0.00506158;
            }
         }
      }
      else
      {
         if(f[16] <= -0.63987119)
         {
            if(f[10] <= -0.97541106)
            {
               return 0.00328832;
            }
            else
            {
               return -0.00689060;
            }
         }
         else
         {
            return 0.00522822;
         }
      }
   }
}

double AQ_Tree_38(const double &f[])
{
   if(f[13] <= 0.38285103)
   {
      if(f[13] <= -1.65473915)
      {
         if(f[37] <= -0.08715574)
         {
            return -0.00133017;
         }
         else
         {
            return 0.00810135;
         }
      }
      else
      {
         if(f[21] <= 0.21021911)
         {
            if(f[16] <= 7.51429181)
            {
               return -0.00198366;
            }
            else
            {
               return -0.01261303;
            }
         }
         else
         {
            if(f[28] <= 2.70236926)
            {
               return -0.00120329;
            }
            else
            {
               return 0.00663376;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 17.55185409)
      {
         if(f[32] <= -0.15089656)
         {
            return 0.01132474;
         }
         else
         {
            if(f[32] <= 0.83138863)
            {
               return -0.00259277;
            }
            else
            {
               return 0.00733507;
            }
         }
      }
      else
      {
         if(f[31] <= -0.85204114)
         {
            return 0.00872516;
         }
         else
         {
            if(f[23] <= 0.66453365)
            {
               return 0.01966571;
            }
            else
            {
               return -0.00046659;
            }
         }
      }
   }
}

double AQ_Tree_39(const double &f[])
{
   if(f[19] <= 0.38661643)
   {
      if(f[19] <= 0.29599442)
      {
         if(f[7] <= -2.70573866)
         {
            if(f[10] <= -1.25142773)
            {
               return 0.00144431;
            }
            else
            {
               return 0.02424704;
            }
         }
         else
         {
            if(f[31] <= 1.27119749)
            {
               return -0.00057952;
            }
            else
            {
               return 0.00281326;
            }
         }
      }
      else
      {
         if(f[38] <= -0.75894213)
         {
            if(f[22] <= 0.44578313)
            {
               return 0.00800836;
            }
            else
            {
               return -0.00881357;
            }
         }
         else
         {
            if(f[20] <= 16.83304844)
            {
               return 0.00529757;
            }
            else
            {
               return -0.00851977;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.00000000)
      {
         if(f[24] <= 1.74763196)
         {
            return 0.01300884;
         }
         else
         {
            return -0.00333216;
         }
      }
      else
      {
         if(f[24] <= 0.72415373)
         {
            return -0.01455992;
         }
         else
         {
            return 0.00023124;
         }
      }
   }
}

double AQ_Tree_40(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[30] <= 0.40318411)
         {
            if(f[36] <= 0.09732157)
            {
               return 0.00062195;
            }
            else
            {
               return 0.01143766;
            }
         }
         else
         {
            if(f[36] <= 0.03171839)
            {
               return 0.00091177;
            }
            else
            {
               return -0.00523728;
            }
         }
      }
      else
      {
         if(f[10] <= 0.96178985)
         {
            if(f[12] <= 34.88740461)
            {
               return 0.00093992;
            }
            else
            {
               return 0.00690119;
            }
         }
         else
         {
            if(f[23] <= 0.97829634)
            {
               return -0.00643466;
            }
            else
            {
               return 0.00292230;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 1.20587731)
      {
         if(f[6] <= 12.34928963)
         {
            return -0.01368241;
         }
         else
         {
            if(f[6] <= 38.07831348)
            {
               return 0.00873358;
            }
            else
            {
               return -0.00344633;
            }
         }
      }
      else
      {
         return -0.00835554;
      }
   }
}

double AQ_Tree_41(const double &f[])
{
   if(f[13] <= 1.22965803)
   {
      if(f[37] <= 0.07627944)
      {
         if(f[18] <= -0.06762650)
         {
            if(f[7] <= 0.27653395)
            {
               return 0.00413806;
            }
            else
            {
               return -0.00224944;
            }
         }
         else
         {
            if(f[12] <= 10.62313063)
            {
               return 0.00578966;
            }
            else
            {
               return -0.00342245;
            }
         }
      }
      else
      {
         if(f[13] <= -0.78281491)
         {
            if(f[12] <= 33.93526367)
            {
               return 0.00083998;
            }
            else
            {
               return 0.00880873;
            }
         }
         else
         {
            if(f[13] <= -0.60584662)
            {
               return -0.00837036;
            }
            else
            {
               return 0.00047815;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 0.77636624)
      {
         if(f[7] <= 0.32706307)
         {
            return 0.00393552;
         }
         else
         {
            return -0.00636252;
         }
      }
      else
      {
         if(f[6] <= 38.36711949)
         {
            return 0.01120475;
         }
         else
         {
            return -0.00213100;
         }
      }
   }
}

double AQ_Tree_42(const double &f[])
{
   if(f[36] <= 0.01882683)
   {
      if(f[18] <= -0.07180251)
      {
         return -0.00139888;
      }
      else
      {
         if(f[33] <= 0.81339670)
         {
            return 0.00894263;
         }
         else
         {
            if(f[16] <= -7.68371081)
            {
               return 0.01436472;
            }
            else
            {
               return 0.00089977;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.38285103)
      {
         if(f[12] <= 48.63393147)
         {
            if(f[12] <= 11.65250348)
            {
               return 0.00182816;
            }
            else
            {
               return -0.00265329;
            }
         }
         else
         {
            if(f[8] <= -0.00000000)
            {
               return 0.01944870;
            }
            else
            {
               return -0.00771589;
            }
         }
      }
      else
      {
         if(f[16] <= -7.68371081)
         {
            if(f[38] <= -0.39271506)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02274125;
            }
         }
         else
         {
            if(f[16] <= -3.11049579)
            {
               return -0.00661464;
            }
            else
            {
               return 0.00183191;
            }
         }
      }
   }
}

double AQ_Tree_43(const double &f[])
{
   if(f[12] <= 21.79987856)
   {
      if(f[12] <= 11.15170990)
      {
         return 0.00321546;
      }
      else
      {
         if(f[18] <= -0.01570176)
         {
            if(f[20] <= 16.74741017)
            {
               return 0.00712777;
            }
            else
            {
               return -0.00033075;
            }
         }
         else
         {
            if(f[9] <= 19.97278156)
            {
               return -0.00133911;
            }
            else
            {
               return -0.00710637;
            }
         }
      }
   }
   else
   {
      if(f[28] <= 1.86526660)
      {
         if(f[12] <= 29.35953571)
         {
            if(f[12] <= 24.44292136)
            {
               return -0.00476578;
            }
            else
            {
               return 0.00721881;
            }
         }
         else
         {
            return -0.00584157;
         }
      }
      else
      {
         if(f[11] <= 0.00000000)
         {
            if(f[37] <= 0.07627944)
            {
               return -0.00224415;
            }
            else
            {
               return 0.00313842;
            }
         }
         else
         {
            if(f[12] <= 23.16461169)
            {
               return 0.01085042;
            }
            else
            {
               return 0.00234773;
            }
         }
      }
   }
}

double AQ_Tree_44(const double &f[])
{
   if(f[7] <= -0.05390597)
   {
      if(f[7] <= -0.92943836)
      {
         if(f[9] <= 25.45027746)
         {
            if(f[9] <= 24.22717058)
            {
               return 0.00059898;
            }
            else
            {
               return 0.01267354;
            }
         }
         else
         {
            if(f[28] <= 2.57950366)
            {
               return -0.00622300;
            }
            else
            {
               return 0.00092675;
            }
         }
      }
      else
      {
         if(f[13] <= -1.80722508)
         {
            return 0.01513049;
         }
         else
         {
            return 0.00218461;
         }
      }
   }
   else
   {
      if(f[7] <= 1.02781443)
      {
         if(f[15] <= 3.42337229)
         {
            return -0.00355700;
         }
         else
         {
            if(f[38] <= 0.00000000)
            {
               return 0.01132029;
            }
            else
            {
               return -0.00665738;
            }
         }
      }
      else
      {
         if(f[7] <= 1.35427725)
         {
            return 0.00675932;
         }
         else
         {
            if(f[13] <= -0.05599290)
            {
               return -0.00678109;
            }
            else
            {
               return 0.00183057;
            }
         }
      }
   }
}

double AQ_Tree_45(const double &f[])
{
   if(f[31] <= -0.67793237)
   {
      if(f[19] <= -0.40656300)
      {
         return -0.00363180;
      }
      else
      {
         if(f[33] <= 0.68100104)
         {
            return 0.00000000;
         }
         else
         {
            if(f[37] <= 0.87137608)
            {
               return 0.00886270;
            }
            else
            {
               return -0.00169333;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.94331138)
      {
         if(f[7] <= -2.37884071)
         {
            if(f[19] <= 0.17499839)
            {
               return 0.01386521;
            }
            else
            {
               return -0.01410296;
            }
         }
         else
         {
            if(f[37] <= -0.04361939)
            {
               return -0.00150292;
            }
            else
            {
               return 0.00084088;
            }
         }
      }
      else
      {
         if(f[14] <= 0.48271158)
         {
            if(f[19] <= -0.24230759)
            {
               return 0.01309694;
            }
            else
            {
               return -0.00139019;
            }
         }
         else
         {
            if(f[36] <= 0.02898476)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01323027;
            }
         }
      }
   }
}

double AQ_Tree_46(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[16] <= 7.80828422)
      {
         if(f[21] <= 0.07872388)
         {
            if(f[6] <= 60.68036220)
            {
               return -0.00266421;
            }
            else
            {
               return 0.01890370;
            }
         }
         else
         {
            if(f[9] <= 32.29028665)
            {
               return 0.00323310;
            }
            else
            {
               return -0.00426338;
            }
         }
      }
      else
      {
         if(f[36] <= 0.13594735)
         {
            return -0.01500781;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[16] <= -9.01475896)
      {
         if(f[9] <= 38.54906963)
         {
            if(f[36] <= 0.03310379)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02493577;
            }
         }
         else
         {
            return -0.00080657;
         }
      }
      else
      {
         if(f[6] <= 60.68036220)
         {
            if(f[16] <= 5.88267986)
            {
               return -0.00001372;
            }
            else
            {
               return 0.00511581;
            }
         }
         else
         {
            return -0.01882026;
         }
      }
   }
}

double AQ_Tree_47(const double &f[])
{
   if(f[38] <= 0.97854064)
   {
      if(f[7] <= -0.05390597)
      {
         if(f[7] <= -0.98293203)
         {
            if(f[12] <= 19.87094257)
            {
               return 0.00350481;
            }
            else
            {
               return -0.00296662;
            }
         }
         else
         {
            if(f[12] <= 22.12569850)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00484862;
            }
         }
      }
      else
      {
         if(f[12] <= 9.57841674)
         {
            return 0.01190617;
         }
         else
         {
            if(f[10] <= -1.09187349)
            {
               return 0.00449399;
            }
            else
            {
               return -0.00199262;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.13600791)
      {
         if(f[33] <= 1.03555985)
         {
            if(f[23] <= 0.83624096)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01411059;
            }
         }
         else
         {
            if(f[9] <= 40.83903635)
            {
               return 0.00575016;
            }
            else
            {
               return -0.01104576;
            }
         }
      }
      else
      {
         return -0.01472793;
      }
   }
}

double AQ_Tree_48(const double &f[])
{
   if(f[36] <= 0.01899735)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[36] <= 0.00708686)
         {
            return 0.00936081;
         }
         else
         {
            if(f[7] <= -0.51507561)
            {
               return 0.00103605;
            }
            else
            {
               return -0.00685774;
            }
         }
      }
      else
      {
         if(f[6] <= 23.78047192)
         {
            return 0.01173682;
         }
         else
         {
            if(f[34] <= 2.03526173)
            {
               return -0.00044759;
            }
            else
            {
               return 0.01007781;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.45227088)
      {
         if(f[13] <= -0.84646106)
         {
            if(f[37] <= 0.06540313)
            {
               return -0.00412219;
            }
            else
            {
               return 0.00466349;
            }
         }
         else
         {
            return -0.00694495;
         }
      }
      else
      {
         if(f[7] <= 1.02781443)
         {
            if(f[7] <= 0.55689596)
            {
               return 0.00034149;
            }
            else
            {
               return -0.00663883;
            }
         }
         else
         {
            return 0.00376397;
         }
      }
   }
}

double AQ_Tree_49(const double &f[])
{
   if(f[36] <= 0.01709296)
   {
      if(f[17] <= -0.63554371)
      {
         return -0.00785772;
      }
      else
      {
         if(f[21] <= 0.21021911)
         {
            if(f[15] <= -1.45963481)
            {
               return 0.00731338;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[33] <= 1.18592030)
            {
               return 0.01478882;
            }
            else
            {
               return 0.00274686;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.96298784)
      {
         if(f[31] <= 2.98329959)
         {
            if(f[21] <= 0.56178783)
            {
               return -0.00011668;
            }
            else
            {
               return 0.00882029;
            }
         }
         else
         {
            return -0.00898647;
         }
      }
      else
      {
         if(f[15] <= 1.13606293)
         {
            if(f[31] <= 0.07012330)
            {
               return 0.00516402;
            }
            else
            {
               return -0.00399000;
            }
         }
         else
         {
            if(f[36] <= 0.03483885)
            {
               return -0.00091630;
            }
            else
            {
               return -0.01670611;
            }
         }
      }
   }
}

double AQ_Tree_50(const double &f[])
{
   if(f[24] <= 0.78105624)
   {
      if(f[30] <= 0.20180921)
      {
         if(f[7] <= 0.03026276)
         {
            return 0.01106866;
         }
         else
         {
            if(f[25] <= 0.86956522)
            {
               return -0.00704609;
            }
            else
            {
               return 0.00898611;
            }
         }
      }
      else
      {
         if(f[18] <= 0.28386016)
         {
            if(f[18] <= -0.01170214)
            {
               return -0.00013790;
            }
            else
            {
               return -0.00528379;
            }
         }
         else
         {
            if(f[34] <= 1.81291439)
            {
               return 0.01033396;
            }
            else
            {
               return -0.00266569;
            }
         }
      }
   }
   else
   {
      if(f[15] <= -3.94828442)
      {
         return -0.00706800;
      }
      else
      {
         if(f[7] <= 2.28156961)
         {
            if(f[34] <= 2.53578808)
            {
               return 0.00054821;
            }
            else
            {
               return 0.00342789;
            }
         }
         else
         {
            if(f[20] <= 26.93692872)
            {
               return -0.01234976;
            }
            else
            {
               return 0.00132925;
            }
         }
      }
   }
}

double AQ_Tree_51(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= 0.41638475)
         {
            if(f[13] <= 0.05448328)
            {
               return -0.00063667;
            }
            else
            {
               return 0.00235548;
            }
         }
         else
         {
            if(f[6] <= 33.98252651)
            {
               return -0.00465347;
            }
            else
            {
               return 0.00515428;
            }
         }
      }
      else
      {
         if(f[10] <= -0.99609450)
         {
            return 0.01919728;
         }
         else
         {
            if(f[13] <= -0.11428331)
            {
               return -0.00258970;
            }
            else
            {
               return 0.00509751;
            }
         }
      }
   }
   else
   {
      if(f[17] <= 0.16913519)
      {
         if(f[37] <= 0.01090744)
         {
            if(f[37] <= -0.60876143)
            {
               return -0.00489025;
            }
            else
            {
               return 0.01661336;
            }
         }
         else
         {
            return -0.00786918;
         }
      }
      else
      {
         if(f[20] <= 45.44043523)
         {
            return -0.01796145;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_Tree_52(const double &f[])
{
   if(f[13] <= 0.30752835)
   {
      if(f[13] <= 0.20570843)
      {
         if(f[12] <= 12.87753681)
         {
            if(f[16] <= -0.27104509)
            {
               return 0.00881042;
            }
            else
            {
               return -0.00037603;
            }
         }
         else
         {
            if(f[24] <= 1.59050306)
            {
               return -0.00218936;
            }
            else
            {
               return 0.00368167;
            }
         }
      }
      else
      {
         if(f[23] <= 0.76457637)
         {
            return 0.01355424;
         }
         else
         {
            if(f[36] <= 0.02925504)
            {
               return 0.00129881;
            }
            else
            {
               return -0.01406653;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 0.77923535)
      {
         if(f[12] <= 12.00322942)
         {
            if(f[9] <= 10.59288057)
            {
               return 0.00257462;
            }
            else
            {
               return -0.01762670;
            }
         }
         else
         {
            return -0.00022680;
         }
      }
      else
      {
         if(f[23] <= 1.30918433)
         {
            return 0.00299667;
         }
         else
         {
            return -0.00663204;
         }
      }
   }
}

double AQ_Tree_53(const double &f[])
{
   if(f[13] <= 1.16663775)
   {
      if(f[34] <= 2.53578808)
      {
         if(f[7] <= 0.37427134)
         {
            return -0.00015970;
         }
         else
         {
            return -0.00377257;
         }
      }
      else
      {
         if(f[13] <= -0.10180113)
         {
            if(f[7] <= -1.39159343)
            {
               return -0.00721096;
            }
            else
            {
               return 0.00092479;
            }
         }
         else
         {
            if(f[13] <= 0.78932483)
            {
               return 0.00690007;
            }
            else
            {
               return -0.00209912;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[23] <= 0.83624096)
         {
            if(f[14] <= 1.19810217)
            {
               return 0.02564446;
            }
            else
            {
               return -0.00550351;
            }
         }
         else
         {
            return 0.00373310;
         }
      }
      else
      {
         if(f[18] <= -0.15982792)
         {
            if(f[6] <= 25.73824783)
            {
               return -0.01686459;
            }
            else
            {
               return 0.00167564;
            }
         }
         else
         {
            return 0.00175638;
         }
      }
   }
}

double AQ_Tree_54(const double &f[])
{
   if(f[26] <= 0.98417367)
   {
      if(f[36] <= 0.01865758)
      {
         if(f[19] <= 0.01853098)
         {
            if(f[12] <= 37.89944450)
            {
               return -0.00377923;
            }
            else
            {
               return 0.01327022;
            }
         }
         else
         {
            if(f[33] <= 2.41955020)
            {
               return 0.00891448;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[18] <= -0.30822682)
         {
            if(f[37] <= 0.82531083)
            {
               return 0.00607752;
            }
            else
            {
               return -0.00592759;
            }
         }
         else
         {
            if(f[16] <= -6.96448500)
            {
               return 0.00335143;
            }
            else
            {
               return -0.00198419;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.61734245)
      {
         if(f[26] <= 1.57220537)
         {
            return 0.00175598;
         }
         else
         {
            return -0.00464954;
         }
      }
      else
      {
         if(f[18] <= -0.03180745)
         {
            return 0.00000000;
         }
         else
         {
            return 0.00931678;
         }
      }
   }
}

double AQ_Tree_55(const double &f[])
{
   if(f[13] <= 1.45371158)
   {
      if(f[23] <= 1.13326312)
      {
         if(f[7] <= -0.05390597)
         {
            if(f[36] <= 0.07494385)
            {
               return 0.00241918;
            }
            else
            {
               return -0.00299833;
            }
         }
         else
         {
            if(f[31] <= 1.25794547)
            {
               return -0.00314949;
            }
            else
            {
               return 0.00223636;
            }
         }
      }
      else
      {
         return 0.00201223;
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         if(f[16] <= 0.12791081)
         {
            if(f[7] <= -0.51507561)
            {
               return -0.01763814;
            }
            else
            {
               return 0.00857303;
            }
         }
         else
         {
            return -0.01760875;
         }
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[23] <= 0.85923241)
            {
               return 0.02439213;
            }
            else
            {
               return 0.00798166;
            }
         }
         else
         {
            if(f[20] <= 14.46089457)
            {
               return 0.01768389;
            }
            else
            {
               return -0.00041063;
            }
         }
      }
   }
}

double AQ_Tree_56(const double &f[])
{
   if(f[7] <= 2.28156961)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= -0.05390597)
         {
            if(f[33] <= 1.33515029)
            {
               return 0.00247815;
            }
            else
            {
               return -0.00074380;
            }
         }
         else
         {
            if(f[24] <= 0.52531805)
            {
               return -0.00844624;
            }
            else
            {
               return -0.00123161;
            }
         }
      }
      else
      {
         if(f[12] <= 21.86562774)
         {
            if(f[7] <= 1.32769285)
            {
               return 0.00588756;
            }
            else
            {
               return -0.00485480;
            }
         }
         else
         {
            if(f[9] <= 37.14246697)
            {
               return 0.00380060;
            }
            else
            {
               return 0.01272585;
            }
         }
      }
   }
   else
   {
      if(f[29] <= 0.92608201)
      {
         if(f[20] <= 22.72125973)
         {
            if(f[24] <= 0.96548321)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01479995;
            }
         }
         else
         {
            return 0.00679574;
         }
      }
      else
      {
         return -0.01529032;
      }
   }
}

double AQ_Tree_57(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[16] <= 9.40209695)
      {
         if(f[15] <= 3.47301081)
         {
            if(f[21] <= 0.33984004)
            {
               return 0.00013798;
            }
            else
            {
               return -0.00638377;
            }
         }
         else
         {
            if(f[9] <= 19.50550772)
            {
               return -0.00376365;
            }
            else
            {
               return 0.00928123;
            }
         }
      }
      else
      {
         if(f[20] <= 26.07749392)
         {
            return -0.01537186;
         }
         else
         {
            if(f[21] <= 0.31961141)
            {
               return 0.00739384;
            }
            else
            {
               return -0.00785685;
            }
         }
      }
   }
   else
   {
      if(f[33] <= 0.06610468)
      {
         return -0.01125158;
      }
      else
      {
         if(f[9] <= 48.85309390)
         {
            if(f[27] <= 0.02500000)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00505801;
            }
         }
         else
         {
            if(f[23] <= 1.02902488)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01672672;
            }
         }
      }
   }
}

double AQ_Tree_58(const double &f[])
{
   if(f[31] <= -0.81916801)
   {
      if(f[13] <= -1.23935395)
      {
         if(f[16] <= -6.28024227)
         {
            return -0.01558259;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[19] <= -0.34229300)
         {
            if(f[7] <= 0.85466273)
            {
               return -0.00147372;
            }
            else
            {
               return 0.01389749;
            }
         }
         else
         {
            if(f[23] <= 0.94497198)
            {
               return 0.00154008;
            }
            else
            {
               return 0.01063677;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.28156961)
      {
         if(f[7] <= 1.02781443)
         {
            if(f[6] <= 63.20385272)
            {
               return -0.00085201;
            }
            else
            {
               return 0.02222951;
            }
         }
         else
         {
            if(f[7] <= 1.32769285)
            {
               return 0.00755626;
            }
            else
            {
               return 0.00058463;
            }
         }
      }
      else
      {
         if(f[29] <= 0.92608201)
         {
            return -0.00140064;
         }
         else
         {
            return -0.01592738;
         }
      }
   }
}

double AQ_Tree_59(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[16] <= 7.80828422)
      {
         if(f[22] <= 0.16201117)
         {
            return -0.00322403;
         }
         else
         {
            if(f[6] <= 14.75083833)
            {
               return -0.00643287;
            }
            else
            {
               return 0.00179708;
            }
         }
      }
      else
      {
         return -0.01145705;
      }
   }
   else
   {
      if(f[13] <= -0.01690520)
      {
         if(f[13] <= -0.04833708)
         {
            if(f[37] <= -0.87137608)
            {
               return -0.01289348;
            }
            else
            {
               return 0.00511329;
            }
         }
         else
         {
            if(f[12] <= 18.25317841)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02375793;
            }
         }
      }
      else
      {
         if(f[22] <= 0.18791682)
         {
            if(f[23] <= 0.77199785)
            {
               return 0.01225337;
            }
            else
            {
               return 0.00145988;
            }
         }
         else
         {
            if(f[12] <= 10.10108729)
            {
               return 0.00955856;
            }
            else
            {
               return -0.00134974;
            }
         }
      }
   }
}

double AQ_Tree_60(const double &f[])
{
   if(f[13] <= 1.40971230)
   {
      if(f[7] <= 2.37546834)
      {
         if(f[15] <= 3.98021391)
         {
            if(f[12] <= 11.15170990)
            {
               return 0.00261024;
            }
            else
            {
               return -0.00103140;
            }
         }
         else
         {
            return 0.00547300;
         }
      }
      else
      {
         if(f[21] <= 0.06530804)
         {
            return 0.00032149;
         }
         else
         {
            if(f[9] <= 43.69826180)
            {
               return -0.02297804;
            }
            else
            {
               return 0.00233808;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         if(f[22] <= 0.11450382)
         {
            return 0.00464747;
         }
         else
         {
            return -0.01146209;
         }
      }
      else
      {
         if(f[10] <= 1.75816899)
         {
            if(f[18] <= -0.01954421)
            {
               return 0.00117394;
            }
            else
            {
               return 0.01061932;
            }
         }
         else
         {
            if(f[36] <= 0.01850096)
            {
               return 0.00809197;
            }
            else
            {
               return -0.00908645;
            }
         }
      }
   }
}

double AQ_Tree_61(const double &f[])
{
   if(f[7] <= -0.05390597)
   {
      if(f[36] <= 0.03989475)
      {
         if(f[33] <= 2.59837436)
         {
            if(f[20] <= 42.55568291)
            {
               return 0.00339846;
            }
            else
            {
               return 0.01452744;
            }
         }
         else
         {
            return -0.00295553;
         }
      }
      else
      {
         if(f[9] <= 22.08852101)
         {
            if(f[16] <= -0.04684408)
            {
               return 0.00595881;
            }
            else
            {
               return -0.00210720;
            }
         }
         else
         {
            if(f[16] <= -6.96448500)
            {
               return 0.00306946;
            }
            else
            {
               return -0.00560405;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 1.02781443)
      {
         return -0.00231442;
      }
      else
      {
         if(f[7] <= 1.35427725)
         {
            if(f[38] <= 0.71473537)
            {
               return 0.00812672;
            }
            else
            {
               return -0.00274186;
            }
         }
         else
         {
            if(f[20] <= 19.58306787)
            {
               return -0.00679727;
            }
            else
            {
               return 0.00149284;
            }
         }
      }
   }
}

double AQ_Tree_62(const double &f[])
{
   if(f[36] <= 0.01709296)
   {
      if(f[22] <= 0.44205108)
      {
         if(f[15] <= 0.73807189)
         {
            if(f[7] <= 0.01119201)
            {
               return 0.00531621;
            }
            else
            {
               return -0.00360358;
            }
         }
         else
         {
            if(f[33] <= 1.21015771)
            {
               return 0.01467830;
            }
            else
            {
               return 0.00264180;
            }
         }
      }
      else
      {
         return -0.00322819;
      }
   }
   else
   {
      if(f[12] <= 10.10108729)
      {
         if(f[13] <= -0.50590383)
         {
            return -0.01425930;
         }
         else
         {
            if(f[25] <= 0.96124031)
            {
               return 0.00524593;
            }
            else
            {
               return 0.02341342;
            }
         }
      }
      else
      {
         if(f[12] <= 21.79987856)
         {
            if(f[33] <= 1.85534346)
            {
               return 0.00008979;
            }
            else
            {
               return -0.00477434;
            }
         }
         else
         {
            if(f[13] <= -0.09667373)
            {
               return -0.00121453;
            }
            else
            {
               return 0.00178889;
            }
         }
      }
   }
}

double AQ_Tree_63(const double &f[])
{
   if(f[36] <= 0.00708686)
   {
      if(f[10] <= -0.19763096)
      {
         if(f[24] <= 1.18688932)
         {
            return 0.02040527;
         }
         else
         {
            return 0.00113183;
         }
      }
      else
      {
         if(f[24] <= 1.19200275)
         {
            return -0.00684229;
         }
         else
         {
            return 0.01503998;
         }
      }
   }
   else
   {
      if(f[19] <= 0.39247719)
      {
         if(f[30] <= 0.69630531)
         {
            if(f[15] <= -0.26436236)
            {
               return -0.00055969;
            }
            else
            {
               return 0.00261475;
            }
         }
         else
         {
            if(f[10] <= 0.98492147)
            {
               return -0.00080099;
            }
            else
            {
               return -0.00569660;
            }
         }
      }
      else
      {
         if(f[24] <= 0.64276994)
         {
            if(f[37] <= 0.06540313)
            {
               return -0.01870768;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[30] <= 1.01108735)
            {
               return 0.01003076;
            }
            else
            {
               return 0.00033348;
            }
         }
      }
   }
}

double AQ_Tree_64(const double &f[])
{
   if(f[13] <= 1.16663775)
   {
      if(f[24] <= 2.16293831)
      {
         if(f[18] <= -0.10290912)
         {
            if(f[23] <= 1.02902488)
            {
               return -0.00102299;
            }
            else
            {
               return 0.00457486;
            }
         }
         else
         {
            if(f[12] <= 11.39908445)
            {
               return 0.00359946;
            }
            else
            {
               return -0.00198389;
            }
         }
      }
      else
      {
         return 0.00477140;
      }
   }
   else
   {
      if(f[10] <= 2.06721518)
      {
         if(f[9] <= 17.53486437)
         {
            return -0.00253499;
         }
         else
         {
            if(f[6] <= 38.07831348)
            {
               return 0.00771706;
            }
            else
            {
               return -0.00340255;
            }
         }
      }
      else
      {
         if(f[10] <= 2.22906571)
         {
            if(f[23] <= 1.09467340)
            {
               return -0.02679627;
            }
            else
            {
               return 0.00529690;
            }
         }
         else
         {
            if(f[21] <= 0.02067876)
            {
               return 0.01347601;
            }
            else
            {
               return -0.00558486;
            }
         }
      }
   }
}

double AQ_Tree_65(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[23] <= 1.13326312)
      {
         if(f[13] <= 1.43851228)
         {
            if(f[31] <= 0.18693456)
            {
               return 0.00029378;
            }
            else
            {
               return -0.00229926;
            }
         }
         else
         {
            if(f[37] <= -0.00000000)
            {
               return 0.00845130;
            }
            else
            {
               return -0.00116151;
            }
         }
      }
      else
      {
         if(f[13] <= 1.08925144)
         {
            if(f[7] <= 0.00000000)
            {
               return 0.00044236;
            }
            else
            {
               return 0.00645158;
            }
         }
         else
         {
            if(f[6] <= 23.56969719)
            {
               return -0.01137894;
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
      if(f[0] <= 0.84950000)
      {
         if(f[28] <= 1.86526660)
         {
            return -0.00191367;
         }
         else
         {
            if(f[18] <= -0.19966330)
            {
               return -0.00258599;
            }
            else
            {
               return 0.00586723;
            }
         }
      }
      else
      {
         return -0.00521658;
      }
   }
}

double AQ_Tree_66(const double &f[])
{
   if(f[12] <= 21.86562774)
   {
      if(f[33] <= 1.62101299)
      {
         if(f[12] <= 21.00414185)
         {
            return 0.00160280;
         }
         else
         {
            if(f[34] <= 0.75387566)
            {
               return -0.01555767;
            }
            else
            {
               return -0.00057108;
            }
         }
      }
      else
      {
         if(f[6] <= 41.17392823)
         {
            return -0.00517569;
         }
         else
         {
            if(f[10] <= -0.28603706)
            {
               return 0.01385136;
            }
            else
            {
               return -0.00260672;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 28.80456299)
      {
         if(f[10] <= 0.37412085)
         {
            if(f[37] <= 0.26932403)
            {
               return -0.00318843;
            }
            else
            {
               return 0.00475673;
            }
         }
         else
         {
            return 0.00652496;
         }
      }
      else
      {
         if(f[10] <= 0.25214853)
         {
            if(f[25] <= 0.92724822)
            {
               return 0.00322803;
            }
            else
            {
               return -0.00347836;
            }
         }
         else
         {
            return -0.00288015;
         }
      }
   }
}

double AQ_Tree_67(const double &f[])
{
   if(f[38] <= 0.99845357)
   {
      if(f[21] <= -0.15766986)
      {
         if(f[37] <= -0.79335334)
         {
            if(f[30] <= 0.41569473)
            {
               return 0.00596710;
            }
            else
            {
               return -0.00433476;
            }
         }
         else
         {
            if(f[9] <= 40.29879441)
            {
               return -0.00409273;
            }
            else
            {
               return 0.00389406;
            }
         }
      }
      else
      {
         if(f[37] <= -0.24825247)
         {
            if(f[6] <= 14.51776995)
            {
               return -0.00701128;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[18] <= 0.15086713)
            {
               return 0.00054624;
            }
            else
            {
               return 0.00422688;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 16.66436222)
      {
         return -0.01775511;
      }
      else
      {
         if(f[33] <= 1.47215987)
         {
            if(f[6] <= 22.25165124)
            {
               return 0.00055851;
            }
            else
            {
               return -0.01475189;
            }
         }
         else
         {
            return 0.00281079;
         }
      }
   }
}

double AQ_Tree_68(const double &f[])
{
   if(f[10] <= -2.25349377)
   {
      if(f[21] <= -0.06398105)
      {
         return 0.00192775;
      }
      else
      {
         if(f[38] <= -0.77296446)
         {
            return 0.00008572;
         }
         else
         {
            if(f[38] <= 0.91080963)
            {
               return -0.01983568;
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
      if(f[21] <= -0.15766986)
      {
         if(f[37] <= -0.31107263)
         {
            if(f[33] <= 3.43544357)
            {
               return 0.00402351;
            }
            else
            {
               return -0.00654671;
            }
         }
         else
         {
            if(f[10] <= -1.02806911)
            {
               return 0.00284418;
            }
            else
            {
               return -0.00577148;
            }
         }
      }
      else
      {
         if(f[32] <= -0.23739843)
         {
            if(f[25] <= 0.98992317)
            {
               return 0.00276022;
            }
            else
            {
               return 0.01484277;
            }
         }
         else
         {
            if(f[38] <= 0.78661891)
            {
               return 0.00119598;
            }
            else
            {
               return -0.00296888;
            }
         }
      }
   }
}

double AQ_Tree_69(const double &f[])
{
   if(f[12] <= 11.15170990)
   {
      if(f[36] <= 0.02710940)
      {
         if(f[20] <= 19.91838741)
         {
            return 0.00681910;
         }
         else
         {
            return -0.00902193;
         }
      }
      else
      {
         if(f[16] <= -0.27104509)
         {
            if(f[20] <= 40.73520576)
            {
               return 0.01319535;
            }
            else
            {
               return -0.00576420;
            }
         }
         else
         {
            if(f[38] <= -0.10886687)
            {
               return 0.00902537;
            }
            else
            {
               return -0.00738303;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 21.79987856)
      {
         if(f[32] <= -0.21931333)
         {
            return 0.00171831;
         }
         else
         {
            if(f[38] <= -0.68355163)
            {
               return 0.00148003;
            }
            else
            {
               return -0.00584184;
            }
         }
      }
      else
      {
         if(f[16] <= -2.50839431)
         {
            if(f[38] <= -0.33172980)
            {
               return -0.00738968;
            }
            else
            {
               return 0.00134111;
            }
         }
         else
         {
            return 0.00125286;
         }
      }
   }
}

double AQ_Tree_70(const double &f[])
{
   if(f[36] <= 0.01899735)
   {
      if(f[15] <= -0.52353677)
      {
         if(f[36] <= 0.01850096)
         {
            if(f[20] <= 42.55568291)
            {
               return -0.00542833;
            }
            else
            {
               return 0.00625475;
            }
         }
         else
         {
            if(f[13] <= -0.34698087)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02282676;
            }
         }
      }
      else
      {
         if(f[29] <= 2.18098555)
         {
            if(f[20] <= 13.91584895)
            {
               return 0.01492026;
            }
            else
            {
               return 0.00443548;
            }
         }
         else
         {
            return -0.00323420;
         }
      }
   }
   else
   {
      if(f[24] <= 0.10775359)
      {
         return -0.01303148;
      }
      else
      {
         if(f[12] <= 10.10108729)
         {
            if(f[13] <= -0.50590383)
            {
               return -0.01589791;
            }
            else
            {
               return 0.00799915;
            }
         }
         else
         {
            if(f[18] <= -0.06762650)
            {
               return 0.00101571;
            }
            else
            {
               return -0.00126344;
            }
         }
      }
   }
}

double AQ_Tree_71(const double &f[])
{
   if(f[36] <= 0.01709296)
   {
      if(f[21] <= -0.09939378)
      {
         if(f[20] <= 39.96114948)
         {
            if(f[12] <= 38.98257459)
            {
               return -0.00681407;
            }
            else
            {
               return 0.00805519;
            }
         }
         else
         {
            if(f[22] <= 0.30196078)
            {
               return 0.01309711;
            }
            else
            {
               return -0.00411121;
            }
         }
      }
      else
      {
         if(f[33] <= 2.28716846)
         {
            return 0.00815245;
         }
         else
         {
            return -0.00112486;
         }
      }
   }
   else
   {
      if(f[12] <= 11.15170990)
      {
         if(f[15] <= -2.28061249)
         {
            return -0.00662997;
         }
         else
         {
            if(f[16] <= -0.27104509)
            {
               return 0.01115164;
            }
            else
            {
               return 0.00060570;
            }
         }
      }
      else
      {
         if(f[38] <= 0.94331138)
         {
            return -0.00046497;
         }
         else
         {
            if(f[19] <= -0.24230759)
            {
               return 0.01070146;
            }
            else
            {
               return -0.00607197;
            }
         }
      }
   }
}

double AQ_Tree_72(const double &f[])
{
   if(f[7] <= 2.28156961)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[6] <= 63.20385272)
         {
            if(f[15] <= 3.88524641)
            {
               return -0.00049710;
            }
            else
            {
               return 0.00659597;
            }
         }
         else
         {
            return 0.02093941;
         }
      }
      else
      {
         if(f[10] <= -1.09187349)
         {
            return 0.02192902;
         }
         else
         {
            if(f[9] <= 37.14246697)
            {
               return 0.00025508;
            }
            else
            {
               return 0.00794867;
            }
         }
      }
   }
   else
   {
      if(f[14] <= 0.51856697)
      {
         if(f[20] <= 22.72125973)
         {
            if(f[10] <= 1.82754821)
            {
               return -0.01351773;
            }
            else
            {
               return 0.00184302;
            }
         }
         else
         {
            return 0.01397512;
         }
      }
      else
      {
         if(f[21] <= 0.38993057)
         {
            if(f[37] <= 0.43245348)
            {
               return -0.02073481;
            }
            else
            {
               return -0.00251445;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_Tree_73(const double &f[])
{
   if(f[19] <= 0.39247719)
   {
      if(f[32] <= -0.23739843)
      {
         if(f[38] <= 0.18436925)
         {
            return -0.00001046;
         }
         else
         {
            if(f[27] <= 0.44444444)
            {
               return 0.00588999;
            }
            else
            {
               return -0.00053073;
            }
         }
      }
      else
      {
         if(f[13] <= -1.76116260)
         {
            if(f[8] <= -0.00000000)
            {
               return 0.01193963;
            }
            else
            {
               return -0.00593548;
            }
         }
         else
         {
            if(f[26] <= 1.02976354)
            {
               return -0.00165578;
            }
            else
            {
               return 0.00196870;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.00000000)
      {
         if(f[24] <= 2.21041287)
         {
            if(f[32] <= 1.73738380)
            {
               return 0.02077330;
            }
            else
            {
               return 0.00633144;
            }
         }
         else
         {
            return -0.00975439;
         }
      }
      else
      {
         if(f[26] <= 0.52560803)
         {
            return -0.00979013;
         }
         else
         {
            return 0.00329511;
         }
      }
   }
}

double AQ_Tree_74(const double &f[])
{
   if(f[13] <= 1.16663775)
   {
      if(f[31] <= -0.28775655)
      {
         if(f[25] <= 0.66093076)
         {
            if(f[36] <= 0.12695543)
            {
               return 0.00817411;
            }
            else
            {
               return -0.00605205;
            }
         }
         else
         {
            if(f[24] <= 1.44889618)
            {
               return 0.00206704;
            }
            else
            {
               return -0.00475553;
            }
         }
      }
      else
      {
         return -0.00083895;
      }
   }
   else
   {
      if(f[30] <= 0.56521739)
      {
         if(f[7] <= 0.74982846)
         {
            if(f[7] <= 0.32706307)
            {
               return -0.00002239;
            }
            else
            {
               return -0.01242310;
            }
         }
         else
         {
            if(f[30] <= 0.41956121)
            {
               return 0.01169405;
            }
            else
            {
               return -0.00333977;
            }
         }
      }
      else
      {
         if(f[20] <= 13.68586418)
         {
            return 0.01814154;
         }
         else
         {
            if(f[7] <= -0.04356518)
            {
               return 0.00982022;
            }
            else
            {
               return 0.00100825;
            }
         }
      }
   }
}

double AQ_Tree_75(const double &f[])
{
   if(f[12] <= 21.79987856)
   {
      if(f[34] <= 0.72872142)
      {
         if(f[30] <= 0.82857773)
         {
            if(f[23] <= 0.95217996)
            {
               return -0.00545045;
            }
            else
            {
               return 0.00081644;
            }
         }
         else
         {
            if(f[36] <= 0.02959182)
            {
               return -0.00235162;
            }
            else
            {
               return -0.01657497;
            }
         }
      }
      else
      {
         if(f[7] <= 1.32769285)
         {
            if(f[13] <= 0.27393060)
            {
               return -0.00037396;
            }
            else
            {
               return 0.00463000;
            }
         }
         else
         {
            if(f[23] <= 1.01759699)
            {
               return -0.01136769;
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
      if(f[34] <= 1.15541053)
      {
         return 0.00236346;
      }
      else
      {
         if(f[13] <= 0.00000000)
         {
            return -0.00245049;
         }
         else
         {
            if(f[12] <= 22.82583044)
            {
               return 0.01269197;
            }
            else
            {
               return 0.00083200;
            }
         }
      }
   }
}

double AQ_Tree_76(const double &f[])
{
   if(f[10] <= -2.25349377)
   {
      if(f[19] <= 0.06202451)
      {
         if(f[34] <= 1.26367134)
         {
            return -0.00499803;
         }
         else
         {
            return 0.00774726;
         }
      }
      else
      {
         if(f[31] <= 0.45015807)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01787432;
         }
      }
   }
   else
   {
      if(f[10] <= -1.54564778)
      {
         if(f[12] <= 35.81949125)
         {
            if(f[10] <= -1.56204348)
            {
               return -0.00062625;
            }
            else
            {
               return 0.01590144;
            }
         }
         else
         {
            if(f[16] <= -1.97578724)
            {
               return -0.00013296;
            }
            else
            {
               return 0.02025296;
            }
         }
      }
      else
      {
         if(f[10] <= -1.46873946)
         {
            if(f[34] <= 0.78762554)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01505995;
            }
         }
         else
         {
            if(f[9] <= 44.46877031)
            {
               return -0.00000175;
            }
            else
            {
               return 0.00568355;
            }
         }
      }
   }
}

double AQ_Tree_77(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[7] <= 1.45132887)
      {
         if(f[24] <= 1.91115757)
         {
            if(f[38] <= -0.84915166)
            {
               return 0.00254394;
            }
            else
            {
               return -0.00201786;
            }
         }
         else
         {
            if(f[6] <= 13.09254736)
            {
               return -0.00912714;
            }
            else
            {
               return 0.00764982;
            }
         }
      }
      else
      {
         return -0.00849712;
      }
   }
   else
   {
      if(f[12] <= 18.85909695)
      {
         if(f[12] <= 10.10108729)
         {
            return 0.00644221;
         }
         else
         {
            if(f[10] <= 0.36120823)
            {
               return 0.00090000;
            }
            else
            {
               return -0.00562496;
            }
         }
      }
      else
      {
         if(f[13] <= -0.01690520)
         {
            if(f[13] <= -0.05599290)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02109005;
            }
         }
         else
         {
            if(f[13] <= -0.01111406)
            {
               return -0.02324627;
            }
            else
            {
               return 0.00233263;
            }
         }
      }
   }
}

double AQ_Tree_78(const double &f[])
{
   if(f[38] <= 0.94331138)
   {
      if(f[19] <= -0.36597515)
      {
         if(f[24] <= 0.65553847)
         {
            return 0.01297947;
         }
         else
         {
            if(f[12] <= 24.13615762)
            {
               return -0.01254525;
            }
            else
            {
               return -0.00035739;
            }
         }
      }
      else
      {
         if(f[34] <= 2.97476882)
         {
            if(f[10] <= 1.03211200)
            {
               return 0.00028324;
            }
            else
            {
               return -0.00212536;
            }
         }
         else
         {
            if(f[12] <= 25.74829153)
            {
               return 0.00480552;
            }
            else
            {
               return -0.00005204;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.31157600)
      {
         return 0.00578907;
      }
      else
      {
         if(f[12] <= 45.62266191)
         {
            if(f[22] <= 0.18971697)
            {
               return -0.00232116;
            }
            else
            {
               return -0.01105999;
            }
         }
         else
         {
            if(f[19] <= 0.09682323)
            {
               return -0.00184898;
            }
            else
            {
               return 0.01724188;
            }
         }
      }
   }
}

double AQ_Tree_79(const double &f[])
{
   if(f[24] <= 2.77012754)
   {
      if(f[13] <= 0.30752835)
      {
         if(f[37] <= 0.05451126)
         {
            if(f[30] <= 0.65095266)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00539404;
            }
         }
         else
         {
            if(f[15] <= -1.14667687)
            {
               return -0.00359797;
            }
            else
            {
               return 0.00178424;
            }
         }
      }
      else
      {
         if(f[37] <= -0.29026741)
         {
            if(f[24] <= 1.42932702)
            {
               return 0.00558328;
            }
            else
            {
               return -0.00330427;
            }
         }
         else
         {
            if(f[37] <= 0.87137608)
            {
               return -0.00227476;
            }
            else
            {
               return 0.00297478;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 1.32769285)
      {
         if(f[13] <= 0.54879227)
         {
            if(f[10] <= -1.63501472)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01531297;
            }
         }
         else
         {
            return -0.00123493;
         }
      }
      else
      {
         return -0.00781574;
      }
   }
}

double AQ_Tree_80(const double &f[])
{
   if(f[31] <= -0.81916801)
   {
      if(f[31] <= -1.05335552)
      {
         if(f[7] <= -1.01817252)
         {
            return -0.00833096;
         }
         else
         {
            if(f[25] <= 0.85526316)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01018684;
            }
         }
      }
      else
      {
         if(f[9] <= 14.50855332)
         {
            return -0.00190613;
         }
         else
         {
            if(f[22] <= 0.25962774)
            {
               return 0.00331910;
            }
            else
            {
               return 0.01818106;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 55.50570857)
      {
         if(f[7] <= 2.14023067)
         {
            if(f[7] <= 1.00811987)
            {
               return -0.00044085;
            }
            else
            {
               return 0.00256693;
            }
         }
         else
         {
            return -0.00558960;
         }
      }
      else
      {
         if(f[31] <= 0.69378918)
         {
            if(f[34] <= 1.73108746)
            {
               return 0.00736780;
            }
            else
            {
               return -0.00834638;
            }
         }
         else
         {
            return -0.01619069;
         }
      }
   }
}

double AQ_Tree_81(const double &f[])
{
   if(f[31] <= -0.67793237)
   {
      if(f[23] <= 0.97829634)
      {
         return 0.00000000;
      }
      else
      {
         if(f[19] <= -0.33208932)
         {
            return -0.00104955;
         }
         else
         {
            if(f[7] <= -1.09187640)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01199673;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.03211200)
      {
         if(f[19] <= 0.14925513)
         {
            if(f[38] <= 0.22706275)
            {
               return -0.00200155;
            }
            else
            {
               return 0.00164024;
            }
         }
         else
         {
            if(f[12] <= 24.97532537)
            {
               return -0.00032270;
            }
            else
            {
               return 0.00578217;
            }
         }
      }
      else
      {
         if(f[10] <= 1.44492369)
         {
            if(f[13] <= 0.49357979)
            {
               return -0.01180725;
            }
            else
            {
               return -0.00150357;
            }
         }
         else
         {
            if(f[21] <= 0.28176204)
            {
               return 0.00181551;
            }
            else
            {
               return -0.00636505;
            }
         }
      }
   }
}

double AQ_Tree_82(const double &f[])
{
   if(f[22] <= 0.47341080)
   {
      if(f[31] <= -0.81916801)
      {
         if(f[38] <= 0.26932403)
         {
            if(f[37] <= 0.76604444)
            {
               return 0.00392299;
            }
            else
            {
               return -0.00745305;
            }
         }
         else
         {
            return 0.00986247;
         }
      }
      else
      {
         if(f[26] <= 0.98417367)
         {
            if(f[26] <= 0.96735853)
            {
               return -0.00048928;
            }
            else
            {
               return -0.01268122;
            }
         }
         else
         {
            if(f[25] <= 0.95359737)
            {
               return 0.00385232;
            }
            else
            {
               return -0.00146909;
            }
         }
      }
   }
   else
   {
      if(f[25] <= 0.54694177)
      {
         if(f[31] <= 0.17799505)
         {
            if(f[37] <= 0.60003554)
            {
               return 0.01609016;
            }
            else
            {
               return -0.00149097;
            }
         }
         else
         {
            if(f[38] <= -0.50000000)
            {
               return 0.01050133;
            }
            else
            {
               return -0.01031546;
            }
         }
      }
      else
      {
         return -0.00355998;
      }
   }
}

double AQ_Tree_83(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[38] <= 0.77296446)
      {
         if(f[36] <= 0.00708686)
         {
            if(f[37] <= -0.87137608)
            {
               return -0.00357781;
            }
            else
            {
               return 0.01909479;
            }
         }
         else
         {
            if(f[6] <= 60.68036220)
            {
               return -0.00107999;
            }
            else
            {
               return 0.01708299;
            }
         }
      }
      else
      {
         if(f[30] <= 0.20180921)
         {
            return 0.00793431;
         }
         else
         {
            if(f[37] <= 0.23768589)
            {
               return -0.01143014;
            }
            else
            {
               return -0.00202344;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 12.20827858)
      {
         if(f[36] <= 0.02141979)
         {
            return 0.02224798;
         }
         else
         {
            if(f[36] <= 0.12057108)
            {
               return 0.00108173;
            }
            else
            {
               return 0.01707653;
            }
         }
      }
      else
      {
         if(f[20] <= 38.88038927)
         {
            return -0.00009342;
         }
         else
         {
            return 0.00404317;
         }
      }
   }
}

double AQ_Tree_84(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[0] <= 0.69050000)
      {
         if(f[30] <= 0.16845899)
         {
            return 0.00381104;
         }
         else
         {
            return -0.00290355;
         }
      }
      else
      {
         if(f[12] <= 48.76256546)
         {
            if(f[12] <= 47.37672850)
            {
               return -0.00008090;
            }
            else
            {
               return -0.01292766;
            }
         }
         else
         {
            if(f[8] <= -0.00000000)
            {
               return 0.02129593;
            }
            else
            {
               return -0.00259213;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 1.04532072)
      {
         if(f[10] <= 0.19143520)
         {
            if(f[36] <= 0.12192211)
            {
               return 0.01872250;
            }
            else
            {
               return -0.00756915;
            }
         }
         else
         {
            if(f[7] <= 0.76387115)
            {
               return -0.00503522;
            }
            else
            {
               return 0.01049567;
            }
         }
      }
      else
      {
         if(f[32] <= 0.42057917)
         {
            return 0.00269591;
         }
         else
         {
            return -0.00708561;
         }
      }
   }
}

double AQ_Tree_85(const double &f[])
{
   if(f[27] <= 0.10180476)
   {
      if(f[16] <= 7.80828422)
      {
         if(f[27] <= 0.02222222)
         {
            if(f[25] <= 0.58823529)
            {
               return 0.00620280;
            }
            else
            {
               return -0.00179659;
            }
         }
         else
         {
            if(f[25] <= 0.65425124)
            {
               return -0.00065008;
            }
            else
            {
               return 0.00472014;
            }
         }
      }
      else
      {
         return -0.00601409;
      }
   }
   else
   {
      if(f[7] <= 0.99186397)
      {
         if(f[28] <= 2.57950366)
         {
            return -0.00306273;
         }
         else
         {
            if(f[32] <= -0.88516021)
            {
               return 0.00645442;
            }
            else
            {
               return -0.00067747;
            }
         }
      }
      else
      {
         if(f[7] <= 1.32769285)
         {
            if(f[38] <= 0.75894213)
            {
               return 0.01007460;
            }
            else
            {
               return -0.00324316;
            }
         }
         else
         {
            if(f[9] <= 34.87467892)
            {
               return -0.00268115;
            }
            else
            {
               return 0.00619600;
            }
         }
      }
   }
}

double AQ_Tree_86(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[20] <= 12.73812296)
      {
         if(f[12] <= 37.81989636)
         {
            return -0.01250261;
         }
         else
         {
            if(f[36] <= 0.07436660)
            {
               return -0.00264314;
            }
            else
            {
               return 0.02504120;
            }
         }
      }
      else
      {
         if(f[24] <= 2.07842274)
         {
            if(f[12] <= 13.35828804)
            {
               return 0.00425095;
            }
            else
            {
               return -0.00189707;
            }
         }
         else
         {
            if(f[12] <= 35.36679863)
            {
               return 0.00258581;
            }
            else
            {
               return 0.01880329;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.01690520)
      {
         if(f[23] <= 0.89531636)
         {
            return -0.00057005;
         }
         else
         {
            return 0.01422007;
         }
      }
      else
      {
         if(f[33] <= 0.06610468)
         {
            return -0.00813231;
         }
         else
         {
            if(f[7] <= 1.02781443)
            {
               return 0.00010894;
            }
            else
            {
               return 0.00436239;
            }
         }
      }
   }
}

double AQ_Tree_87(const double &f[])
{
   if(f[9] <= 55.50570857)
   {
      if(f[9] <= 44.46877031)
      {
         if(f[7] <= 2.14023067)
         {
            if(f[7] <= 1.02781443)
            {
               return -0.00040196;
            }
            else
            {
               return 0.00237532;
            }
         }
         else
         {
            if(f[9] <= 32.50570829)
            {
               return -0.00080408;
            }
            else
            {
               return -0.01219022;
            }
         }
      }
      else
      {
         if(f[7] <= -0.55241589)
         {
            if(f[6] <= 29.16764908)
            {
               return -0.01035100;
            }
            else
            {
               return 0.00297333;
            }
         }
         else
         {
            if(f[27] <= 0.16471412)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01290480;
            }
         }
      }
   }
   else
   {
      if(f[35] <= 1.71720005)
      {
         if(f[16] <= 1.82341084)
         {
            return -0.00618533;
         }
         else
         {
            return 0.01323193;
         }
      }
      else
      {
         if(f[27] <= 0.38461538)
         {
            return -0.01732732;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_Tree_88(const double &f[])
{
   if(f[7] <= 1.02781443)
   {
      if(f[7] <= 0.36289221)
      {
         if(f[11] <= 0.00000000)
         {
            if(f[12] <= 12.87753681)
            {
               return 0.00468942;
            }
            else
            {
               return -0.00172975;
            }
         }
         else
         {
            if(f[23] <= 0.70539855)
            {
               return 0.01497345;
            }
            else
            {
               return 0.00174908;
            }
         }
      }
      else
      {
         if(f[15] <= 4.29103910)
         {
            return -0.00405890;
         }
         else
         {
            return 0.00826026;
         }
      }
   }
   else
   {
      if(f[38] <= -0.71473537)
      {
         if(f[32] <= 2.06181802)
         {
            if(f[32] <= -0.28627509)
            {
               return 0.00157314;
            }
            else
            {
               return 0.01402763;
            }
         }
         else
         {
            return -0.00835697;
         }
      }
      else
      {
         if(f[12] <= 16.49342797)
         {
            if(f[34] <= 2.35492124)
            {
               return -0.01560396;
            }
            else
            {
               return 0.00490611;
            }
         }
         else
         {
            return 0.00197927;
         }
      }
   }
}

double AQ_Tree_89(const double &f[])
{
   if(f[37] <= 0.99845357)
   {
      if(f[37] <= 0.93585025)
      {
         if(f[34] <= 3.70712969)
         {
            if(f[13] <= 2.19131746)
            {
               return -0.00067116;
            }
            else
            {
               return 0.01634862;
            }
         }
         else
         {
            if(f[9] <= 12.27879632)
            {
               return -0.00889695;
            }
            else
            {
               return 0.00262167;
            }
         }
      }
      else
      {
         if(f[19] <= -0.00537765)
         {
            if(f[36] <= 0.01745276)
            {
               return 0.01100565;
            }
            else
            {
               return -0.00411089;
            }
         }
         else
         {
            if(f[23] <= 0.82893426)
            {
               return 0.01615413;
            }
            else
            {
               return 0.00336796;
            }
         }
      }
   }
   else
   {
      if(f[29] <= -1.13687207)
      {
         return 0.00674940;
      }
      else
      {
         if(f[20] <= 19.48675892)
         {
            if(f[23] <= 0.91623279)
            {
               return 0.00444183;
            }
            else
            {
               return -0.00752488;
            }
         }
         else
         {
            return -0.01394237;
         }
      }
   }
}

double AQ_Tree_90(const double &f[])
{
   if(f[31] <= -0.49348172)
   {
      if(f[10] <= -0.19763096)
      {
         return -0.00044582;
      }
      else
      {
         if(f[12] <= 29.52019741)
         {
            if(f[22] <= 0.62027696)
            {
               return 0.00961289;
            }
            else
            {
               return -0.00432722;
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
      if(f[38] <= 0.94331138)
      {
         if(f[10] <= 1.03211200)
         {
            if(f[30] <= 0.88034188)
            {
               return -0.00029546;
            }
            else
            {
               return 0.00289221;
            }
         }
         else
         {
            if(f[6] <= 36.82836427)
            {
               return -0.00060870;
            }
            else
            {
               return -0.00951409;
            }
         }
      }
      else
      {
         if(f[15] <= 1.40887704)
         {
            if(f[13] <= -0.09667373)
            {
               return -0.00500079;
            }
            else
            {
               return 0.00329718;
            }
         }
         else
         {
            if(f[34] <= 0.48763404)
            {
               return 0.00084343;
            }
            else
            {
               return -0.01539190;
            }
         }
      }
   }
}

double AQ_Tree_91(const double &f[])
{
   if(f[13] <= 1.15316143)
   {
      if(f[13] <= 1.12638495)
      {
         if(f[37] <= 0.00000000)
         {
            if(f[15] <= 0.67982342)
            {
               return 0.00032813;
            }
            else
            {
               return -0.00351108;
            }
         }
         else
         {
            if(f[18] <= 0.15086713)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00467776;
            }
         }
      }
      else
      {
         return -0.02120513;
      }
   }
   else
   {
      if(f[37] <= -0.25881905)
      {
         if(f[6] <= 11.52258555)
         {
            return -0.01240172;
         }
         else
         {
            if(f[6] <= 36.54931505)
            {
               return 0.00946560;
            }
            else
            {
               return -0.00127191;
            }
         }
      }
      else
      {
         if(f[22] <= 0.12657242)
         {
            if(f[16] <= 0.86147394)
            {
               return 0.01160277;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[17] <= 0.43500036)
            {
               return -0.00514282;
            }
            else
            {
               return 0.00803582;
            }
         }
      }
   }
}

double AQ_Tree_92(const double &f[])
{
   if(f[34] <= 2.97476882)
   {
      if(f[16] <= -7.47805169)
      {
         if(f[10] <= -2.14866608)
         {
            return -0.01256903;
         }
         else
         {
            return 0.00912942;
         }
      }
      else
      {
         if(f[22] <= 0.45729597)
         {
            if(f[32] <= 0.90498224)
            {
               return -0.00179852;
            }
            else
            {
               return 0.00101580;
            }
         }
         else
         {
            if(f[22] <= 0.54022989)
            {
               return -0.00788859;
            }
            else
            {
               return -0.00089456;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.58724046)
      {
         if(f[37] <= -0.06540313)
         {
            return -0.00738997;
         }
         else
         {
            return 0.00168951;
         }
      }
      else
      {
         if(f[37] <= 0.58244304)
         {
            if(f[33] <= 3.29287485)
            {
               return 0.00917216;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= 0.65606788)
            {
               return 0.00247061;
            }
            else
            {
               return -0.00823198;
            }
         }
      }
   }
}

double AQ_Tree_93(const double &f[])
{
   if(f[12] <= 10.15570037)
   {
      if(f[13] <= -0.50590383)
      {
         return -0.00982783;
      }
      else
      {
         if(f[34] <= 1.04130483)
         {
            if(f[16] <= 0.35879776)
            {
               return 0.00704224;
            }
            else
            {
               return -0.00929727;
            }
         }
         else
         {
            if(f[0] <= 0.63550000)
            {
               return -0.00030700;
            }
            else
            {
               return 0.01489508;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 21.79987856)
      {
         if(f[32] <= -0.21931333)
         {
            if(f[20] <= 17.00245342)
            {
               return 0.00985609;
            }
            else
            {
               return -0.00074970;
            }
         }
         else
         {
            if(f[38] <= -0.83146961)
            {
               return 0.00299623;
            }
            else
            {
               return -0.00401189;
            }
         }
      }
      else
      {
         if(f[38] <= -0.30070580)
         {
            if(f[16] <= 5.23595573)
            {
               return -0.00224290;
            }
            else
            {
               return 0.00599336;
            }
         }
         else
         {
            return 0.00185275;
         }
      }
   }
}

double AQ_Tree_94(const double &f[])
{
   if(f[36] <= 0.01709296)
   {
      if(f[10] <= 0.33696645)
      {
         if(f[6] <= 24.52015759)
         {
            if(f[12] <= 27.44686324)
            {
               return -0.00978049;
            }
            else
            {
               return 0.00269738;
            }
         }
         else
         {
            if(f[18] <= -0.12705002)
            {
               return -0.00403018;
            }
            else
            {
               return 0.00685651;
            }
         }
      }
      else
      {
         if(f[9] <= 18.97894754)
         {
            if(f[7] <= 0.08279457)
            {
               return 0.00646825;
            }
            else
            {
               return -0.01033344;
            }
         }
         else
         {
            if(f[6] <= 25.60865286)
            {
               return 0.01661415;
            }
            else
            {
               return 0.00184812;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.97476882)
      {
         if(f[10] <= 0.98492147)
         {
            return -0.00041502;
         }
         else
         {
            return -0.00329008;
         }
      }
      else
      {
         if(f[9] <= 43.69826180)
         {
            return 0.00083074;
         }
         else
         {
            return 0.00895259;
         }
      }
   }
}

double AQ_Tree_95(const double &f[])
{
   if(f[28] <= 1.85505538)
   {
      if(f[38] <= 0.38268343)
      {
         return -0.00465681;
      }
      else
      {
         if(f[21] <= -0.21627624)
         {
            if(f[24] <= 0.94984628)
            {
               return 0.01804558;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[24] <= 0.62424316)
            {
               return -0.01214037;
            }
            else
            {
               return 0.00058398;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.42549684)
      {
         if(f[22] <= 0.47341080)
         {
            if(f[22] <= 0.39166243)
            {
               return 0.00014418;
            }
            else
            {
               return 0.00470146;
            }
         }
         else
         {
            if(f[25] <= 0.73614543)
            {
               return 0.00084373;
            }
            else
            {
               return -0.00453153;
            }
         }
      }
      else
      {
         if(f[38] <= -0.36243804)
         {
            return 0.01282105;
         }
         else
         {
            if(f[22] <= 0.64724172)
            {
               return 0.00299542;
            }
            else
            {
               return -0.00957618;
            }
         }
      }
   }
}

double AQ_Tree_96(const double &f[])
{
   if(f[10] <= -2.32619852)
   {
      if(f[24] <= 1.13135596)
      {
         if(f[26] <= 0.20406343)
         {
            return 0.00000000;
         }
         else
         {
            if(f[26] <= 0.76152749)
            {
               return -0.02133152;
            }
            else
            {
               return -0.00161357;
            }
         }
      }
      else
      {
         if(f[13] <= -0.80703991)
         {
            return -0.00365296;
         }
         else
         {
            if(f[9] <= 53.77641983)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01382897;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 58.10706121)
      {
         if(f[9] <= 44.46877031)
         {
            if(f[16] <= 10.62110648)
            {
               return 0.00017663;
            }
            else
            {
               return -0.00863385;
            }
         }
         else
         {
            if(f[16] <= -4.01912555)
            {
               return -0.00490286;
            }
            else
            {
               return 0.00685444;
            }
         }
      }
      else
      {
         if(f[32] <= -0.26914449)
         {
            return 0.00053455;
         }
         else
         {
            return -0.02011395;
         }
      }
   }
}

double AQ_Tree_97(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[6] <= 63.20385272)
      {
         if(f[10] <= -2.25349377)
         {
            if(f[14] <= 0.43936897)
            {
               return 0.00026194;
            }
            else
            {
               return -0.01274167;
            }
         }
         else
         {
            if(f[7] <= 1.02781443)
            {
               return -0.00020843;
            }
            else
            {
               return 0.00242322;
            }
         }
      }
      else
      {
         return 0.01719040;
      }
   }
   else
   {
      if(f[21] <= -0.18788629)
      {
         return 0.00842261;
      }
      else
      {
         if(f[36] <= 0.01591036)
         {
            if(f[22] <= 0.26447668)
            {
               return 0.01108254;
            }
            else
            {
               return -0.00662179;
            }
         }
         else
         {
            if(f[9] <= 44.89271797)
            {
               return -0.01242438;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_Tree_98(const double &f[])
{
   if(f[9] <= 14.66335183)
   {
      if(f[12] <= 13.63417254)
      {
         if(f[31] <= 0.80301123)
         {
            if(f[38] <= -0.81279832)
            {
               return 0.00558925;
            }
            else
            {
               return -0.00573801;
            }
         }
         else
         {
            return 0.00429470;
         }
      }
      else
      {
         if(f[23] <= 0.89016848)
         {
            return 0.00117937;
         }
         else
         {
            return -0.00838170;
         }
      }
   }
   else
   {
      if(f[9] <= 17.91332507)
      {
         if(f[15] <= 2.12619127)
         {
            if(f[21] <= -0.15766986)
            {
               return -0.00076674;
            }
            else
            {
               return 0.00825691;
            }
         }
         else
         {
            return -0.00287376;
         }
      }
      else
      {
         if(f[15] <= 3.36557217)
         {
            if(f[19] <= 0.30719983)
            {
               return 0.00002740;
            }
            else
            {
               return -0.00516044;
            }
         }
         else
         {
            if(f[36] <= 0.06603456)
            {
               return 0.00013327;
            }
            else
            {
               return 0.01219267;
            }
         }
      }
   }
}

double AQ_Tree_99(const double &f[])
{
   if(f[24] <= 0.82157323)
   {
      if(f[30] <= 0.30220273)
      {
         return 0.00205265;
      }
      else
      {
         if(f[28] <= 2.23829245)
         {
            return -0.00654019;
         }
         else
         {
            if(f[19] <= -0.15639266)
            {
               return -0.01446693;
            }
            else
            {
               return -0.00106036;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 21.79987856)
      {
         if(f[12] <= 11.39908445)
         {
            if(f[15] <= -3.03353459)
            {
               return -0.01013512;
            }
            else
            {
               return 0.00450917;
            }
         }
         else
         {
            if(f[10] <= -0.08727897)
            {
               return -0.00434546;
            }
            else
            {
               return 0.00004479;
            }
         }
      }
      else
      {
         if(f[12] <= 22.43676111)
         {
            if(f[16] <= 1.77671776)
            {
               return 0.01766339;
            }
            else
            {
               return -0.00483146;
            }
         }
         else
         {
            if(f[16] <= -1.97578724)
            {
               return -0.00153702;
            }
            else
            {
               return 0.00247576;
            }
         }
      }
   }
}

double AQ_Tree_100(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[6] <= 63.20385272)
         {
            if(f[1] <= 0.00000000)
            {
               return -0.00173777;
            }
            else
            {
               return 0.00060314;
            }
         }
         else
         {
            return 0.02062722;
         }
      }
      else
      {
         if(f[7] <= 1.37563967)
         {
            if(f[20] <= 16.74741017)
            {
               return 0.01381028;
            }
            else
            {
               return 0.00265881;
            }
         }
         else
         {
            if(f[9] <= 34.87467892)
            {
               return -0.00319435;
            }
            else
            {
               return 0.00770101;
            }
         }
      }
   }
   else
   {
      if(f[17] <= 0.18692952)
      {
         if(f[20] <= 22.72125973)
         {
            if(f[33] <= 1.24371768)
            {
               return 0.00235901;
            }
            else
            {
               return -0.01331823;
            }
         }
         else
         {
            if(f[27] <= 0.09460269)
            {
               return -0.00068730;
            }
            else
            {
               return 0.01607765;
            }
         }
      }
      else
      {
         return -0.01232335;
      }
   }
}

double AQ_Tree_101(const double &f[])
{
   if(f[37] <= 0.99940512)
   {
      if(f[15] <= -3.03353459)
      {
         if(f[12] <= 32.25578025)
         {
            if(f[38] <= 0.11969653)
            {
               return -0.01021830;
            }
            else
            {
               return -0.00065275;
            }
         }
         else
         {
            if(f[21] <= -0.39726449)
            {
               return -0.00102568;
            }
            else
            {
               return 0.01184647;
            }
         }
      }
      else
      {
         if(f[31] <= -0.72880362)
         {
            if(f[24] <= 1.61586964)
            {
               return 0.00634610;
            }
            else
            {
               return -0.00381508;
            }
         }
         else
         {
            if(f[37] <= 0.87137608)
            {
               return -0.00036977;
            }
            else
            {
               return 0.00316332;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 18.40899693)
      {
         return -0.01749919;
      }
      else
      {
         if(f[21] <= 0.14634628)
         {
            if(f[15] <= -0.42945937)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01148879;
            }
         }
         else
         {
            return -0.01007324;
         }
      }
   }
}

double AQ_Tree_102(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[17] <= -0.86705507)
      {
         if(f[38] <= 0.63435554)
         {
            return -0.01257757;
         }
         else
         {
            return 0.00132332;
         }
      }
      else
      {
         if(f[23] <= 1.12483567)
         {
            if(f[15] <= -4.33113562)
            {
               return 0.01024720;
            }
            else
            {
               return -0.00087854;
            }
         }
         else
         {
            if(f[15] <= 0.33919890)
            {
               return 0.00382233;
            }
            else
            {
               return -0.00044731;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         if(f[32] <= 0.17464588)
         {
            if(f[32] <= -0.55147167)
            {
               return -0.00512013;
            }
            else
            {
               return 0.01661131;
            }
         }
         else
         {
            return -0.01015585;
         }
      }
      else
      {
         if(f[7] <= -0.68032368)
         {
            return 0.01208124;
         }
         else
         {
            if(f[7] <= 1.06668174)
            {
               return -0.00018486;
            }
            else
            {
               return 0.00741524;
            }
         }
      }
   }
}

double AQ_Tree_103(const double &f[])
{
   if(f[10] <= -2.25349377)
   {
      if(f[21] <= -0.18788629)
      {
         if(f[32] <= -1.28372231)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01620683;
         }
      }
      else
      {
         if(f[24] <= 1.15534105)
         {
            if(f[16] <= -1.82065935)
            {
               return -0.02209787;
            }
            else
            {
               return -0.00444528;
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
      if(f[7] <= -2.70573866)
      {
         if(f[15] <= -0.01883278)
         {
            if(f[21] <= -0.25936145)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02770973;
            }
         }
         else
         {
            return -0.00257831;
         }
      }
      else
      {
         if(f[10] <= -1.54564778)
         {
            if(f[20] <= 12.88141537)
            {
               return -0.00962049;
            }
            else
            {
               return 0.00475727;
            }
         }
         else
         {
            if(f[10] <= -1.46873946)
            {
               return -0.00953738;
            }
            else
            {
               return 0.00000252;
            }
         }
      }
   }
}

double AQ_Tree_104(const double &f[])
{
   if(f[13] <= 2.53554296)
   {
      if(f[16] <= 9.76730923)
      {
         if(f[21] <= -0.10241363)
         {
            if(f[14] <= 0.60803754)
            {
               return -0.00204301;
            }
            else
            {
               return 0.01079024;
            }
         }
         else
         {
            if(f[36] <= 0.01766030)
            {
               return 0.00351307;
            }
            else
            {
               return -0.00018291;
            }
         }
      }
      else
      {
         if(f[15] <= 1.09074514)
         {
            return 0.00900726;
         }
         else
         {
            if(f[13] <= -0.01690520)
            {
               return -0.01622418;
            }
            else
            {
               return -0.00293866;
            }
         }
      }
   }
   else
   {
      return 0.01719885;
   }
}

double AQ_Tree_105(const double &f[])
{
   if(f[22] <= 0.43108698)
   {
      if(f[36] <= 0.01916338)
      {
         if(f[21] <= -0.10241363)
         {
            if(f[0] <= 0.73850000)
            {
               return -0.00456443;
            }
            else
            {
               return 0.00416776;
            }
         }
         else
         {
            if(f[33] <= 2.41955020)
            {
               return 0.00798544;
            }
            else
            {
               return -0.00085869;
            }
         }
      }
      else
      {
         if(f[29] <= -0.53646820)
         {
            if(f[12] <= 33.13184768)
            {
               return 0.00392267;
            }
            else
            {
               return -0.00181665;
            }
         }
         else
         {
            if(f[12] <= 40.88306284)
            {
               return -0.00104449;
            }
            else
            {
               return 0.00319376;
            }
         }
      }
   }
   else
   {
      if(f[31] <= 0.36835494)
      {
         if(f[25] <= 0.63513514)
         {
            return 0.00657075;
         }
         else
         {
            return -0.00181255;
         }
      }
      else
      {
         if(f[21] <= 0.40425754)
         {
            return -0.00668074;
         }
         else
         {
            return 0.00042297;
         }
      }
   }
}

double AQ_Tree_106(const double &f[])
{
   if(f[15] <= 3.88524641)
   {
      if(f[33] <= 0.06610468)
      {
         if(f[37] <= 0.88186879)
         {
            return -0.00724807;
         }
         else
         {
            return 0.00414353;
         }
      }
      else
      {
         if(f[33] <= 0.96998954)
         {
            if(f[10] <= -2.20036799)
            {
               return -0.00946750;
            }
            else
            {
               return 0.00141305;
            }
         }
         else
         {
            if(f[31] <= -0.72880362)
            {
               return 0.00355413;
            }
            else
            {
               return -0.00133693;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.04361939)
      {
         if(f[29] <= 2.45204292)
         {
            if(f[23] <= 1.36316634)
            {
               return 0.01427930;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00460871;
         }
      }
      else
      {
         if(f[36] <= 0.02989926)
         {
            return 0.00318425;
         }
         else
         {
            if(f[31] <= 2.06122335)
            {
               return -0.01864867;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_Tree_107(const double &f[])
{
   if(f[28] <= 2.09208736)
   {
      if(f[38] <= 0.17364818)
      {
         if(f[12] <= 36.42427672)
         {
            if(f[15] <= 0.14587271)
            {
               return -0.00489411;
            }
            else
            {
               return 0.00053895;
            }
         }
         else
         {
            if(f[31] <= 0.46679763)
            {
               return -0.00062781;
            }
            else
            {
               return -0.01348168;
            }
         }
      }
      else
      {
         return 0.00007248;
      }
   }
   else
   {
      if(f[26] <= 1.03822971)
      {
         if(f[32] <= -0.13422167)
         {
            if(f[25] <= 0.47501077)
            {
               return 0.00875165;
            }
            else
            {
               return 0.00045457;
            }
         }
         else
         {
            if(f[12] <= 21.86562774)
            {
               return -0.00297930;
            }
            else
            {
               return 0.00067264;
            }
         }
      }
      else
      {
         if(f[18] <= -0.22211515)
         {
            return -0.00966681;
         }
         else
         {
            if(f[37] <= 0.06540313)
            {
               return 0.00109350;
            }
            else
            {
               return 0.00719937;
            }
         }
      }
   }
}

double AQ_Tree_108(const double &f[])
{
   if(f[37] <= 0.99845357)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[13] <= -0.08541882)
         {
            if(f[30] <= 0.60663004)
            {
               return 0.00006262;
            }
            else
            {
               return -0.00594592;
            }
         }
         else
         {
            if(f[10] <= 1.44492369)
            {
               return 0.00009723;
            }
            else
            {
               return 0.00686949;
            }
         }
      }
      else
      {
         if(f[10] <= 0.99996663)
         {
            if(f[18] <= 0.11858630)
            {
               return 0.00062227;
            }
            else
            {
               return 0.00609126;
            }
         }
         else
         {
            if(f[23] <= 0.87609001)
            {
               return -0.00832337;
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
      if(f[23] <= 0.90529329)
      {
         if(f[6] <= 27.92965795)
         {
            if(f[20] <= 17.81328635)
            {
               return 0.00275383;
            }
            else
            {
               return -0.01255758;
            }
         }
         else
         {
            return 0.01096098;
         }
      }
      else
      {
         return -0.01071368;
      }
   }
}

double AQ_Tree_109(const double &f[])
{
   if(f[12] <= 21.79987856)
   {
      if(f[12] <= 19.90832944)
      {
         if(f[33] <= 1.97928628)
         {
            if(f[38] <= 0.99845357)
            {
               return 0.00193975;
            }
            else
            {
               return -0.01304245;
            }
         }
         else
         {
            if(f[6] <= 41.17392823)
            {
               return -0.00494269;
            }
            else
            {
               return 0.00514795;
            }
         }
      }
      else
      {
         if(f[16] <= 3.53834118)
         {
            return -0.00652184;
         }
         else
         {
            if(f[33] <= 1.54527343)
            {
               return -0.00547438;
            }
            else
            {
               return 0.00752522;
            }
         }
      }
   }
   else
   {
      if(f[14] <= 2.25751937)
      {
         if(f[32] <= 0.83138863)
         {
            if(f[32] <= 0.68777818)
            {
               return 0.00005313;
            }
            else
            {
               return -0.00827820;
            }
         }
         else
         {
            if(f[37] <= 0.63435554)
            {
               return 0.00140961;
            }
            else
            {
               return 0.00807615;
            }
         }
      }
      else
      {
         return -0.00472907;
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
   if(f[13] <= 1.43851228)
   {
      if(f[38] <= 0.87137608)
      {
         if(f[21] <= 0.40425754)
         {
            return -0.28707355;
         }
         else
         {
            if(f[6] <= 23.68254492)
            {
               return -0.28663787;
            }
            else
            {
               return -0.27764061;
            }
         }
      }
      else
      {
         if(f[30] <= 0.64178681)
         {
            if(f[13] <= -0.27337796)
            {
               return -0.29396604;
            }
            else
            {
               return -0.28038796;
            }
         }
         else
         {
            if(f[37] <= 0.23768589)
            {
               return -0.30609121;
            }
            else
            {
               return -0.28536491;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.29431118;
      }
      else
      {
         if(f[37] <= -0.02181489)
         {
            if(f[25] <= 0.89781022)
            {
               return -0.26598715;
            }
            else
            {
               return -0.28041969;
            }
         }
         else
         {
            if(f[22] <= 0.18072289)
            {
               return -0.27472411;
            }
            else
            {
               return -0.28663787;
            }
         }
      }
   }
}

double AQ_M1_Tree_1(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[38] <= 0.95688340)
      {
         if(f[13] <= 0.38285103)
         {
            if(f[21] <= 0.21926238)
            {
               return -0.00208508;
            }
            else
            {
               return 0.00187753;
            }
         }
         else
         {
            if(f[38] <= 0.90159026)
            {
               return 0.00115708;
            }
            else
            {
               return 0.01679120;
            }
         }
      }
      else
      {
         if(f[30] <= 0.55681818)
         {
            return 0.00076790;
         }
         else
         {
            if(f[37] <= 0.23768589)
            {
               return -0.01684339;
            }
            else
            {
               return -0.00176779;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01526301;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[12] <= 48.76256546)
            {
               return 0.01501958;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[22] <= 0.16770954)
            {
               return 0.01176988;
            }
            else
            {
               return -0.00081354;
            }
         }
      }
   }
}

double AQ_M1_Tree_2(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= 0.41638475)
         {
            if(f[11] <= 0.00000000)
            {
               return -0.00113844;
            }
            else
            {
               return 0.00297386;
            }
         }
         else
         {
            if(f[36] <= 0.01967232)
            {
               return 0.00296868;
            }
            else
            {
               return -0.00501235;
            }
         }
      }
      else
      {
         if(f[7] <= 1.32769285)
         {
            if(f[20] <= 26.67022901)
            {
               return 0.01453642;
            }
            else
            {
               return 0.00382644;
            }
         }
         else
         {
            if(f[9] <= 34.41507455)
            {
               return -0.00140670;
            }
            else
            {
               return 0.00911365;
            }
         }
      }
   }
   else
   {
      if(f[21] <= -0.06398105)
      {
         return 0.00183817;
      }
      else
      {
         if(f[20] <= 25.84059145)
         {
            if(f[16] <= 7.00241994)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02153379;
            }
         }
         else
         {
            return -0.00231006;
         }
      }
   }
}

double AQ_M1_Tree_3(const double &f[])
{
   if(f[36] <= 0.01899735)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[36] <= 0.00708686)
         {
            return 0.01137504;
         }
         else
         {
            if(f[17] <= -0.23390338)
            {
               return -0.00835760;
            }
            else
            {
               return 0.00099025;
            }
         }
      }
      else
      {
         if(f[9] <= 18.97894754)
         {
            return 0.00000000;
         }
         else
         {
            if(f[6] <= 25.60865286)
            {
               return 0.01611731;
            }
            else
            {
               return 0.00385729;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.94331138)
      {
         if(f[7] <= 1.02781443)
         {
            return -0.00084519;
         }
         else
         {
            if(f[7] <= 1.37563967)
            {
               return 0.01009619;
            }
            else
            {
               return -0.00134640;
            }
         }
      }
      else
      {
         if(f[30] <= 0.64178681)
         {
            return 0.00000000;
         }
         else
         {
            if(f[37] <= 0.24825247)
            {
               return -0.01787508;
            }
            else
            {
               return -0.00126712;
            }
         }
      }
   }
}

double AQ_M1_Tree_4(const double &f[])
{
   if(f[38] <= 0.86046864)
   {
      if(f[7] <= 2.14023067)
      {
         if(f[7] <= 0.99186397)
         {
            if(f[7] <= 0.37427134)
            {
               return 0.00084812;
            }
            else
            {
               return -0.00282343;
            }
         }
         else
         {
            if(f[12] <= 21.86562774)
            {
               return -0.00024750;
            }
            else
            {
               return 0.00920395;
            }
         }
      }
      else
      {
         return -0.00856120;
      }
   }
   else
   {
      if(f[30] <= 0.64178681)
      {
         if(f[9] <= 44.89271797)
         {
            if(f[29] <= -0.62149280)
            {
               return 0.00416112;
            }
            else
            {
               return -0.00463558;
            }
         }
         else
         {
            return 0.01397403;
         }
      }
      else
      {
         if(f[37] <= 0.24825247)
         {
            if(f[12] <= 40.88306284)
            {
               return -0.01732737;
            }
            else
            {
               return 0.00145266;
            }
         }
         else
         {
            if(f[7] <= 0.41638475)
            {
               return 0.00449116;
            }
            else
            {
               return -0.00713440;
            }
         }
      }
   }
}

double AQ_M1_Tree_5(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[38] <= 0.94331138)
      {
         if(f[10] <= -2.32619852)
         {
            if(f[36] <= 0.05970828)
            {
               return -0.01648430;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[10] <= 0.98492147)
            {
               return 0.00069399;
            }
            else
            {
               return -0.00259623;
            }
         }
      }
      else
      {
         if(f[14] <= 0.48271158)
         {
            if(f[13] <= -0.27337796)
            {
               return -0.00767272;
            }
            else
            {
               return 0.00480080;
            }
         }
         else
         {
            if(f[36] <= 0.04057284)
            {
               return -0.00321025;
            }
            else
            {
               return -0.01772693;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00547645;
      }
      else
      {
         if(f[6] <= 38.07831348)
         {
            if(f[7] <= 1.12321455)
            {
               return 0.00612005;
            }
            else
            {
               return 0.02010849;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M1_Tree_6(const double &f[])
{
   if(f[38] <= 0.97854064)
   {
      if(f[12] <= 22.12569850)
      {
         if(f[34] <= 1.03246661)
         {
            if(f[18] <= 0.03908720)
            {
               return -0.00068266;
            }
            else
            {
               return -0.00736106;
            }
         }
         else
         {
            if(f[33] <= 2.04770056)
            {
               return 0.00298325;
            }
            else
            {
               return -0.00256361;
            }
         }
      }
      else
      {
         if(f[32] <= 0.83138863)
         {
            if(f[38] <= 0.20576497)
            {
               return -0.00147228;
            }
            else
            {
               return 0.00183038;
            }
         }
         else
         {
            if(f[32] <= 1.78279029)
            {
               return 0.00598847;
            }
            else
            {
               return 0.00008083;
            }
         }
      }
   }
   else
   {
      if(f[14] <= 0.48271158)
      {
         if(f[33] <= 1.09003538)
         {
            return -0.00954965;
         }
         else
         {
            return 0.00086755;
         }
      }
      else
      {
         if(f[12] <= 40.90107273)
         {
            return -0.02021974;
         }
         else
         {
            return 0.00399986;
         }
      }
   }
}

double AQ_M1_Tree_7(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[16] <= 7.80828422)
      {
         if(f[37] <= 0.13052619)
         {
            if(f[12] <= 13.97661798)
            {
               return 0.00457354;
            }
            else
            {
               return -0.00569090;
            }
         }
         else
         {
            if(f[12] <= 35.07261059)
            {
               return -0.00161728;
            }
            else
            {
               return 0.00919740;
            }
         }
      }
      else
      {
         if(f[34] <= 3.08511127)
         {
            return -0.02283448;
         }
         else
         {
            if(f[37] <= 0.37256074)
            {
               return -0.01364948;
            }
            else
            {
               return 0.00985173;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.38036153)
      {
         if(f[13] <= 1.43851228)
         {
            if(f[10] <= -0.10028054)
            {
               return -0.00414808;
            }
            else
            {
               return 0.00042860;
            }
         }
         else
         {
            if(f[37] <= -0.00000000)
            {
               return 0.01021764;
            }
            else
            {
               return -0.00063876;
            }
         }
      }
      else
      {
         return 0.00489779;
      }
   }
}

double AQ_M1_Tree_8(const double &f[])
{
   if(f[13] <= 1.15316143)
   {
      if(f[37] <= 0.07627944)
      {
         if(f[30] <= 0.58323165)
         {
            if(f[10] <= 1.28789162)
            {
               return -0.00107876;
            }
            else
            {
               return 0.01043031;
            }
         }
         else
         {
            if(f[38] <= 0.69930992)
            {
               return -0.00232601;
            }
            else
            {
               return -0.01219590;
            }
         }
      }
      else
      {
         if(f[12] <= 35.07261059)
         {
            if(f[12] <= 33.10289945)
            {
               return 0.00003097;
            }
            else
            {
               return -0.00872245;
            }
         }
         else
         {
            if(f[19] <= 0.11476721)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01574650;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[9] <= 17.19652695)
         {
            return -0.00341977;
         }
         else
         {
            return 0.01213234;
         }
      }
      else
      {
         if(f[19] <= -0.10431423)
         {
            return -0.00642261;
         }
         else
         {
            return 0.00283332;
         }
      }
   }
}

double AQ_M1_Tree_9(const double &f[])
{
   if(f[13] <= 0.30752835)
   {
      if(f[23] <= 1.13326312)
      {
         if(f[16] <= 9.76730923)
         {
            if(f[26] <= 1.02014410)
            {
               return -0.00262493;
            }
            else
            {
               return 0.00214485;
            }
         }
         else
         {
            return -0.01418844;
         }
      }
      else
      {
         if(f[15] <= -2.82011118)
         {
            if(f[10] <= -1.25142773)
            {
               return 0.00871123;
            }
            else
            {
               return -0.01382232;
            }
         }
         else
         {
            if(f[30] <= 0.57795054)
            {
               return 0.00843446;
            }
            else
            {
               return 0.00082260;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         return 0.01499357;
      }
      else
      {
         if(f[16] <= -6.17970850)
         {
            if(f[12] <= 36.24501004)
            {
               return -0.01605297;
            }
            else
            {
               return 0.00020955;
            }
         }
         else
         {
            if(f[12] <= 10.02298372)
            {
               return 0.01520915;
            }
            else
            {
               return 0.00164157;
            }
         }
      }
   }
}

double AQ_M1_Tree_10(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[21] <= 0.42004158)
      {
         if(f[7] <= 2.20508582)
         {
            if(f[38] <= 0.73727734)
            {
               return -0.00014488;
            }
            else
            {
               return -0.00377708;
            }
         }
         else
         {
            if(f[13] <= 0.49357979)
            {
               return -0.01846201;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[38] <= 0.88186879)
         {
            return 0.00713609;
         }
         else
         {
            return -0.01046873;
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[12] <= 48.76256546)
         {
            if(f[4] <= 2.50000000)
            {
               return 0.01810063;
            }
            else
            {
               return 0.00399026;
            }
         }
         else
         {
            return -0.00461673;
         }
      }
      else
      {
         if(f[38] <= 0.86046864)
         {
            if(f[13] <= 1.46488066)
            {
               return 0.01972140;
            }
            else
            {
               return 0.00180048;
            }
         }
         else
         {
            return -0.00933726;
         }
      }
   }
}

double AQ_M1_Tree_11(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[20] <= 12.73812296)
      {
         return -0.01295788;
      }
      else
      {
         if(f[38] <= 0.82531083)
         {
            if(f[19] <= 0.01163175)
            {
               return -0.00193585;
            }
            else
            {
               return 0.00203611;
            }
         }
         else
         {
            if(f[19] <= -0.24828627)
            {
               return 0.00989638;
            }
            else
            {
               return -0.00892128;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 1.00811987)
      {
         if(f[7] <= 0.60612856)
         {
            if(f[20] <= 17.64229833)
            {
               return 0.00555164;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[31] <= -0.72880362)
            {
               return 0.00701871;
            }
            else
            {
               return -0.00765452;
            }
         }
      }
      else
      {
         if(f[27] <= 0.32608696)
         {
            if(f[6] <= 55.48705103)
            {
               return 0.00380832;
            }
            else
            {
               return -0.01253951;
            }
         }
         else
         {
            return 0.01183284;
         }
      }
   }
}

double AQ_M1_Tree_12(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[36] <= 0.00708686)
         {
            if(f[7] <= 0.35028208)
            {
               return 0.01573740;
            }
            else
            {
               return -0.00964696;
            }
         }
         else
         {
            if(f[7] <= 0.40677470)
            {
               return 0.00009500;
            }
            else
            {
               return -0.00310187;
            }
         }
      }
      else
      {
         if(f[12] <= 21.09132405)
         {
            if(f[34] <= 1.53198487)
            {
               return -0.00573939;
            }
            else
            {
               return 0.00445667;
            }
         }
         else
         {
            if(f[11] <= 0.00000000)
            {
               return 0.00209725;
            }
            else
            {
               return 0.00939951;
            }
         }
      }
   }
   else
   {
      if(f[21] <= -0.20340835)
      {
         return 0.00965594;
      }
      else
      {
         if(f[12] <= 32.93945010)
         {
            return -0.01475337;
         }
         else
         {
            if(f[18] <= -0.04339083)
            {
               return 0.00792146;
            }
            else
            {
               return -0.00990705;
            }
         }
      }
   }
}

double AQ_M1_Tree_13(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[13] <= -0.08541882)
         {
            if(f[30] <= 0.71166981)
            {
               return -0.00195623;
            }
            else
            {
               return -0.00766512;
            }
         }
         else
         {
            if(f[34] <= 2.87614581)
            {
               return -0.00109215;
            }
            else
            {
               return 0.00587323;
            }
         }
      }
      else
      {
         if(f[15] <= 1.06862922)
         {
            if(f[13] <= 0.65606788)
            {
               return 0.00001499;
            }
            else
            {
               return -0.00595196;
            }
         }
         else
         {
            if(f[13] <= -1.19774004)
            {
               return 0.01111235;
            }
            else
            {
               return 0.00203385;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00532786;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            return 0.01270734;
         }
         else
         {
            if(f[37] <= 0.90159026)
            {
               return -0.00115190;
            }
            else
            {
               return 0.01268453;
            }
         }
      }
   }
}

double AQ_M1_Tree_14(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[38] <= 0.94331138)
      {
         if(f[37] <= -0.04361939)
         {
            if(f[37] <= -0.25881905)
            {
               return -0.00023698;
            }
            else
            {
               return -0.00791003;
            }
         }
         else
         {
            if(f[10] <= 1.04658197)
            {
               return 0.00263950;
            }
            else
            {
               return -0.00455352;
            }
         }
      }
      else
      {
         if(f[15] <= 0.59382179)
         {
            return 0.00000000;
         }
         else
         {
            if(f[36] <= 0.02272749)
            {
               return 0.00031977;
            }
            else
            {
               return -0.01529961;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01786830;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[9] <= 28.49931930)
            {
               return 0.01665339;
            }
            else
            {
               return 0.00392002;
            }
         }
         else
         {
            if(f[37] <= 0.93585025)
            {
               return -0.00071933;
            }
            else
            {
               return 0.01277567;
            }
         }
      }
   }
}

double AQ_M1_Tree_15(const double &f[])
{
   if(f[13] <= 0.30752835)
   {
      if(f[12] <= 48.63393147)
      {
         if(f[36] <= 0.03201996)
         {
            if(f[19] <= 0.00714375)
            {
               return -0.00320461;
            }
            else
            {
               return 0.00296460;
            }
         }
         else
         {
            if(f[32] <= -1.22104084)
            {
               return 0.00280968;
            }
            else
            {
               return -0.00429659;
            }
         }
      }
      else
      {
         return 0.00928303;
      }
   }
   else
   {
      if(f[37] <= -0.29026741)
      {
         if(f[23] <= 0.78997545)
         {
            if(f[21] <= 0.14051479)
            {
               return 0.02922505;
            }
            else
            {
               return -0.00015111;
            }
         }
         else
         {
            return 0.00344704;
         }
      }
      else
      {
         if(f[13] <= 0.61538914)
         {
            if(f[13] <= 0.36815025)
            {
               return -0.00502176;
            }
            else
            {
               return 0.00745055;
            }
         }
         else
         {
            if(f[22] <= 0.16770954)
            {
               return 0.00185037;
            }
            else
            {
               return -0.00520562;
            }
         }
      }
   }
}

double AQ_M1_Tree_16(const double &f[])
{
   if(f[13] <= 1.40971230)
   {
      if(f[38] <= 0.71473537)
      {
         if(f[38] <= 0.22706275)
         {
            return -0.00114019;
         }
         else
         {
            return 0.00269771;
         }
      }
      else
      {
         if(f[30] <= 0.20649247)
         {
            if(f[36] <= 0.02498706)
            {
               return -0.00512697;
            }
            else
            {
               return 0.01485850;
            }
         }
         else
         {
            if(f[12] <= 48.38824082)
            {
               return -0.00557463;
            }
            else
            {
               return 0.01799710;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 1.06668174)
      {
         if(f[7] <= 0.32706307)
         {
            if(f[26] <= 0.05178983)
            {
               return -0.01333325;
            }
            else
            {
               return 0.00766184;
            }
         }
         else
         {
            return -0.00614811;
         }
      }
      else
      {
         if(f[20] <= 37.95670724)
         {
            if(f[12] <= 23.64891426)
            {
               return -0.00776831;
            }
            else
            {
               return 0.01862883;
            }
         }
         else
         {
            return -0.00397412;
         }
      }
   }
}

double AQ_M1_Tree_17(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[20] <= 12.73812296)
      {
         if(f[13] <= -0.19065911)
         {
            return -0.01283218;
         }
         else
         {
            return 0.00316647;
         }
      }
      else
      {
         if(f[37] <= 0.13052619)
         {
            if(f[23] <= 1.24029592)
            {
               return -0.00298682;
            }
            else
            {
               return 0.00528687;
            }
         }
         else
         {
            if(f[12] <= 35.07261059)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00833514;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 16.65229420)
      {
         if(f[12] <= 33.93526367)
         {
            return 0.00948164;
         }
         else
         {
            return -0.00042407;
         }
      }
      else
      {
         if(f[37] <= -0.26932403)
         {
            if(f[10] <= 1.14600014)
            {
               return 0.00058730;
            }
            else
            {
               return 0.00891848;
            }
         }
         else
         {
            if(f[27] <= 0.10953905)
            {
               return 0.00325212;
            }
            else
            {
               return -0.00340667;
            }
         }
      }
   }
}

double AQ_M1_Tree_18(const double &f[])
{
   if(f[38] <= 0.98658463)
   {
      if(f[7] <= 2.28156961)
      {
         if(f[7] <= 1.02781443)
         {
            if(f[7] <= 0.37427134)
            {
               return 0.00065735;
            }
            else
            {
               return -0.00272810;
            }
         }
         else
         {
            if(f[7] <= 1.32769285)
            {
               return 0.00916245;
            }
            else
            {
               return 0.00173754;
            }
         }
      }
      else
      {
         if(f[31] <= -0.58715784)
         {
            return 0.00690729;
         }
         else
         {
            if(f[15] <= 0.65770129)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01274673;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 0.40626015)
      {
         if(f[15] <= 0.10345475)
         {
            if(f[31] <= 0.20307454)
            {
               return 0.00282011;
            }
            else
            {
               return -0.01246820;
            }
         }
         else
         {
            return 0.01336443;
         }
      }
      else
      {
         if(f[23] <= 0.71260587)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01889841;
         }
      }
   }
}

double AQ_M1_Tree_19(const double &f[])
{
   if(f[36] <= 0.01899735)
   {
      if(f[32] <= -1.28372231)
      {
         if(f[10] <= -0.07619131)
         {
            return -0.00865620;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[26] <= 1.65906922)
         {
            if(f[21] <= 0.18561453)
            {
               return 0.00264764;
            }
            else
            {
               return 0.00872679;
            }
         }
         else
         {
            return -0.00664664;
         }
      }
   }
   else
   {
      if(f[7] <= 2.14023067)
      {
         if(f[7] <= 1.02781443)
         {
            if(f[10] <= 0.98492147)
            {
               return -0.00065465;
            }
            else
            {
               return -0.00571913;
            }
         }
         else
         {
            if(f[7] <= 1.32769285)
            {
               return 0.00923928;
            }
            else
            {
               return 0.00007645;
            }
         }
      }
      else
      {
         if(f[9] <= 43.69826180)
         {
            if(f[31] <= -0.49348172)
            {
               return 0.00420575;
            }
            else
            {
               return -0.01748518;
            }
         }
         else
         {
            return 0.00167541;
         }
      }
   }
}

double AQ_M1_Tree_20(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[16] <= 7.80828422)
      {
         if(f[12] <= 13.35828804)
         {
            if(f[6] <= 14.11510658)
            {
               return -0.00581531;
            }
            else
            {
               return 0.00566188;
            }
         }
         else
         {
            if(f[37] <= 0.07627944)
            {
               return -0.00438937;
            }
            else
            {
               return 0.00083963;
            }
         }
      }
      else
      {
         return -0.01368646;
      }
   }
   else
   {
      if(f[20] <= 38.88038927)
      {
         if(f[7] <= 1.02781443)
         {
            if(f[7] <= 0.41638475)
            {
               return 0.00197791;
            }
            else
            {
               return -0.00446328;
            }
         }
         else
         {
            if(f[12] <= 38.02769879)
            {
               return 0.00281685;
            }
            else
            {
               return 0.01909354;
            }
         }
      }
      else
      {
         if(f[14] <= -0.42784789)
         {
            return 0.00145576;
         }
         else
         {
            if(f[16] <= 9.09869465)
            {
               return 0.01474337;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M1_Tree_21(const double &f[])
{
   if(f[38] <= 0.77296446)
   {
      if(f[13] <= 1.15316143)
      {
         if(f[36] <= 0.00708686)
         {
            return 0.01207532;
         }
         else
         {
            if(f[12] <= 11.39908445)
            {
               return 0.00435597;
            }
            else
            {
               return -0.00053385;
            }
         }
      }
      else
      {
         if(f[36] <= 0.13195398)
         {
            return 0.00642133;
         }
         else
         {
            return -0.01544835;
         }
      }
   }
   else
   {
      if(f[15] <= 0.55366404)
      {
         if(f[13] <= -0.31421840)
         {
            if(f[22] <= 0.48167637)
            {
               return -0.00770731;
            }
            else
            {
               return 0.01033308;
            }
         }
         else
         {
            if(f[23] <= 0.86495742)
            {
               return 0.01109703;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[12] <= 45.62266191)
         {
            if(f[36] <= 0.03861930)
            {
               return -0.00310409;
            }
            else
            {
               return -0.01381083;
            }
         }
         else
         {
            return 0.01008081;
         }
      }
   }
}

double AQ_M1_Tree_22(const double &f[])
{
   if(f[13] <= 0.28664224)
   {
      if(f[20] <= 14.65471384)
      {
         if(f[12] <= 38.06287287)
         {
            if(f[13] <= 0.00000000)
            {
               return -0.00973106;
            }
            else
            {
               return 0.00243167;
            }
         }
         else
         {
            return 0.00791833;
         }
      }
      else
      {
         if(f[13] <= 0.20570843)
         {
            if(f[6] <= 60.68036220)
            {
               return -0.00015164;
            }
            else
            {
               return 0.01997950;
            }
         }
         else
         {
            if(f[17] <= 0.04240254)
            {
               return -0.00106271;
            }
            else
            {
               return -0.01481779;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         return 0.01442571;
      }
      else
      {
         if(f[20] <= 12.20827858)
         {
            if(f[7] <= -0.88194433)
            {
               return -0.00821260;
            }
            else
            {
               return 0.01361027;
            }
         }
         else
         {
            if(f[34] <= 0.85942830)
            {
               return -0.00182940;
            }
            else
            {
               return 0.00273049;
            }
         }
      }
   }
}

double AQ_M1_Tree_23(const double &f[])
{
   if(f[13] <= 0.30752835)
   {
      if(f[13] <= 0.20570843)
      {
         if(f[24] <= 0.82556558)
         {
            if(f[31] <= -0.44295744)
            {
               return 0.00451136;
            }
            else
            {
               return -0.00471030;
            }
         }
         else
         {
            if(f[23] <= 1.15765259)
            {
               return -0.00101797;
            }
            else
            {
               return 0.00353532;
            }
         }
      }
      else
      {
         if(f[7] <= -1.69728022)
         {
            return 0.01348327;
         }
         else
         {
            if(f[36] <= 0.03238378)
            {
               return -0.00051159;
            }
            else
            {
               return -0.01458608;
            }
         }
      }
   }
   else
   {
      if(f[22] <= 0.22268184)
      {
         if(f[25] <= 0.67307692)
         {
            if(f[6] <= 27.75633331)
            {
               return 0.00339148;
            }
            else
            {
               return -0.00794389;
            }
         }
         else
         {
            if(f[16] <= 0.76319268)
            {
               return 0.00821982;
            }
            else
            {
               return 0.00224121;
            }
         }
      }
      else
      {
         return 0.00007502;
      }
   }
}

double AQ_M1_Tree_24(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[20] <= 12.88141537)
      {
         if(f[12] <= 37.89944450)
         {
            return -0.01340438;
         }
         else
         {
            return 0.00725132;
         }
      }
      else
      {
         if(f[16] <= 8.17704675)
         {
            if(f[6] <= 60.68036220)
            {
               return -0.00081179;
            }
            else
            {
               return 0.02190226;
            }
         }
         else
         {
            return -0.01290183;
         }
      }
   }
   else
   {
      if(f[36] <= 0.01967232)
      {
         if(f[6] <= 21.97436459)
         {
            if(f[9] <= 15.87655245)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01515715;
            }
         }
         else
         {
            return 0.00145165;
         }
      }
      else
      {
         if(f[36] <= 0.02537817)
         {
            if(f[20] <= 16.90894453)
            {
               return 0.00418893;
            }
            else
            {
               return -0.00644772;
            }
         }
         else
         {
            if(f[16] <= 5.50722750)
            {
               return 0.00007473;
            }
            else
            {
               return 0.00660238;
            }
         }
      }
   }
}

double AQ_M1_Tree_25(const double &f[])
{
   if(f[13] <= 1.31589492)
   {
      if(f[34] <= 3.03252779)
      {
         if(f[37] <= 0.31107263)
         {
            if(f[36] <= 0.01899735)
            {
               return 0.00203064;
            }
            else
            {
               return -0.00329002;
            }
         }
         else
         {
            if(f[12] <= 35.81949125)
            {
               return -0.00017428;
            }
            else
            {
               return 0.00774292;
            }
         }
      }
      else
      {
         if(f[13] <= -0.45227088)
         {
            if(f[37] <= -0.08715574)
            {
               return -0.00539655;
            }
            else
            {
               return 0.00257346;
            }
         }
         else
         {
            if(f[37] <= -0.74455857)
            {
               return 0.01047304;
            }
            else
            {
               return 0.00204102;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.02049795)
      {
         if(f[6] <= 37.79702530)
         {
            return 0.01439361;
         }
         else
         {
            return -0.00062791;
         }
      }
      else
      {
         if(f[13] <= 2.01254143)
         {
            return 0.00347557;
         }
         else
         {
            return -0.01530072;
         }
      }
   }
}

double AQ_M1_Tree_26(const double &f[])
{
   if(f[38] <= 0.79989897)
   {
      if(f[7] <= 2.20508582)
      {
         if(f[7] <= 0.99186397)
         {
            if(f[38] <= 0.25881905)
            {
               return -0.00071286;
            }
            else
            {
               return 0.00290743;
            }
         }
         else
         {
            if(f[10] <= -1.09187349)
            {
               return 0.02469150;
            }
            else
            {
               return 0.00414406;
            }
         }
      }
      else
      {
         return -0.00769591;
      }
   }
   else
   {
      if(f[29] <= 0.50908380)
      {
         if(f[11] <= 0.00000000)
         {
            return -0.00200381;
         }
         else
         {
            if(f[23] <= 0.84083962)
            {
               return 0.01721222;
            }
            else
            {
               return 0.00097758;
            }
         }
      }
      else
      {
         if(f[36] <= 0.02094827)
         {
            if(f[28] <= 2.13580247)
            {
               return -0.00841372;
            }
            else
            {
               return 0.01007770;
            }
         }
         else
         {
            if(f[37] <= 0.26932403)
            {
               return -0.01189139;
            }
            else
            {
               return -0.00048272;
            }
         }
      }
   }
}

double AQ_M1_Tree_27(const double &f[])
{
   if(f[13] <= 1.16663775)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[30] <= 0.57795054)
         {
            if(f[38] <= -0.96863395)
            {
               return -0.00961097;
            }
            else
            {
               return 0.00188834;
            }
         }
         else
         {
            if(f[36] <= 0.03275876)
            {
               return 0.00006139;
            }
            else
            {
               return -0.00765251;
            }
         }
      }
      else
      {
         if(f[13] <= 1.11169876)
         {
            if(f[13] <= -1.48682068)
            {
               return 0.00682386;
            }
            else
            {
               return 0.00059948;
            }
         }
         else
         {
            return -0.01201016;
         }
      }
   }
   else
   {
      if(f[36] <= 0.02080961)
      {
         if(f[6] <= 37.79702530)
         {
            return 0.01268537;
         }
         else
         {
            return -0.00067107;
         }
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            return 0.00497818;
         }
         else
         {
            if(f[38] <= 0.86046864)
            {
               return 0.00024725;
            }
            else
            {
               return -0.01187805;
            }
         }
      }
   }
}

double AQ_M1_Tree_28(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[37] <= 0.00000000)
      {
         if(f[38] <= 0.74455857)
         {
            return -0.00150643;
         }
         else
         {
            if(f[30] <= 0.16845899)
            {
               return 0.00773672;
            }
            else
            {
               return -0.00997364;
            }
         }
      }
      else
      {
         if(f[12] <= 35.07261059)
         {
            if(f[36] <= 0.09335404)
            {
               return 0.00077608;
            }
            else
            {
               return -0.00532643;
            }
         }
         else
         {
            if(f[17] <= 0.04593949)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01215632;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         if(f[38] <= -0.31107263)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02290542;
         }
      }
      else
      {
         if(f[20] <= 17.55185409)
         {
            if(f[12] <= 27.51651504)
            {
               return 0.00870912;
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

double AQ_M1_Tree_29(const double &f[])
{
   if(f[19] <= 0.39247719)
   {
      if(f[22] <= 0.47341080)
      {
         if(f[12] <= 21.79987856)
         {
            if(f[32] <= -0.15089656)
            {
               return 0.00277664;
            }
            else
            {
               return -0.00342211;
            }
         }
         else
         {
            if(f[32] <= 0.83138863)
            {
               return -0.00017026;
            }
            else
            {
               return 0.00332548;
            }
         }
      }
      else
      {
         if(f[10] <= 1.46913271)
         {
            if(f[37] <= -0.24825247)
            {
               return -0.00589910;
            }
            else
            {
               return 0.00074990;
            }
         }
         else
         {
            return -0.01310928;
         }
      }
   }
   else
   {
      if(f[29] <= 2.02741162)
      {
         if(f[9] <= 13.47581833)
         {
            return -0.00293053;
         }
         else
         {
            if(f[0] <= 0.62950000)
            {
               return -0.00002273;
            }
            else
            {
               return 0.01247904;
            }
         }
      }
      else
      {
         if(f[37] <= 0.52803643)
         {
            return -0.00613901;
         }
         else
         {
            return 0.00788883;
         }
      }
   }
}

double AQ_M1_Tree_30(const double &f[])
{
   if(f[38] <= 0.86046864)
   {
      if(f[19] <= 0.38661643)
      {
         if(f[38] <= 0.22706275)
         {
            return -0.00075044;
         }
         else
         {
            if(f[12] <= 21.52440920)
            {
               return -0.00077581;
            }
            else
            {
               return 0.00481969;
            }
         }
      }
      else
      {
         return 0.00572476;
      }
   }
   else
   {
      if(f[14] <= 0.36406886)
      {
         if(f[36] <= 0.02498706)
         {
            if(f[36] <= 0.01728402)
            {
               return 0.00296389;
            }
            else
            {
               return -0.01217859;
            }
         }
         else
         {
            if(f[19] <= -0.23723788)
            {
               return 0.02027473;
            }
            else
            {
               return 0.00120026;
            }
         }
      }
      else
      {
         if(f[36] <= 0.03743927)
         {
            if(f[23] <= 0.97260270)
            {
               return 0.00543476;
            }
            else
            {
               return -0.00736481;
            }
         }
         else
         {
            if(f[12] <= 40.88306284)
            {
               return -0.01499257;
            }
            else
            {
               return 0.00155622;
            }
         }
      }
   }
}

double AQ_M1_Tree_31(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[7] <= 2.20508582)
      {
         if(f[37] <= 0.07627944)
         {
            if(f[18] <= -0.01170214)
            {
               return 0.00134232;
            }
            else
            {
               return -0.00322579;
            }
         }
         else
         {
            if(f[10] <= 0.96178985)
            {
               return 0.00184116;
            }
            else
            {
               return -0.00334561;
            }
         }
      }
      else
      {
         if(f[13] <= -0.07641824)
         {
            if(f[36] <= 0.02573077)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02249940;
            }
         }
         else
         {
            return -0.00116241;
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01770965;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[12] <= 48.76256546)
            {
               return 0.01192394;
            }
            else
            {
               return -0.00527658;
            }
         }
         else
         {
            if(f[37] <= 0.93585025)
            {
               return -0.00055545;
            }
            else
            {
               return 0.00899187;
            }
         }
      }
   }
}

double AQ_M1_Tree_32(const double &f[])
{
   if(f[24] <= 0.78105624)
   {
      if(f[30] <= 0.26544771)
      {
         if(f[37] <= -0.20576497)
         {
            return 0.01053445;
         }
         else
         {
            if(f[10] <= -0.70286935)
            {
               return 0.01076668;
            }
            else
            {
               return -0.00459873;
            }
         }
      }
      else
      {
         if(f[13] <= -0.10180113)
         {
            if(f[13] <= -1.11088260)
            {
               return 0.00093939;
            }
            else
            {
               return -0.00933629;
            }
         }
         else
         {
            if(f[21] <= 0.11668579)
            {
               return 0.00203405;
            }
            else
            {
               return -0.00543282;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.14023067)
      {
         if(f[19] <= 0.38661643)
         {
            if(f[22] <= 0.43460765)
            {
               return 0.00136001;
            }
            else
            {
               return -0.00323611;
            }
         }
         else
         {
            return 0.00574150;
         }
      }
      else
      {
         if(f[21] <= -0.18788629)
         {
            return 0.01147237;
         }
         else
         {
            return -0.00908236;
         }
      }
   }
}

double AQ_M1_Tree_33(const double &f[])
{
   if(f[33] <= 0.06610468)
   {
      if(f[28] <= 2.92515188)
      {
         if(f[14] <= -0.78569487)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01198263;
         }
      }
      else
      {
         if(f[14] <= 0.16529903)
         {
            return -0.01228727;
         }
         else
         {
            return 0.00618518;
         }
      }
   }
   else
   {
      if(f[28] <= 1.85505538)
      {
         if(f[18] <= 0.28386016)
         {
            if(f[6] <= 15.57552106)
            {
               return 0.00224865;
            }
            else
            {
               return -0.00561705;
            }
         }
         else
         {
            if(f[12] <= 34.80920546)
            {
               return 0.00494043;
            }
            else
            {
               return -0.01113703;
            }
         }
      }
      else
      {
         if(f[17] <= 0.64504242)
         {
            if(f[26] <= 0.98417367)
            {
               return -0.00028819;
            }
            else
            {
               return 0.00269250;
            }
         }
         else
         {
            if(f[38] <= -0.26932403)
            {
               return 0.01565380;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M1_Tree_34(const double &f[])
{
   if(f[26] <= 1.02014410)
   {
      if(f[36] <= 0.01899735)
      {
         if(f[28] <= 2.12870781)
         {
            return -0.00241324;
         }
         else
         {
            if(f[21] <= 0.15207565)
            {
               return 0.00187637;
            }
            else
            {
               return 0.00829294;
            }
         }
      }
      else
      {
         if(f[12] <= 11.15170990)
         {
            if(f[20] <= 11.93463240)
            {
               return 0.01866192;
            }
            else
            {
               return 0.00151065;
            }
         }
         else
         {
            if(f[12] <= 21.79987856)
            {
               return -0.00293694;
            }
            else
            {
               return -0.00007611;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.50938663)
      {
         if(f[12] <= 34.46976249)
         {
            return 0.00145047;
         }
         else
         {
            return -0.00463156;
         }
      }
      else
      {
         if(f[29] <= -0.38489742)
         {
            return -0.00406450;
         }
         else
         {
            if(f[27] <= 0.02631579)
            {
               return 0.00097682;
            }
            else
            {
               return 0.01143491;
            }
         }
      }
   }
}

double AQ_M1_Tree_35(const double &f[])
{
   if(f[7] <= 2.28156961)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= 0.37427134)
         {
            if(f[6] <= 63.20385272)
            {
               return 0.00052393;
            }
            else
            {
               return 0.02518499;
            }
         }
         else
         {
            if(f[12] <= 9.71006745)
            {
               return 0.01699198;
            }
            else
            {
               return -0.00368760;
            }
         }
      }
      else
      {
         if(f[7] <= 1.32769285)
         {
            if(f[37] <= 0.25881905)
            {
               return 0.00305290;
            }
            else
            {
               return 0.01442373;
            }
         }
         else
         {
            if(f[13] <= -0.05599290)
            {
               return -0.00468502;
            }
            else
            {
               return 0.00512974;
            }
         }
      }
   }
   else
   {
      if(f[29] <= 0.92608201)
      {
         return 0.00000000;
      }
      else
      {
         if(f[19] <= 0.43316677)
         {
            if(f[13] <= 0.78114431)
            {
               return -0.02820420;
            }
            else
            {
               return -0.00327534;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M1_Tree_36(const double &f[])
{
   if(f[31] <= -0.81916801)
   {
      if(f[7] <= 0.64356435)
      {
         if(f[31] <= -1.16316568)
         {
            return -0.00229102;
         }
         else
         {
            if(f[23] <= 1.09686016)
            {
               return 0.00002643;
            }
            else
            {
               return 0.01718311;
            }
         }
      }
      else
      {
         return 0.01300698;
      }
   }
   else
   {
      if(f[21] <= -0.16843630)
      {
         if(f[27] <= 0.50000000)
         {
            if(f[29] <= -1.31759528)
            {
               return 0.00631383;
            }
            else
            {
               return -0.00226802;
            }
         }
         else
         {
            if(f[23] <= 0.96089080)
            {
               return -0.01261531;
            }
            else
            {
               return -0.00303607;
            }
         }
      }
      else
      {
         if(f[7] <= 2.14023067)
         {
            if(f[12] <= 21.21540989)
            {
               return -0.00091504;
            }
            else
            {
               return 0.00151813;
            }
         }
         else
         {
            if(f[18] <= -0.04777618)
            {
               return -0.00056436;
            }
            else
            {
               return -0.01319845;
            }
         }
      }
   }
}

double AQ_M1_Tree_37(const double &f[])
{
   if(f[24] <= 0.82556558)
   {
      if(f[32] <= -0.13422167)
      {
         if(f[20] <= 17.18362493)
         {
            return 0.00697616;
         }
         else
         {
            return -0.00070082;
         }
      }
      else
      {
         if(f[12] <= 22.42369420)
         {
            return -0.00581598;
         }
         else
         {
            return -0.00126203;
         }
      }
   }
   else
   {
      if(f[30] <= 0.36842105)
      {
         if(f[37] <= -0.75894213)
         {
            if(f[33] <= 2.41955020)
            {
               return 0.00657799;
            }
            else
            {
               return -0.00727055;
            }
         }
         else
         {
            if(f[16] <= -9.01475896)
            {
               return 0.00773523;
            }
            else
            {
               return -0.00368452;
            }
         }
      }
      else
      {
         if(f[37] <= 0.93585025)
         {
            if(f[31] <= -0.67793237)
            {
               return 0.01031399;
            }
            else
            {
               return 0.00053353;
            }
         }
         else
         {
            if(f[33] <= 3.35874839)
            {
               return 0.01089740;
            }
            else
            {
               return -0.00131061;
            }
         }
      }
   }
}

double AQ_M1_Tree_38(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[24] <= 0.81728942)
      {
         if(f[32] <= -1.28372231)
         {
            if(f[16] <= -1.12306238)
            {
               return 0.01216221;
            }
            else
            {
               return -0.00633224;
            }
         }
         else
         {
            if(f[13] <= -0.84646106)
            {
               return -0.00218781;
            }
            else
            {
               return -0.00957927;
            }
         }
      }
      else
      {
         if(f[16] <= 8.35864408)
         {
            if(f[21] <= 0.13782848)
            {
               return -0.00102390;
            }
            else
            {
               return 0.00374921;
            }
         }
         else
         {
            return -0.01436138;
         }
      }
   }
   else
   {
      if(f[12] <= 10.10108729)
      {
         return 0.00956599;
      }
      else
      {
         if(f[13] <= -0.01690520)
         {
            if(f[11] <= -0.00000000)
            {
               return 0.00238003;
            }
            else
            {
               return 0.02159061;
            }
         }
         else
         {
            if(f[13] <= -0.01111406)
            {
               return -0.01777027;
            }
            else
            {
               return 0.00091080;
            }
         }
      }
   }
}

double AQ_M1_Tree_39(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[20] <= 13.13358353)
      {
         if(f[26] <= 0.15901857)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01179220;
         }
      }
      else
      {
         if(f[37] <= 0.07627944)
         {
            if(f[8] <= 0.00000000)
            {
               return -0.00104608;
            }
            else
            {
               return -0.00843810;
            }
         }
         else
         {
            if(f[14] <= 0.25858878)
            {
               return -0.00222298;
            }
            else
            {
               return 0.00479975;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 12.20827858)
      {
         if(f[37] <= -0.13052619)
         {
            return 0.01517641;
         }
         else
         {
            return 0.00293315;
         }
      }
      else
      {
         if(f[31] <= -0.85204114)
         {
            if(f[22] <= 0.42754573)
            {
               return 0.01142792;
            }
            else
            {
               return -0.00015266;
            }
         }
         else
         {
            if(f[34] <= 0.80395444)
            {
               return -0.00164548;
            }
            else
            {
               return 0.00168453;
            }
         }
      }
   }
}

double AQ_M1_Tree_40(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[7] <= 2.28156961)
      {
         if(f[23] <= 1.13326312)
         {
            if(f[26] <= 1.03822971)
            {
               return -0.00135293;
            }
            else
            {
               return 0.00241324;
            }
         }
         else
         {
            if(f[13] <= -0.34698087)
            {
               return 0.00515554;
            }
            else
            {
               return -0.00002408;
            }
         }
      }
      else
      {
         if(f[20] <= 22.72125973)
         {
            return -0.01698421;
         }
         else
         {
            if(f[19] <= 0.17239442)
            {
               return 0.01242053;
            }
            else
            {
               return -0.01073910;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00648629;
      }
      else
      {
         if(f[10] <= 1.78743647)
         {
            if(f[18] <= -0.13676417)
            {
               return -0.00051231;
            }
            else
            {
               return 0.01236086;
            }
         }
         else
         {
            if(f[13] <= 2.19131746)
            {
               return -0.00502229;
            }
            else
            {
               return 0.01462674;
            }
         }
      }
   }
}

double AQ_M1_Tree_41(const double &f[])
{
   if(f[36] <= 0.01709296)
   {
      if(f[29] <= -0.35256631)
      {
         if(f[38] <= -0.83146961)
         {
            return -0.01252901;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[12] <= 11.19643126)
         {
            return -0.01519385;
         }
         else
         {
            if(f[22] <= 0.40425532)
            {
               return 0.00818209;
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
      if(f[32] <= -1.25076273)
      {
         if(f[38] <= -0.99275060)
         {
            return -0.01023881;
         }
         else
         {
            if(f[36] <= 0.01850096)
            {
               return -0.00775389;
            }
            else
            {
               return 0.00429059;
            }
         }
      }
      else
      {
         if(f[38] <= 0.96298784)
         {
            if(f[26] <= 1.03822971)
            {
               return -0.00111032;
            }
            else
            {
               return 0.00207213;
            }
         }
         else
         {
            if(f[15] <= 1.20357284)
            {
               return -0.00142070;
            }
            else
            {
               return -0.01372262;
            }
         }
      }
   }
}

double AQ_M1_Tree_42(const double &f[])
{
   if(f[36] <= 0.01950700)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[12] <= 28.44710575)
         {
            if(f[9] <= 20.54493877)
            {
               return 0.00141904;
            }
            else
            {
               return -0.00998397;
            }
         }
         else
         {
            if(f[33] <= 0.76521386)
            {
               return 0.01432930;
            }
            else
            {
               return -0.00138392;
            }
         }
      }
      else
      {
         if(f[12] <= 18.91861358)
         {
            return -0.00047881;
         }
         else
         {
            return 0.00876668;
         }
      }
   }
   else
   {
      if(f[29] <= -0.55625560)
      {
         if(f[34] <= 0.11898721)
         {
            return -0.01388933;
         }
         else
         {
            if(f[38] <= 0.20576497)
            {
               return -0.00008269;
            }
            else
            {
               return 0.00659141;
            }
         }
      }
      else
      {
         if(f[38] <= 0.72982065)
         {
            if(f[10] <= 2.34538906)
            {
               return -0.00025082;
            }
            else
            {
               return -0.01500319;
            }
         }
         else
         {
            return -0.00498607;
         }
      }
   }
}

double AQ_M1_Tree_43(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[7] <= 2.20508582)
      {
         if(f[32] <= 1.04017165)
         {
            if(f[31] <= -0.72880362)
            {
               return 0.00302815;
            }
            else
            {
               return -0.00140238;
            }
         }
         else
         {
            if(f[38] <= 0.96298784)
            {
               return 0.00211544;
            }
            else
            {
               return -0.00861458;
            }
         }
      }
      else
      {
         if(f[13] <= 0.49357979)
         {
            if(f[15] <= 0.80307996)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01943730;
            }
         }
         else
         {
            return 0.00127995;
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00676495;
      }
      else
      {
         if(f[10] <= 1.78743647)
         {
            if(f[18] <= -0.13324720)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01171434;
            }
         }
         else
         {
            if(f[7] <= 0.92291811)
            {
               return -0.01259143;
            }
            else
            {
               return 0.00486262;
            }
         }
      }
   }
}

double AQ_M1_Tree_44(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[38] <= -0.84915166)
      {
         if(f[12] <= 13.63417254)
         {
            return 0.01286169;
         }
         else
         {
            return 0.00061867;
         }
      }
      else
      {
         if(f[6] <= 60.68036220)
         {
            if(f[13] <= -0.84646106)
            {
               return -0.00053694;
            }
            else
            {
               return -0.00537306;
            }
         }
         else
         {
            return 0.02122681;
         }
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         if(f[38] <= 0.33172980)
         {
            return 0.00019527;
         }
         else
         {
            if(f[9] <= 38.54906963)
            {
               return 0.02680526;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[13] <= 0.01490947)
         {
            if(f[7] <= 0.47940659)
            {
               return 0.00128974;
            }
            else
            {
               return 0.01562257;
            }
         }
         else
         {
            if(f[36] <= 0.01967232)
            {
               return 0.00401357;
            }
            else
            {
               return -0.00072425;
            }
         }
      }
   }
}

double AQ_M1_Tree_45(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[10] <= -2.32619852)
      {
         if(f[24] <= 1.10019660)
         {
            return -0.01641808;
         }
         else
         {
            return 0.00164342;
         }
      }
      else
      {
         if(f[12] <= 48.63393147)
         {
            return -0.00047268;
         }
         else
         {
            if(f[10] <= -0.03012068)
            {
               return 0.01499178;
            }
            else
            {
               return -0.00871430;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[9] <= 17.19652695)
         {
            return -0.00528109;
         }
         else
         {
            if(f[23] <= 0.83361808)
            {
               return 0.02532194;
            }
            else
            {
               return 0.00842585;
            }
         }
      }
      else
      {
         if(f[22] <= 0.16571985)
         {
            if(f[37] <= 0.89194179)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02018621;
            }
         }
         else
         {
            if(f[13] <= 1.46488066)
            {
               return 0.01475236;
            }
            else
            {
               return -0.00782349;
            }
         }
      }
   }
}

double AQ_M1_Tree_46(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[20] <= 12.73812296)
      {
         if(f[13] <= -1.26194029)
         {
            return 0.00000000;
         }
         else
         {
            if(f[29] <= 0.67322789)
            {
               return -0.00321177;
            }
            else
            {
               return -0.01891865;
            }
         }
      }
      else
      {
         if(f[28] <= 2.24478195)
         {
            return -0.00371259;
         }
         else
         {
            if(f[38] <= 0.73727734)
            {
               return 0.00181915;
            }
            else
            {
               return -0.00522768;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.32483591)
      {
         if(f[20] <= 17.36359226)
         {
            if(f[32] <= -0.05229688)
            {
               return 0.00940006;
            }
            else
            {
               return 0.00046362;
            }
         }
         else
         {
            if(f[28] <= 3.22727273)
            {
               return -0.00203690;
            }
            else
            {
               return 0.00456312;
            }
         }
      }
      else
      {
         if(f[22] <= 0.28705589)
         {
            return 0.00670644;
         }
         else
         {
            return 0.00165486;
         }
      }
   }
}

double AQ_M1_Tree_47(const double &f[])
{
   if(f[36] <= 0.01709296)
   {
      if(f[15] <= 0.78206657)
      {
         if(f[27] <= 0.22535211)
         {
            return 0.00442740;
         }
         else
         {
            if(f[28] <= 2.34810860)
            {
               return -0.00845320;
            }
            else
            {
               return 0.00016286;
            }
         }
      }
      else
      {
         if(f[33] <= 3.59691675)
         {
            if(f[35] <= 1.69751283)
            {
               return 0.00337130;
            }
            else
            {
               return 0.01712218;
            }
         }
         else
         {
            if(f[34] <= 2.75074780)
            {
               return -0.00330467;
            }
            else
            {
               return 0.00837868;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.99940512)
      {
         if(f[38] <= 0.96298784)
         {
            if(f[13] <= -0.45227088)
            {
               return -0.00140144;
            }
            else
            {
               return 0.00106917;
            }
         }
         else
         {
            if(f[15] <= 1.20357284)
            {
               return -0.00021237;
            }
            else
            {
               return -0.01365777;
            }
         }
      }
      else
      {
         return -0.00915672;
      }
   }
}

double AQ_M1_Tree_48(const double &f[])
{
   if(f[36] <= 0.01709296)
   {
      if(f[21] <= 0.19175804)
      {
         if(f[23] <= 0.91623279)
         {
            return 0.00784038;
         }
         else
         {
            if(f[10] <= -0.16201317)
            {
               return -0.00520400;
            }
            else
            {
               return 0.00297823;
            }
         }
      }
      else
      {
         if(f[19] <= 0.22462019)
         {
            return 0.01872834;
         }
         else
         {
            return 0.00393003;
         }
      }
   }
   else
   {
      if(f[37] <= 0.98990319)
      {
         if(f[7] <= -0.92943836)
         {
            if(f[6] <= 60.68036220)
            {
               return -0.00307081;
            }
            else
            {
               return 0.01862178;
            }
         }
         else
         {
            if(f[7] <= -0.65480980)
            {
               return 0.00626243;
            }
            else
            {
               return -0.00010339;
            }
         }
      }
      else
      {
         if(f[23] <= 0.80565534)
         {
            if(f[19] <= 0.02063785)
            {
               return -0.00814858;
            }
            else
            {
               return 0.01437848;
            }
         }
         else
         {
            return -0.00823126;
         }
      }
   }
}

double AQ_M1_Tree_49(const double &f[])
{
   if(f[36] <= 0.01882683)
   {
      if(f[21] <= -0.15766986)
      {
         if(f[20] <= 42.55568291)
         {
            return -0.00452440;
         }
         else
         {
            if(f[36] <= 0.01277127)
            {
               return 0.01598015;
            }
            else
            {
               return -0.00041232;
            }
         }
      }
      else
      {
         if(f[33] <= 2.63189222)
         {
            if(f[37] <= 0.83743053)
            {
               return 0.00469242;
            }
            else
            {
               return 0.01569808;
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
      if(f[13] <= 0.38285103)
      {
         if(f[37] <= 0.07627944)
         {
            return -0.00297527;
         }
         else
         {
            if(f[12] <= 35.07261059)
            {
               return -0.00124652;
            }
            else
            {
               return 0.00826674;
            }
         }
      }
      else
      {
         if(f[13] <= 0.58340023)
         {
            if(f[12] <= 19.53036470)
            {
               return -0.00005677;
            }
            else
            {
               return 0.01114023;
            }
         }
         else
         {
            return -0.00019334;
         }
      }
   }
}

double AQ_M1_Tree_50(const double &f[])
{
   if(f[13] <= 1.45371158)
   {
      if(f[38] <= 0.71473537)
      {
         if(f[16] <= -9.01475896)
         {
            if(f[9] <= 44.89271797)
            {
               return 0.01094523;
            }
            else
            {
               return -0.00612269;
            }
         }
         else
         {
            return 0.00001234;
         }
      }
      else
      {
         if(f[19] <= 0.01371823)
         {
            if(f[36] <= 0.02498706)
            {
               return -0.00614299;
            }
            else
            {
               return 0.00482455;
            }
         }
         else
         {
            if(f[37] <= 0.23768589)
            {
               return -0.00956160;
            }
            else
            {
               return 0.00012294;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01682867;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[12] <= 48.76256546)
            {
               return 0.01135441;
            }
            else
            {
               return -0.00544883;
            }
         }
         else
         {
            if(f[22] <= 0.17895914)
            {
               return 0.00635976;
            }
            else
            {
               return -0.00364160;
            }
         }
      }
   }
}

double AQ_M1_Tree_51(const double &f[])
{
   if(f[13] <= 1.15316143)
   {
      if(f[13] <= 1.12638495)
      {
         if(f[31] <= -0.30029563)
         {
            if(f[37] <= 0.78661891)
            {
               return 0.00411912;
            }
            else
            {
               return -0.00222959;
            }
         }
         else
         {
            if(f[37] <= 0.00000000)
            {
               return -0.00245746;
            }
            else
            {
               return 0.00077587;
            }
         }
      }
      else
      {
         return -0.02161741;
      }
   }
   else
   {
      if(f[9] <= 18.31980472)
      {
         if(f[13] <= 1.63095634)
         {
            if(f[10] <= 0.36120823)
            {
               return 0.01227192;
            }
            else
            {
               return -0.00586780;
            }
         }
         else
         {
            return -0.01067037;
         }
      }
      else
      {
         if(f[9] <= 25.58492731)
         {
            if(f[12] <= 48.63393147)
            {
               return 0.01246053;
            }
            else
            {
               return -0.00641540;
            }
         }
         else
         {
            if(f[37] <= -0.29026741)
            {
               return 0.00687526;
            }
            else
            {
               return -0.00295959;
            }
         }
      }
   }
}

double AQ_M1_Tree_52(const double &f[])
{
   if(f[36] <= 0.01899735)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[36] <= 0.00708686)
         {
            if(f[32] <= 2.03475095)
            {
               return 0.01399445;
            }
            else
            {
               return -0.00553953;
            }
         }
         else
         {
            return -0.00240463;
         }
      }
      else
      {
         if(f[9] <= 18.97894754)
         {
            return -0.00009775;
         }
         else
         {
            if(f[6] <= 37.06223619)
            {
               return 0.01116943;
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
      if(f[38] <= 0.96298784)
      {
         if(f[9] <= 48.85309390)
         {
            return -0.00003020;
         }
         else
         {
            return -0.00531892;
         }
      }
      else
      {
         if(f[19] <= 0.13600791)
         {
            if(f[36] <= 0.02272749)
            {
               return -0.01632528;
            }
            else
            {
               return 0.00168860;
            }
         }
         else
         {
            if(f[16] <= -2.50839431)
            {
               return 0.00336025;
            }
            else
            {
               return -0.01485066;
            }
         }
      }
   }
}

double AQ_M1_Tree_53(const double &f[])
{
   if(f[12] <= 22.12569850)
   {
      if(f[33] <= 1.97928628)
      {
         if(f[12] <= 20.76061470)
         {
            if(f[7] <= 0.06047138)
            {
               return 0.00320321;
            }
            else
            {
               return -0.00134133;
            }
         }
         else
         {
            if(f[7] <= -1.67056174)
            {
               return 0.01956858;
            }
            else
            {
               return -0.00692096;
            }
         }
      }
      else
      {
         if(f[10] <= -1.20551201)
         {
            if(f[15] <= 0.16619128)
            {
               return 0.01250862;
            }
            else
            {
               return -0.00609513;
            }
         }
         else
         {
            if(f[14] <= 2.30807132)
            {
               return -0.00631446;
            }
            else
            {
               return 0.00323543;
            }
         }
      }
   }
   else
   {
      if(f[32] <= 0.83138863)
      {
         return -0.00005229;
      }
      else
      {
         if(f[32] <= 1.51930236)
         {
            return 0.00720537;
         }
         else
         {
            if(f[37] <= -0.81279832)
            {
               return -0.00681626;
            }
            else
            {
               return 0.00172623;
            }
         }
      }
   }
}

double AQ_M1_Tree_54(const double &f[])
{
   if(f[12] <= 21.79987856)
   {
      if(f[34] <= 0.83040502)
      {
         if(f[18] <= 0.02498571)
         {
            return -0.00076790;
         }
         else
         {
            if(f[10] <= 0.90370397)
            {
               return -0.00494023;
            }
            else
            {
               return -0.01693865;
            }
         }
      }
      else
      {
         if(f[20] <= 27.80631540)
         {
            return 0.00210250;
         }
         else
         {
            if(f[38] <= -0.27982901)
            {
               return 0.00163637;
            }
            else
            {
               return -0.00569214;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.13280531)
      {
         if(f[16] <= -6.96448500)
         {
            if(f[13] <= 0.22846855)
            {
               return -0.00311392;
            }
            else
            {
               return 0.01324939;
            }
         }
         else
         {
            return -0.00513974;
         }
      }
      else
      {
         if(f[10] <= -0.77136564)
         {
            if(f[12] <= 45.58187941)
            {
               return 0.00355194;
            }
            else
            {
               return 0.01712747;
            }
         }
         else
         {
            return 0.00040483;
         }
      }
   }
}

double AQ_M1_Tree_55(const double &f[])
{
   if(f[13] <= 2.19131746)
   {
      if(f[34] <= 2.97476882)
      {
         if(f[10] <= 1.03211200)
         {
            if(f[12] <= 35.07261059)
            {
               return -0.00080659;
            }
            else
            {
               return 0.00304005;
            }
         }
         else
         {
            if(f[10] <= 1.30760695)
            {
               return -0.00902371;
            }
            else
            {
               return -0.00088312;
            }
         }
      }
      else
      {
         if(f[13] <= -0.58724046)
         {
            if(f[33] <= 3.88211232)
            {
               return -0.00458581;
            }
            else
            {
               return 0.00467655;
            }
         }
         else
         {
            if(f[22] <= 0.28232190)
            {
               return 0.00749933;
            }
            else
            {
               return -0.00001113;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 1.84561993)
      {
         return 0.02234899;
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_M1_Tree_56(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[20] <= 12.73812296)
      {
         if(f[29] <= 1.19085401)
         {
            if(f[21] <= -0.02412191)
            {
               return -0.01365342;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.01920976;
         }
      }
      else
      {
         if(f[38] <= 0.79989897)
         {
            if(f[12] <= 19.87094257)
            {
               return 0.00350692;
            }
            else
            {
               return -0.00130848;
            }
         }
         else
         {
            if(f[12] <= 43.85812398)
            {
               return -0.00756242;
            }
            else
            {
               return 0.01285100;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 38.88038927)
      {
         if(f[20] <= 12.20827858)
         {
            if(f[28] <= 2.76859490)
            {
               return 0.01480472;
            }
            else
            {
               return 0.00013889;
            }
         }
         else
         {
            if(f[12] <= 21.09132405)
            {
               return -0.00270049;
            }
            else
            {
               return 0.00142380;
            }
         }
      }
      else
      {
         return 0.00632606;
      }
   }
}

double AQ_M1_Tree_57(const double &f[])
{
   if(f[31] <= -0.81916801)
   {
      if(f[7] <= -0.91567426)
      {
         if(f[15] <= -2.23675333)
         {
            return 0.00133069;
         }
         else
         {
            return -0.00919958;
         }
      }
      else
      {
         if(f[36] <= 0.08490628)
         {
            if(f[25] <= 0.63888889)
            {
               return 0.01215893;
            }
            else
            {
               return 0.00016942;
            }
         }
         else
         {
            return 0.01590444;
         }
      }
   }
   else
   {
      if(f[7] <= 2.28156961)
      {
         if(f[38] <= 0.86046864)
         {
            if(f[15] <= 3.36557217)
            {
               return -0.00019754;
            }
            else
            {
               return 0.00483085;
            }
         }
         else
         {
            if(f[15] <= 1.24775353)
            {
               return -0.00018983;
            }
            else
            {
               return -0.00865907;
            }
         }
      }
      else
      {
         if(f[10] <= 1.92516779)
         {
            if(f[36] <= 0.01633454)
            {
               return 0.00481902;
            }
            else
            {
               return -0.01589466;
            }
         }
         else
         {
            return 0.00075882;
         }
      }
   }
}

double AQ_M1_Tree_58(const double &f[])
{
   if(f[7] <= 2.28156961)
   {
      if(f[10] <= -2.25349377)
      {
         if(f[21] <= -0.06398105)
         {
            return 0.00419413;
         }
         else
         {
            if(f[38] <= -0.77296446)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01908971;
            }
         }
      }
      else
      {
         if(f[7] <= 0.97388978)
         {
            if(f[7] <= 0.37427134)
            {
               return 0.00104524;
            }
            else
            {
               return -0.00342235;
            }
         }
         else
         {
            if(f[10] <= -1.09187349)
            {
               return 0.02265955;
            }
            else
            {
               return 0.00203953;
            }
         }
      }
   }
   else
   {
      if(f[21] <= 0.06530804)
      {
         if(f[24] <= 1.13609888)
         {
            return 0.01031022;
         }
         else
         {
            return -0.00512099;
         }
      }
      else
      {
         if(f[9] <= 44.89271797)
         {
            if(f[9] <= 26.43195542)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02209824;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M1_Tree_59(const double &f[])
{
   if(f[13] <= 0.38285103)
   {
      if(f[36] <= 0.04376253)
      {
         if(f[7] <= -0.05390597)
         {
            return 0.00244771;
         }
         else
         {
            if(f[12] <= 38.98257459)
            {
               return -0.00314493;
            }
            else
            {
               return 0.01358462;
            }
         }
      }
      else
      {
         if(f[21] <= 0.21926238)
         {
            if(f[32] <= -1.25076273)
            {
               return 0.00206174;
            }
            else
            {
               return -0.00494295;
            }
         }
         else
         {
            return 0.00108046;
         }
      }
   }
   else
   {
      if(f[20] <= 17.55185409)
      {
         if(f[7] <= 0.50342712)
         {
            if(f[12] <= 37.81989636)
            {
               return 0.01164218;
            }
            else
            {
               return -0.00495037;
            }
         }
         else
         {
            if(f[13] <= 1.31589492)
            {
               return -0.00483018;
            }
            else
            {
               return 0.00786286;
            }
         }
      }
      else
      {
         if(f[34] <= 0.70500727)
         {
            return -0.00421572;
         }
         else
         {
            return 0.00208280;
         }
      }
   }
}

double AQ_M1_Tree_60(const double &f[])
{
   if(f[13] <= 0.30752835)
   {
      if(f[13] <= 0.20570843)
      {
         if(f[20] <= 13.02001877)
         {
            if(f[12] <= 38.06287287)
            {
               return -0.00766336;
            }
            else
            {
               return 0.00827184;
            }
         }
         else
         {
            if(f[6] <= 60.68036220)
            {
               return -0.00000774;
            }
            else
            {
               return 0.01762583;
            }
         }
      }
      else
      {
         if(f[36] <= 0.02752537)
         {
            return 0.00143865;
         }
         else
         {
            if(f[23] <= 0.79309473)
            {
               return 0.00916397;
            }
            else
            {
               return -0.01392382;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         if(f[36] <= 0.03074677)
         {
            return -0.00007466;
         }
         else
         {
            return 0.01983601;
         }
      }
      else
      {
         if(f[7] <= -0.91567426)
         {
            return -0.00337586;
         }
         else
         {
            if(f[7] <= -0.23720363)
            {
               return 0.00611403;
            }
            else
            {
               return 0.00025731;
            }
         }
      }
   }
}

double AQ_M1_Tree_61(const double &f[])
{
   if(f[31] <= -0.81916801)
   {
      if(f[17] <= -0.79000328)
      {
         return -0.00436258;
      }
      else
      {
         if(f[33] <= 0.96055024)
         {
            return 0.00020793;
         }
         else
         {
            if(f[6] <= 15.66458558)
            {
               return 0.02023251;
            }
            else
            {
               return 0.00721883;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 15.48530575)
      {
         if(f[16] <= -2.39417947)
         {
            if(f[19] <= -0.24230759)
            {
               return 0.00371068;
            }
            else
            {
               return -0.01512479;
            }
         }
         else
         {
            if(f[24] <= 0.70400320)
            {
               return -0.00721238;
            }
            else
            {
               return -0.00056299;
            }
         }
      }
      else
      {
         if(f[8] <= -0.00000000)
         {
            if(f[28] <= 2.43118976)
            {
               return -0.00107204;
            }
            else
            {
               return 0.00361493;
            }
         }
         else
         {
            if(f[36] <= 0.01967232)
            {
               return 0.00313444;
            }
            else
            {
               return -0.00189720;
            }
         }
      }
   }
}

double AQ_M1_Tree_62(const double &f[])
{
   if(f[13] <= 1.40971230)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[12] <= 48.76256546)
         {
            if(f[12] <= 36.24501004)
            {
               return -0.00145654;
            }
            else
            {
               return -0.00658266;
            }
         }
         else
         {
            return 0.01183925;
         }
      }
      else
      {
         if(f[19] <= -0.08848058)
         {
            if(f[23] <= 0.94782150)
            {
               return -0.00667465;
            }
            else
            {
               return 0.00046221;
            }
         }
         else
         {
            if(f[0] <= 0.64750000)
            {
               return -0.00270267;
            }
            else
            {
               return 0.00276269;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.34928963)
      {
         return -0.01800693;
      }
      else
      {
         if(f[37] <= -0.29026741)
         {
            if(f[7] <= -0.63183734)
            {
               return 0.02183955;
            }
            else
            {
               return 0.00477199;
            }
         }
         else
         {
            if(f[23] <= 1.07320403)
            {
               return 0.00287834;
            }
            else
            {
               return -0.00674380;
            }
         }
      }
   }
}

double AQ_M1_Tree_63(const double &f[])
{
   if(f[10] <= -2.49663689)
   {
      if(f[24] <= 1.15534105)
      {
         if(f[38] <= -0.74455857)
         {
            return 0.00000000;
         }
         else
         {
            if(f[32] <= -0.36111158)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02717238;
            }
         }
      }
      else
      {
         return 0.00363996;
      }
   }
   else
   {
      if(f[24] <= 0.78105624)
      {
         if(f[30] <= 0.61981108)
         {
            if(f[11] <= -0.00000000)
            {
               return -0.00284891;
            }
            else
            {
               return 0.00366000;
            }
         }
         else
         {
            if(f[38] <= 0.25881905)
            {
               return 0.00026592;
            }
            else
            {
               return -0.00733448;
            }
         }
      }
      else
      {
         if(f[34] <= 2.56791837)
         {
            if(f[16] <= 7.80828422)
            {
               return 0.00026377;
            }
            else
            {
               return -0.00822314;
            }
         }
         else
         {
            if(f[16] <= -0.54529829)
            {
               return 0.00034830;
            }
            else
            {
               return 0.00565464;
            }
         }
      }
   }
}

double AQ_M1_Tree_64(const double &f[])
{
   if(f[38] <= 0.97854064)
   {
      if(f[16] <= 9.40209695)
      {
         if(f[7] <= 1.02781443)
         {
            if(f[7] <= 0.31524294)
            {
               return 0.00059498;
            }
            else
            {
               return -0.00275384;
            }
         }
         else
         {
            if(f[36] <= 0.07769743)
            {
               return 0.00137448;
            }
            else
            {
               return 0.00819793;
            }
         }
      }
      else
      {
         if(f[37] <= -0.49049438)
         {
            if(f[6] <= 56.84663016)
            {
               return 0.00711408;
            }
            else
            {
               return -0.01315495;
            }
         }
         else
         {
            if(f[31] <= 0.20307454)
            {
               return 0.00176224;
            }
            else
            {
               return -0.01448052;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.59722222)
      {
         return 0.00000000;
      }
      else
      {
         if(f[16] <= -4.97402386)
         {
            return 0.00000000;
         }
         else
         {
            if(f[6] <= 38.36711949)
            {
               return -0.01651722;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M1_Tree_65(const double &f[])
{
   if(f[7] <= -0.05390597)
   {
      if(f[6] <= 14.95485376)
      {
         if(f[6] <= 12.48219323)
         {
            if(f[25] <= 0.82025289)
            {
               return 0.00866134;
            }
            else
            {
               return -0.00494701;
            }
         }
         else
         {
            return -0.00867771;
         }
      }
      else
      {
         if(f[7] <= -0.98293203)
         {
            if(f[6] <= 63.20385272)
            {
               return -0.00083618;
            }
            else
            {
               return 0.02438056;
            }
         }
         else
         {
            if(f[28] <= 1.88333333)
            {
               return -0.00332747;
            }
            else
            {
               return 0.00508442;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 0.99186397)
      {
         if(f[6] <= 33.98252651)
         {
            return -0.00273981;
         }
         else
         {
            return 0.00628805;
         }
      }
      else
      {
         if(f[10] <= -0.99609450)
         {
            return 0.01825099;
         }
         else
         {
            if(f[16] <= 7.39297156)
            {
               return 0.00280716;
            }
            else
            {
               return -0.00323284;
            }
         }
      }
   }
}

double AQ_M1_Tree_66(const double &f[])
{
   if(f[13] <= -0.29727415)
   {
      if(f[24] <= 2.27211375)
      {
         if(f[36] <= 0.03201996)
         {
            if(f[6] <= 55.48705103)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02011475;
            }
         }
         else
         {
            if(f[16] <= 6.17377988)
            {
               return -0.00297456;
            }
            else
            {
               return -0.01367696;
            }
         }
      }
      else
      {
         return 0.00875435;
      }
   }
   else
   {
      if(f[20] <= 18.24814760)
      {
         if(f[16] <= -0.23182074)
         {
            if(f[10] <= 0.36120823)
            {
               return 0.00889346;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[23] <= 1.14225929)
            {
               return 0.00180642;
            }
            else
            {
               return -0.01178416;
            }
         }
      }
      else
      {
         if(f[28] <= 3.26069702)
         {
            return -0.00095937;
         }
         else
         {
            if(f[36] <= 0.02631024)
            {
               return -0.00141910;
            }
            else
            {
               return 0.00751729;
            }
         }
      }
   }
}

double AQ_M1_Tree_67(const double &f[])
{
   if(f[31] <= -0.72880362)
   {
      if(f[7] <= 0.97388978)
      {
         if(f[27] <= 0.53640862)
         {
            return 0.00460616;
         }
         else
         {
            if(f[30] <= 0.14547696)
            {
               return -0.00985829;
            }
            else
            {
               return 0.00103078;
            }
         }
      }
      else
      {
         return 0.01160877;
      }
   }
   else
   {
      if(f[21] <= -0.15766986)
      {
         if(f[38] <= 0.30070580)
         {
            if(f[36] <= 0.06603456)
            {
               return -0.00261851;
            }
            else
            {
               return -0.00914213;
            }
         }
         else
         {
            if(f[36] <= 0.03483885)
            {
               return -0.00221082;
            }
            else
            {
               return 0.00586138;
            }
         }
      }
      else
      {
         if(f[10] <= -2.25349377)
         {
            if(f[21] <= -0.06398105)
            {
               return 0.00892011;
            }
            else
            {
               return -0.01234182;
            }
         }
         else
         {
            if(f[9] <= 58.10706121)
            {
               return 0.00063745;
            }
            else
            {
               return -0.01669681;
            }
         }
      }
   }
}

double AQ_M1_Tree_68(const double &f[])
{
   if(f[0] <= 0.83850000)
   {
      if(f[7] <= -2.89419498)
      {
         if(f[10] <= -1.09187349)
         {
            if(f[20] <= 24.06044610)
            {
               return 0.01295614;
            }
            else
            {
               return -0.00810805;
            }
         }
         else
         {
            return 0.02740657;
         }
      }
      else
      {
         if(f[36] <= 0.01552173)
         {
            if(f[7] <= -0.04356518)
            {
               return 0.00610423;
            }
            else
            {
               return -0.00043296;
            }
         }
         else
         {
            if(f[7] <= -1.03467021)
            {
               return -0.00273720;
            }
            else
            {
               return 0.00020129;
            }
         }
      }
   }
   else
   {
      if(f[10] <= -0.89703194)
      {
         if(f[12] <= 34.46976249)
         {
            return -0.01354611;
         }
         else
         {
            return 0.00223734;
         }
      }
      else
      {
         if(f[18] <= 0.22889565)
         {
            if(f[7] <= 0.20632423)
            {
               return 0.00409432;
            }
            else
            {
               return -0.00286588;
            }
         }
         else
         {
            return -0.01112930;
         }
      }
   }
}

double AQ_M1_Tree_69(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[23] <= 1.24029592)
      {
         if(f[37] <= 0.11969653)
         {
            if(f[27] <= 0.02222222)
            {
               return -0.01100697;
            }
            else
            {
               return -0.00173099;
            }
         }
         else
         {
            if(f[15] <= -1.14667687)
            {
               return -0.00422255;
            }
            else
            {
               return 0.00192896;
            }
         }
      }
      else
      {
         if(f[30] <= 0.79268293)
         {
            return 0.00000000;
         }
         else
         {
            if(f[25] <= 0.97097206)
            {
               return 0.01484106;
            }
            else
            {
               return -0.00647576;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 1.20587731)
      {
         if(f[13] <= 0.58340023)
         {
            if(f[36] <= 0.06888749)
            {
               return 0.00078647;
            }
            else
            {
               return 0.01238699;
            }
         }
         else
         {
            if(f[37] <= -0.29026741)
            {
               return 0.00471303;
            }
            else
            {
               return -0.00148939;
            }
         }
      }
      else
      {
         return -0.00415742;
      }
   }
}

double AQ_M1_Tree_70(const double &f[])
{
   if(f[26] <= 1.65906922)
   {
      if(f[26] <= 1.03822971)
      {
         if(f[34] <= 2.56791837)
         {
            if(f[25] <= 0.56923077)
            {
               return 0.00170184;
            }
            else
            {
               return -0.00156026;
            }
         }
         else
         {
            if(f[22] <= 0.28705589)
            {
               return 0.00397902;
            }
            else
            {
               return -0.00049980;
            }
         }
      }
      else
      {
         if(f[37] <= 0.00000000)
         {
            if(f[31] <= -0.45970197)
            {
               return 0.02022587;
            }
            else
            {
               return -0.00101218;
            }
         }
         else
         {
            if(f[8] <= 0.00000000)
            {
               return 0.00276608;
            }
            else
            {
               return 0.00959101;
            }
         }
      }
   }
   else
   {
      if(f[0] <= 0.81950000)
      {
         return -0.00012605;
      }
      else
      {
         if(f[24] <= 2.03843099)
         {
            if(f[25] <= 0.87878788)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02157725;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M1_Tree_71(const double &f[])
{
   if(f[13] <= -0.52215592)
   {
      if(f[21] <= 0.20396594)
      {
         if(f[6] <= 55.48705103)
         {
            if(f[12] <= 38.76808109)
            {
               return -0.00510973;
            }
            else
            {
               return 0.00246976;
            }
         }
         else
         {
            return 0.01519053;
         }
      }
      else
      {
         if(f[19] <= 0.33130846)
         {
            if(f[10] <= -2.25349377)
            {
               return -0.01459364;
            }
            else
            {
               return 0.00794857;
            }
         }
         else
         {
            if(f[14] <= 1.93396022)
            {
               return -0.01340931;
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
      if(f[12] <= 10.10108729)
      {
         return 0.00640139;
      }
      else
      {
         if(f[7] <= -0.04356518)
         {
            if(f[33] <= 1.70448675)
            {
               return 0.00374728;
            }
            else
            {
               return -0.00179299;
            }
         }
         else
         {
            if(f[9] <= 17.13662526)
            {
               return -0.00500827;
            }
            else
            {
               return 0.00051303;
            }
         }
      }
   }
}

double AQ_M1_Tree_72(const double &f[])
{
   if(f[13] <= 0.34740447)
   {
      if(f[16] <= 9.40209695)
      {
         if(f[11] <= 0.00000000)
         {
            if(f[12] <= 13.35828804)
            {
               return 0.00431930;
            }
            else
            {
               return -0.00071797;
            }
         }
         else
         {
            if(f[36] <= 0.03917163)
            {
               return 0.00093161;
            }
            else
            {
               return -0.00769051;
            }
         }
      }
      else
      {
         if(f[13] <= -0.04833708)
         {
            return -0.01580221;
         }
         else
         {
            return 0.00032651;
         }
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         if(f[36] <= 0.03275876)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02193416;
         }
      }
      else
      {
         if(f[22] <= 0.16770954)
         {
            if(f[38] <= 0.25881905)
            {
               return 0.00130444;
            }
            else
            {
               return 0.00718429;
            }
         }
         else
         {
            if(f[24] <= 1.39425521)
            {
               return 0.00059576;
            }
            else
            {
               return -0.00473377;
            }
         }
      }
   }
}

double AQ_M1_Tree_73(const double &f[])
{
   if(f[7] <= 2.28156961)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= -0.05390597)
         {
            if(f[0] <= 0.62050000)
            {
               return -0.00431453;
            }
            else
            {
               return 0.00126046;
            }
         }
         else
         {
            if(f[31] <= 1.84550066)
            {
               return -0.00239044;
            }
            else
            {
               return 0.00523547;
            }
         }
      }
      else
      {
         if(f[7] <= 1.32769285)
         {
            if(f[24] <= 0.56546476)
            {
               return -0.00312795;
            }
            else
            {
               return 0.00896819;
            }
         }
         else
         {
            if(f[9] <= 32.94000888)
            {
               return -0.00336520;
            }
            else
            {
               return 0.00742361;
            }
         }
      }
   }
   else
   {
      if(f[31] <= -0.60888020)
      {
         return 0.01288520;
      }
      else
      {
         if(f[10] <= 1.85258284)
         {
            if(f[26] <= 1.03822971)
            {
               return -0.01828584;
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

double AQ_M1_Tree_74(const double &f[])
{
   if(f[7] <= 1.02781443)
   {
      if(f[7] <= 0.37427134)
      {
         return 0.00064700;
      }
      else
      {
         if(f[33] <= 1.02588954)
         {
            return -0.00585853;
         }
         else
         {
            if(f[13] <= 0.02701280)
            {
               return 0.00414164;
            }
            else
            {
               return -0.00359201;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.08541882)
      {
         if(f[7] <= 1.39919395)
         {
            if(f[10] <= -0.34633788)
            {
               return 0.01639017;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[36] <= 0.02238654)
            {
               return 0.00655493;
            }
            else
            {
               return -0.00993144;
            }
         }
      }
      else
      {
         if(f[12] <= 20.46853850)
         {
            if(f[13] <= 0.82060497)
            {
               return 0.00339076;
            }
            else
            {
               return -0.01544021;
            }
         }
         else
         {
            if(f[12] <= 23.64891426)
            {
               return 0.01634804;
            }
            else
            {
               return 0.00445491;
            }
         }
      }
   }
}

double AQ_M1_Tree_75(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[16] <= 9.40209695)
      {
         if(f[6] <= 60.68036220)
         {
            if(f[24] <= 2.16293831)
            {
               return -0.00108813;
            }
            else
            {
               return 0.00465499;
            }
         }
         else
         {
            return 0.01969095;
         }
      }
      else
      {
         if(f[10] <= 1.88617355)
         {
            return -0.01591807;
         }
         else
         {
            return 0.00353422;
         }
      }
   }
   else
   {
      if(f[22] <= 0.50410948)
      {
         if(f[34] <= 2.32483591)
         {
            if(f[12] <= 19.17110839)
            {
               return -0.00301729;
            }
            else
            {
               return 0.00153493;
            }
         }
         else
         {
            if(f[18] <= 0.25789128)
            {
               return 0.00683311;
            }
            else
            {
               return -0.00546174;
            }
         }
      }
      else
      {
         if(f[25] <= 0.55813953)
         {
            return 0.00757245;
         }
         else
         {
            if(f[19] <= 0.39247719)
            {
               return -0.00789226;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M1_Tree_76(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[25] <= 0.99584822)
      {
         if(f[0] <= 0.63150000)
         {
            if(f[29] <= -1.07275569)
            {
               return 0.00703402;
            }
            else
            {
               return -0.00327829;
            }
         }
         else
         {
            if(f[10] <= 0.98492147)
            {
               return 0.00093316;
            }
            else
            {
               return -0.00138287;
            }
         }
      }
      else
      {
         if(f[27] <= 0.07894737)
         {
            if(f[30] <= 0.76368518)
            {
               return 0.01375644;
            }
            else
            {
               return -0.00478248;
            }
         }
         else
         {
            return -0.00778394;
         }
      }
   }
   else
   {
      if(f[13] <= 1.46488066)
      {
         return 0.01685769;
      }
      else
      {
         if(f[9] <= 17.53486437)
         {
            if(f[38] <= -0.56457333)
            {
               return 0.00364937;
            }
            else
            {
               return -0.00969929;
            }
         }
         else
         {
            if(f[10] <= 1.21804180)
            {
               return 0.00874894;
            }
            else
            {
               return 0.00068952;
            }
         }
      }
   }
}

double AQ_M1_Tree_77(const double &f[])
{
   if(f[19] <= 0.38661643)
   {
      if(f[7] <= 2.01885379)
      {
         if(f[7] <= 1.02781443)
         {
            if(f[7] <= 0.41638475)
            {
               return -0.00003901;
            }
            else
            {
               return -0.00365313;
            }
         }
         else
         {
            if(f[13] <= 1.52090340)
            {
               return 0.00123474;
            }
            else
            {
               return 0.01360144;
            }
         }
      }
      else
      {
         if(f[20] <= 26.80297850)
         {
            if(f[21] <= 0.14634628)
            {
               return -0.00410746;
            }
            else
            {
               return -0.02367680;
            }
         }
         else
         {
            if(f[19] <= 0.22462019)
            {
               return 0.01003139;
            }
            else
            {
               return -0.00856060;
            }
         }
      }
   }
   else
   {
      if(f[38] <= -0.33172980)
      {
         if(f[32] <= 1.78279029)
         {
            return 0.02116537;
         }
         else
         {
            return 0.00291097;
         }
      }
      else
      {
         if(f[24] <= 0.72415373)
         {
            return -0.01133337;
         }
         else
         {
            return 0.00198530;
         }
      }
   }
}

double AQ_M1_Tree_78(const double &f[])
{
   if(f[37] <= 0.99512552)
   {
      if(f[7] <= 2.28156961)
      {
         if(f[7] <= 1.02781443)
         {
            if(f[6] <= 63.20385272)
            {
               return -0.00015858;
            }
            else
            {
               return 0.02164140;
            }
         }
         else
         {
            if(f[38] <= 0.51877326)
            {
               return 0.00436230;
            }
            else
            {
               return -0.00161548;
            }
         }
      }
      else
      {
         if(f[29] <= 0.92608201)
         {
            if(f[37] <= -0.60003554)
            {
               return -0.01089116;
            }
            else
            {
               return 0.00435265;
            }
         }
         else
         {
            return -0.01483258;
         }
      }
   }
   else
   {
      if(f[23] <= 0.81161214)
      {
         if(f[25] <= 0.86111111)
         {
            return 0.01533466;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[15] <= -1.94953671)
         {
            return 0.00000000;
         }
         else
         {
            if(f[8] <= 0.00000000)
            {
               return -0.01556951;
            }
            else
            {
               return -0.00349316;
            }
         }
      }
   }
}

double AQ_M1_Tree_79(const double &f[])
{
   if(f[34] <= 0.71149919)
   {
      if(f[12] <= 21.86562774)
      {
         if(f[29] <= 0.22192733)
         {
            if(f[7] <= -1.60781382)
            {
               return 0.01867840;
            }
            else
            {
               return -0.00137964;
            }
         }
         else
         {
            if(f[27] <= 0.10180476)
            {
               return -0.00131432;
            }
            else
            {
               return -0.00944124;
            }
         }
      }
      else
      {
         if(f[32] <= -0.81418210)
         {
            if(f[34] <= 0.15777113)
            {
               return -0.01651333;
            }
            else
            {
               return -0.00266063;
            }
         }
         else
         {
            if(f[7] <= 2.14023067)
            {
               return 0.00282859;
            }
            else
            {
               return -0.01230195;
            }
         }
      }
   }
   else
   {
      if(f[27] <= 0.02380207)
      {
         if(f[6] <= 36.30869345)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01142757;
         }
      }
      else
      {
         if(f[7] <= 1.04740386)
         {
            return 0.00029815;
         }
         else
         {
            return 0.00363639;
         }
      }
   }
}

double AQ_M1_Tree_80(const double &f[])
{
   if(f[24] <= 0.78105624)
   {
      if(f[32] <= -0.13422167)
      {
         if(f[31] <= 0.45899630)
         {
            return 0.00393594;
         }
         else
         {
            return -0.00397117;
         }
      }
      else
      {
         if(f[18] <= 0.31703465)
         {
            if(f[12] <= 40.03281267)
            {
               return -0.00538564;
            }
            else
            {
               return 0.00308390;
            }
         }
         else
         {
            if(f[34] <= 1.78154827)
            {
               return 0.01201180;
            }
            else
            {
               return -0.00301927;
            }
         }
      }
   }
   else
   {
      if(f[15] <= -3.29345969)
      {
         if(f[25] <= 0.63888889)
         {
            return 0.00355022;
         }
         else
         {
            return -0.00836290;
         }
      }
      else
      {
         if(f[34] <= 3.03252779)
         {
            if(f[7] <= -0.02342870)
            {
               return 0.00172644;
            }
            else
            {
               return -0.00083347;
            }
         }
         else
         {
            if(f[24] <= 1.80926723)
            {
               return 0.00428947;
            }
            else
            {
               return -0.00305570;
            }
         }
      }
   }
}

double AQ_M1_Tree_81(const double &f[])
{
   if(f[38] <= 0.99702681)
   {
      if(f[13] <= 2.19131746)
      {
         if(f[19] <= 0.38661643)
         {
            if(f[22] <= 0.47341080)
            {
               return 0.00031271;
            }
            else
            {
               return -0.00395570;
            }
         }
         else
         {
            if(f[38] <= 0.00000000)
            {
               return 0.00773360;
            }
            else
            {
               return -0.00193393;
            }
         }
      }
      else
      {
         if(f[33] <= 4.99984509)
         {
            return 0.02234076;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[30] <= 0.40687029)
      {
         if(f[33] <= 0.56576315)
         {
            return -0.00715397;
         }
         else
         {
            if(f[31] <= 0.23680818)
            {
               return 0.01299872;
            }
            else
            {
               return -0.00042421;
            }
         }
      }
      else
      {
         if(f[23] <= 0.72559603)
         {
            return 0.00034278;
         }
         else
         {
            if(f[34] <= 0.31943879)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01611515;
            }
         }
      }
   }
}

double AQ_M1_Tree_82(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[9] <= 47.12180802)
         {
            if(f[6] <= 55.48705103)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01386309;
            }
         }
         else
         {
            if(f[21] <= 0.08381092)
            {
               return -0.00068240;
            }
            else
            {
               return -0.01370932;
            }
         }
      }
      else
      {
         if(f[13] <= -0.08541882)
         {
            if(f[7] <= 1.23461620)
            {
               return 0.00750199;
            }
            else
            {
               return -0.00458421;
            }
         }
         else
         {
            if(f[33] <= 0.06610468)
            {
               return -0.01228059;
            }
            else
            {
               return 0.00588456;
            }
         }
      }
   }
   else
   {
      if(f[21] <= -0.20751411)
      {
         return 0.01019081;
      }
      else
      {
         if(f[20] <= 26.29715206)
         {
            if(f[21] <= 0.06530804)
            {
               return -0.00371741;
            }
            else
            {
               return -0.01917741;
            }
         }
         else
         {
            return -0.00118930;
         }
      }
   }
}

double AQ_M1_Tree_83(const double &f[])
{
   if(f[12] <= 10.10108729)
   {
      if(f[13] <= -0.50590383)
      {
         return -0.00977115;
      }
      else
      {
         if(f[34] <= 1.04130483)
         {
            if(f[10] <= -0.00855046)
            {
               return 0.01101607;
            }
            else
            {
               return -0.01148233;
            }
         }
         else
         {
            if(f[7] <= -0.77073952)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01470623;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 1.40971230)
      {
         if(f[37] <= 0.07627944)
         {
            if(f[30] <= 0.61538462)
            {
               return -0.00017317;
            }
            else
            {
               return -0.00377657;
            }
         }
         else
         {
            if(f[21] <= -0.15766986)
            {
               return -0.00350973;
            }
            else
            {
               return 0.00164246;
            }
         }
      }
      else
      {
         if(f[6] <= 12.19802508)
         {
            return -0.01689055;
         }
         else
         {
            if(f[37] <= -0.00000000)
            {
               return 0.00782762;
            }
            else
            {
               return -0.00042090;
            }
         }
      }
   }
}

double AQ_M1_Tree_84(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[1] <= 0.00000000)
         {
            if(f[38] <= 0.24825247)
            {
               return -0.00321600;
            }
            else
            {
               return 0.00048765;
            }
         }
         else
         {
            if(f[9] <= 49.93381380)
            {
               return 0.00096229;
            }
            else
            {
               return -0.00710570;
            }
         }
      }
      else
      {
         if(f[38] <= 0.52803643)
         {
            if(f[7] <= 1.32769285)
            {
               return 0.00984923;
            }
            else
            {
               return 0.00133074;
            }
         }
         else
         {
            if(f[9] <= 37.14246697)
            {
               return -0.00783022;
            }
            else
            {
               return 0.00990580;
            }
         }
      }
   }
   else
   {
      if(f[14] <= 0.51856697)
      {
         if(f[17] <= 0.00439578)
         {
            return -0.00242887;
         }
         else
         {
            return 0.01426674;
         }
      }
      else
      {
         if(f[37] <= 0.34202014)
         {
            return -0.01386117;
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
   if(f[26] <= 0.98417367)
   {
      if(f[31] <= 0.26355141)
      {
         if(f[7] <= 1.04740386)
         {
            if(f[38] <= 0.31107263)
            {
               return -0.00168252;
            }
            else
            {
               return 0.00195575;
            }
         }
         else
         {
            if(f[12] <= 22.67312301)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00728821;
            }
         }
      }
      else
      {
         if(f[7] <= 2.20508582)
         {
            if(f[38] <= 0.82531083)
            {
               return -0.00050069;
            }
            else
            {
               return -0.00489187;
            }
         }
         else
         {
            return -0.01160921;
         }
      }
   }
   else
   {
      if(f[18] <= -0.12978076)
      {
         return -0.00273334;
      }
      else
      {
         if(f[9] <= 49.93381380)
         {
            if(f[9] <= 42.56278726)
            {
               return 0.00274241;
            }
            else
            {
               return 0.01650862;
            }
         }
         else
         {
            if(f[15] <= 0.63404558)
            {
               return 0.00070270;
            }
            else
            {
               return -0.01669860;
            }
         }
      }
   }
}

double AQ_M1_Tree_86(const double &f[])
{
   if(f[31] <= -0.72880362)
   {
      if(f[37] <= 0.87137608)
      {
         if(f[15] <= -2.95702782)
         {
            if(f[9] <= 16.54006017)
            {
               return -0.01133319;
            }
            else
            {
               return 0.00279734;
            }
         }
         else
         {
            return 0.00723102;
         }
      }
      else
      {
         if(f[15] <= -2.02504001)
         {
            return 0.00119239;
         }
         else
         {
            return -0.01097330;
         }
      }
   }
   else
   {
      if(f[25] <= 0.25208609)
      {
         if(f[18] <= 0.02893722)
         {
            return 0.01791835;
         }
         else
         {
            if(f[15] <= 0.95493514)
            {
               return -0.00647138;
            }
            else
            {
               return 0.01027134;
            }
         }
      }
      else
      {
         if(f[26] <= 1.03822971)
         {
            if(f[10] <= -1.54564778)
            {
               return 0.00225343;
            }
            else
            {
               return -0.00118541;
            }
         }
         else
         {
            if(f[10] <= -0.10028054)
            {
               return -0.00032856;
            }
            else
            {
               return 0.00435736;
            }
         }
      }
   }
}

double AQ_M1_Tree_87(const double &f[])
{
   if(f[31] <= -0.60888020)
   {
      if(f[23] <= 1.03087087)
      {
         if(f[7] <= 0.97388978)
         {
            if(f[32] <= -0.34050864)
            {
               return -0.00449164;
            }
            else
            {
               return 0.00381779;
            }
         }
         else
         {
            return 0.00997209;
         }
      }
      else
      {
         return 0.00795540;
      }
   }
   else
   {
      if(f[22] <= 0.43108698)
      {
         if(f[13] <= 1.16663775)
         {
            if(f[13] <= 1.12638495)
            {
               return 0.00002380;
            }
            else
            {
               return -0.01059449;
            }
         }
         else
         {
            if(f[18] <= -0.09313779)
            {
               return -0.00303344;
            }
            else
            {
               return 0.00510439;
            }
         }
      }
      else
      {
         if(f[10] <= 1.03211200)
         {
            if(f[25] <= 0.97097206)
            {
               return -0.00007739;
            }
            else
            {
               return -0.01029146;
            }
         }
         else
         {
            if(f[7] <= 0.99186397)
            {
               return -0.01276044;
            }
            else
            {
               return -0.00112938;
            }
         }
      }
   }
}

double AQ_M1_Tree_88(const double &f[])
{
   if(f[10] <= -2.25349377)
   {
      if(f[21] <= -0.06100267)
      {
         if(f[20] <= 17.98211970)
         {
            return -0.00522198;
         }
         else
         {
            if(f[12] <= 44.01597804)
            {
               return 0.01607079;
            }
            else
            {
               return -0.00054271;
            }
         }
      }
      else
      {
         return -0.01275521;
      }
   }
   else
   {
      if(f[10] <= -1.54564778)
      {
         if(f[7] <= -0.44371201)
         {
            if(f[6] <= 17.09801347)
            {
               return -0.01478491;
            }
            else
            {
               return 0.00354560;
            }
         }
         else
         {
            if(f[7] <= -0.12145670)
            {
               return 0.01971557;
            }
            else
            {
               return 0.00584448;
            }
         }
      }
      else
      {
         if(f[10] <= -1.46873946)
         {
            if(f[14] <= -0.46424825)
            {
               return 0.00029725;
            }
            else
            {
               return -0.01505806;
            }
         }
         else
         {
            if(f[10] <= -1.35042082)
            {
               return 0.00767149;
            }
            else
            {
               return -0.00016632;
            }
         }
      }
   }
}

double AQ_M1_Tree_89(const double &f[])
{
   if(f[13] <= 1.15316143)
   {
      if(f[13] <= 1.12638495)
      {
         if(f[37] <= 0.99940512)
         {
            if(f[33] <= 0.04462765)
            {
               return -0.00719646;
            }
            else
            {
               return -0.00018715;
            }
         }
         else
         {
            if(f[9] <= 25.12116433)
            {
               return -0.01142773;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         return -0.01716727;
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[9] <= 17.19652695)
         {
            if(f[28] <= 2.47659574)
            {
               return 0.00317121;
            }
            else
            {
               return -0.01186198;
            }
         }
         else
         {
            if(f[6] <= 50.07689941)
            {
               return 0.00931178;
            }
            else
            {
               return -0.00923106;
            }
         }
      }
      else
      {
         if(f[18] <= -0.12410468)
         {
            return -0.00643022;
         }
         else
         {
            if(f[10] <= 1.78743647)
            {
               return 0.00285324;
            }
            else
            {
               return -0.00710860;
            }
         }
      }
   }
}

double AQ_M1_Tree_90(const double &f[])
{
   if(f[38] <= 0.98990319)
   {
      if(f[7] <= 2.28156961)
      {
         if(f[21] <= -0.16104624)
         {
            if(f[37] <= -0.45201865)
            {
               return 0.00181908;
            }
            else
            {
               return -0.00403340;
            }
         }
         else
         {
            if(f[10] <= -2.25349377)
            {
               return -0.00684603;
            }
            else
            {
               return 0.00069584;
            }
         }
      }
      else
      {
         if(f[29] <= 0.92608201)
         {
            if(f[37] <= -0.59130965)
            {
               return -0.01314379;
            }
            else
            {
               return 0.00544132;
            }
         }
         else
         {
            if(f[21] <= 0.44685486)
            {
               return -0.01686006;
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
      if(f[26] <= 0.22250356)
      {
         return 0.00000000;
      }
      else
      {
         if(f[6] <= 13.45413904)
         {
            return 0.00153800;
         }
         else
         {
            if(f[24] <= 0.75828246)
            {
               return -0.01480416;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M1_Tree_91(const double &f[])
{
   if(f[36] <= 0.01865758)
   {
      if(f[29] <= -0.31629800)
      {
         return -0.00158651;
      }
      else
      {
         if(f[29] <= 2.12769423)
         {
            if(f[21] <= 0.15207565)
            {
               return 0.00253413;
            }
            else
            {
               return 0.00901366;
            }
         }
         else
         {
            return -0.00282271;
         }
      }
   }
   else
   {
      if(f[10] <= 0.98492147)
      {
         if(f[37] <= 0.05451126)
         {
            if(f[13] <= 1.40247377)
            {
               return -0.00187001;
            }
            else
            {
               return 0.00716063;
            }
         }
         else
         {
            if(f[18] <= 0.15294079)
            {
               return 0.00021161;
            }
            else
            {
               return 0.00577764;
            }
         }
      }
      else
      {
         if(f[18] <= 0.09871353)
         {
            if(f[37] <= -0.37256074)
            {
               return 0.00430761;
            }
            else
            {
               return -0.00366390;
            }
         }
         else
         {
            if(f[38] <= -0.78661891)
            {
               return 0.00001870;
            }
            else
            {
               return -0.01037707;
            }
         }
      }
   }
}

double AQ_M1_Tree_92(const double &f[])
{
   if(f[19] <= 0.44183550)
   {
      if(f[31] <= -0.81916801)
      {
         if(f[13] <= -1.23935395)
         {
            if(f[20] <= 29.81215521)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01695654;
            }
         }
         else
         {
            if(f[24] <= 1.48223631)
            {
               return 0.00843632;
            }
            else
            {
               return -0.00155210;
            }
         }
      }
      else
      {
         if(f[16] <= -8.65661501)
         {
            if(f[13] <= 0.01490947)
            {
               return 0.00035289;
            }
            else
            {
               return 0.01182976;
            }
         }
         else
         {
            if(f[6] <= 54.25543416)
            {
               return -0.00025001;
            }
            else
            {
               return -0.00835563;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.00000000)
      {
         if(f[24] <= 2.03843099)
         {
            return 0.01136066;
         }
         else
         {
            return -0.00296639;
         }
      }
      else
      {
         if(f[35] <= 1.58010993)
         {
            return 0.00862584;
         }
         else
         {
            return -0.00729448;
         }
      }
   }
}

double AQ_M1_Tree_93(const double &f[])
{
   if(f[32] <= 1.07020170)
   {
      if(f[34] <= 2.41279379)
      {
         if(f[12] <= 45.62266191)
         {
            return -0.00197208;
         }
         else
         {
            return 0.00400431;
         }
      }
      else
      {
         if(f[13] <= -0.58724046)
         {
            return -0.00421473;
         }
         else
         {
            if(f[22] <= 0.51904028)
            {
               return 0.00471226;
            }
            else
            {
               return -0.00480067;
            }
         }
      }
   }
   else
   {
      if(f[38] <= -0.83146961)
      {
         if(f[6] <= 12.80191730)
         {
            return 0.02000617;
         }
         else
         {
            if(f[18] <= 0.31703465)
            {
               return 0.00510191;
            }
            else
            {
               return -0.00481145;
            }
         }
      }
      else
      {
         if(f[12] <= 22.12569850)
         {
            if(f[9] <= 20.08819032)
            {
               return 0.00074787;
            }
            else
            {
               return -0.00787584;
            }
         }
         else
         {
            if(f[12] <= 28.80456299)
            {
               return 0.00636626;
            }
            else
            {
               return -0.00085979;
            }
         }
      }
   }
}

double AQ_M1_Tree_94(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[38] <= 0.79989897)
      {
         return -0.00017615;
      }
      else
      {
         if(f[30] <= 0.19634239)
         {
            return 0.00978562;
         }
         else
         {
            if(f[37] <= -0.05451126)
            {
               return -0.01375467;
            }
            else
            {
               return -0.00307097;
            }
         }
      }
   }
   else
   {
      if(f[27] <= 0.08783784)
      {
         if(f[6] <= 35.35162615)
         {
            if(f[6] <= 33.57302422)
            {
               return 0.00398778;
            }
            else
            {
               return 0.02264802;
            }
         }
         else
         {
            if(f[38] <= 0.80644460)
            {
               return -0.00719450;
            }
            else
            {
               return 0.01142891;
            }
         }
      }
      else
      {
         if(f[7] <= 1.04740386)
         {
            if(f[13] <= -0.01690520)
            {
               return 0.00607806;
            }
            else
            {
               return -0.00158088;
            }
         }
         else
         {
            if(f[6] <= 21.23276215)
            {
               return 0.01259186;
            }
            else
            {
               return 0.00192977;
            }
         }
      }
   }
}

double AQ_M1_Tree_95(const double &f[])
{
   if(f[36] <= 0.01916338)
   {
      if(f[14] <= 0.22314260)
      {
         if(f[38] <= -0.50938663)
         {
            if(f[26] <= 0.37497151)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01164644;
            }
         }
         else
         {
            return 0.00152361;
         }
      }
      else
      {
         if(f[33] <= 2.63189222)
         {
            if(f[20] <= 35.54563909)
            {
               return 0.00506419;
            }
            else
            {
               return 0.01904582;
            }
         }
         else
         {
            if(f[15] <= 2.89032597)
            {
               return -0.00631090;
            }
            else
            {
               return 0.00483004;
            }
         }
      }
   }
   else
   {
      if(f[32] <= -0.15089656)
      {
         if(f[38] <= 0.22706275)
         {
            return -0.00081721;
         }
         else
         {
            return 0.00420098;
         }
      }
      else
      {
         if(f[38] <= -0.79989897)
         {
            if(f[20] <= 30.61482158)
            {
               return 0.00024946;
            }
            else
            {
               return 0.00820040;
            }
         }
         else
         {
            return -0.00209342;
         }
      }
   }
}

double AQ_M1_Tree_96(const double &f[])
{
   if(f[28] <= 1.85505538)
   {
      if(f[27] <= 0.01098901)
      {
         return -0.01054557;
      }
      else
      {
         if(f[27] <= 0.22535211)
         {
            if(f[9] <= 23.44182966)
            {
               return -0.00224451;
            }
            else
            {
               return 0.00534337;
            }
         }
         else
         {
            if(f[6] <= 16.84485012)
            {
               return 0.00090193;
            }
            else
            {
               return -0.00680669;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 1.43851228)
      {
         if(f[18] <= 0.45475589)
         {
            if(f[9] <= 56.61849616)
            {
               return 0.00024081;
            }
            else
            {
               return -0.00856551;
            }
         }
         else
         {
            if(f[38] <= -0.35222909)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02171512;
            }
         }
      }
      else
      {
         if(f[6] <= 12.19802508)
         {
            return -0.01407696;
         }
         else
         {
            if(f[23] <= 1.05669476)
            {
               return 0.00783548;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M1_Tree_97(const double &f[])
{
   if(f[31] <= -0.78875009)
   {
      if(f[8] <= -0.00000000)
      {
         if(f[12] <= 12.00322942)
         {
            return 0.01312325;
         }
         else
         {
            return -0.00197102;
         }
      }
      else
      {
         if(f[12] <= 11.99763055)
         {
            return -0.00426251;
         }
         else
         {
            if(f[24] <= 1.63102692)
            {
               return 0.01113859;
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
      if(f[7] <= 2.37546834)
      {
         if(f[37] <= 0.06540313)
         {
            if(f[7] <= -2.29141965)
            {
               return 0.00703872;
            }
            else
            {
               return -0.00163403;
            }
         }
         else
         {
            if(f[19] <= -0.08848058)
            {
               return -0.00272219;
            }
            else
            {
               return 0.00179847;
            }
         }
      }
      else
      {
         if(f[21] <= 0.07015546)
         {
            return 0.00000000;
         }
         else
         {
            if(f[9] <= 45.29957759)
            {
               return -0.01904255;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M1_Tree_98(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[13] <= -1.80722508)
      {
         if(f[29] <= -0.82643697)
         {
            return -0.00693887;
         }
         else
         {
            if(f[36] <= 0.15261047)
            {
               return 0.01219508;
            }
            else
            {
               return -0.00786217;
            }
         }
      }
      else
      {
         if(f[32] <= -0.23739843)
         {
            if(f[9] <= 44.46877031)
            {
               return 0.00056077;
            }
            else
            {
               return 0.00883633;
            }
         }
         else
         {
            if(f[36] <= 0.02065173)
            {
               return 0.00197394;
            }
            else
            {
               return -0.00193783;
            }
         }
      }
   }
   else
   {
      if(f[27] <= 0.02743726)
      {
         if(f[13] <= 0.91398263)
         {
            return -0.00374666;
         }
         else
         {
            if(f[7] <= 0.49098437)
            {
               return 0.01304654;
            }
            else
            {
               return -0.00143687;
            }
         }
      }
      else
      {
         if(f[9] <= 47.12180802)
         {
            return 0.00497766;
         }
         else
         {
            return -0.00731171;
         }
      }
   }
}

double AQ_M1_Tree_99(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 0.99186397)
      {
         if(f[7] <= 0.37427134)
         {
            return 0.00074335;
         }
         else
         {
            return -0.00226997;
         }
      }
      else
      {
         if(f[38] <= 0.50938663)
         {
            if(f[7] <= 1.45132887)
            {
               return 0.00689982;
            }
            else
            {
               return 0.00028439;
            }
         }
         else
         {
            if(f[28] <= 3.07368297)
            {
               return 0.00024803;
            }
            else
            {
               return -0.01440053;
            }
         }
      }
   }
   else
   {
      if(f[21] <= 0.11130530)
      {
         if(f[37] <= -0.60003554)
         {
            return -0.00965920;
         }
         else
         {
            if(f[37] <= 0.01090744)
            {
               return 0.01531948;
            }
            else
            {
               return -0.00137885;
            }
         }
      }
      else
      {
         if(f[20] <= 50.06099609)
         {
            if(f[36] <= 0.01591036)
            {
               return 0.00180867;
            }
            else
            {
               return -0.01754415;
            }
         }
         else
         {
            return 0.00524336;
         }
      }
   }
}

double AQ_M1_Tree_100(const double &f[])
{
   if(f[37] <= 0.99940512)
   {
      if(f[33] <= 0.06610468)
      {
         if(f[20] <= 19.02944046)
         {
            if(f[16] <= 1.13767504)
            {
               return 0.00611546;
            }
            else
            {
               return -0.00742711;
            }
         }
         else
         {
            if(f[9] <= 20.97427515)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01382853;
            }
         }
      }
      else
      {
         if(f[7] <= 1.02781443)
         {
            if(f[7] <= -0.06436754)
            {
               return 0.00111794;
            }
            else
            {
               return -0.00171637;
            }
         }
         else
         {
            if(f[7] <= 1.32769285)
            {
               return 0.00589937;
            }
            else
            {
               return 0.00040471;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.36841455)
      {
         return -0.01805470;
      }
      else
      {
         if(f[21] <= 0.13782848)
         {
            if(f[19] <= 0.02527064)
            {
               return -0.00154849;
            }
            else
            {
               return 0.01581938;
            }
         }
         else
         {
            return -0.01219942;
         }
      }
   }
}

double AQ_M1_Tree_101(const double &f[])
{
   if(f[26] <= 1.99231028)
   {
      if(f[26] <= 1.03822971)
      {
         if(f[19] <= 0.42549684)
         {
            if(f[30] <= 0.69630531)
            {
               return 0.00003124;
            }
            else
            {
               return -0.00200710;
            }
         }
         else
         {
            if(f[28] <= 2.23244099)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01072541;
            }
         }
      }
      else
      {
         if(f[17] <= -0.41666573)
         {
            if(f[26] <= 1.11428871)
            {
               return 0.00508804;
            }
            else
            {
               return -0.00879742;
            }
         }
         else
         {
            if(f[9] <= 49.93381380)
            {
               return 0.00434603;
            }
            else
            {
               return -0.00846096;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.64178681)
      {
         return 0.00404581;
      }
      else
      {
         if(f[9] <= 16.46617707)
         {
            return 0.00000000;
         }
         else
         {
            if(f[10] <= 0.75538528)
            {
               return -0.01489714;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M1_Tree_102(const double &f[])
{
   if(f[32] <= 0.90498224)
   {
      if(f[32] <= 0.35043211)
      {
         if(f[38] <= -0.37256074)
         {
            if(f[23] <= 1.04867826)
            {
               return -0.00424524;
            }
            else
            {
               return 0.00115966;
            }
         }
         else
         {
            if(f[13] <= -0.08541882)
            {
               return -0.00056181;
            }
            else
            {
               return 0.00403264;
            }
         }
      }
      else
      {
         if(f[6] <= 31.86178453)
         {
            return -0.00472116;
         }
         else
         {
            if(f[28] <= 2.21898377)
            {
               return -0.00995998;
            }
            else
            {
               return 0.00344850;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 2.34538906)
      {
         if(f[0] <= 0.63050000)
         {
            return -0.00294965;
         }
         else
         {
            if(f[0] <= 0.64850000)
            {
               return 0.01021646;
            }
            else
            {
               return 0.00205668;
            }
         }
      }
      else
      {
         if(f[6] <= 37.79702530)
         {
            return 0.00000000;
         }
         else
         {
            return -0.02754226;
         }
      }
   }
}

double AQ_M1_Tree_103(const double &f[])
{
   if(f[10] <= -2.49663689)
   {
      if(f[38] <= -0.78661891)
      {
         return 0.00404169;
      }
      else
      {
         if(f[30] <= 0.41569473)
         {
            return 0.00000000;
         }
         else
         {
            if(f[19] <= 0.21354854)
            {
               return -0.02240001;
            }
            else
            {
               return -0.00330802;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01967232)
      {
         if(f[29] <= -0.35256631)
         {
            if(f[30] <= 0.06387350)
            {
               return 0.00727821;
            }
            else
            {
               return -0.00368711;
            }
         }
         else
         {
            if(f[33] <= 4.81666473)
            {
               return 0.00606830;
            }
            else
            {
               return -0.00116125;
            }
         }
      }
      else
      {
         if(f[10] <= -0.34633788)
         {
            if(f[6] <= 13.90518420)
            {
               return -0.00649875;
            }
            else
            {
               return 0.00164501;
            }
         }
         else
         {
            if(f[36] <= 0.06953833)
            {
               return -0.00273313;
            }
            else
            {
               return 0.00037236;
            }
         }
      }
   }
}

double AQ_M1_Tree_104(const double &f[])
{
   if(f[36] <= 0.01916338)
   {
      if(f[21] <= -0.09939378)
      {
         if(f[12] <= 37.89944450)
         {
            if(f[7] <= 0.06996080)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00959740;
            }
         }
         else
         {
            if(f[6] <= 28.87042403)
            {
               return -0.00655895;
            }
            else
            {
               return 0.02297996;
            }
         }
      }
      else
      {
         if(f[33] <= 2.63189222)
         {
            return 0.00673666;
         }
         else
         {
            return -0.00006631;
         }
      }
   }
   else
   {
      if(f[7] <= -1.03467021)
      {
         if(f[6] <= 60.68036220)
         {
            if(f[12] <= 18.81097431)
            {
               return 0.00257464;
            }
            else
            {
               return -0.00528467;
            }
         }
         else
         {
            return 0.01292738;
         }
      }
      else
      {
         if(f[13] <= 2.01254143)
         {
            if(f[31] <= -0.60888020)
            {
               return 0.00406389;
            }
            else
            {
               return -0.00039515;
            }
         }
         else
         {
            return -0.02186553;
         }
      }
   }
}

double AQ_M1_Tree_105(const double &f[])
{
   if(f[10] <= -2.32619852)
   {
      if(f[24] <= 1.13135596)
      {
         if(f[7] <= -0.47841824)
         {
            if(f[9] <= 58.10706121)
            {
               return -0.01900453;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00046351;
         }
      }
      else
      {
         if(f[28] <= 2.25872720)
         {
            return -0.00798409;
         }
         else
         {
            return 0.00820137;
         }
      }
   }
   else
   {
      if(f[31] <= -0.60888020)
      {
         if(f[16] <= -4.16945727)
         {
            return -0.00258893;
         }
         else
         {
            if(f[34] <= 0.14241855)
            {
               return -0.00567008;
            }
            else
            {
               return 0.00609919;
            }
         }
      }
      else
      {
         if(f[7] <= 2.37546834)
         {
            if(f[21] <= -0.10836246)
            {
               return -0.00168555;
            }
            else
            {
               return 0.00083169;
            }
         }
         else
         {
            if(f[21] <= 0.06530804)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01282462;
            }
         }
      }
   }
}

double AQ_M1_Tree_106(const double &f[])
{
   if(f[12] <= 10.62313063)
   {
      if(f[33] <= 0.97974176)
      {
         if(f[16] <= -0.31985845)
         {
            if(f[9] <= 10.78370268)
            {
               return 0.00000000;
            }
            else
            {
               return 0.03080325;
            }
         }
         else
         {
            return 0.00095987;
         }
      }
      else
      {
         if(f[7] <= 0.11986722)
         {
            if(f[16] <= 0.80752932)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01927892;
            }
         }
         else
         {
            if(f[16] <= 4.38840734)
            {
               return 0.01472996;
            }
            else
            {
               return -0.00357407;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 14.66335183)
      {
         if(f[7] <= -0.04356518)
         {
            if(f[37] <= 0.63435554)
            {
               return 0.00340072;
            }
            else
            {
               return -0.00604419;
            }
         }
         else
         {
            if(f[20] <= 41.41194340)
            {
               return -0.00381290;
            }
            else
            {
               return -0.02018955;
            }
         }
      }
      else
      {
         return 0.00012047;
      }
   }
}

double AQ_M1_Tree_107(const double &f[])
{
   if(f[24] <= 0.88396330)
   {
      if(f[30] <= 0.41132075)
      {
         if(f[38] <= 0.31107263)
         {
            if(f[33] <= 0.42490890)
            {
               return 0.00856127;
            }
            else
            {
               return -0.00393056;
            }
         }
         else
         {
            if(f[9] <= 27.31976454)
            {
               return 0.00140420;
            }
            else
            {
               return 0.01124777;
            }
         }
      }
      else
      {
         if(f[13] <= -1.76116260)
         {
            return 0.00989268;
         }
         else
         {
            if(f[18] <= 0.31703465)
            {
               return -0.00361125;
            }
            else
            {
               return 0.00371389;
            }
         }
      }
   }
   else
   {
      if(f[15] <= -2.76116936)
      {
         if(f[18] <= -0.02968863)
         {
            return -0.00654585;
         }
         else
         {
            return 0.00317891;
         }
      }
      else
      {
         if(f[18] <= 0.23935731)
         {
            if(f[34] <= 3.03252779)
            {
               return 0.00130209;
            }
            else
            {
               return 0.00523701;
            }
         }
         else
         {
            return -0.00235108;
         }
      }
   }
}

double AQ_M1_Tree_108(const double &f[])
{
   if(f[28] <= 1.88333333)
   {
      if(f[12] <= 29.35953571)
      {
         if(f[9] <= 24.22717058)
         {
            return -0.00338745;
         }
         else
         {
            if(f[12] <= 24.97532537)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01010333;
            }
         }
      }
      else
      {
         if(f[12] <= 48.46392937)
         {
            return -0.00837720;
         }
         else
         {
            return 0.00291847;
         }
      }
   }
   else
   {
      if(f[12] <= 41.66281240)
      {
         if(f[9] <= 19.17543488)
         {
            if(f[36] <= 0.03584203)
            {
               return -0.00057581;
            }
            else
            {
               return 0.00452623;
            }
         }
         else
         {
            if(f[21] <= 0.21926238)
            {
               return -0.00181867;
            }
            else
            {
               return 0.00192183;
            }
         }
      }
      else
      {
         if(f[20] <= 20.45838621)
         {
            if(f[32] <= -0.70256195)
            {
               return -0.00310076;
            }
            else
            {
               return 0.01203172;
            }
         }
         else
         {
            return 0.00081113;
         }
      }
   }
}

double AQ_M1_Tree_109(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[36] <= 0.01350724)
      {
         if(f[15] <= 0.97661925)
         {
            if(f[9] <= 17.91332507)
            {
               return -0.01031817;
            }
            else
            {
               return 0.00184885;
            }
         }
         else
         {
            if(f[34] <= 1.89734567)
            {
               return 0.01202729;
            }
            else
            {
               return 0.00050232;
            }
         }
      }
      else
      {
         if(f[28] <= 1.85505538)
         {
            if(f[27] <= 0.17647059)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00570823;
            }
         }
         else
         {
            if(f[17] <= 0.61484755)
            {
               return -0.00010962;
            }
            else
            {
               return 0.00520970;
            }
         }
      }
   }
   else
   {
      if(f[32] <= 0.13177140)
      {
         return 0.00150849;
      }
      else
      {
         if(f[26] <= 1.02976354)
         {
            if(f[18] <= -0.05660346)
            {
               return -0.00099986;
            }
            else
            {
               return -0.01748507;
            }
         }
         else
         {
            return 0.00000000;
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
   if(f[13] <= 1.40971230)
   {
      if(f[7] <= 2.20508582)
      {
         if(f[37] <= 0.07627944)
         {
            if(f[13] <= -0.08541882)
            {
               return -0.29049214;
            }
            else
            {
               return -0.28612119;
            }
         }
         else
         {
            if(f[15] <= -0.81879343)
            {
               return -0.28924718;
            }
            else
            {
               return -0.28388719;
            }
         }
      }
      else
      {
         if(f[19] <= -0.04706019)
         {
            return -0.28173203;
         }
         else
         {
            if(f[13] <= 0.52047627)
            {
               return -0.30866749;
            }
            else
            {
               return -0.28721167;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[12] <= 48.76256546)
         {
            if(f[23] <= 0.84083962)
            {
               return -0.25944229;
            }
            else
            {
               return -0.27515361;
            }
         }
         else
         {
            return -0.29191911;
         }
      }
      else
      {
         if(f[9] <= 18.31980472)
         {
            return -0.29539999;
         }
         else
         {
            return -0.28248414;
         }
      }
   }
}

double AQ_M2_Tree_1(const double &f[])
{
   if(f[13] <= 0.36815025)
   {
      if(f[7] <= 2.20508582)
      {
         if(f[24] <= 2.16293831)
         {
            return -0.00193759;
         }
         else
         {
            return 0.00543836;
         }
      }
      else
      {
         if(f[19] <= -0.04706019)
         {
            return 0.00558569;
         }
         else
         {
            return -0.02075532;
         }
      }
   }
   else
   {
      if(f[37] <= -0.29026741)
      {
         if(f[23] <= 0.90529329)
         {
            if(f[21] <= 0.11401391)
            {
               return 0.02239806;
            }
            else
            {
               return 0.00073560;
            }
         }
         else
         {
            if(f[10] <= 0.87175624)
            {
               return -0.00068562;
            }
            else
            {
               return 0.00837631;
            }
         }
      }
      else
      {
         if(f[13] <= 0.58340023)
         {
            if(f[37] <= 0.13052619)
            {
               return -0.00573702;
            }
            else
            {
               return 0.01078220;
            }
         }
         else
         {
            if(f[9] <= 25.17981235)
            {
               return 0.00247526;
            }
            else
            {
               return -0.00439870;
            }
         }
      }
   }
}

double AQ_M2_Tree_2(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[38] <= 0.94331138)
      {
         if(f[19] <= 0.38661643)
         {
            return -0.00048621;
         }
         else
         {
            return 0.00516386;
         }
      }
      else
      {
         if(f[30] <= 0.64705882)
         {
            if(f[13] <= -0.27337796)
            {
               return -0.00733912;
            }
            else
            {
               return 0.00393365;
            }
         }
         else
         {
            if(f[37] <= 0.24825247)
            {
               return -0.01886331;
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
      if(f[37] <= -0.00000000)
      {
         if(f[9] <= 17.19652695)
         {
            return -0.00463513;
         }
         else
         {
            if(f[9] <= 28.49931930)
            {
               return 0.02094960;
            }
            else
            {
               return 0.00718738;
            }
         }
      }
      else
      {
         if(f[24] <= 0.48671017)
         {
            return -0.01463585;
         }
         else
         {
            if(f[22] <= 0.16770954)
            {
               return 0.01170947;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M2_Tree_3(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[38] <= 0.93585025)
      {
         if(f[7] <= 2.14023067)
         {
            if(f[15] <= 3.53197455)
            {
               return -0.00018368;
            }
            else
            {
               return 0.00656678;
            }
         }
         else
         {
            return -0.00870709;
         }
      }
      else
      {
         if(f[30] <= 0.64178681)
         {
            if(f[31] <= 0.69378918)
            {
               return 0.00208793;
            }
            else
            {
               return -0.01123885;
            }
         }
         else
         {
            if(f[36] <= 0.04057284)
            {
               return -0.00186781;
            }
            else
            {
               return -0.01791642;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[12] <= 48.76256546)
         {
            if(f[6] <= 13.33470592)
            {
               return -0.00445758;
            }
            else
            {
               return 0.01688518;
            }
         }
         else
         {
            return -0.00331328;
         }
      }
      else
      {
         if(f[22] <= 0.16770954)
         {
            return 0.00920711;
         }
         else
         {
            return -0.00254454;
         }
      }
   }
}

double AQ_M2_Tree_4(const double &f[])
{
   if(f[38] <= 0.77296446)
   {
      if(f[7] <= 2.20508582)
      {
         if(f[7] <= 0.99186397)
         {
            if(f[7] <= 0.41638475)
            {
               return 0.00075108;
            }
            else
            {
               return -0.00415729;
            }
         }
         else
         {
            if(f[12] <= 21.09132405)
            {
               return -0.00166513;
            }
            else
            {
               return 0.00868652;
            }
         }
      }
      else
      {
         if(f[18] <= -0.05660346)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01748285;
         }
      }
   }
   else
   {
      if(f[19] <= 0.02063785)
      {
         if(f[30] <= 0.20649247)
         {
            return 0.00993253;
         }
         else
         {
            if(f[10] <= 1.44492369)
            {
               return -0.00312192;
            }
            else
            {
               return 0.01308328;
            }
         }
      }
      else
      {
         if(f[12] <= 47.28123337)
         {
            if(f[36] <= 0.04503223)
            {
               return -0.00311011;
            }
            else
            {
               return -0.01425472;
            }
         }
         else
         {
            return 0.01260232;
         }
      }
   }
}

double AQ_M2_Tree_5(const double &f[])
{
   if(f[36] <= 0.01916338)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[7] <= -0.40104683)
         {
            return 0.00232053;
         }
         else
         {
            if(f[10] <= -1.76421694)
            {
               return 0.01735386;
            }
            else
            {
               return -0.00819217;
            }
         }
      }
      else
      {
         if(f[12] <= 18.91861358)
         {
            return 0.00000000;
         }
         else
         {
            if(f[12] <= 24.97532537)
            {
               return 0.01691537;
            }
            else
            {
               return 0.00615509;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.96298784)
      {
         if(f[7] <= 1.02781443)
         {
            if(f[10] <= 0.98492147)
            {
               return -0.00022288;
            }
            else
            {
               return -0.00563746;
            }
         }
         else
         {
            if(f[7] <= 1.35427725)
            {
               return 0.01078091;
            }
            else
            {
               return -0.00080368;
            }
         }
      }
      else
      {
         if(f[15] <= 1.13606293)
         {
            return -0.00112674;
         }
         else
         {
            return -0.01522281;
         }
      }
   }
}

double AQ_M2_Tree_6(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[38] <= 0.74455857)
      {
         if(f[36] <= 0.01916338)
         {
            if(f[21] <= -0.15766986)
            {
               return -0.00268114;
            }
            else
            {
               return 0.00570998;
            }
         }
         else
         {
            return -0.00048444;
         }
      }
      else
      {
         if(f[30] <= 0.19111630)
         {
            if(f[36] <= 0.02498706)
            {
               return -0.00650418;
            }
            else
            {
               return 0.01669589;
            }
         }
         else
         {
            if(f[13] <= 0.24252650)
            {
               return -0.00851885;
            }
            else
            {
               return -0.00023779;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00469205;
      }
      else
      {
         if(f[10] <= 0.98492147)
         {
            if(f[33] <= 1.63914538)
            {
               return 0.00664912;
            }
            else
            {
               return 0.02303833;
            }
         }
         else
         {
            if(f[22] <= 0.17895914)
            {
               return 0.01147708;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M2_Tree_7(const double &f[])
{
   if(f[11] <= 0.00000000)
   {
      if(f[38] <= 0.87137608)
      {
         if(f[21] <= 0.40425754)
         {
            if(f[16] <= 9.40209695)
            {
               return -0.00082068;
            }
            else
            {
               return -0.01784177;
            }
         }
         else
         {
            return 0.00615187;
         }
      }
      else
      {
         if(f[12] <= 48.63393147)
         {
            if(f[14] <= -1.12826207)
            {
               return 0.00804756;
            }
            else
            {
               return -0.01050061;
            }
         }
         else
         {
            return 0.02209877;
         }
      }
   }
   else
   {
      if(f[12] <= 18.85909695)
      {
         if(f[33] <= 2.02524040)
         {
            if(f[36] <= 0.10733798)
            {
               return -0.00149828;
            }
            else
            {
               return 0.01666550;
            }
         }
         else
         {
            if(f[12] <= 10.02298372)
            {
               return 0.00653591;
            }
            else
            {
               return -0.01241243;
            }
         }
      }
      else
      {
         if(f[7] <= 1.00811987)
         {
            return 0.00211457;
         }
         else
         {
            return 0.00751458;
         }
      }
   }
}

double AQ_M2_Tree_8(const double &f[])
{
   if(f[13] <= 0.38285103)
   {
      if(f[38] <= 0.88186879)
      {
         if(f[10] <= 1.03211200)
         {
            if(f[18] <= 0.45475589)
            {
               return -0.00025712;
            }
            else
            {
               return 0.01473075;
            }
         }
         else
         {
            return -0.00575437;
         }
      }
      else
      {
         if(f[12] <= 46.65640832)
         {
            if(f[13] <= -0.10180113)
            {
               return -0.01147636;
            }
            else
            {
               return 0.00140843;
            }
         }
         else
         {
            return 0.01782493;
         }
      }
   }
   else
   {
      if(f[12] <= 19.17110839)
      {
         if(f[33] <= 2.63189222)
         {
            return 0.00129521;
         }
         else
         {
            return -0.01008537;
         }
      }
      else
      {
         if(f[12] <= 23.16461169)
         {
            if(f[20] <= 19.48675892)
            {
               return 0.01832314;
            }
            else
            {
               return 0.00508837;
            }
         }
         else
         {
            if(f[13] <= 1.43851228)
            {
               return -0.00034589;
            }
            else
            {
               return 0.00609242;
            }
         }
      }
   }
}

double AQ_M2_Tree_9(const double &f[])
{
   if(f[38] <= 0.87137608)
   {
      if(f[7] <= 0.97388978)
      {
         if(f[7] <= -0.04356518)
         {
            if(f[36] <= 0.05433471)
            {
               return 0.00265640;
            }
            else
            {
               return -0.00133742;
            }
         }
         else
         {
            if(f[36] <= 0.04120983)
            {
               return -0.00468810;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[7] <= 1.32769285)
         {
            if(f[24] <= 1.06177814)
            {
               return 0.00428989;
            }
            else
            {
               return 0.01619175;
            }
         }
         else
         {
            if(f[12] <= 21.86562774)
            {
               return -0.00662976;
            }
            else
            {
               return 0.00298078;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.64178681)
      {
         return 0.00072858;
      }
      else
      {
         if(f[37] <= 0.23768589)
         {
            if(f[12] <= 40.88306284)
            {
               return -0.01863784;
            }
            else
            {
               return 0.00203412;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M2_Tree_10(const double &f[])
{
   if(f[13] <= 1.40971230)
   {
      if(f[38] <= 0.94331138)
      {
         if(f[13] <= 0.38285103)
         {
            if(f[10] <= 1.03211200)
            {
               return -0.00015044;
            }
            else
            {
               return -0.00632571;
            }
         }
         else
         {
            if(f[13] <= 0.65606788)
            {
               return 0.00586629;
            }
            else
            {
               return -0.00021453;
            }
         }
      }
      else
      {
         if(f[30] <= 0.40687029)
         {
            return 0.00456215;
         }
         else
         {
            if(f[12] <= 45.62266191)
            {
               return -0.00974490;
            }
            else
            {
               return 0.01277164;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01929280;
      }
      else
      {
         if(f[22] <= 0.16966332)
         {
            if(f[38] <= -0.87137608)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01494657;
            }
         }
         else
         {
            if(f[24] <= 2.03843099)
            {
               return 0.00541815;
            }
            else
            {
               return -0.01138522;
            }
         }
      }
   }
}

double AQ_M2_Tree_11(const double &f[])
{
   if(f[38] <= 0.97854064)
   {
      if(f[13] <= 1.15316143)
      {
         if(f[37] <= 0.00000000)
         {
            if(f[38] <= 0.87137608)
            {
               return -0.00130203;
            }
            else
            {
               return -0.01016531;
            }
         }
         else
         {
            if(f[18] <= 0.15294079)
            {
               return -0.00037874;
            }
            else
            {
               return 0.00485685;
            }
         }
      }
      else
      {
         if(f[38] <= -0.49049438)
         {
            if(f[10] <= -1.04553570)
            {
               return 0.02250966;
            }
            else
            {
               return -0.00178411;
            }
         }
         else
         {
            if(f[9] <= 17.36841455)
            {
               return -0.00665990;
            }
            else
            {
               return 0.01016964;
            }
         }
      }
   }
   else
   {
      if(f[14] <= 0.38530775)
      {
         if(f[6] <= 22.80631942)
         {
            if(f[23] <= 0.82893426)
            {
               return 0.01526180;
            }
            else
            {
               return -0.00163662;
            }
         }
         else
         {
            return -0.00759722;
         }
      }
      else
      {
         return -0.01636641;
      }
   }
}

double AQ_M2_Tree_12(const double &f[])
{
   if(f[11] <= -0.00000000)
   {
      if(f[23] <= 1.19720758)
      {
         if(f[6] <= 60.68036220)
         {
            if(f[12] <= 12.87753681)
            {
               return 0.00193453;
            }
            else
            {
               return -0.00344030;
            }
         }
         else
         {
            return 0.01614012;
         }
      }
      else
      {
         if(f[10] <= 0.49013221)
         {
            return 0.00709442;
         }
         else
         {
            return -0.00715736;
         }
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         if(f[36] <= 0.03275876)
         {
            return -0.00025420;
         }
         else
         {
            if(f[12] <= 22.82583044)
            {
               return 0.00009220;
            }
            else
            {
               return 0.02668222;
            }
         }
      }
      else
      {
         if(f[36] <= 0.01950700)
         {
            if(f[6] <= 36.82836427)
            {
               return 0.00697016;
            }
            else
            {
               return -0.00444005;
            }
         }
         else
         {
            if(f[7] <= 1.02781443)
            {
               return -0.00156754;
            }
            else
            {
               return 0.00402433;
            }
         }
      }
   }
}

double AQ_M2_Tree_13(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[20] <= 13.13358353)
      {
         if(f[12] <= 38.06287287)
         {
            return -0.01261693;
         }
         else
         {
            return 0.00686497;
         }
      }
      else
      {
         if(f[37] <= 0.15212339)
         {
            if(f[38] <= 0.81279832)
            {
               return -0.00143781;
            }
            else
            {
               return -0.01158638;
            }
         }
         else
         {
            if(f[12] <= 35.07261059)
            {
               return -0.00069632;
            }
            else
            {
               return 0.00985519;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 18.85909695)
      {
         if(f[12] <= 10.10108729)
         {
            return 0.00864112;
         }
         else
         {
            if(f[32] <= -0.08378472)
            {
               return 0.00190790;
            }
            else
            {
               return -0.00541581;
            }
         }
      }
      else
      {
         if(f[13] <= -0.01690520)
         {
            return 0.01620379;
         }
         else
         {
            if(f[13] <= -0.01111406)
            {
               return -0.02208906;
            }
            else
            {
               return 0.00274188;
            }
         }
      }
   }
}

double AQ_M2_Tree_14(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[36] <= 0.00708686)
      {
         return 0.01110490;
      }
      else
      {
         if(f[38] <= 0.87137608)
         {
            return -0.00086456;
         }
         else
         {
            if(f[30] <= 0.64178681)
            {
               return 0.00080620;
            }
            else
            {
               return -0.01268659;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.29026741)
      {
         if(f[23] <= 0.90863956)
         {
            if(f[21] <= 0.11668579)
            {
               return 0.01985568;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= 1.22965803)
            {
               return -0.00019989;
            }
            else
            {
               return 0.00669045;
            }
         }
      }
      else
      {
         if(f[13] <= 0.61538914)
         {
            if(f[6] <= 22.25165124)
            {
               return 0.01110557;
            }
            else
            {
               return -0.00043931;
            }
         }
         else
         {
            if(f[12] <= 45.18689031)
            {
               return -0.00307351;
            }
            else
            {
               return 0.00704437;
            }
         }
      }
   }
}

double AQ_M2_Tree_15(const double &f[])
{
   if(f[11] <= 0.00000000)
   {
      if(f[20] <= 13.13358353)
      {
         return -0.00794960;
      }
      else
      {
         if(f[37] <= 0.25881905)
         {
            if(f[30] <= 0.65095266)
            {
               return 0.00036737;
            }
            else
            {
               return -0.00569215;
            }
         }
         else
         {
            if(f[14] <= 0.24697214)
            {
               return -0.00211988;
            }
            else
            {
               return 0.00427127;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 13.97661798)
      {
         if(f[12] <= 10.02298372)
         {
            return 0.00900723;
         }
         else
         {
            if(f[33] <= 1.48583261)
            {
               return -0.00267074;
            }
            else
            {
               return -0.01549401;
            }
         }
      }
      else
      {
         if(f[10] <= 0.61572545)
         {
            if(f[37] <= -0.87137608)
            {
               return -0.00382737;
            }
            else
            {
               return 0.00730629;
            }
         }
         else
         {
            if(f[18] <= 0.03511962)
            {
               return 0.00361206;
            }
            else
            {
               return -0.00234609;
            }
         }
      }
   }
}

double AQ_M2_Tree_16(const double &f[])
{
   if(f[36] <= 0.01709296)
   {
      if(f[21] <= -0.15766986)
      {
         if(f[12] <= 37.89944450)
         {
            if(f[33] <= 1.28983529)
            {
               return -0.01052957;
            }
            else
            {
               return 0.00150052;
            }
         }
         else
         {
            return 0.01187369;
         }
      }
      else
      {
         if(f[22] <= 0.44205108)
         {
            if(f[6] <= 17.62582952)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00884722;
            }
         }
         else
         {
            return -0.00123292;
         }
      }
   }
   else
   {
      if(f[38] <= 0.99845357)
      {
         if(f[7] <= 2.14023067)
         {
            if(f[7] <= 1.02781443)
            {
               return -0.00093282;
            }
            else
            {
               return 0.00328912;
            }
         }
         else
         {
            if(f[21] <= -0.06398105)
            {
               return 0.00393659;
            }
            else
            {
               return -0.01260205;
            }
         }
      }
      else
      {
         if(f[23] <= 0.79309473)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01623227;
         }
      }
   }
}

double AQ_M2_Tree_17(const double &f[])
{
   if(f[31] <= -0.72880362)
   {
      if(f[7] <= 0.95367719)
      {
         if(f[27] <= 0.58854248)
         {
            if(f[37] <= 0.54643492)
            {
               return 0.00886707;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00477438;
         }
      }
      else
      {
         return 0.01271317;
      }
   }
   else
   {
      if(f[7] <= 2.28156961)
      {
         if(f[7] <= 1.02781443)
         {
            if(f[7] <= 0.40677470)
            {
               return 0.00015892;
            }
            else
            {
               return -0.00404623;
            }
         }
         else
         {
            if(f[9] <= 22.66026115)
            {
               return -0.00074283;
            }
            else
            {
               return 0.00561561;
            }
         }
      }
      else
      {
         if(f[9] <= 32.50570829)
         {
            if(f[15] <= 1.96205114)
            {
               return 0.01325963;
            }
            else
            {
               return -0.01036725;
            }
         }
         else
         {
            if(f[9] <= 47.12180802)
            {
               return -0.01858517;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M2_Tree_18(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[37] <= 0.07627944)
      {
         if(f[13] <= -0.08541882)
         {
            if(f[12] <= 11.47933384)
            {
               return 0.00580319;
            }
            else
            {
               return -0.00514761;
            }
         }
         else
         {
            if(f[10] <= 1.41579624)
            {
               return -0.00105800;
            }
            else
            {
               return 0.00731197;
            }
         }
      }
      else
      {
         if(f[10] <= 0.99996663)
         {
            if(f[12] <= 35.07261059)
            {
               return 0.00061038;
            }
            else
            {
               return 0.00880189;
            }
         }
         else
         {
            if(f[7] <= 0.97388978)
            {
               return -0.00927938;
            }
            else
            {
               return 0.00241937;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[9] <= 17.19652695)
         {
            return -0.00574580;
         }
         else
         {
            if(f[7] <= -0.63183734)
            {
               return 0.02494907;
            }
            else
            {
               return 0.00844535;
            }
         }
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_M2_Tree_19(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[34] <= 2.97476882)
      {
         if(f[7] <= 0.37427134)
         {
            if(f[36] <= 0.01530846)
            {
               return 0.00531741;
            }
            else
            {
               return -0.00062453;
            }
         }
         else
         {
            if(f[31] <= -0.81916801)
            {
               return 0.00639140;
            }
            else
            {
               return -0.00401756;
            }
         }
      }
      else
      {
         if(f[13] <= -0.58724046)
         {
            if(f[37] <= -0.05451126)
            {
               return -0.00822603;
            }
            else
            {
               return 0.00169165;
            }
         }
         else
         {
            if(f[37] <= 0.71473537)
            {
               return 0.00627321;
            }
            else
            {
               return -0.00221441;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01622790;
      }
      else
      {
         if(f[23] <= 1.20587731)
         {
            if(f[37] <= -0.00000000)
            {
               return 0.01233028;
            }
            else
            {
               return 0.00349820;
            }
         }
         else
         {
            return -0.00346233;
         }
      }
   }
}

double AQ_M2_Tree_20(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[38] <= 0.73727734)
      {
         if(f[36] <= 0.00708686)
         {
            return 0.01343932;
         }
         else
         {
            if(f[13] <= 0.20570843)
            {
               return 0.00003736;
            }
            else
            {
               return -0.00616917;
            }
         }
      }
      else
      {
         if(f[30] <= 0.19634239)
         {
            return 0.00802078;
         }
         else
         {
            return -0.00681946;
         }
      }
   }
   else
   {
      if(f[20] <= 16.74741017)
      {
         if(f[6] <= 38.66063944)
         {
            if(f[6] <= 11.30983323)
            {
               return -0.00624589;
            }
            else
            {
               return 0.00904638;
            }
         }
         else
         {
            return -0.01198881;
         }
      }
      else
      {
         if(f[9] <= 13.89673197)
         {
            if(f[6] <= 17.16463132)
            {
               return 0.00409890;
            }
            else
            {
               return -0.01201974;
            }
         }
         else
         {
            if(f[20] <= 38.88038927)
            {
               return 0.00059412;
            }
            else
            {
               return 0.00710506;
            }
         }
      }
   }
}

double AQ_M2_Tree_21(const double &f[])
{
   if(f[13] <= 1.40971230)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[38] <= 0.79989897)
         {
            if(f[36] <= 0.02752537)
            {
               return 0.00125767;
            }
            else
            {
               return -0.00155627;
            }
         }
         else
         {
            if(f[14] <= -0.66584873)
            {
               return 0.00730892;
            }
            else
            {
               return -0.00967333;
            }
         }
      }
      else
      {
         if(f[15] <= -0.19686591)
         {
            if(f[23] <= 0.95217996)
            {
               return -0.00494938;
            }
            else
            {
               return 0.00226605;
            }
         }
         else
         {
            if(f[37] <= 0.99940512)
            {
               return 0.00359745;
            }
            else
            {
               return -0.00578265;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00412705;
      }
      else
      {
         if(f[23] <= 1.20587731)
         {
            if(f[37] <= -0.00000000)
            {
               return 0.01254550;
            }
            else
            {
               return 0.00411103;
            }
         }
         else
         {
            return -0.00427124;
         }
      }
   }
}

double AQ_M2_Tree_22(const double &f[])
{
   if(f[7] <= 2.28156961)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= 0.37427134)
         {
            if(f[11] <= 0.00000000)
            {
               return -0.00055099;
            }
            else
            {
               return 0.00292519;
            }
         }
         else
         {
            if(f[15] <= 4.29103910)
            {
               return -0.00385597;
            }
            else
            {
               return 0.00739605;
            }
         }
      }
      else
      {
         if(f[7] <= 1.39919395)
         {
            if(f[15] <= -1.04144125)
            {
               return -0.00233894;
            }
            else
            {
               return 0.00938174;
            }
         }
         else
         {
            if(f[9] <= 33.32938599)
            {
               return -0.00353320;
            }
            else
            {
               return 0.00812734;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 39.27598146)
      {
         if(f[29] <= 0.92608201)
         {
            if(f[20] <= 22.81758134)
            {
               return -0.01120216;
            }
            else
            {
               return 0.00191732;
            }
         }
         else
         {
            return -0.01906021;
         }
      }
      else
      {
         return 0.00968077;
      }
   }
}

double AQ_M2_Tree_23(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[6] <= 63.20385272)
         {
            if(f[27] <= 0.14167802)
            {
               return 0.00101245;
            }
            else
            {
               return -0.00130693;
            }
         }
         else
         {
            return 0.02307471;
         }
      }
      else
      {
         if(f[7] <= 1.32769285)
         {
            if(f[37] <= 0.25881905)
            {
               return 0.00345636;
            }
            else
            {
               return 0.01609294;
            }
         }
         else
         {
            if(f[12] <= 22.67312301)
            {
               return -0.00663845;
            }
            else
            {
               return 0.00441913;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 26.52726825)
      {
         if(f[15] <= 0.59382179)
         {
            return 0.00000000;
         }
         else
         {
            if(f[10] <= 1.85258284)
            {
               return -0.02505227;
            }
            else
            {
               return -0.00294194;
            }
         }
      }
      else
      {
         if(f[15] <= 3.30457228)
         {
            return 0.01269629;
         }
         else
         {
            return -0.00736535;
         }
      }
   }
}

double AQ_M2_Tree_24(const double &f[])
{
   if(f[37] <= 0.99940512)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[19] <= 0.05512680)
         {
            if(f[38] <= -0.96298784)
            {
               return -0.00572052;
            }
            else
            {
               return 0.00221808;
            }
         }
         else
         {
            if(f[38] <= 0.81279832)
            {
               return -0.00114592;
            }
            else
            {
               return -0.01072621;
            }
         }
      }
      else
      {
         if(f[32] <= 1.02463527)
         {
            if(f[38] <= 0.18436925)
            {
               return -0.00161504;
            }
            else
            {
               return 0.00217419;
            }
         }
         else
         {
            if(f[10] <= 1.04658197)
            {
               return 0.00565293;
            }
            else
            {
               return -0.00096216;
            }
         }
      }
   }
   else
   {
      if(f[21] <= 0.11668579)
      {
         if(f[15] <= -0.19686591)
         {
            if(f[30] <= 0.27512286)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01548483;
            }
         }
         else
         {
            return 0.00637430;
         }
      }
      else
      {
         return -0.01569807;
      }
   }
}

double AQ_M2_Tree_25(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[36] <= 0.01865758)
      {
         if(f[29] <= -0.29843519)
         {
            return -0.00183657;
         }
         else
         {
            if(f[37] <= -0.95032354)
            {
               return -0.00117604;
            }
            else
            {
               return 0.00699413;
            }
         }
      }
      else
      {
         if(f[30] <= 0.17948718)
         {
            if(f[37] <= 0.54643492)
            {
               return 0.00688687;
            }
            else
            {
               return -0.00488306;
            }
         }
         else
         {
            if(f[38] <= 0.78661891)
            {
               return -0.00111098;
            }
            else
            {
               return -0.00532443;
            }
         }
      }
   }
   else
   {
      if(f[27] <= 0.02500000)
      {
         if(f[10] <= -0.18531653)
         {
            return -0.00699033;
         }
         else
         {
            if(f[0] <= 0.79250000)
            {
               return 0.00923086;
            }
            else
            {
               return -0.00278061;
            }
         }
      }
      else
      {
         if(f[27] <= 0.11494678)
         {
            return 0.00766901;
         }
         else
         {
            return 0.00079276;
         }
      }
   }
}

double AQ_M2_Tree_26(const double &f[])
{
   if(f[13] <= 1.15316143)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[13] <= -0.08541882)
         {
            if(f[16] <= 7.39297156)
            {
               return -0.00294796;
            }
            else
            {
               return -0.01854267;
            }
         }
         else
         {
            if(f[16] <= 6.65960604)
            {
               return -0.00081888;
            }
            else
            {
               return 0.00928483;
            }
         }
      }
      else
      {
         if(f[13] <= 1.11169876)
         {
            if(f[12] <= 34.80920546)
            {
               return 0.00018064;
            }
            else
            {
               return 0.00536311;
            }
         }
         else
         {
            return -0.02000190;
         }
      }
   }
   else
   {
      if(f[37] <= -0.26932403)
      {
         if(f[9] <= 17.19652695)
         {
            return -0.00468937;
         }
         else
         {
            return 0.00994888;
         }
      }
      else
      {
         if(f[37] <= 0.78661891)
         {
            if(f[10] <= -0.53154693)
            {
               return 0.01214275;
            }
            else
            {
               return -0.00454673;
            }
         }
         else
         {
            return 0.00542018;
         }
      }
   }
}

double AQ_M2_Tree_27(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[38] <= 0.87137608)
      {
         if(f[10] <= 1.03211200)
         {
            return 0.00017175;
         }
         else
         {
            if(f[10] <= 1.28789162)
            {
               return -0.01415799;
            }
            else
            {
               return -0.00200802;
            }
         }
      }
      else
      {
         if(f[19] <= 0.03272985)
         {
            if(f[13] <= -0.27337796)
            {
               return -0.00432616;
            }
            else
            {
               return 0.01022675;
            }
         }
         else
         {
            if(f[37] <= 0.26932403)
            {
               return -0.01489976;
            }
            else
            {
               return 0.00189199;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 19.17110839)
      {
         if(f[12] <= 10.15570037)
         {
            return 0.00944788;
         }
         else
         {
            return -0.00346506;
         }
      }
      else
      {
         if(f[13] <= 0.51201155)
         {
            if(f[37] <= 0.88186879)
            {
               return 0.00682202;
            }
            else
            {
               return 0.03059333;
            }
         }
         else
         {
            return 0.00276668;
         }
      }
   }
}

double AQ_M2_Tree_28(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[20] <= 12.73812296)
      {
         return -0.01075339;
      }
      else
      {
         if(f[16] <= 7.51429181)
         {
            if(f[10] <= -2.20036799)
            {
               return -0.00895976;
            }
            else
            {
               return -0.00002257;
            }
         }
         else
         {
            return -0.00987983;
         }
      }
   }
   else
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= 0.36289221)
         {
            if(f[33] <= 0.95103034)
            {
               return 0.00546433;
            }
            else
            {
               return 0.00015574;
            }
         }
         else
         {
            if(f[12] <= 27.72244183)
            {
               return -0.00145412;
            }
            else
            {
               return -0.00980766;
            }
         }
      }
      else
      {
         if(f[6] <= 38.07831348)
         {
            if(f[12] <= 20.46853850)
            {
               return -0.00087699;
            }
            else
            {
               return 0.01314186;
            }
         }
         else
         {
            if(f[27] <= 0.31998043)
            {
               return -0.00512889;
            }
            else
            {
               return 0.00638863;
            }
         }
      }
   }
}

double AQ_M2_Tree_29(const double &f[])
{
   if(f[13] <= 1.16663775)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[30] <= 0.64705882)
         {
            if(f[10] <= 1.26723553)
            {
               return -0.00034034;
            }
            else
            {
               return 0.01030657;
            }
         }
         else
         {
            if(f[36] <= 0.03238378)
            {
               return 0.00006422;
            }
            else
            {
               return -0.00807453;
            }
         }
      }
      else
      {
         if(f[10] <= 0.96178985)
         {
            if(f[12] <= 35.07261059)
            {
               return 0.00086392;
            }
            else
            {
               return 0.00617762;
            }
         }
         else
         {
            if(f[7] <= 1.04740386)
            {
               return -0.00908714;
            }
            else
            {
               return 0.00261940;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00202441;
      }
      else
      {
         if(f[9] <= 25.99824160)
         {
            if(f[12] <= 19.17110839)
            {
               return -0.00600544;
            }
            else
            {
               return 0.01198670;
            }
         }
         else
         {
            return 0.00211389;
         }
      }
   }
}

double AQ_M2_Tree_30(const double &f[])
{
   if(f[38] <= 0.97854064)
   {
      if(f[19] <= 0.39247719)
      {
         if(f[0] <= 0.86950000)
         {
            if(f[7] <= 1.02781443)
            {
               return -0.00053020;
            }
            else
            {
               return 0.00208476;
            }
         }
         else
         {
            if(f[38] <= -0.94331138)
            {
               return 0.00567313;
            }
            else
            {
               return -0.00673236;
            }
         }
      }
      else
      {
         if(f[29] <= 2.20898222)
         {
            if(f[38] <= -0.33172980)
            {
               return 0.01545870;
            }
            else
            {
               return 0.00049090;
            }
         }
         else
         {
            if(f[6] <= 37.79702530)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01522418;
            }
         }
      }
   }
   else
   {
      if(f[14] <= 0.53056021)
      {
         if(f[6] <= 25.26987378)
         {
            if(f[6] <= 15.38650644)
            {
               return -0.00666143;
            }
            else
            {
               return 0.00904093;
            }
         }
         else
         {
            return -0.00663228;
         }
      }
      else
      {
         return -0.01394266;
      }
   }
}

double AQ_M2_Tree_31(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[31] <= -0.72880362)
      {
         if(f[15] <= -4.33113562)
         {
            return -0.00759813;
         }
         else
         {
            if(f[33] <= 1.11222791)
            {
               return 0.00051410;
            }
            else
            {
               return 0.00800285;
            }
         }
      }
      else
      {
         if(f[36] <= 0.01850096)
         {
            if(f[15] <= 0.29596216)
            {
               return -0.00262681;
            }
            else
            {
               return 0.00712425;
            }
         }
         else
         {
            if(f[36] <= 0.02555571)
            {
               return -0.00444020;
            }
            else
            {
               return -0.00061553;
            }
         }
      }
   }
   else
   {
      if(f[33] <= 0.06610468)
      {
         return -0.01138474;
      }
      else
      {
         if(f[10] <= -0.10028054)
         {
            if(f[0] <= 0.87850000)
            {
               return 0.00169230;
            }
            else
            {
               return -0.00929901;
            }
         }
         else
         {
            if(f[32] <= 3.03580733)
            {
               return 0.00760539;
            }
            else
            {
               return -0.00221759;
            }
         }
      }
   }
}

double AQ_M2_Tree_32(const double &f[])
{
   if(f[36] <= 0.01967232)
   {
      if(f[8] <= -0.00000000)
      {
         if(f[17] <= -0.60412113)
         {
            return -0.01138615;
         }
         else
         {
            return 0.00023029;
         }
      }
      else
      {
         if(f[20] <= 14.35001887)
         {
            return 0.01920036;
         }
         else
         {
            if(f[34] <= 0.63377724)
            {
               return -0.00145587;
            }
            else
            {
               return 0.00655338;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 21.79987856)
      {
         if(f[12] <= 10.62313063)
         {
            return 0.00332291;
         }
         else
         {
            if(f[18] <= -0.02781950)
            {
               return -0.00019246;
            }
            else
            {
               return -0.00501758;
            }
         }
      }
      else
      {
         if(f[12] <= 28.80456299)
         {
            if(f[18] <= -0.00379493)
            {
               return -0.00008494;
            }
            else
            {
               return 0.00490467;
            }
         }
         else
         {
            if(f[28] <= 1.88333333)
            {
               return -0.00734345;
            }
            else
            {
               return -0.00007884;
            }
         }
      }
   }
}

double AQ_M2_Tree_33(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[7] <= -0.05390597)
      {
         if(f[36] <= 0.03917163)
         {
            if(f[16] <= -5.51618291)
            {
               return -0.00135914;
            }
            else
            {
               return 0.00413109;
            }
         }
         else
         {
            if(f[37] <= -0.91080963)
            {
               return -0.00908826;
            }
            else
            {
               return -0.00044586;
            }
         }
      }
      else
      {
         if(f[23] <= 1.13326312)
         {
            if(f[6] <= 34.17303233)
            {
               return -0.00371158;
            }
            else
            {
               return 0.00260940;
            }
         }
         else
         {
            if(f[38] <= -0.02181489)
            {
               return 0.00576151;
            }
            else
            {
               return -0.00174144;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01893000;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            return 0.01052890;
         }
         else
         {
            if(f[13] <= 1.46488066)
            {
               return 0.02034723;
            }
            else
            {
               return -0.00005886;
            }
         }
      }
   }
}

double AQ_M2_Tree_34(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[23] <= 1.13326312)
      {
         if(f[7] <= -0.05390597)
         {
            if(f[9] <= 20.35122006)
            {
               return 0.00408944;
            }
            else
            {
               return -0.00141184;
            }
         }
         else
         {
            if(f[36] <= 0.09928580)
            {
               return -0.00372865;
            }
            else
            {
               return 0.00311358;
            }
         }
      }
      else
      {
         if(f[26] <= 0.18923854)
         {
            return 0.00729032;
         }
         else
         {
            if(f[9] <= 51.79091261)
            {
               return 0.00159054;
            }
            else
            {
               return -0.01041534;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.36841455)
      {
         return -0.00763895;
      }
      else
      {
         if(f[7] <= 1.06668174)
         {
            if(f[7] <= -0.32947601)
            {
               return 0.01213618;
            }
            else
            {
               return -0.00168802;
            }
         }
         else
         {
            if(f[6] <= 37.06223619)
            {
               return 0.01853889;
            }
            else
            {
               return -0.00136759;
            }
         }
      }
   }
}

double AQ_M2_Tree_35(const double &f[])
{
   if(f[7] <= 2.20508582)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[15] <= 3.36557217)
         {
            if(f[7] <= 0.37427134)
            {
               return 0.00044009;
            }
            else
            {
               return -0.00331413;
            }
         }
         else
         {
            if(f[12] <= 19.53036470)
            {
               return -0.00248706;
            }
            else
            {
               return 0.01065588;
            }
         }
      }
      else
      {
         if(f[7] <= 1.32769285)
         {
            if(f[34] <= 1.00350712)
            {
               return 0.00004662;
            }
            else
            {
               return 0.01322875;
            }
         }
         else
         {
            if(f[12] <= 22.67312301)
            {
               return -0.00528949;
            }
            else
            {
               return 0.00502165;
            }
         }
      }
   }
   else
   {
      if(f[19] <= -0.18047801)
      {
         return 0.01109993;
      }
      else
      {
         if(f[23] <= 0.76842880)
         {
            return 0.00101847;
         }
         else
         {
            if(f[19] <= 0.44183550)
            {
               return -0.01464795;
            }
            else
            {
               return 0.00174772;
            }
         }
      }
   }
}

double AQ_M2_Tree_36(const double &f[])
{
   if(f[13] <= 0.30752835)
   {
      if(f[38] <= 0.88186879)
      {
         if(f[13] <= 0.20570843)
         {
            return 0.00001083;
         }
         else
         {
            if(f[21] <= 0.01018599)
            {
               return 0.00061751;
            }
            else
            {
               return -0.01260287;
            }
         }
      }
      else
      {
         if(f[29] <= -0.48706076)
         {
            return 0.00434024;
         }
         else
         {
            if(f[37] <= 0.16288578)
            {
               return -0.01250470;
            }
            else
            {
               return -0.00080512;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         if(f[38] <= -0.39271506)
         {
            return 0.00036392;
         }
         else
         {
            return 0.02176641;
         }
      }
      else
      {
         if(f[37] <= -0.29026741)
         {
            if(f[10] <= 1.12376748)
            {
               return 0.00071211;
            }
            else
            {
               return 0.00894730;
            }
         }
         else
         {
            if(f[21] <= -0.14693721)
            {
               return -0.00666753;
            }
            else
            {
               return 0.00033227;
            }
         }
      }
   }
}

double AQ_M2_Tree_37(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[10] <= 1.04658197)
         {
            if(f[6] <= 63.20385272)
            {
               return 0.00001216;
            }
            else
            {
               return 0.01967595;
            }
         }
         else
         {
            if(f[18] <= 0.06316118)
            {
               return 0.00017500;
            }
            else
            {
               return -0.00907723;
            }
         }
      }
      else
      {
         if(f[13] <= -0.08541882)
         {
            if(f[10] <= -1.09187349)
            {
               return 0.02080869;
            }
            else
            {
               return -0.00322289;
            }
         }
         else
         {
            if(f[34] <= 2.32483591)
            {
               return 0.00344917;
            }
            else
            {
               return 0.01279755;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 39.17000492)
      {
         if(f[31] <= -0.49348172)
         {
            return 0.00604592;
         }
         else
         {
            if(f[36] <= 0.01591036)
            {
               return 0.00293707;
            }
            else
            {
               return -0.01568301;
            }
         }
      }
      else
      {
         return 0.00639228;
      }
   }
}

double AQ_M2_Tree_38(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[16] <= 7.51429181)
      {
         if(f[21] <= 0.20075158)
         {
            if(f[12] <= 38.76808109)
            {
               return -0.00276946;
            }
            else
            {
               return 0.00498227;
            }
         }
         else
         {
            if(f[30] <= 0.69208036)
            {
               return 0.01313980;
            }
            else
            {
               return 0.00127403;
            }
         }
      }
      else
      {
         return -0.01302187;
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         if(f[13] <= 0.02701280)
         {
            return -0.00433355;
         }
         else
         {
            if(f[36] <= 0.03074677)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02235577;
            }
         }
      }
      else
      {
         if(f[20] <= 15.32655402)
         {
            if(f[36] <= 0.02141979)
            {
               return 0.01375271;
            }
            else
            {
               return 0.00277112;
            }
         }
         else
         {
            if(f[37] <= -0.33172980)
            {
               return 0.00228781;
            }
            else
            {
               return -0.00162646;
            }
         }
      }
   }
}

double AQ_M2_Tree_39(const double &f[])
{
   if(f[13] <= 1.15316143)
   {
      if(f[37] <= 0.07627944)
      {
         if(f[12] <= 48.76256546)
         {
            if(f[31] <= -0.44295744)
            {
               return 0.00279825;
            }
            else
            {
               return -0.00295199;
            }
         }
         else
         {
            return 0.01348066;
         }
      }
      else
      {
         if(f[12] <= 35.07261059)
         {
            return -0.00000344;
         }
         else
         {
            if(f[13] <= 0.46479715)
            {
               return 0.00972447;
            }
            else
            {
               return -0.00677796;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         if(f[38] <= 0.58244304)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01689905;
         }
      }
      else
      {
         if(f[9] <= 25.17981235)
         {
            if(f[12] <= 39.17000492)
            {
               return 0.01414364;
            }
            else
            {
               return 0.00095138;
            }
         }
         else
         {
            if(f[37] <= -0.29026741)
            {
               return 0.00772834;
            }
            else
            {
               return -0.00331296;
            }
         }
      }
   }
}

double AQ_M2_Tree_40(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[38] <= 0.88186879)
      {
         if(f[37] <= -0.36243804)
         {
            if(f[30] <= 0.71166981)
            {
               return -0.00009159;
            }
            else
            {
               return -0.00607758;
            }
         }
         else
         {
            if(f[21] <= -0.13736459)
            {
               return -0.00385802;
            }
            else
            {
               return 0.00260077;
            }
         }
      }
      else
      {
         if(f[37] <= -0.13052619)
         {
            return -0.01551129;
         }
         else
         {
            return -0.00215065;
         }
      }
   }
   else
   {
      if(f[29] <= 2.02741162)
      {
         if(f[19] <= 0.39247719)
         {
            if(f[37] <= -0.33172980)
            {
               return 0.00328822;
            }
            else
            {
               return -0.00008521;
            }
         }
         else
         {
            if(f[38] <= 0.03271714)
            {
               return 0.01577463;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[37] <= 0.65106671)
         {
            return -0.00697521;
         }
         else
         {
            return 0.00422471;
         }
      }
   }
}

double AQ_M2_Tree_41(const double &f[])
{
   if(f[10] <= -2.25349377)
   {
      if(f[19] <= 0.05773396)
      {
         if(f[33] <= 2.35859451)
         {
            return 0.00625256;
         }
         else
         {
            return -0.01054493;
         }
      }
      else
      {
         if(f[37] <= -0.07627944)
         {
            return -0.02341462;
         }
         else
         {
            return -0.00392584;
         }
      }
   }
   else
   {
      if(f[36] <= 0.01882683)
      {
         if(f[29] <= -0.29843519)
         {
            if(f[35] <= 1.57518491)
            {
               return 0.00042436;
            }
            else
            {
               return -0.00786902;
            }
         }
         else
         {
            if(f[37] <= 0.78661891)
            {
               return 0.00331342;
            }
            else
            {
               return 0.01124488;
            }
         }
      }
      else
      {
         if(f[10] <= -0.27181935)
         {
            if(f[6] <= 14.11510658)
            {
               return -0.00537567;
            }
            else
            {
               return 0.00200792;
            }
         }
         else
         {
            if(f[36] <= 0.06824762)
            {
               return -0.00211675;
            }
            else
            {
               return 0.00075209;
            }
         }
      }
   }
}

double AQ_M2_Tree_42(const double &f[])
{
   if(f[36] <= 0.00708686)
   {
      if(f[27] <= 0.64630079)
      {
         if(f[21] <= 0.10027598)
         {
            if(f[16] <= -1.97578724)
            {
               return 0.01390824;
            }
            else
            {
               return -0.00486952;
            }
         }
         else
         {
            return 0.01712720;
         }
      }
      else
      {
         return -0.00584540;
      }
   }
   else
   {
      if(f[31] <= -0.81916801)
      {
         if(f[31] <= -1.01146582)
         {
            if(f[30] <= 0.35978836)
            {
               return -0.00150751;
            }
            else
            {
               return 0.00905479;
            }
         }
         else
         {
            if(f[20] <= 21.65162550)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01482562;
            }
         }
      }
      else
      {
         if(f[38] <= 0.94331138)
         {
            if(f[17] <= -0.49542425)
            {
               return -0.00383839;
            }
            else
            {
               return 0.00032556;
            }
         }
         else
         {
            if(f[15] <= 1.36348229)
            {
               return -0.00056855;
            }
            else
            {
               return -0.01175540;
            }
         }
      }
   }
}

double AQ_M2_Tree_43(const double &f[])
{
   if(f[36] <= 0.01916338)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[36] <= 0.00708686)
         {
            return 0.01055361;
         }
         else
         {
            if(f[22] <= 0.28947368)
            {
               return 0.00103161;
            }
            else
            {
               return -0.00786670;
            }
         }
      }
      else
      {
         if(f[9] <= 18.89332506)
         {
            return 0.00000000;
         }
         else
         {
            return 0.00770204;
         }
      }
   }
   else
   {
      if(f[23] <= 1.24029592)
      {
         if(f[26] <= 0.60412175)
         {
            if(f[30] <= 0.82857773)
            {
               return -0.00064996;
            }
            else
            {
               return -0.00489067;
            }
         }
         else
         {
            if(f[10] <= 2.34538906)
            {
               return 0.00096305;
            }
            else
            {
               return -0.01151084;
            }
         }
      }
      else
      {
         if(f[7] <= -0.75811827)
         {
            return -0.00293048;
         }
         else
         {
            if(f[10] <= 0.06674811)
            {
               return 0.01262446;
            }
            else
            {
               return 0.00170007;
            }
         }
      }
   }
}

double AQ_M2_Tree_44(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[16] <= 7.51429181)
      {
         if(f[24] <= 0.58017905)
         {
            if(f[13] <= -0.84646106)
            {
               return 0.00267413;
            }
            else
            {
               return -0.01248206;
            }
         }
         else
         {
            if(f[7] <= 0.79159143)
            {
               return -0.00114004;
            }
            else
            {
               return 0.00365292;
            }
         }
      }
      else
      {
         return -0.01272594;
      }
   }
   else
   {
      if(f[36] <= 0.01967232)
      {
         if(f[34] <= 0.80395444)
         {
            if(f[6] <= 24.21257767)
            {
               return 0.00440106;
            }
            else
            {
               return -0.00833966;
            }
         }
         else
         {
            return 0.00804909;
         }
      }
      else
      {
         if(f[7] <= 1.02781443)
         {
            if(f[7] <= 0.55689596)
            {
               return 0.00043622;
            }
            else
            {
               return -0.00822226;
            }
         }
         else
         {
            if(f[32] <= -0.13422167)
            {
               return 0.01180036;
            }
            else
            {
               return 0.00118049;
            }
         }
      }
   }
}

double AQ_M2_Tree_45(const double &f[])
{
   if(f[7] <= 2.28156961)
   {
      if(f[13] <= 1.31589492)
      {
         if(f[12] <= 48.63393147)
         {
            if(f[12] <= 47.37672850)
            {
               return -0.00035453;
            }
            else
            {
               return -0.01083448;
            }
         }
         else
         {
            if(f[0] <= 0.64350000)
            {
               return -0.00757573;
            }
            else
            {
               return 0.01056846;
            }
         }
      }
      else
      {
         if(f[10] <= 1.78743647)
         {
            if(f[9] <= 17.53486437)
            {
               return -0.00264870;
            }
            else
            {
               return 0.00768168;
            }
         }
         else
         {
            if(f[9] <= 44.46877031)
            {
               return -0.01131949;
            }
            else
            {
               return 0.01018314;
            }
         }
      }
   }
   else
   {
      if(f[31] <= -0.60888020)
      {
         return 0.00882100;
      }
      else
      {
         if(f[10] <= 1.85258284)
         {
            if(f[21] <= 0.06530804)
            {
               return -0.00502524;
            }
            else
            {
               return -0.02097742;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M2_Tree_46(const double &f[])
{
   if(f[13] <= 1.15316143)
   {
      if(f[13] <= 1.12638495)
      {
         if(f[37] <= 0.13052619)
         {
            if(f[30] <= 0.58323165)
            {
               return 0.00109731;
            }
            else
            {
               return -0.00379187;
            }
         }
         else
         {
            if(f[10] <= 0.96178985)
            {
               return 0.00190330;
            }
            else
            {
               return -0.00458155;
            }
         }
      }
      else
      {
         return -0.01977443;
      }
   }
   else
   {
      if(f[23] <= 1.20587731)
      {
         if(f[24] <= 0.46221089)
         {
            if(f[9] <= 27.91704321)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01609829;
            }
         }
         else
         {
            if(f[9] <= 41.36395198)
            {
               return 0.00372025;
            }
            else
            {
               return 0.01465800;
            }
         }
      }
      else
      {
         if(f[10] <= -0.51757609)
         {
            return 0.00837462;
         }
         else
         {
            if(f[15] <= 1.36348229)
            {
               return -0.01317983;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M2_Tree_47(const double &f[])
{
   if(f[38] <= 0.94331138)
   {
      if(f[7] <= 2.28156961)
      {
         if(f[7] <= 1.00811987)
         {
            if(f[10] <= 1.85258284)
            {
               return 0.00025839;
            }
            else
            {
               return -0.00741043;
            }
         }
         else
         {
            if(f[13] <= 1.40971230)
            {
               return 0.00213645;
            }
            else
            {
               return 0.01170196;
            }
         }
      }
      else
      {
         if(f[20] <= 23.42324287)
         {
            if(f[10] <= 1.92516779)
            {
               return -0.02190340;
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
      if(f[15] <= 1.36348229)
      {
         if(f[11] <= 0.00000000)
         {
            if(f[22] <= 0.07317073)
            {
               return 0.00422746;
            }
            else
            {
               return -0.00715185;
            }
         }
         else
         {
            if(f[34] <= 0.87602248)
            {
               return -0.00522244;
            }
            else
            {
               return 0.01053411;
            }
         }
      }
      else
      {
         return -0.01081877;
      }
   }
}

double AQ_M2_Tree_48(const double &f[])
{
   if(f[31] <= -0.81916801)
   {
      if(f[10] <= 0.41245288)
      {
         if(f[17] <= -0.79000328)
         {
            return -0.00660384;
         }
         else
         {
            if(f[33] <= 1.10191027)
            {
               return -0.00185324;
            }
            else
            {
               return 0.00776883;
            }
         }
      }
      else
      {
         if(f[12] <= 11.99763055)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01206064;
         }
      }
   }
   else
   {
      if(f[28] <= 1.83342739)
      {
         if(f[12] <= 10.85688824)
         {
            return 0.00631380;
         }
         else
         {
            if(f[6] <= 33.17759953)
            {
               return -0.00669167;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[6] <= 15.48530575)
         {
            if(f[10] <= -0.89703194)
            {
               return -0.00965643;
            }
            else
            {
               return -0.00074140;
            }
         }
         else
         {
            if(f[10] <= 1.03211200)
            {
               return 0.00154585;
            }
            else
            {
               return -0.00193367;
            }
         }
      }
   }
}

double AQ_M2_Tree_49(const double &f[])
{
   if(f[13] <= 1.45371158)
   {
      if(f[37] <= 0.00000000)
      {
         if(f[30] <= 0.61538462)
         {
            if(f[10] <= 1.26723553)
            {
               return -0.00078633;
            }
            else
            {
               return 0.01189923;
            }
         }
         else
         {
            if(f[38] <= 0.78661891)
            {
               return -0.00206979;
            }
            else
            {
               return -0.01136886;
            }
         }
      }
      else
      {
         if(f[10] <= 0.96178985)
         {
            if(f[37] <= 0.99940512)
            {
               return 0.00241838;
            }
            else
            {
               return -0.00840472;
            }
         }
         else
         {
            if(f[23] <= 0.93310617)
            {
               return -0.00786224;
            }
            else
            {
               return 0.00027862;
            }
         }
      }
   }
   else
   {
      if(f[18] <= -0.12410468)
      {
         return -0.00319226;
      }
      else
      {
         if(f[9] <= 17.53486437)
         {
            return -0.00261404;
         }
         else
         {
            if(f[23] <= 1.24029592)
            {
               return 0.00879227;
            }
            else
            {
               return -0.00885013;
            }
         }
      }
   }
}

double AQ_M2_Tree_50(const double &f[])
{
   if(f[24] <= 0.84964688)
   {
      if(f[30] <= 0.27512286)
      {
         return 0.00409107;
      }
      else
      {
         if(f[36] <= 0.02016975)
         {
            if(f[6] <= 28.61511825)
            {
               return 0.00761017;
            }
            else
            {
               return -0.00461287;
            }
         }
         else
         {
            if(f[6] <= 17.43007500)
            {
               return -0.00706631;
            }
            else
            {
               return -0.00160449;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -2.50839431)
      {
         if(f[36] <= 0.06468792)
         {
            if(f[28] <= 2.06250000)
            {
               return -0.00450174;
            }
            else
            {
               return 0.00328810;
            }
         }
         else
         {
            if(f[24] <= 1.61586964)
            {
               return -0.00821118;
            }
            else
            {
               return 0.00138236;
            }
         }
      }
      else
      {
         if(f[16] <= -0.27104509)
         {
            if(f[23] <= 1.04145028)
            {
               return 0.00070761;
            }
            else
            {
               return 0.01031772;
            }
         }
         else
         {
            return 0.00111694;
         }
      }
   }
}

double AQ_M2_Tree_51(const double &f[])
{
   if(f[36] <= 0.01488657)
   {
      if(f[10] <= -2.49663689)
      {
         return -0.01730968;
      }
      else
      {
         if(f[9] <= 35.04695981)
         {
            if(f[10] <= -1.35042082)
            {
               return -0.00963273;
            }
            else
            {
               return 0.00335623;
            }
         }
         else
         {
            if(f[10] <= 1.44492369)
            {
               return 0.01759401;
            }
            else
            {
               return 0.00106699;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.95688340)
      {
         if(f[16] <= -3.51038480)
         {
            if(f[38] <= 0.24825247)
            {
               return -0.00431740;
            }
            else
            {
               return 0.00165179;
            }
         }
         else
         {
            return 0.00047039;
         }
      }
      else
      {
         if(f[19] <= 0.13157241)
         {
            if(f[19] <= -0.23217482)
            {
               return 0.01378642;
            }
            else
            {
               return -0.00185117;
            }
         }
         else
         {
            if(f[9] <= 29.36180630)
            {
               return -0.00591808;
            }
            else
            {
               return -0.02262714;
            }
         }
      }
   }
}

double AQ_M2_Tree_52(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[19] <= 0.42549684)
      {
         if(f[33] <= 3.78340732)
         {
            if(f[10] <= 1.36692695)
            {
               return -0.00015557;
            }
            else
            {
               return 0.00333946;
            }
         }
         else
         {
            if(f[12] <= 24.97532537)
            {
               return -0.00539552;
            }
            else
            {
               return 0.00014058;
            }
         }
      }
      else
      {
         if(f[0] <= 0.62750000)
         {
            return -0.00575876;
         }
         else
         {
            if(f[29] <= 2.18098555)
            {
               return 0.01152132;
            }
            else
            {
               return -0.00481323;
            }
         }
      }
   }
   else
   {
      if(f[10] <= -1.01062015)
      {
         if(f[6] <= 18.69624933)
         {
            return -0.00989205;
         }
         else
         {
            return 0.00113355;
         }
      }
      else
      {
         if(f[37] <= 0.36243804)
         {
            if(f[21] <= 0.02603556)
            {
               return 0.00695340;
            }
            else
            {
               return -0.00117495;
            }
         }
         else
         {
            return 0.00751660;
         }
      }
   }
}

double AQ_M2_Tree_53(const double &f[])
{
   if(f[34] <= 2.53578808)
   {
      if(f[36] <= 0.01850096)
      {
         if(f[21] <= -0.02699872)
         {
            if(f[12] <= 38.06287287)
            {
               return -0.00431066;
            }
            else
            {
               return 0.01621114;
            }
         }
         else
         {
            if(f[33] <= 1.81821770)
            {
               return 0.00934399;
            }
            else
            {
               return -0.00379686;
            }
         }
      }
      else
      {
         if(f[16] <= -7.47805169)
         {
            return 0.00634020;
         }
         else
         {
            if(f[6] <= 40.58082314)
            {
               return -0.00107624;
            }
            else
            {
               return -0.00676417;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 0.79309473)
      {
         if(f[11] <= -0.00000000)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01226802;
         }
      }
      else
      {
         if(f[36] <= 0.09171833)
         {
            return 0.00224241;
         }
         else
         {
            if(f[23] <= 0.98904761)
            {
               return -0.00774694;
            }
            else
            {
               return 0.00198919;
            }
         }
      }
   }
}

double AQ_M2_Tree_54(const double &f[])
{
   if(f[7] <= 2.28156961)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= -0.05390597)
         {
            if(f[0] <= 0.62250000)
            {
               return -0.00402017;
            }
            else
            {
               return 0.00148524;
            }
         }
         else
         {
            if(f[36] <= 0.04057284)
            {
               return -0.00419253;
            }
            else
            {
               return -0.00024801;
            }
         }
      }
      else
      {
         if(f[7] <= 1.32769285)
         {
            if(f[20] <= 21.54561965)
            {
               return 0.01377642;
            }
            else
            {
               return 0.00293761;
            }
         }
         else
         {
            if(f[10] <= 0.09610011)
            {
               return -0.00617703;
            }
            else
            {
               return 0.00366515;
            }
         }
      }
   }
   else
   {
      if(f[21] <= 0.06530804)
      {
         if(f[37] <= -0.60003554)
         {
            return -0.01161423;
         }
         else
         {
            if(f[37] <= 0.43245348)
            {
               return 0.01434993;
            }
            else
            {
               return -0.00064751;
            }
         }
      }
      else
      {
         return -0.01341472;
      }
   }
}

double AQ_M2_Tree_55(const double &f[])
{
   if(f[15] <= 3.88524641)
   {
      if(f[13] <= 1.03827987)
      {
         if(f[29] <= -1.50912872)
         {
            if(f[15] <= -2.95702782)
            {
               return -0.00121427;
            }
            else
            {
               return 0.00875837;
            }
         }
         else
         {
            if(f[7] <= -0.05390597)
            {
               return 0.00028316;
            }
            else
            {
               return -0.00259250;
            }
         }
      }
      else
      {
         if(f[22] <= 0.16966332)
         {
            if(f[6] <= 36.82836427)
            {
               return 0.00755432;
            }
            else
            {
               return -0.00358264;
            }
         }
         else
         {
            if(f[35] <= 1.59556092)
            {
               return -0.00476181;
            }
            else
            {
               return 0.00344015;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.00000000)
      {
         if(f[29] <= 2.12769423)
         {
            return 0.01529334;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[9] <= 26.43195542)
         {
            return 0.00246286;
         }
         else
         {
            return -0.01235674;
         }
      }
   }
}

double AQ_M2_Tree_56(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[24] <= 1.36815179)
      {
         if(f[36] <= 0.00708686)
         {
            return 0.01378684;
         }
         else
         {
            if(f[12] <= 13.35828804)
            {
               return 0.00227386;
            }
            else
            {
               return -0.00412216;
            }
         }
      }
      else
      {
         if(f[22] <= 0.38258130)
         {
            if(f[23] <= 1.21000865)
            {
               return 0.00165653;
            }
            else
            {
               return 0.01521842;
            }
         }
         else
         {
            return -0.00247281;
         }
      }
   }
   else
   {
      if(f[20] <= 11.93463240)
      {
         if(f[12] <= 36.46387826)
         {
            return 0.01195061;
         }
         else
         {
            return -0.00523035;
         }
      }
      else
      {
         if(f[20] <= 38.88038927)
         {
            if(f[22] <= 0.45368112)
            {
               return 0.00073780;
            }
            else
            {
               return -0.00406157;
            }
         }
         else
         {
            if(f[9] <= 12.43537455)
            {
               return -0.00750075;
            }
            else
            {
               return 0.00601348;
            }
         }
      }
   }
}

double AQ_M2_Tree_57(const double &f[])
{
   if(f[15] <= 3.42337229)
   {
      if(f[33] <= 0.96998954)
      {
         if(f[12] <= 10.77858741)
         {
            return 0.01032041;
         }
         else
         {
            if(f[10] <= 2.22906571)
            {
               return 0.00010368;
            }
            else
            {
               return 0.01379050;
            }
         }
      }
      else
      {
         if(f[12] <= 21.79987856)
         {
            if(f[9] <= 19.26522963)
            {
               return -0.00022209;
            }
            else
            {
               return -0.00591599;
            }
         }
         else
         {
            if(f[12] <= 22.43676111)
            {
               return 0.01111632;
            }
            else
            {
               return -0.00016595;
            }
         }
      }
   }
   else
   {
      if(f[38] <= -0.26932403)
      {
         if(f[24] <= 1.64493233)
         {
            if(f[16] <= 9.76730923)
            {
               return 0.01793167;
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
         if(f[18] <= 0.28856796)
         {
            return -0.00588193;
         }
         else
         {
            return 0.00953372;
         }
      }
   }
}

double AQ_M2_Tree_58(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= -0.05390597)
         {
            if(f[33] <= 0.95103034)
            {
               return 0.00300662;
            }
            else
            {
               return -0.00085882;
            }
         }
         else
         {
            if(f[15] <= 3.67269712)
            {
               return -0.00240576;
            }
            else
            {
               return 0.00649216;
            }
         }
      }
      else
      {
         if(f[36] <= 0.09171833)
         {
            if(f[7] <= 1.32769285)
            {
               return 0.00546865;
            }
            else
            {
               return -0.00120676;
            }
         }
         else
         {
            return 0.00977817;
         }
      }
   }
   else
   {
      if(f[21] <= -0.06100267)
      {
         return 0.00541433;
      }
      else
      {
         if(f[36] <= 0.03432043)
         {
            if(f[18] <= -0.03936490)
            {
               return 0.00620929;
            }
            else
            {
               return -0.01003753;
            }
         }
         else
         {
            if(f[9] <= 47.12180802)
            {
               return -0.01765239;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M2_Tree_59(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[31] <= 0.28744638)
      {
         if(f[13] <= -0.27731988)
         {
            return -0.00119434;
         }
         else
         {
            if(f[20] <= 15.32655402)
            {
               return 0.00751187;
            }
            else
            {
               return 0.00090744;
            }
         }
      }
      else
      {
         if(f[13] <= -1.80722508)
         {
            return 0.00656287;
         }
         else
         {
            if(f[10] <= -2.25349377)
            {
               return -0.01236689;
            }
            else
            {
               return -0.00176647;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 32.59589731)
      {
         if(f[13] <= 1.08925144)
         {
            if(f[0] <= 0.83750000)
            {
               return 0.00392388;
            }
            else
            {
               return -0.00380039;
            }
         }
         else
         {
            return 0.01138774;
         }
      }
      else
      {
         if(f[12] <= 29.21332874)
         {
            return 0.00241668;
         }
         else
         {
            if(f[38] <= 0.43245348)
            {
               return -0.01535150;
            }
            else
            {
               return 0.00469493;
            }
         }
      }
   }
}

double AQ_M2_Tree_60(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[27] <= 0.08616891)
      {
         if(f[13] <= 0.91398263)
         {
            if(f[9] <= 18.22292510)
            {
               return 0.00396966;
            }
            else
            {
               return -0.00059765;
            }
         }
         else
         {
            if(f[6] <= 35.35162615)
            {
               return 0.00774534;
            }
            else
            {
               return -0.00440118;
            }
         }
      }
      else
      {
         if(f[7] <= 1.02781443)
         {
            if(f[7] <= -0.05390597)
            {
               return 0.00002832;
            }
            else
            {
               return -0.00255940;
            }
         }
         else
         {
            if(f[6] <= 18.19504594)
            {
               return 0.01279985;
            }
            else
            {
               return 0.00115521;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 26.80297850)
      {
         if(f[21] <= 0.08644325)
         {
            return -0.00384132;
         }
         else
         {
            return -0.02217209;
         }
      }
      else
      {
         if(f[15] <= 2.36640099)
         {
            return 0.01812034;
         }
         else
         {
            return -0.00367627;
         }
      }
   }
}

double AQ_M2_Tree_61(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[23] <= 1.13326312)
      {
         if(f[10] <= -2.25349377)
         {
            if(f[21] <= -0.06398105)
            {
               return 0.00023915;
            }
            else
            {
               return -0.01415172;
            }
         }
         else
         {
            if(f[7] <= -0.06436754)
            {
               return 0.00055651;
            }
            else
            {
               return -0.00211660;
            }
         }
      }
      else
      {
         if(f[10] <= -1.92593391)
         {
            if(f[38] <= -0.33172980)
            {
               return 0.01790117;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00105650;
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01491168;
      }
      else
      {
         if(f[37] <= -0.07627944)
         {
            if(f[7] <= -0.63183734)
            {
               return 0.01935646;
            }
            else
            {
               return 0.00529706;
            }
         }
         else
         {
            if(f[37] <= 0.93585025)
            {
               return -0.00297577;
            }
            else
            {
               return 0.01107994;
            }
         }
      }
   }
}

double AQ_M2_Tree_62(const double &f[])
{
   if(f[13] <= -0.07641824)
   {
      if(f[20] <= 13.13358353)
      {
         if(f[12] <= 37.89944450)
         {
            if(f[6] <= 22.38723505)
            {
               return -0.01723255;
            }
            else
            {
               return -0.00111282;
            }
         }
         else
         {
            return 0.00804340;
         }
      }
      else
      {
         if(f[24] <= 1.59050306)
         {
            if(f[38] <= -0.84915166)
            {
               return 0.00272020;
            }
            else
            {
               return -0.00269862;
            }
         }
         else
         {
            if(f[38] <= 0.13052619)
            {
               return -0.00028490;
            }
            else
            {
               return 0.01084400;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 13.81571272)
      {
         if(f[36] <= 0.02156662)
         {
            return 0.01932549;
         }
         else
         {
            if(f[23] <= 0.79935212)
            {
               return 0.01375272;
            }
            else
            {
               return 0.00011084;
            }
         }
      }
      else
      {
         if(f[12] <= 21.09132405)
         {
            return -0.00183776;
         }
         else
         {
            return 0.00163273;
         }
      }
   }
}

double AQ_M2_Tree_63(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= 0.93754546)
         {
            if(f[10] <= -2.49663689)
            {
               return -0.00806890;
            }
            else
            {
               return 0.00006025;
            }
         }
         else
         {
            if(f[13] <= -1.04618881)
            {
               return 0.01603541;
            }
            else
            {
               return -0.01309951;
            }
         }
      }
      else
      {
         if(f[10] <= -0.99609450)
         {
            if(f[7] <= 1.45132887)
            {
               return 0.02479266;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= -0.08541882)
            {
               return -0.00255517;
            }
            else
            {
               return 0.00462445;
            }
         }
      }
   }
   else
   {
      if(f[19] <= -0.19332717)
      {
         return 0.01199250;
      }
      else
      {
         if(f[28] <= 2.78217822)
         {
            if(f[13] <= 1.70589707)
            {
               return -0.01336888;
            }
            else
            {
               return 0.00055758;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M2_Tree_64(const double &f[])
{
   if(f[10] <= -2.32619852)
   {
      if(f[21] <= -0.10836246)
      {
         return 0.00461687;
      }
      else
      {
         if(f[16] <= -1.07422886)
         {
            if(f[24] <= 1.45997768)
            {
               return -0.02151165;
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
      if(f[10] <= -1.54564778)
      {
         if(f[6] <= 17.09801347)
         {
            if(f[26] <= 0.32598318)
            {
               return 0.00360900;
            }
            else
            {
               return -0.01069779;
            }
         }
         else
         {
            if(f[34] <= 2.47500160)
            {
               return 0.00913326;
            }
            else
            {
               return 0.00020507;
            }
         }
      }
      else
      {
         if(f[32] <= -0.13422167)
         {
            if(f[15] <= -2.95702782)
            {
               return -0.00408906;
            }
            else
            {
               return 0.00246471;
            }
         }
         else
         {
            if(f[24] <= 0.82157323)
            {
               return -0.00369325;
            }
            else
            {
               return 0.00008312;
            }
         }
      }
   }
}

double AQ_M2_Tree_65(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= -0.98293203)
      {
         if(f[12] <= 16.49342797)
         {
            if(f[6] <= 15.95257572)
            {
               return -0.01344187;
            }
            else
            {
               return 0.00702169;
            }
         }
         else
         {
            if(f[6] <= 60.68036220)
            {
               return -0.00408946;
            }
            else
            {
               return 0.01554771;
            }
         }
      }
      else
      {
         if(f[7] <= -0.05390597)
         {
            if(f[12] <= 24.44292136)
            {
               return 0.00049161;
            }
            else
            {
               return 0.00524639;
            }
         }
         else
         {
            if(f[7] <= 1.02781443)
            {
               return -0.00201075;
            }
            else
            {
               return 0.00264503;
            }
         }
      }
   }
   else
   {
      if(f[33] <= 1.25487977)
      {
         if(f[24] <= 1.33012092)
         {
            return 0.00822271;
         }
         else
         {
            return -0.01230440;
         }
      }
      else
      {
         if(f[32] <= -0.00000000)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01468307;
         }
      }
   }
}

double AQ_M2_Tree_66(const double &f[])
{
   if(f[7] <= 2.07176672)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[36] <= 0.00708686)
         {
            if(f[25] <= 0.70454545)
            {
               return 0.01742756;
            }
            else
            {
               return 0.00167831;
            }
         }
         else
         {
            if(f[6] <= 63.20385272)
            {
               return -0.00057534;
            }
            else
            {
               return 0.01695820;
            }
         }
      }
      else
      {
         if(f[36] <= 0.07769743)
         {
            if(f[6] <= 17.09801347)
            {
               return 0.01088920;
            }
            else
            {
               return -0.00038305;
            }
         }
         else
         {
            if(f[23] <= 0.87027512)
            {
               return 0.00142144;
            }
            else
            {
               return 0.01199626;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.79205200)
      {
         if(f[31] <= -0.49348172)
         {
            return 0.00531742;
         }
         else
         {
            if(f[9] <= 43.69826180)
            {
               return -0.01484404;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         return 0.00247309;
      }
   }
}

double AQ_M2_Tree_67(const double &f[])
{
   if(f[36] <= 0.01709296)
   {
      if(f[14] <= -0.95903434)
      {
         if(f[10] <= 0.33696645)
         {
            if(f[36] <= 0.01008604)
            {
               return 0.00092416;
            }
            else
            {
               return -0.01414536;
            }
         }
         else
         {
            return 0.00369712;
         }
      }
      else
      {
         if(f[7] <= -0.04356518)
         {
            if(f[18] <= 0.27453776)
            {
               return 0.00945669;
            }
            else
            {
               return -0.00115152;
            }
         }
         else
         {
            if(f[16] <= 1.62947776)
            {
               return -0.00976821;
            }
            else
            {
               return 0.00333944;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.95688340)
      {
         return -0.00020537;
      }
      else
      {
         if(f[19] <= 0.13378226)
         {
            if(f[36] <= 0.02272749)
            {
               return -0.01392521;
            }
            else
            {
               return 0.00130251;
            }
         }
         else
         {
            if(f[34] <= 0.83040502)
            {
               return -0.00240522;
            }
            else
            {
               return -0.01754671;
            }
         }
      }
   }
}

double AQ_M2_Tree_68(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[7] <= -2.46600591)
      {
         if(f[10] <= -1.83316565)
         {
            if(f[23] <= 1.02582554)
            {
               return -0.01207429;
            }
            else
            {
               return 0.01001887;
            }
         }
         else
         {
            if(f[20] <= 26.19112655)
            {
               return 0.02209113;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[12] <= 11.15170990)
         {
            if(f[33] <= 1.23206458)
            {
               return 0.00838074;
            }
            else
            {
               return -0.00139451;
            }
         }
         else
         {
            if(f[12] <= 21.79987856)
            {
               return -0.00262106;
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
      if(f[26] <= 1.65906922)
      {
         if(f[7] <= -1.46323108)
         {
            return -0.00367482;
         }
         else
         {
            if(f[28] <= 3.30882353)
            {
               return 0.00611696;
            }
            else
            {
               return -0.00543791;
            }
         }
      }
      else
      {
         return -0.00265458;
      }
   }
}

double AQ_M2_Tree_69(const double &f[])
{
   if(f[12] <= 10.10108729)
   {
      if(f[13] <= -0.50590383)
      {
         return -0.01335474;
      }
      else
      {
         if(f[37] <= -0.16288578)
         {
            return 0.01643230;
         }
         else
         {
            if(f[21] <= -0.00782855)
            {
               return 0.01269653;
            }
            else
            {
               return -0.00144786;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.13052619)
      {
         if(f[13] <= 0.28664224)
         {
            if(f[30] <= 0.60185185)
            {
               return -0.00011860;
            }
            else
            {
               return -0.00600162;
            }
         }
         else
         {
            if(f[23] <= 0.77199785)
            {
               return 0.01400341;
            }
            else
            {
               return 0.00038630;
            }
         }
      }
      else
      {
         if(f[21] <= -0.11486654)
         {
            if(f[38] <= -0.96863395)
            {
               return 0.01446545;
            }
            else
            {
               return -0.00293986;
            }
         }
         else
         {
            if(f[16] <= 7.80828422)
            {
               return 0.00250865;
            }
            else
            {
               return -0.00443627;
            }
         }
      }
   }
}

double AQ_M2_Tree_70(const double &f[])
{
   if(f[36] <= 0.01899735)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[22] <= 0.27552877)
         {
            if(f[6] <= 25.60865286)
            {
               return -0.00317777;
            }
            else
            {
               return 0.00742076;
            }
         }
         else
         {
            return -0.00499105;
         }
      }
      else
      {
         if(f[9] <= 12.53971736)
         {
            return -0.00649926;
         }
         else
         {
            return 0.00594023;
         }
      }
   }
   else
   {
      if(f[10] <= 0.61572545)
      {
         if(f[37] <= 0.05451126)
         {
            if(f[10] <= -2.10870302)
            {
               return -0.01255195;
            }
            else
            {
               return -0.00080671;
            }
         }
         else
         {
            if(f[10] <= -1.35042082)
            {
               return 0.00684085;
            }
            else
            {
               return 0.00101554;
            }
         }
      }
      else
      {
         if(f[32] <= -0.13422167)
         {
            return 0.00176615;
         }
         else
         {
            if(f[38] <= -0.78661891)
            {
               return 0.00285796;
            }
            else
            {
               return -0.00639738;
            }
         }
      }
   }
}

double AQ_M2_Tree_71(const double &f[])
{
   if(f[34] <= 2.44780264)
   {
      if(f[7] <= 0.37427134)
      {
         if(f[28] <= 2.23829245)
         {
            if(f[30] <= 0.78132541)
            {
               return -0.00498251;
            }
            else
            {
               return 0.00081309;
            }
         }
         else
         {
            return 0.00129014;
         }
      }
      else
      {
         if(f[12] <= 38.02769879)
         {
            if(f[12] <= 36.68071024)
            {
               return -0.00288214;
            }
            else
            {
               return -0.02278198;
            }
         }
         else
         {
            if(f[23] <= 0.96234456)
            {
               return 0.01252905;
            }
            else
            {
               return -0.00252686;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.58724046)
      {
         if(f[7] <= 0.58173791)
         {
            return -0.00436425;
         }
         else
         {
            if(f[10] <= -1.09187349)
            {
               return 0.02468323;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[22] <= 0.28705589)
         {
            return 0.00695832;
         }
         else
         {
            return 0.00122845;
         }
      }
   }
}

double AQ_M2_Tree_72(const double &f[])
{
   if(f[24] <= 0.82157323)
   {
      if(f[13] <= -0.08541882)
      {
         if(f[20] <= 13.68586418)
         {
            return -0.01320264;
         }
         else
         {
            if(f[12] <= 13.63417254)
            {
               return 0.00498839;
            }
            else
            {
               return -0.00429143;
            }
         }
      }
      else
      {
         if(f[12] <= 18.85909695)
         {
            if(f[20] <= 15.32655402)
            {
               return 0.00369010;
            }
            else
            {
               return -0.00736337;
            }
         }
         else
         {
            if(f[21] <= 0.07015546)
            {
               return 0.00480000;
            }
            else
            {
               return -0.00195660;
            }
         }
      }
   }
   else
   {
      if(f[38] <= -0.27982901)
      {
         if(f[15] <= 3.05953232)
         {
            if(f[38] <= -0.84915166)
            {
               return 0.00070290;
            }
            else
            {
               return -0.00363411;
            }
         }
         else
         {
            if(f[29] <= 2.12769423)
            {
               return 0.01127042;
            }
            else
            {
               return -0.00197016;
            }
         }
      }
      else
      {
         return 0.00184978;
      }
   }
}

double AQ_M2_Tree_73(const double &f[])
{
   if(f[36] <= 0.01882683)
   {
      if(f[15] <= 0.08485430)
      {
         return -0.00103543;
      }
      else
      {
         if(f[33] <= 3.07842208)
         {
            if(f[35] <= 1.29562659)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01090736;
            }
         }
         else
         {
            if(f[7] <= 0.70721600)
            {
               return -0.00710312;
            }
            else
            {
               return 0.00393215;
            }
         }
      }
   }
   else
   {
      if(f[32] <= -1.22104084)
      {
         if(f[24] <= 0.64276994)
         {
            return 0.01371301;
         }
         else
         {
            if(f[33] <= 2.67093324)
            {
               return 0.00315971;
            }
            else
            {
               return -0.00474404;
            }
         }
      }
      else
      {
         if(f[10] <= 0.52290379)
         {
            if(f[37] <= 0.00000000)
            {
               return -0.00187067;
            }
            else
            {
               return 0.00205902;
            }
         }
         else
         {
            if(f[12] <= 27.72244183)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00657404;
            }
         }
      }
   }
}

double AQ_M2_Tree_74(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[22] <= 0.12500000)
      {
         if(f[13] <= -0.04833708)
         {
            if(f[12] <= 38.76808109)
            {
               return -0.00575452;
            }
            else
            {
               return 0.00269585;
            }
         }
         else
         {
            if(f[36] <= 0.16204438)
            {
               return -0.00036622;
            }
            else
            {
               return 0.01828896;
            }
         }
      }
      else
      {
         if(f[10] <= 1.03211200)
         {
            if(f[37] <= 0.00000000)
            {
               return -0.00058047;
            }
            else
            {
               return 0.00237085;
            }
         }
         else
         {
            if(f[20] <= 25.60530398)
            {
               return -0.00589481;
            }
            else
            {
               return 0.00248732;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.36841455)
      {
         return -0.00597528;
      }
      else
      {
         if(f[10] <= 1.21804180)
         {
            if(f[12] <= 38.71453719)
            {
               return 0.01704337;
            }
            else
            {
               return 0.00459097;
            }
         }
         else
         {
            return 0.00124652;
         }
      }
   }
}

double AQ_M2_Tree_75(const double &f[])
{
   if(f[33] <= 1.97928628)
   {
      if(f[38] <= 0.97854064)
      {
         if(f[12] <= 10.49278294)
         {
            if(f[21] <= -0.00252042)
            {
               return 0.01607866;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[38] <= -0.30070580)
            {
               return -0.00073731;
            }
            else
            {
               return 0.00216135;
            }
         }
      }
      else
      {
         return -0.00599411;
      }
   }
   else
   {
      if(f[12] <= 21.00414185)
      {
         if(f[31] <= 0.25495843)
         {
            if(f[10] <= -1.41770568)
            {
               return 0.01450168;
            }
            else
            {
               return -0.00243232;
            }
         }
         else
         {
            return -0.00702138;
         }
      }
      else
      {
         if(f[13] <= -0.03749525)
         {
            if(f[9] <= 17.53486437)
            {
               return 0.00836198;
            }
            else
            {
               return -0.00376473;
            }
         }
         else
         {
            if(f[21] <= -0.14019260)
            {
               return -0.00561067;
            }
            else
            {
               return 0.00514767;
            }
         }
      }
   }
}

double AQ_M2_Tree_76(const double &f[])
{
   if(f[7] <= 2.28156961)
   {
      if(f[7] <= 1.00811987)
      {
         if(f[7] <= 0.37427134)
         {
            if(f[38] <= 0.09801131)
            {
               return -0.00081657;
            }
            else
            {
               return 0.00176708;
            }
         }
         else
         {
            if(f[15] <= 4.29103910)
            {
               return -0.00355085;
            }
            else
            {
               return 0.01079211;
            }
         }
      }
      else
      {
         if(f[7] <= 1.39919395)
         {
            if(f[38] <= 0.69930992)
            {
               return 0.00911352;
            }
            else
            {
               return -0.00103344;
            }
         }
         else
         {
            if(f[9] <= 32.83396526)
            {
               return -0.00420724;
            }
            else
            {
               return 0.00737915;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01591036)
      {
         return 0.00478809;
      }
      else
      {
         if(f[35] <= 1.47790421)
         {
            return 0.00000000;
         }
         else
         {
            if(f[9] <= 44.15851148)
            {
               return -0.01795294;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M2_Tree_77(const double &f[])
{
   if(f[38] <= 0.94331138)
   {
      if(f[19] <= 0.39247719)
      {
         if(f[19] <= 0.29599442)
         {
            if(f[21] <= 0.28566043)
            {
               return -0.00015762;
            }
            else
            {
               return 0.00589956;
            }
         }
         else
         {
            if(f[37] <= -0.04361939)
            {
               return -0.00805442;
            }
            else
            {
               return -0.00000060;
            }
         }
      }
      else
      {
         if(f[38] <= 0.00000000)
         {
            return 0.00685718;
         }
         else
         {
            return -0.00115376;
         }
      }
   }
   else
   {
      if(f[15] <= 1.40887704)
      {
         if(f[30] <= 0.68784870)
         {
            if(f[6] <= 21.61924231)
            {
               return 0.00834235;
            }
            else
            {
               return -0.00109163;
            }
         }
         else
         {
            if(f[17] <= 0.19465752)
            {
               return -0.01163742;
            }
            else
            {
               return 0.00451600;
            }
         }
      }
      else
      {
         if(f[9] <= 42.85890335)
         {
            return -0.01492764;
         }
         else
         {
            return 0.00552586;
         }
      }
   }
}

double AQ_M2_Tree_78(const double &f[])
{
   if(f[7] <= -2.89419498)
   {
      if(f[10] <= -1.09187349)
      {
         if(f[16] <= -10.24482965)
         {
            if(f[20] <= 26.93692872)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01384907;
            }
         }
         else
         {
            return 0.01399675;
         }
      }
      else
      {
         return 0.02814620;
      }
   }
   else
   {
      if(f[10] <= -2.25349377)
      {
         if(f[21] <= -0.10513006)
         {
            if(f[38] <= -0.54643492)
            {
               return -0.00485529;
            }
            else
            {
               return 0.00977831;
            }
         }
         else
         {
            if(f[38] <= -0.78661891)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01689004;
            }
         }
      }
      else
      {
         if(f[10] <= -1.54564778)
         {
            if(f[6] <= 17.25213999)
            {
               return -0.00522034;
            }
            else
            {
               return 0.00592624;
            }
         }
         else
         {
            if(f[10] <= -1.46873946)
            {
               return -0.01157890;
            }
            else
            {
               return -0.00022532;
            }
         }
      }
   }
}

double AQ_M2_Tree_79(const double &f[])
{
   if(f[7] <= 2.37546834)
   {
      if(f[6] <= 63.20385272)
      {
         if(f[15] <= -3.03353459)
         {
            if(f[10] <= -1.02806911)
            {
               return 0.00300853;
            }
            else
            {
               return -0.00652704;
            }
         }
         else
         {
            if(f[19] <= -0.24828627)
            {
               return 0.00531727;
            }
            else
            {
               return -0.00006361;
            }
         }
      }
      else
      {
         return 0.01811034;
      }
   }
   else
   {
      if(f[31] <= -0.60888020)
      {
         return 0.01597293;
      }
      else
      {
         if(f[21] <= 0.07015546)
         {
            if(f[37] <= -0.56457333)
            {
               return -0.01101280;
            }
            else
            {
               return 0.00408056;
            }
         }
         else
         {
            if(f[9] <= 47.12180802)
            {
               return -0.01978541;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M2_Tree_80(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[16] <= 8.17704675)
      {
         if(f[24] <= 0.82556558)
         {
            if(f[25] <= 0.58333333)
            {
               return 0.00242010;
            }
            else
            {
               return -0.00540514;
            }
         }
         else
         {
            if(f[37] <= -0.36243804)
            {
               return -0.00235078;
            }
            else
            {
               return 0.00209824;
            }
         }
      }
      else
      {
         return -0.01258482;
      }
   }
   else
   {
      if(f[20] <= 16.40019265)
      {
         if(f[36] <= 0.02141979)
         {
            if(f[21] <= 0.19485686)
            {
               return 0.01829930;
            }
            else
            {
               return -0.01058110;
            }
         }
         else
         {
            if(f[16] <= 0.12791081)
            {
               return 0.00746801;
            }
            else
            {
               return -0.00178820;
            }
         }
      }
      else
      {
         if(f[16] <= 6.17377988)
         {
            if(f[13] <= -0.01690520)
            {
               return 0.00898029;
            }
            else
            {
               return -0.00112968;
            }
         }
         else
         {
            return 0.00504294;
         }
      }
   }
}

double AQ_M2_Tree_81(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[13] <= -0.84646106)
      {
         if(f[37] <= 0.23768589)
         {
            if(f[36] <= 0.07627313)
            {
               return 0.00066620;
            }
            else
            {
               return -0.01021053;
            }
         }
         else
         {
            if(f[25] <= 0.99584822)
            {
               return 0.00540353;
            }
            else
            {
               return -0.01511924;
            }
         }
      }
      else
      {
         if(f[24] <= 0.78901484)
         {
            if(f[32] <= -1.28372231)
            {
               return 0.00400728;
            }
            else
            {
               return -0.00834225;
            }
         }
         else
         {
            return -0.00093228;
         }
      }
   }
   else
   {
      if(f[34] <= 2.32483591)
      {
         return -0.00016830;
      }
      else
      {
         if(f[37] <= -0.83743053)
         {
            if(f[18] <= 0.18960263)
            {
               return 0.01397934;
            }
            else
            {
               return -0.00081988;
            }
         }
         else
         {
            if(f[35] <= 1.38774509)
            {
               return -0.00134506;
            }
            else
            {
               return 0.00474086;
            }
         }
      }
   }
}

double AQ_M2_Tree_82(const double &f[])
{
   if(f[26] <= 1.02014410)
   {
      if(f[7] <= 2.14023067)
      {
         if(f[20] <= 16.90894453)
         {
            if(f[13] <= -0.27731988)
            {
               return -0.00227557;
            }
            else
            {
               return 0.00431281;
            }
         }
         else
         {
            if(f[37] <= 0.99940512)
            {
               return -0.00068199;
            }
            else
            {
               return -0.01070579;
            }
         }
      }
      else
      {
         if(f[20] <= 26.80297850)
         {
            if(f[21] <= -0.07269774)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01767312;
            }
         }
         else
         {
            return 0.00108573;
         }
      }
   }
   else
   {
      if(f[28] <= 1.49839766)
      {
         return -0.01030500;
      }
      else
      {
         if(f[37] <= -0.06540313)
         {
            if(f[12] <= 29.21332874)
            {
               return 0.00363622;
            }
            else
            {
               return -0.00566483;
            }
         }
         else
         {
            if(f[18] <= -0.03760347)
            {
               return -0.00034116;
            }
            else
            {
               return 0.00729059;
            }
         }
      }
   }
}

double AQ_M2_Tree_83(const double &f[])
{
   if(f[7] <= 2.28156961)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[16] <= 6.07482550)
         {
            if(f[15] <= 3.24715072)
            {
               return -0.00034324;
            }
            else
            {
               return 0.00461156;
            }
         }
         else
         {
            if(f[15] <= 4.29103910)
            {
               return -0.01600485;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[7] <= 1.32769285)
         {
            if(f[27] <= 0.13953488)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00973790;
            }
         }
         else
         {
            if(f[9] <= 33.32938599)
            {
               return -0.00278624;
            }
            else
            {
               return 0.00659399;
            }
         }
      }
   }
   else
   {
      if(f[31] <= 0.85179797)
      {
         if(f[24] <= 1.25717086)
         {
            if(f[27] <= 0.31001339)
            {
               return -0.00223856;
            }
            else
            {
               return 0.00818023;
            }
         }
         else
         {
            return -0.01123333;
         }
      }
      else
      {
         return -0.01464086;
      }
   }
}

double AQ_M2_Tree_84(const double &f[])
{
   if(f[38] <= 0.98658463)
   {
      if(f[10] <= -2.49663689)
      {
         if(f[38] <= -0.77296446)
         {
            return 0.00497751;
         }
         else
         {
            if(f[17] <= -0.21933034)
            {
               return 0.00031432;
            }
            else
            {
               return -0.01849406;
            }
         }
      }
      else
      {
         if(f[21] <= -0.16104624)
         {
            if(f[33] <= 1.38755565)
            {
               return 0.00137431;
            }
            else
            {
               return -0.00400907;
            }
         }
         else
         {
            if(f[10] <= 2.34538906)
            {
               return 0.00115155;
            }
            else
            {
               return -0.00839716;
            }
         }
      }
   }
   else
   {
      if(f[32] <= 0.28303677)
      {
         if(f[6] <= 21.97436459)
         {
            return 0.00624844;
         }
         else
         {
            return -0.00417590;
         }
      }
      else
      {
         if(f[36] <= 0.15872595)
         {
            if(f[13] <= -0.65263694)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01662130;
            }
         }
         else
         {
            return 0.00242831;
         }
      }
   }
}

double AQ_M2_Tree_85(const double &f[])
{
   if(f[16] <= 7.80828422)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[6] <= 63.20385272)
         {
            if(f[7] <= -0.05390597)
            {
               return 0.00052203;
            }
            else
            {
               return -0.00155948;
            }
         }
         else
         {
            return 0.02313715;
         }
      }
      else
      {
         if(f[6] <= 19.21518996)
         {
            if(f[37] <= -0.50000000)
            {
               return -0.01072952;
            }
            else
            {
               return 0.02120813;
            }
         }
         else
         {
            if(f[15] <= 1.85515318)
            {
               return -0.00062966;
            }
            else
            {
               return 0.00695144;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.07641824)
      {
         return -0.01270524;
      }
      else
      {
         if(f[20] <= 20.72335768)
         {
            if(f[37] <= -0.00000000)
            {
               return 0.00236054;
            }
            else
            {
               return -0.01768711;
            }
         }
         else
         {
            if(f[13] <= 1.28699600)
            {
               return 0.00779446;
            }
            else
            {
               return -0.00659763;
            }
         }
      }
   }
}

double AQ_M2_Tree_86(const double &f[])
{
   if(f[31] <= -0.81916801)
   {
      if(f[23] <= 1.03087087)
      {
         if(f[29] <= -0.07196429)
         {
            if(f[24] <= 0.88801625)
            {
               return 0.00311341;
            }
            else
            {
               return -0.00595073;
            }
         }
         else
         {
            return 0.01011698;
         }
      }
      else
      {
         if(f[27] <= 0.64630079)
         {
            return 0.01202166;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[18] <= 0.43239223)
      {
         if(f[38] <= 0.97854064)
         {
            if(f[19] <= 0.39247719)
            {
               return -0.00041020;
            }
            else
            {
               return 0.00356029;
            }
         }
         else
         {
            if(f[30] <= 0.64178681)
            {
               return 0.00007791;
            }
            else
            {
               return -0.01151710;
            }
         }
      }
      else
      {
         if(f[10] <= 0.47395714)
         {
            if(f[10] <= -0.86073497)
            {
               return -0.00110760;
            }
            else
            {
               return 0.01833068;
            }
         }
         else
         {
            return -0.00289628;
         }
      }
   }
}

double AQ_M2_Tree_87(const double &f[])
{
   if(f[7] <= -0.98293203)
   {
      if(f[6] <= 24.52015759)
      {
         return -0.00696062;
      }
      else
      {
         if(f[9] <= 38.00270151)
         {
            if(f[10] <= 0.36120823)
            {
               return 0.00320590;
            }
            else
            {
               return -0.00625494;
            }
         }
         else
         {
            if(f[6] <= 41.89402438)
            {
               return -0.01037953;
            }
            else
            {
               return 0.00246571;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -0.31802004)
      {
         if(f[37] <= 0.52803643)
         {
            return 0.00492084;
         }
         else
         {
            if(f[9] <= 23.72754467)
            {
               return -0.00458283;
            }
            else
            {
               return 0.00501112;
            }
         }
      }
      else
      {
         if(f[10] <= -1.23273462)
         {
            if(f[9] <= 29.28238666)
            {
               return 0.01151957;
            }
            else
            {
               return 0.00035701;
            }
         }
         else
         {
            if(f[7] <= 1.02781443)
            {
               return -0.00172767;
            }
            else
            {
               return 0.00159480;
            }
         }
      }
   }
}

double AQ_M2_Tree_88(const double &f[])
{
   if(f[36] <= 0.01916338)
   {
      if(f[29] <= -0.35256631)
      {
         if(f[7] <= -0.25852574)
         {
            if(f[8] <= -0.00000000)
            {
               return -0.00148046;
            }
            else
            {
               return 0.01123377;
            }
         }
         else
         {
            if(f[13] <= 1.26261030)
            {
               return -0.00905051;
            }
            else
            {
               return 0.00578839;
            }
         }
      }
      else
      {
         if(f[37] <= 0.89194179)
         {
            if(f[0] <= 0.83850000)
            {
               return 0.00370621;
            }
            else
            {
               return -0.00709779;
            }
         }
         else
         {
            if(f[14] <= 1.24352926)
            {
               return 0.01745646;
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
      if(f[7] <= -1.03467021)
      {
         if(f[16] <= -6.96448500)
         {
            if(f[13] <= 0.05448328)
            {
               return -0.00203401;
            }
            else
            {
               return 0.01097990;
            }
         }
         else
         {
            return -0.00519674;
         }
      }
      else
      {
         return 0.00003287;
      }
   }
}

double AQ_M2_Tree_89(const double &f[])
{
   if(f[12] <= 21.79987856)
   {
      if(f[32] <= -0.16748730)
      {
         if(f[19] <= -0.33208932)
         {
            return -0.00498881;
         }
         else
         {
            if(f[34] <= 1.51826942)
            {
               return 0.00051331;
            }
            else
            {
               return 0.00678642;
            }
         }
      }
      else
      {
         if(f[38] <= -0.74455857)
         {
            if(f[18] <= 0.14379669)
            {
               return -0.00137794;
            }
            else
            {
               return 0.00713670;
            }
         }
         else
         {
            if(f[9] <= 19.97278156)
            {
               return -0.00151945;
            }
            else
            {
               return -0.00777919;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 1.13649939)
      {
         return 0.00254053;
      }
      else
      {
         if(f[37] <= 0.94331138)
         {
            if(f[16] <= 5.70653482)
            {
               return -0.00247596;
            }
            else
            {
               return 0.00370962;
            }
         }
         else
         {
            if(f[18] <= -0.04995061)
            {
               return -0.00456612;
            }
            else
            {
               return 0.00958675;
            }
         }
      }
   }
}

double AQ_M2_Tree_90(const double &f[])
{
   if(f[36] <= 0.01916338)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[22] <= 0.27552877)
         {
            return 0.00422047;
         }
         else
         {
            if(f[17] <= 0.49970824)
            {
               return -0.00836407;
            }
            else
            {
               return 0.00421550;
            }
         }
      }
      else
      {
         if(f[15] <= 0.73807189)
         {
            if(f[36] <= 0.01613833)
            {
               return -0.00193529;
            }
            else
            {
               return 0.00799820;
            }
         }
         else
         {
            return 0.00933050;
         }
      }
   }
   else
   {
      if(f[32] <= -1.22104084)
      {
         if(f[24] <= 0.60587630)
         {
            return 0.01315994;
         }
         else
         {
            return 0.00161207;
         }
      }
      else
      {
         if(f[10] <= 0.98492147)
         {
            if(f[24] <= 0.80538023)
            {
               return -0.00224863;
            }
            else
            {
               return 0.00094285;
            }
         }
         else
         {
            if(f[22] <= 0.20118784)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00682159;
            }
         }
      }
   }
}

double AQ_M2_Tree_91(const double &f[])
{
   if(f[9] <= 54.88400461)
   {
      if(f[12] <= 22.12569850)
      {
         if(f[33] <= 1.81821770)
         {
            if(f[9] <= 33.67958970)
            {
               return 0.00139724;
            }
            else
            {
               return -0.00669737;
            }
         }
         else
         {
            if(f[6] <= 41.17392823)
            {
               return -0.00454051;
            }
            else
            {
               return 0.00334443;
            }
         }
      }
      else
      {
         if(f[32] <= 0.90498224)
         {
            if(f[12] <= 22.43676111)
            {
               return 0.00849859;
            }
            else
            {
               return -0.00049894;
            }
         }
         else
         {
            if(f[32] <= 1.78279029)
            {
               return 0.00547775;
            }
            else
            {
               return -0.00039728;
            }
         }
      }
   }
   else
   {
      if(f[18] <= -0.12705002)
      {
         if(f[23] <= 1.02228019)
         {
            return 0.01585138;
         }
         else
         {
            return -0.00108377;
         }
      }
      else
      {
         if(f[26] <= 0.14117833)
         {
            return 0.00426942;
         }
         else
         {
            return -0.01288590;
         }
      }
   }
}

double AQ_M2_Tree_92(const double &f[])
{
   if(f[7] <= -2.89419498)
   {
      if(f[12] <= 22.79560810)
      {
         return 0.02063596;
      }
      else
      {
         if(f[12] <= 33.93526367)
         {
            return -0.00979892;
         }
         else
         {
            return 0.01219254;
         }
      }
   }
   else
   {
      if(f[34] <= 3.60290252)
      {
         if(f[7] <= 0.41638475)
         {
            if(f[12] <= 11.47933384)
            {
               return 0.00410684;
            }
            else
            {
               return -0.00039590;
            }
         }
         else
         {
            if(f[12] <= 38.02769879)
            {
               return -0.00316850;
            }
            else
            {
               return 0.00370092;
            }
         }
      }
      else
      {
         if(f[27] <= 0.38888889)
         {
            if(f[12] <= 20.76061470)
            {
               return 0.00325914;
            }
            else
            {
               return -0.00172543;
            }
         }
         else
         {
            if(f[9] <= 17.06786527)
            {
               return -0.00453767;
            }
            else
            {
               return 0.00660248;
            }
         }
      }
   }
}

double AQ_M2_Tree_93(const double &f[])
{
   if(f[12] <= 11.39908445)
   {
      if(f[33] <= 1.89381177)
      {
         if(f[18] <= -0.24282076)
         {
            return -0.00535401;
         }
         else
         {
            return 0.00842375;
         }
      }
      else
      {
         if(f[38] <= -0.70710678)
         {
            return 0.00708782;
         }
         else
         {
            return -0.00449007;
         }
      }
   }
   else
   {
      if(f[12] <= 21.79987856)
      {
         if(f[32] <= -0.15089656)
         {
            if(f[38] <= -0.29026741)
            {
               return -0.00277228;
            }
            else
            {
               return 0.00553673;
            }
         }
         else
         {
            if(f[36] <= 0.02801505)
            {
               return -0.00009637;
            }
            else
            {
               return -0.00665631;
            }
         }
      }
      else
      {
         if(f[12] <= 27.44686324)
         {
            if(f[13] <= 0.98507430)
            {
               return 0.00122438;
            }
            else
            {
               return 0.00834573;
            }
         }
         else
         {
            if(f[8] <= -0.00000000)
            {
               return 0.00149604;
            }
            else
            {
               return -0.00223460;
            }
         }
      }
   }
}

double AQ_M2_Tree_94(const double &f[])
{
   if(f[10] <= -2.49663689)
   {
      if(f[24] <= 1.15534105)
      {
         if(f[26] <= 0.76783726)
         {
            if(f[6] <= 31.38723462)
            {
               return -0.00743646;
            }
            else
            {
               return -0.02765628;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[7] <= -1.69728022)
         {
            return 0.01244602;
         }
         else
         {
            return -0.00366755;
         }
      }
   }
   else
   {
      if(f[7] <= -2.70573866)
      {
         if(f[17] <= 0.23145662)
         {
            if(f[21] <= -0.24127291)
            {
               return 0.00032757;
            }
            else
            {
               return 0.02318618;
            }
         }
         else
         {
            return -0.00593680;
         }
      }
      else
      {
         if(f[36] <= 0.01899735)
         {
            if(f[33] <= 3.29287485)
            {
               return 0.00417297;
            }
            else
            {
               return -0.00218576;
            }
         }
         else
         {
            if(f[26] <= 1.00111806)
            {
               return -0.00071021;
            }
            else
            {
               return 0.00250873;
            }
         }
      }
   }
}

double AQ_M2_Tree_95(const double &f[])
{
   if(f[10] <= -2.20036799)
   {
      if(f[21] <= -0.18788629)
      {
         if(f[12] <= 33.68060349)
         {
            return 0.01159377;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[12] <= 10.25407280)
         {
            return 0.00212774;
         }
         else
         {
            if(f[12] <= 36.31105497)
            {
               return -0.01394479;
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
      if(f[7] <= -2.89419498)
      {
         if(f[12] <= 21.36288462)
         {
            return 0.02724506;
         }
         else
         {
            if(f[6] <= 55.48705103)
            {
               return -0.01128345;
            }
            else
            {
               return 0.01161009;
            }
         }
      }
      else
      {
         if(f[9] <= 56.61849616)
         {
            if(f[9] <= 45.65924552)
            {
               return 0.00012985;
            }
            else
            {
               return 0.00513439;
            }
         }
         else
         {
            if(f[7] <= 1.58267635)
            {
               return -0.02026636;
            }
            else
            {
               return 0.00026000;
            }
         }
      }
   }
}

double AQ_M2_Tree_96(const double &f[])
{
   if(f[33] <= 0.06610468)
   {
      if(f[0] <= 0.80350000)
      {
         if(f[28] <= 2.78217822)
         {
            if(f[13] <= -0.11428331)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01063709;
            }
         }
         else
         {
            return 0.00245891;
         }
      }
      else
      {
         return -0.01456483;
      }
   }
   else
   {
      if(f[13] <= -0.08541882)
      {
         if(f[37] <= 0.00000000)
         {
            if(f[30] <= 0.65095266)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00618183;
            }
         }
         else
         {
            if(f[12] <= 35.07261059)
            {
               return -0.00024404;
            }
            else
            {
               return 0.00720792;
            }
         }
      }
      else
      {
         if(f[20] <= 11.93463240)
         {
            if(f[24] <= 0.72415373)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01407456;
            }
         }
         else
         {
            if(f[13] <= 0.20570843)
            {
               return 0.00360496;
            }
            else
            {
               return -0.00013956;
            }
         }
      }
   }
}

double AQ_M2_Tree_97(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[20] <= 12.73812296)
      {
         return -0.00839162;
      }
      else
      {
         if(f[38] <= -0.83743053)
         {
            if(f[9] <= 26.56324721)
            {
               return 0.00007188;
            }
            else
            {
               return 0.00835639;
            }
         }
         else
         {
            if(f[6] <= 60.68036220)
            {
               return -0.00160934;
            }
            else
            {
               return 0.02326230;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 11.93463240)
      {
         if(f[24] <= 0.71971330)
         {
            return -0.00075136;
         }
         else
         {
            if(f[24] <= 1.13135596)
            {
               return 0.01869013;
            }
            else
            {
               return 0.00030692;
            }
         }
      }
      else
      {
         if(f[38] <= -0.94331138)
         {
            if(f[36] <= 0.05501671)
            {
               return -0.00661109;
            }
            else
            {
               return 0.00140553;
            }
         }
         else
         {
            if(f[32] <= 0.37865890)
            {
               return 0.00326587;
            }
            else
            {
               return -0.00013447;
            }
         }
      }
   }
}

double AQ_M2_Tree_98(const double &f[])
{
   if(f[33] <= 0.06610468)
   {
      if(f[28] <= 2.78217822)
      {
         return -0.01111879;
      }
      else
      {
         if(f[30] <= 0.34899737)
         {
            return -0.00632403;
         }
         else
         {
            if(f[6] <= 20.49166892)
            {
               return -0.00103332;
            }
            else
            {
               return 0.01333442;
            }
         }
      }
   }
   else
   {
      if(f[26] <= 1.02014410)
      {
         if(f[13] <= 0.34740447)
         {
            if(f[21] <= 0.18271242)
            {
               return -0.00208026;
            }
            else
            {
               return 0.00170790;
            }
         }
         else
         {
            if(f[37] <= -0.29026741)
            {
               return 0.00418966;
            }
            else
            {
               return -0.00115824;
            }
         }
      }
      else
      {
         if(f[27] <= 0.02500000)
         {
            if(f[6] <= 34.84815790)
            {
               return 0.00047370;
            }
            else
            {
               return -0.01035866;
            }
         }
         else
         {
            if(f[9] <= 52.67148357)
            {
               return 0.00441508;
            }
            else
            {
               return -0.01112246;
            }
         }
      }
   }
}

double AQ_M2_Tree_99(const double &f[])
{
   if(f[28] <= 1.85505538)
   {
      if(f[10] <= -0.72138829)
      {
         return 0.00168420;
      }
      else
      {
         if(f[6] <= 18.96784224)
         {
            return 0.00017042;
         }
         else
         {
            if(f[9] <= 30.80570871)
            {
               return -0.00986520;
            }
            else
            {
               return 0.00032966;
            }
         }
      }
   }
   else
   {
      if(f[21] <= 0.25255031)
      {
         if(f[13] <= -0.29727415)
         {
            if(f[16] <= 7.39297156)
            {
               return -0.00129781;
            }
            else
            {
               return -0.01934558;
            }
         }
         else
         {
            if(f[20] <= 18.06489164)
            {
               return 0.00302790;
            }
            else
            {
               return -0.00028906;
            }
         }
      }
      else
      {
         if(f[38] <= -0.71473537)
         {
            if(f[29] <= 2.12769423)
            {
               return 0.01113899;
            }
            else
            {
               return -0.00193616;
            }
         }
         else
         {
            if(f[31] <= 0.36835494)
            {
               return 0.00699753;
            }
            else
            {
               return -0.00094494;
            }
         }
      }
   }
}

double AQ_M2_Tree_100(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[20] <= 13.13358353)
      {
         if(f[12] <= 37.81989636)
         {
            return -0.00961961;
         }
         else
         {
            return 0.00965622;
         }
      }
      else
      {
         if(f[37] <= 0.06540313)
         {
            if(f[12] <= 13.63417254)
            {
               return 0.00477555;
            }
            else
            {
               return -0.00353544;
            }
         }
         else
         {
            if(f[12] <= 35.07261059)
            {
               return -0.00063662;
            }
            else
            {
               return 0.00726303;
            }
         }
      }
   }
   else
   {
      if(f[13] <= -0.01690520)
      {
         if(f[12] <= 19.53036470)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01553177;
         }
      }
      else
      {
         if(f[38] <= -0.44228869)
         {
            if(f[15] <= 1.20357284)
            {
               return -0.00404497;
            }
            else
            {
               return 0.00319276;
            }
         }
         else
         {
            if(f[17] <= 0.33783270)
            {
               return 0.00297377;
            }
            else
            {
               return -0.00281848;
            }
         }
      }
   }
}

double AQ_M2_Tree_101(const double &f[])
{
   if(f[12] <= 10.10108729)
   {
      if(f[13] <= -0.50590383)
      {
         return -0.01221805;
      }
      else
      {
         if(f[25] <= 0.95457672)
         {
            if(f[15] <= 0.42626930)
            {
               return 0.00988938;
            }
            else
            {
               return -0.00015799;
            }
         }
         else
         {
            return 0.02286731;
         }
      }
   }
   else
   {
      if(f[26] <= 1.00111806)
      {
         if(f[12] <= 21.79987856)
         {
            if(f[33] <= 1.62101299)
            {
               return -0.00034075;
            }
            else
            {
               return -0.00474965;
            }
         }
         else
         {
            if(f[15] <= 3.30457228)
            {
               return -0.00047077;
            }
            else
            {
               return 0.00438324;
            }
         }
      }
      else
      {
         if(f[17] <= -0.42433759)
         {
            if(f[12] <= 20.46853850)
            {
               return 0.00263521;
            }
            else
            {
               return -0.01050944;
            }
         }
         else
         {
            if(f[25] <= 0.99584822)
            {
               return 0.00300476;
            }
            else
            {
               return -0.00595866;
            }
         }
      }
   }
}

double AQ_M2_Tree_102(const double &f[])
{
   if(f[7] <= 2.01885379)
   {
      if(f[7] <= 1.00811987)
      {
         if(f[7] <= -0.05390597)
         {
            if(f[38] <= 0.09801131)
            {
               return -0.00080724;
            }
            else
            {
               return 0.00287847;
            }
         }
         else
         {
            if(f[33] <= 1.34815380)
            {
               return -0.00360374;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[6] <= 19.29772605)
         {
            if(f[37] <= -0.50000000)
            {
               return -0.00598378;
            }
            else
            {
               return 0.01580406;
            }
         }
         else
         {
            if(f[13] <= 1.70589707)
            {
               return 0.00028245;
            }
            else
            {
               return 0.01197416;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 26.80297850)
      {
         return -0.01027832;
      }
      else
      {
         if(f[15] <= 2.36640099)
         {
            return 0.01351038;
         }
         else
         {
            if(f[27] <= 0.17857143)
            {
               return -0.00845859;
            }
            else
            {
               return 0.00215046;
            }
         }
      }
   }
}

double AQ_M2_Tree_103(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[30] <= 0.60185185)
         {
            if(f[7] <= -1.03467021)
            {
               return -0.00595514;
            }
            else
            {
               return 0.00164019;
            }
         }
         else
         {
            if(f[12] <= 17.78686726)
            {
               return 0.00119824;
            }
            else
            {
               return -0.00771624;
            }
         }
      }
      else
      {
         if(f[12] <= 33.93526367)
         {
            if(f[12] <= 32.87473546)
            {
               return 0.00027263;
            }
            else
            {
               return -0.01863947;
            }
         }
         else
         {
            if(f[17] <= -0.01127320)
            {
               return -0.00199318;
            }
            else
            {
               return 0.01176723;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 11.93463240)
      {
         return 0.00857372;
      }
      else
      {
         if(f[34] <= 1.81291439)
         {
            return -0.00051390;
         }
         else
         {
            if(f[29] <= 2.18098555)
            {
               return 0.00317710;
            }
            else
            {
               return -0.00704348;
            }
         }
      }
   }
}

double AQ_M2_Tree_104(const double &f[])
{
   if(f[4] <= 3.50000000)
   {
      if(f[7] <= 1.97184280)
      {
         if(f[10] <= -2.20036799)
         {
            if(f[21] <= -0.16104624)
            {
               return 0.00581403;
            }
            else
            {
               return -0.00965879;
            }
         }
         else
         {
            if(f[19] <= -0.02084144)
            {
               return -0.00015103;
            }
            else
            {
               return 0.00215930;
            }
         }
      }
      else
      {
         if(f[20] <= 26.93692872)
         {
            return -0.00957284;
         }
         else
         {
            return 0.00189092;
         }
      }
   }
   else
   {
      if(f[7] <= 0.99186397)
      {
         if(f[31] <= 1.13293802)
         {
            return -0.00143548;
         }
         else
         {
            return -0.00558013;
         }
      }
      else
      {
         if(f[7] <= 1.45132887)
         {
            if(f[22] <= 0.28232190)
            {
               return 0.01313561;
            }
            else
            {
               return 0.00164090;
            }
         }
         else
         {
            if(f[31] <= 0.29566202)
            {
               return 0.00455995;
            }
            else
            {
               return -0.00534395;
            }
         }
      }
   }
}

double AQ_M2_Tree_105(const double &f[])
{
   if(f[9] <= 55.50570857)
   {
      if(f[28] <= 1.85505538)
      {
         if(f[38] <= 0.43245348)
         {
            if(f[10] <= 1.63768494)
            {
               return -0.00610446;
            }
            else
            {
               return 0.00686797;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[26] <= 1.02014410)
         {
            if(f[10] <= -1.54564778)
            {
               return 0.00325229;
            }
            else
            {
               return -0.00054485;
            }
         }
         else
         {
            if(f[17] <= -0.42433759)
            {
               return -0.00457314;
            }
            else
            {
               return 0.00356769;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.53459946)
      {
         if(f[16] <= 2.01483067)
         {
            if(f[7] <= -0.86638283)
            {
               return 0.00389856;
            }
            else
            {
               return -0.01620011;
            }
         }
         else
         {
            return 0.01410774;
         }
      }
      else
      {
         if(f[27] <= 0.38461538)
         {
            return -0.01671352;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M2_Tree_106(const double &f[])
{
   if(f[31] <= -0.60888020)
   {
      if(f[16] <= -4.01912555)
      {
         if(f[37] <= 0.60003554)
         {
            return 0.00129975;
         }
         else
         {
            return -0.00866032;
         }
      }
      else
      {
         if(f[18] <= -0.30822682)
         {
            if(f[37] <= 0.83743053)
            {
               return 0.01603923;
            }
            else
            {
               return -0.00282568;
            }
         }
         else
         {
            if(f[33] <= 0.99943311)
            {
               return -0.00210749;
            }
            else
            {
               return 0.00729305;
            }
         }
      }
   }
   else
   {
      if(f[26] <= 0.98417367)
      {
         if(f[12] <= 21.79987856)
         {
            if(f[32] <= -0.16748730)
            {
               return 0.00079799;
            }
            else
            {
               return -0.00361427;
            }
         }
         else
         {
            return -0.00015018;
         }
      }
      else
      {
         if(f[17] <= -0.42433759)
         {
            return -0.00655083;
         }
         else
         {
            if(f[27] <= 0.02222222)
            {
               return -0.00163480;
            }
            else
            {
               return 0.00407479;
            }
         }
      }
   }
}

double AQ_M2_Tree_107(const double &f[])
{
   if(f[16] <= -9.01475896)
   {
      if(f[13] <= 0.05448328)
      {
         if(f[36] <= 0.02752537)
         {
            if(f[9] <= 25.58492731)
            {
               return -0.00362704;
            }
            else
            {
               return 0.01971000;
            }
         }
         else
         {
            if(f[10] <= -1.33094539)
            {
               return -0.01217755;
            }
            else
            {
               return 0.00450509;
            }
         }
      }
      else
      {
         if(f[36] <= 0.03201996)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02480550;
         }
      }
   }
   else
   {
      if(f[32] <= 0.90498224)
      {
         if(f[34] <= 2.53578808)
         {
            return -0.00194866;
         }
         else
         {
            if(f[13] <= -1.01382882)
            {
               return -0.00460145;
            }
            else
            {
               return 0.00346018;
            }
         }
      }
      else
      {
         if(f[37] <= 0.26932403)
         {
            return -0.00052977;
         }
         else
         {
            if(f[10] <= 0.61572545)
            {
               return 0.00522039;
            }
            else
            {
               return -0.00171861;
            }
         }
      }
   }
}

double AQ_M2_Tree_108(const double &f[])
{
   if(f[27] <= 0.08616891)
   {
      if(f[16] <= 7.80828422)
      {
         if(f[13] <= 0.91398263)
         {
            if(f[37] <= 0.13052619)
            {
               return -0.00106213;
            }
            else
            {
               return 0.00324418;
            }
         }
         else
         {
            return 0.00629060;
         }
      }
      else
      {
         if(f[37] <= 0.33172980)
         {
            return -0.01083647;
         }
         else
         {
            return 0.00161837;
         }
      }
   }
   else
   {
      if(f[10] <= -1.04553570)
      {
         if(f[12] <= 35.07261059)
         {
            if(f[12] <= 33.10289945)
            {
               return 0.00138680;
            }
            else
            {
               return -0.01171867;
            }
         }
         else
         {
            if(f[32] <= 1.78279029)
            {
               return 0.01334392;
            }
            else
            {
               return -0.00047313;
            }
         }
      }
      else
      {
         if(f[30] <= 1.01108735)
         {
            if(f[32] <= 1.02463527)
            {
               return -0.00167296;
            }
            else
            {
               return 0.00192222;
            }
         }
         else
         {
            return -0.00671529;
         }
      }
   }
}

double AQ_M2_Tree_109(const double &f[])
{
   if(f[23] <= 1.13326312)
   {
      if(f[13] <= 1.43851228)
      {
         if(f[0] <= 0.64350000)
         {
            return -0.00274396;
         }
         else
         {
            return -0.00024267;
         }
      }
      else
      {
         if(f[6] <= 12.19802508)
         {
            return -0.01411029;
         }
         else
         {
            if(f[9] <= 28.49931930)
            {
               return 0.00807703;
            }
            else
            {
               return -0.00041096;
            }
         }
      }
   }
   else
   {
      if(f[29] <= 2.02741162)
      {
         if(f[21] <= 0.18561453)
         {
            if(f[15] <= 0.33919890)
            {
               return 0.00382625;
            }
            else
            {
               return -0.00487174;
            }
         }
         else
         {
            if(f[9] <= 48.85309390)
            {
               return 0.00791311;
            }
            else
            {
               return -0.01134751;
            }
         }
      }
      else
      {
         if(f[6] <= 21.43419667)
         {
            return 0.00280578;
         }
         else
         {
            if(f[28] <= 1.60869565)
            {
               return 0.00525833;
            }
            else
            {
               return -0.01130084;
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
   if(f[13] <= 0.35169686)
   {
      if(f[20] <= 13.13358353)
      {
         return -0.29471281;
      }
      else
      {
         if(f[37] <= 0.00000000)
         {
            if(f[30] <= 0.40687029)
            {
               return -0.28534830;
            }
            else
            {
               return -0.29141572;
            }
         }
         else
         {
            if(f[14] <= 0.22314260)
            {
               return -0.28915932;
            }
            else
            {
               return -0.28270739;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 1.43851228)
      {
         if(f[20] <= 16.65229420)
         {
            if(f[7] <= 0.59319547)
            {
               return -0.27478468;
            }
            else
            {
               return -0.28993584;
            }
         }
         else
         {
            if(f[20] <= 42.14691655)
            {
               return -0.28748327;
            }
            else
            {
               return -0.27696834;
            }
         }
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[9] <= 17.36841455)
            {
               return -0.28887884;
            }
            else
            {
               return -0.27101123;
            }
         }
         else
         {
            return -0.28523329;
         }
      }
   }
}

double AQ_M3_Tree_1(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[38] <= 0.93585025)
      {
         if(f[12] <= 21.79987856)
         {
            return -0.00157885;
         }
         else
         {
            if(f[37] <= 0.07627944)
            {
               return -0.00090924;
            }
            else
            {
               return 0.00292689;
            }
         }
      }
      else
      {
         if(f[15] <= 0.82145567)
         {
            if(f[10] <= 1.44492369)
            {
               return -0.00293857;
            }
            else
            {
               return 0.01503168;
            }
         }
         else
         {
            if(f[36] <= 0.02272749)
            {
               return 0.00000597;
            }
            else
            {
               return -0.01787426;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00546298;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[9] <= 28.49931930)
            {
               return 0.02106656;
            }
            else
            {
               return 0.00602023;
            }
         }
         else
         {
            if(f[37] <= 0.89194179)
            {
               return -0.00048106;
            }
            else
            {
               return 0.01555154;
            }
         }
      }
   }
}

double AQ_M3_Tree_2(const double &f[])
{
   if(f[24] <= 0.78503051)
   {
      if(f[30] <= 0.36842105)
      {
         if(f[38] <= 0.34202014)
         {
            return -0.00432195;
         }
         else
         {
            if(f[12] <= 24.97532537)
            {
               return 0.00012761;
            }
            else
            {
               return 0.01488577;
            }
         }
      }
      else
      {
         if(f[38] <= 0.75894213)
         {
            if(f[21] <= -0.10513006)
            {
               return -0.01010714;
            }
            else
            {
               return -0.00001014;
            }
         }
         else
         {
            return -0.00958027;
         }
      }
   }
   else
   {
      if(f[7] <= 2.28156961)
      {
         if(f[7] <= 1.00811987)
         {
            if(f[19] <= -0.33208932)
            {
               return -0.00610893;
            }
            else
            {
               return 0.00079985;
            }
         }
         else
         {
            if(f[7] <= 1.32769285)
            {
               return 0.01158700;
            }
            else
            {
               return 0.00246693;
            }
         }
      }
      else
      {
         if(f[20] <= 23.42324287)
         {
            return -0.02085586;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M3_Tree_3(const double &f[])
{
   if(f[38] <= 0.94331138)
   {
      if(f[7] <= 0.99186397)
      {
         if(f[7] <= -0.05390597)
         {
            if(f[6] <= 63.20385272)
            {
               return 0.00122608;
            }
            else
            {
               return 0.02688463;
            }
         }
         else
         {
            if(f[15] <= 3.88524641)
            {
               return -0.00268306;
            }
            else
            {
               return 0.00689236;
            }
         }
      }
      else
      {
         if(f[7] <= 1.37563967)
         {
            if(f[38] <= 0.71473537)
            {
               return 0.01116081;
            }
            else
            {
               return -0.00446257;
            }
         }
         else
         {
            if(f[12] <= 39.98827251)
            {
               return -0.00078556;
            }
            else
            {
               return 0.01352199;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.59722222)
      {
         return 0.00084282;
      }
      else
      {
         if(f[37] <= 0.24825247)
         {
            if(f[12] <= 40.88306284)
            {
               return -0.01698834;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00019999;
         }
      }
   }
}

double AQ_M3_Tree_4(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[7] <= 2.01885379)
      {
         if(f[6] <= 60.68036220)
         {
            if(f[24] <= 1.22952606)
            {
               return -0.00227566;
            }
            else
            {
               return 0.00157227;
            }
         }
         else
         {
            return 0.02349769;
         }
      }
      else
      {
         return -0.01224826;
      }
   }
   else
   {
      if(f[12] <= 19.17110839)
      {
         if(f[6] <= 16.49244372)
         {
            if(f[10] <= 0.87175624)
            {
               return 0.01371101;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[20] <= 12.20827858)
            {
               return 0.01735502;
            }
            else
            {
               return -0.00800339;
            }
         }
      }
      else
      {
         if(f[12] <= 23.16461169)
         {
            if(f[10] <= 1.46913271)
            {
               return 0.01299513;
            }
            else
            {
               return -0.00031051;
            }
         }
         else
         {
            if(f[13] <= 0.48453773)
            {
               return 0.01645411;
            }
            else
            {
               return 0.00120954;
            }
         }
      }
   }
}

double AQ_M3_Tree_5(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[7] <= 2.20508582)
      {
         if(f[7] <= 1.02781443)
         {
            if(f[7] <= -0.05390597)
            {
               return 0.00017665;
            }
            else
            {
               return -0.00269327;
            }
         }
         else
         {
            if(f[7] <= 1.35427725)
            {
               return 0.00799663;
            }
            else
            {
               return 0.00051544;
            }
         }
      }
      else
      {
         if(f[31] <= 0.62298648)
         {
            if(f[13] <= 0.49357979)
            {
               return -0.00893211;
            }
            else
            {
               return 0.01114939;
            }
         }
         else
         {
            return -0.01762839;
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00574434;
      }
      else
      {
         if(f[10] <= 1.78743647)
         {
            if(f[23] <= 1.02228019)
            {
               return 0.01608720;
            }
            else
            {
               return 0.00534227;
            }
         }
         else
         {
            if(f[9] <= 44.46877031)
            {
               return -0.00497499;
            }
            else
            {
               return 0.01327102;
            }
         }
      }
   }
}

double AQ_M3_Tree_6(const double &f[])
{
   if(f[19] <= 0.39247719)
   {
      if(f[36] <= 0.00708686)
      {
         if(f[27] <= 0.68910710)
         {
            return 0.01052943;
         }
         else
         {
            return -0.00601546;
         }
      }
      else
      {
         if(f[16] <= 9.40209695)
         {
            if(f[6] <= 63.20385272)
            {
               return -0.00060585;
            }
            else
            {
               return 0.01700419;
            }
         }
         else
         {
            if(f[10] <= 1.14600014)
            {
               return -0.01790009;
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
      if(f[24] <= 0.68335730)
      {
         if(f[37] <= 0.06540313)
         {
            return -0.02425804;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[29] <= 2.02741162)
         {
            if(f[0] <= 0.62650000)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01386629;
            }
         }
         else
         {
            if(f[20] <= 43.43890252)
            {
               return 0.00241165;
            }
            else
            {
               return -0.01492491;
            }
         }
      }
   }
}

double AQ_M3_Tree_7(const double &f[])
{
   if(f[11] <= 0.00000000)
   {
      if(f[24] <= 0.77255126)
      {
         return -0.00415823;
      }
      else
      {
         if(f[37] <= -0.08715574)
         {
            if(f[12] <= 19.90832944)
            {
               return 0.00268222;
            }
            else
            {
               return -0.00433608;
            }
         }
         else
         {
            if(f[12] <= 33.93526367)
            {
               return -0.00018638;
            }
            else
            {
               return 0.00810987;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 18.85909695)
      {
         if(f[33] <= 2.12769196)
         {
            return 0.00034538;
         }
         else
         {
            if(f[12] <= 10.02298372)
            {
               return 0.00922232;
            }
            else
            {
               return -0.01188883;
            }
         }
      }
      else
      {
         if(f[12] <= 26.70928631)
         {
            if(f[17] <= -0.60412113)
            {
               return -0.00639037;
            }
            else
            {
               return 0.00722326;
            }
         }
         else
         {
            if(f[16] <= -7.68371081)
            {
               return 0.01691908;
            }
            else
            {
               return 0.00074686;
            }
         }
      }
   }
}

double AQ_M3_Tree_8(const double &f[])
{
   if(f[13] <= 0.28664224)
   {
      if(f[7] <= 2.14023067)
      {
         if(f[37] <= 0.13052619)
         {
            if(f[30] <= 0.60185185)
            {
               return -0.00064793;
            }
            else
            {
               return -0.00562771;
            }
         }
         else
         {
            if(f[12] <= 35.07261059)
            {
               return -0.00089589;
            }
            else
            {
               return 0.00742305;
            }
         }
      }
      else
      {
         return -0.01462331;
      }
   }
   else
   {
      if(f[37] <= -0.29026741)
      {
         if(f[36] <= 0.08263581)
         {
            if(f[10] <= 1.34388407)
            {
               return 0.00094164;
            }
            else
            {
               return 0.00947699;
            }
         }
         else
         {
            if(f[19] <= 0.23367045)
            {
               return 0.01910346;
            }
            else
            {
               return -0.00416492;
            }
         }
      }
      else
      {
         if(f[20] <= 20.63002729)
         {
            if(f[13] <= 0.58340023)
            {
               return 0.01159720;
            }
            else
            {
               return 0.00105069;
            }
         }
         else
         {
            return -0.00167271;
         }
      }
   }
}

double AQ_M3_Tree_9(const double &f[])
{
   if(f[13] <= 1.16663775)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[38] <= 0.79989897)
         {
            if(f[10] <= -2.03356017)
            {
               return -0.01018226;
            }
            else
            {
               return -0.00051241;
            }
         }
         else
         {
            if(f[30] <= 0.64178681)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01452202;
            }
         }
      }
      else
      {
         if(f[10] <= 1.04658197)
         {
            if(f[12] <= 35.07261059)
            {
               return 0.00036913;
            }
            else
            {
               return 0.00807767;
            }
         }
         else
         {
            if(f[16] <= 0.63102633)
            {
               return -0.01297053;
            }
            else
            {
               return -0.00079288;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00336760;
      }
      else
      {
         if(f[37] <= -0.56457333)
         {
            return 0.01318928;
         }
         else
         {
            if(f[10] <= 1.18974910)
            {
               return 0.00949034;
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
   if(f[13] <= 0.36815025)
   {
      if(f[7] <= 2.20508582)
      {
         if(f[38] <= 0.74455857)
         {
            if(f[19] <= -0.02084144)
            {
               return -0.00305029;
            }
            else
            {
               return 0.00120924;
            }
         }
         else
         {
            if(f[12] <= 48.63393147)
            {
               return -0.00587010;
            }
            else
            {
               return 0.02589904;
            }
         }
      }
      else
      {
         if(f[21] <= -0.06681051)
         {
            return 0.00125151;
         }
         else
         {
            return -0.02015689;
         }
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         if(f[36] <= 0.02822167)
         {
            return -0.00031743;
         }
         else
         {
            return 0.02197417;
         }
      }
      else
      {
         if(f[7] <= -0.89850192)
         {
            if(f[13] <= 1.64902423)
            {
               return -0.00683422;
            }
            else
            {
               return 0.00960563;
            }
         }
         else
         {
            if(f[22] <= 0.22907942)
            {
               return 0.00549491;
            }
            else
            {
               return 0.00041698;
            }
         }
      }
   }
}

double AQ_M3_Tree_11(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[38] <= 0.94331138)
      {
         if(f[10] <= -2.25349377)
         {
            if(f[21] <= -0.11486654)
            {
               return 0.00645894;
            }
            else
            {
               return -0.01521331;
            }
         }
         else
         {
            if(f[15] <= 3.05953232)
            {
               return -0.00052367;
            }
            else
            {
               return 0.00381701;
            }
         }
      }
      else
      {
         if(f[15] <= 1.22722072)
         {
            if(f[13] <= -0.24495079)
            {
               return -0.00677347;
            }
            else
            {
               return 0.00236229;
            }
         }
         else
         {
            return -0.01463733;
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01640431;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[37] <= -0.90159026)
            {
               return 0.00397577;
            }
            else
            {
               return 0.01663285;
            }
         }
         else
         {
            if(f[22] <= 0.16770954)
            {
               return 0.01135879;
            }
            else
            {
               return -0.00064126;
            }
         }
      }
   }
}

double AQ_M3_Tree_12(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[24] <= 0.82157323)
      {
         if(f[30] <= 0.27512286)
         {
            if(f[16] <= -0.73349231)
            {
               return 0.00646754;
            }
            else
            {
               return -0.00443771;
            }
         }
         else
         {
            if(f[12] <= 48.76256546)
            {
               return -0.00604484;
            }
            else
            {
               return 0.01591259;
            }
         }
      }
      else
      {
         if(f[11] <= 0.00000000)
         {
            if(f[16] <= -2.07428471)
            {
               return -0.00220955;
            }
            else
            {
               return 0.00210164;
            }
         }
         else
         {
            return -0.00497137;
         }
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         return 0.01448485;
      }
      else
      {
         if(f[22] <= 0.18072289)
         {
            if(f[25] <= 0.67307692)
            {
               return -0.00076308;
            }
            else
            {
               return 0.00669396;
            }
         }
         else
         {
            if(f[15] <= 3.42337229)
            {
               return -0.00094905;
            }
            else
            {
               return 0.00673006;
            }
         }
      }
   }
}

double AQ_M3_Tree_13(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[38] <= 0.95032354)
      {
         if(f[15] <= 3.36557217)
         {
            if(f[7] <= -0.05390597)
            {
               return 0.00067788;
            }
            else
            {
               return -0.00204602;
            }
         }
         else
         {
            if(f[38] <= -0.20576497)
            {
               return 0.01079460;
            }
            else
            {
               return -0.00275851;
            }
         }
      }
      else
      {
         if(f[14] <= -0.09405556)
         {
            return 0.00027921;
         }
         else
         {
            return -0.00938134;
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         if(f[16] <= 0.12791081)
         {
            if(f[7] <= -0.51507561)
            {
               return -0.01704730;
            }
            else
            {
               return 0.01014086;
            }
         }
         else
         {
            return -0.01820606;
         }
      }
      else
      {
         if(f[23] <= 1.20587731)
         {
            if(f[6] <= 15.38650644)
            {
               return -0.00121616;
            }
            else
            {
               return 0.01116072;
            }
         }
         else
         {
            return -0.00392875;
         }
      }
   }
}

double AQ_M3_Tree_14(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[38] <= 0.87137608)
      {
         if(f[23] <= 1.24029592)
         {
            return -0.00125204;
         }
         else
         {
            return 0.00448924;
         }
      }
      else
      {
         if(f[29] <= -0.51945039)
         {
            return 0.00459483;
         }
         else
         {
            if(f[37] <= 0.19509032)
            {
               return -0.01439666;
            }
            else
            {
               return -0.00163451;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.29026741)
      {
         if(f[18] <= 0.03511962)
         {
            if(f[10] <= 1.12376748)
            {
               return 0.00308240;
            }
            else
            {
               return 0.01682637;
            }
         }
         else
         {
            if(f[15] <= 0.51262291)
            {
               return 0.00663801;
            }
            else
            {
               return -0.00279751;
            }
         }
      }
      else
      {
         if(f[20] <= 19.48675892)
         {
            if(f[38] <= -0.48098877)
            {
               return -0.00168029;
            }
            else
            {
               return 0.00820432;
            }
         }
         else
         {
            return -0.00236085;
         }
      }
   }
}

double AQ_M3_Tree_15(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[38] <= 0.82531083)
      {
         if(f[6] <= 13.65469681)
         {
            if(f[9] <= 32.50570829)
            {
               return -0.00323230;
            }
            else
            {
               return -0.02219294;
            }
         }
         else
         {
            if(f[7] <= 1.97184280)
            {
               return 0.00066417;
            }
            else
            {
               return -0.01345518;
            }
         }
      }
      else
      {
         if(f[19] <= -0.07967397)
         {
            return 0.00248110;
         }
         else
         {
            if(f[37] <= 0.24825247)
            {
               return -0.01710992;
            }
            else
            {
               return -0.00144768;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.30050069)
      {
         if(f[13] <= 1.15316143)
         {
            if(f[13] <= 1.08925144)
            {
               return -0.00019988;
            }
            else
            {
               return -0.01439763;
            }
         }
         else
         {
            if(f[37] <= -0.00000000)
            {
               return 0.00803529;
            }
            else
            {
               return -0.00004279;
            }
         }
      }
      else
      {
         return 0.00515386;
      }
   }
}

double AQ_M3_Tree_16(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[20] <= 13.57765543)
      {
         if(f[13] <= -0.01111406)
         {
            if(f[12] <= 37.89944450)
            {
               return -0.01324572;
            }
            else
            {
               return 0.00925696;
            }
         }
         else
         {
            if(f[13] <= 0.26221957)
            {
               return 0.00732948;
            }
            else
            {
               return -0.01302168;
            }
         }
      }
      else
      {
         if(f[13] <= 0.20570843)
         {
            return -0.00018317;
         }
         else
         {
            if(f[7] <= -1.27220390)
            {
               return 0.01006906;
            }
            else
            {
               return -0.00838872;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 10.11382084)
      {
         return 0.01322139;
      }
      else
      {
         if(f[12] <= 19.17110839)
         {
            if(f[6] <= 16.49244372)
            {
               return 0.00810748;
            }
            else
            {
               return -0.00682399;
            }
         }
         else
         {
            if(f[12] <= 23.16461169)
            {
               return 0.00912983;
            }
            else
            {
               return 0.00067816;
            }
         }
      }
   }
}

double AQ_M3_Tree_17(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[38] <= 0.87137608)
      {
         if(f[37] <= 0.99940512)
         {
            if(f[12] <= 11.39908445)
            {
               return 0.00417400;
            }
            else
            {
               return -0.00024930;
            }
         }
         else
         {
            return -0.00836377;
         }
      }
      else
      {
         if(f[30] <= 0.55681818)
         {
            return 0.00244499;
         }
         else
         {
            if(f[37] <= 0.24825247)
            {
               return -0.01495971;
            }
            else
            {
               return -0.00069209;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 1.02781443)
      {
         if(f[6] <= 30.55939216)
         {
            return -0.00162465;
         }
         else
         {
            if(f[18] <= 0.23935731)
            {
               return 0.01859267;
            }
            else
            {
               return -0.00321644;
            }
         }
      }
      else
      {
         if(f[6] <= 41.89402438)
         {
            if(f[12] <= 23.64891426)
            {
               return -0.00507395;
            }
            else
            {
               return 0.02085760;
            }
         }
         else
         {
            return -0.00579092;
         }
      }
   }
}

double AQ_M3_Tree_18(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[7] <= 2.01885379)
      {
         if(f[24] <= 0.77255126)
         {
            if(f[13] <= -0.84646106)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00873392;
            }
         }
         else
         {
            return -0.00011509;
         }
      }
      else
      {
         return -0.01709142;
      }
   }
   else
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= 0.41638475)
         {
            if(f[20] <= 11.93463240)
            {
               return 0.01218426;
            }
            else
            {
               return 0.00179330;
            }
         }
         else
         {
            if(f[13] <= 0.02701280)
            {
               return 0.01270840;
            }
            else
            {
               return -0.00510498;
            }
         }
      }
      else
      {
         if(f[6] <= 38.07831348)
         {
            if(f[13] <= 1.43851228)
            {
               return 0.00559713;
            }
            else
            {
               return 0.01823551;
            }
         }
         else
         {
            if(f[32] <= 0.53665491)
            {
               return 0.00597787;
            }
            else
            {
               return -0.00560618;
            }
         }
      }
   }
}

double AQ_M3_Tree_19(const double &f[])
{
   if(f[13] <= 0.38285103)
   {
      if(f[36] <= 0.00708686)
      {
         if(f[32] <= 1.44577270)
         {
            return 0.01483132;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[24] <= 1.20110640)
         {
            if(f[32] <= -1.25076273)
            {
               return 0.00193372;
            }
            else
            {
               return -0.00339806;
            }
         }
         else
         {
            if(f[37] <= 0.94331138)
            {
               return -0.00038253;
            }
            else
            {
               return 0.01111753;
            }
         }
      }
   }
   else
   {
      if(f[10] <= -1.79334044)
      {
         if(f[6] <= 20.13835112)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02809206;
         }
      }
      else
      {
         if(f[10] <= -1.46873946)
         {
            if(f[33] <= 1.74290269)
            {
               return -0.01904467;
            }
            else
            {
               return 0.00189398;
            }
         }
         else
         {
            if(f[22] <= 0.21886157)
            {
               return 0.00413764;
            }
            else
            {
               return 0.00003306;
            }
         }
      }
   }
}

double AQ_M3_Tree_20(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[30] <= 0.61538462)
         {
            if(f[10] <= 1.26723553)
            {
               return -0.00089916;
            }
            else
            {
               return 0.00888841;
            }
         }
         else
         {
            if(f[38] <= 0.87137608)
            {
               return -0.00311704;
            }
            else
            {
               return -0.01632336;
            }
         }
      }
      else
      {
         if(f[10] <= 0.96178985)
         {
            if(f[12] <= 35.07261059)
            {
               return 0.00053277;
            }
            else
            {
               return 0.00657584;
            }
         }
         else
         {
            if(f[23] <= 0.98118167)
            {
               return -0.00785321;
            }
            else
            {
               return 0.00315098;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00548703;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[25] <= 0.90000000)
            {
               return 0.01699407;
            }
            else
            {
               return 0.00187173;
            }
         }
         else
         {
            return 0.00187307;
         }
      }
   }
}

double AQ_M3_Tree_21(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[6] <= 63.20385272)
      {
         if(f[38] <= 0.87137608)
         {
            if(f[10] <= 0.98492147)
            {
               return -0.00028934;
            }
            else
            {
               return -0.00538661;
            }
         }
         else
         {
            if(f[30] <= 0.64178681)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01194658;
            }
         }
      }
      else
      {
         return 0.02159672;
      }
   }
   else
   {
      if(f[20] <= 17.55185409)
      {
         if(f[7] <= 0.32706307)
         {
            return 0.00929677;
         }
         else
         {
            if(f[10] <= 1.34388407)
            {
               return -0.00398771;
            }
            else
            {
               return 0.00572152;
            }
         }
      }
      else
      {
         if(f[34] <= 0.70500727)
         {
            if(f[33] <= 0.50086968)
            {
               return -0.01191103;
            }
            else
            {
               return -0.00140444;
            }
         }
         else
         {
            if(f[36] <= 0.01383374)
            {
               return 0.01026062;
            }
            else
            {
               return 0.00094856;
            }
         }
      }
   }
}

double AQ_M3_Tree_22(const double &f[])
{
   if(f[38] <= 0.97854064)
   {
      if(f[11] <= 0.00000000)
      {
         if(f[16] <= 9.40209695)
         {
            if(f[21] <= 0.09484741)
            {
               return -0.00166277;
            }
            else
            {
               return 0.00175096;
            }
         }
         else
         {
            if(f[34] <= 2.87614581)
            {
               return -0.02032566;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[16] <= -7.68371081)
         {
            if(f[33] <= 3.59691675)
            {
               return 0.02603190;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[7] <= 1.02781443)
            {
               return 0.00029242;
            }
            else
            {
               return 0.00521984;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.64178681)
      {
         if(f[33] <= 2.31804028)
         {
            return -0.00385304;
         }
         else
         {
            if(f[31] <= 0.52606457)
            {
               return 0.01971428;
            }
            else
            {
               return -0.00465437;
            }
         }
      }
      else
      {
         return -0.01599499;
      }
   }
}

double AQ_M3_Tree_23(const double &f[])
{
   if(f[13] <= 0.38285103)
   {
      if(f[7] <= 2.01885379)
      {
         if(f[6] <= 60.68036220)
         {
            if(f[6] <= 17.43007500)
            {
               return -0.00336337;
            }
            else
            {
               return 0.00012383;
            }
         }
         else
         {
            return 0.02115152;
         }
      }
      else
      {
         if(f[23] <= 1.10645811)
         {
            if(f[15] <= 0.78206657)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02093520;
            }
         }
         else
         {
            return 0.00159411;
         }
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         if(f[6] <= 48.19623363)
         {
            if(f[38] <= -0.14132479)
            {
               return 0.00163846;
            }
            else
            {
               return 0.02681129;
            }
         }
         else
         {
            return 0.00032270;
         }
      }
      else
      {
         if(f[38] <= 0.98990319)
         {
            if(f[12] <= 10.02298372)
            {
               return 0.01467603;
            }
            else
            {
               return 0.00165884;
            }
         }
         else
         {
            return -0.01003530;
         }
      }
   }
}

double AQ_M3_Tree_24(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[20] <= 12.60159924)
      {
         if(f[12] <= 37.89944450)
         {
            return -0.01265349;
         }
         else
         {
            return 0.00847322;
         }
      }
      else
      {
         if(f[38] <= -0.83743053)
         {
            return 0.00328287;
         }
         else
         {
            if(f[7] <= 1.37563967)
            {
               return -0.00117107;
            }
            else
            {
               return -0.00908130;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01967232)
      {
         if(f[6] <= 37.06223619)
         {
            if(f[9] <= 18.89332506)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01183692;
            }
         }
         else
         {
            return -0.00263827;
         }
      }
      else
      {
         if(f[7] <= 1.04740386)
         {
            if(f[7] <= 0.41638475)
            {
               return 0.00121711;
            }
            else
            {
               return -0.00689140;
            }
         }
         else
         {
            if(f[12] <= 20.46853850)
            {
               return -0.00096556;
            }
            else
            {
               return 0.00857069;
            }
         }
      }
   }
}

double AQ_M3_Tree_25(const double &f[])
{
   if(f[36] <= 0.01916338)
   {
      if(f[29] <= -0.35256631)
      {
         if(f[13] <= 1.64902423)
         {
            return -0.00377712;
         }
         else
         {
            return 0.01325763;
         }
      }
      else
      {
         if(f[29] <= 2.18098555)
         {
            if(f[35] <= 1.30232220)
            {
               return 0.00017331;
            }
            else
            {
               return 0.00809521;
            }
         }
         else
         {
            return -0.00302099;
         }
      }
   }
   else
   {
      if(f[12] <= 11.15170990)
      {
         if(f[36] <= 0.03638663)
         {
            return -0.00250122;
         }
         else
         {
            if(f[33] <= 1.81821770)
            {
               return 0.01039555;
            }
            else
            {
               return 0.00057760;
            }
         }
      }
      else
      {
         if(f[12] <= 21.79987856)
         {
            if(f[29] <= -0.53646820)
            {
               return 0.00165838;
            }
            else
            {
               return -0.00488025;
            }
         }
         else
         {
            if(f[12] <= 28.80456299)
            {
               return 0.00278129;
            }
            else
            {
               return -0.00115630;
            }
         }
      }
   }
}

double AQ_M3_Tree_26(const double &f[])
{
   if(f[13] <= 1.40971230)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[30] <= 0.61538462)
         {
            if(f[10] <= 1.26723553)
            {
               return -0.00030055;
            }
            else
            {
               return 0.00849005;
            }
         }
         else
         {
            if(f[38] <= 0.87137608)
            {
               return -0.00230089;
            }
            else
            {
               return -0.01575559;
            }
         }
      }
      else
      {
         if(f[10] <= 0.96178985)
         {
            if(f[10] <= 0.08015007)
            {
               return 0.00061640;
            }
            else
            {
               return 0.00581941;
            }
         }
         else
         {
            if(f[7] <= 1.02781443)
            {
               return -0.00799210;
            }
            else
            {
               return 0.00257684;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[7] <= -0.63183734)
         {
            return 0.02444855;
         }
         else
         {
            if(f[7] <= 0.70721600)
            {
               return -0.00106299;
            }
            else
            {
               return 0.01467562;
            }
         }
      }
      else
      {
         return 0.00007365;
      }
   }
}

double AQ_M3_Tree_27(const double &f[])
{
   if(f[13] <= 0.28664224)
   {
      if(f[38] <= 0.87137608)
      {
         if(f[21] <= 0.21347058)
         {
            if(f[6] <= 60.68036220)
            {
               return -0.00129055;
            }
            else
            {
               return 0.01936577;
            }
         }
         else
         {
            return 0.00307775;
         }
      }
      else
      {
         if(f[19] <= 0.03272985)
         {
            if(f[13] <= -0.27337796)
            {
               return -0.00434573;
            }
            else
            {
               return 0.01035606;
            }
         }
         else
         {
            if(f[37] <= 0.20576497)
            {
               return -0.01673685;
            }
            else
            {
               return -0.00148313;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         if(f[36] <= 0.03275876)
         {
            return -0.00039692;
         }
         else
         {
            return 0.02180580;
         }
      }
      else
      {
         if(f[16] <= -4.97402386)
         {
            if(f[38] <= 0.48098877)
            {
               return -0.01124427;
            }
            else
            {
               return 0.00634809;
            }
         }
         else
         {
            return 0.00194128;
         }
      }
   }
}

double AQ_M3_Tree_28(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[13] <= -0.52215592)
         {
            if(f[36] <= 0.03201996)
            {
               return -0.00035099;
            }
            else
            {
               return -0.00868471;
            }
         }
         else
         {
            if(f[34] <= 2.83303581)
            {
               return -0.00178272;
            }
            else
            {
               return 0.00460237;
            }
         }
      }
      else
      {
         if(f[13] <= 0.61538914)
         {
            if(f[13] <= 0.36815025)
            {
               return 0.00061630;
            }
            else
            {
               return 0.01023093;
            }
         }
         else
         {
            if(f[21] <= 0.30628229)
            {
               return -0.00517903;
            }
            else
            {
               return 0.00800922;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00397613;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[23] <= 0.92995420)
            {
               return 0.01974272;
            }
            else
            {
               return 0.00558302;
            }
         }
         else
         {
            return 0.00154162;
         }
      }
   }
}

double AQ_M3_Tree_29(const double &f[])
{
   if(f[36] <= 0.01709296)
   {
      if(f[17] <= -0.63554371)
      {
         if(f[20] <= 49.15590031)
         {
            return -0.01324154;
         }
         else
         {
            return 0.00573066;
         }
      }
      else
      {
         if(f[15] <= 0.78206657)
         {
            return 0.00192716;
         }
         else
         {
            if(f[33] <= 3.59691675)
            {
               return 0.01232428;
            }
            else
            {
               return 0.00143882;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.94331138)
      {
         if(f[13] <= 1.03827987)
         {
            if(f[13] <= 0.82060497)
            {
               return -0.00039034;
            }
            else
            {
               return -0.00710077;
            }
         }
         else
         {
            if(f[22] <= 0.16201117)
            {
               return 0.00715736;
            }
            else
            {
               return 0.00014028;
            }
         }
      }
      else
      {
         if(f[15] <= 1.13606293)
         {
            if(f[19] <= -0.24230759)
            {
               return 0.01023243;
            }
            else
            {
               return -0.00368697;
            }
         }
         else
         {
            return -0.01256357;
         }
      }
   }
}

double AQ_M3_Tree_30(const double &f[])
{
   if(f[13] <= 1.40971230)
   {
      if(f[21] <= 0.26681168)
      {
         if(f[7] <= -0.05390597)
         {
            return 0.00044203;
         }
         else
         {
            return -0.00270066;
         }
      }
      else
      {
         if(f[37] <= -0.20576497)
         {
            if(f[22] <= 0.28487079)
            {
               return 0.00659085;
            }
            else
            {
               return -0.00483858;
            }
         }
         else
         {
            if(f[31] <= 0.20307454)
            {
               return 0.01586981;
            }
            else
            {
               return 0.00294392;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[7] <= -0.63183734)
         {
            return 0.02393261;
         }
         else
         {
            if(f[7] <= 0.70721600)
            {
               return -0.00068521;
            }
            else
            {
               return 0.01157075;
            }
         }
      }
      else
      {
         if(f[22] <= 0.16770954)
         {
            return 0.00901065;
         }
         else
         {
            if(f[7] <= 0.99186397)
            {
               return -0.00922727;
            }
            else
            {
               return 0.00500002;
            }
         }
      }
   }
}

double AQ_M3_Tree_31(const double &f[])
{
   if(f[36] <= 0.01899735)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[32] <= -1.52982006)
         {
            return -0.01095017;
         }
         else
         {
            if(f[10] <= -0.22029215)
            {
               return 0.00278012;
            }
            else
            {
               return -0.01087722;
            }
         }
      }
      else
      {
         return 0.00677270;
      }
   }
   else
   {
      if(f[32] <= -0.13422167)
      {
         if(f[38] <= 0.22706275)
         {
            if(f[16] <= -2.39417947)
            {
               return -0.00417106;
            }
            else
            {
               return 0.00129460;
            }
         }
         else
         {
            if(f[30] <= 0.64178681)
            {
               return 0.00662594;
            }
            else
            {
               return -0.00344932;
            }
         }
      }
      else
      {
         if(f[38] <= -0.79989897)
         {
            if(f[20] <= 30.61482158)
            {
               return 0.00011689;
            }
            else
            {
               return 0.00832979;
            }
         }
         else
         {
            if(f[10] <= 0.61572545)
            {
               return -0.00075851;
            }
            else
            {
               return -0.00675777;
            }
         }
      }
   }
}

double AQ_M3_Tree_32(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[38] <= 0.71473537)
      {
         if(f[28] <= 3.42608121)
         {
            return -0.00051020;
         }
         else
         {
            if(f[10] <= 0.92328757)
            {
               return 0.00671317;
            }
            else
            {
               return -0.00381538;
            }
         }
      }
      else
      {
         if(f[29] <= -0.62149280)
         {
            if(f[36] <= 0.02498706)
            {
               return -0.00345990;
            }
            else
            {
               return 0.01122775;
            }
         }
         else
         {
            if(f[13] <= -0.09213294)
            {
               return -0.00954060;
            }
            else
            {
               return -0.00198234;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00695649;
      }
      else
      {
         if(f[23] <= 1.20587731)
         {
            if(f[10] <= 0.55621841)
            {
               return 0.01326471;
            }
            else
            {
               return 0.00409582;
            }
         }
         else
         {
            if(f[13] <= 1.75327967)
            {
               return 0.00641139;
            }
            else
            {
               return -0.01334348;
            }
         }
      }
   }
}

double AQ_M3_Tree_33(const double &f[])
{
   if(f[36] <= 0.01967232)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[18] <= -0.17021350)
         {
            return -0.00995171;
         }
         else
         {
            if(f[36] <= 0.00708686)
            {
               return 0.01306848;
            }
            else
            {
               return -0.00067329;
            }
         }
      }
      else
      {
         if(f[6] <= 37.06223619)
         {
            if(f[9] <= 18.97894754)
            {
               return 0.00149604;
            }
            else
            {
               return 0.01173864;
            }
         }
         else
         {
            if(f[10] <= 1.04658197)
            {
               return 0.00596483;
            }
            else
            {
               return -0.00909834;
            }
         }
      }
   }
   else
   {
      if(f[31] <= -0.49348172)
      {
         return 0.00217493;
      }
      else
      {
         if(f[10] <= 1.03211200)
         {
            if(f[30] <= 0.89705882)
            {
               return -0.00165466;
            }
            else
            {
               return 0.00207330;
            }
         }
         else
         {
            if(f[30] <= 0.84684685)
            {
               return -0.00123037;
            }
            else
            {
               return -0.01030982;
            }
         }
      }
   }
}

double AQ_M3_Tree_34(const double &f[])
{
   if(f[13] <= 0.30752835)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[23] <= 1.24640348)
         {
            if(f[12] <= 11.65250348)
            {
               return 0.00251320;
            }
            else
            {
               return -0.00466296;
            }
         }
         else
         {
            return 0.00483325;
         }
      }
      else
      {
         if(f[12] <= 35.07261059)
         {
            if(f[12] <= 33.10289945)
            {
               return 0.00052746;
            }
            else
            {
               return -0.01142219;
            }
         }
         else
         {
            if(f[14] <= 0.59549627)
            {
               return 0.00057841;
            }
            else
            {
               return 0.01333850;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -0.01105315)
      {
         return 0.00411652;
      }
      else
      {
         if(f[7] <= 1.02781443)
         {
            if(f[6] <= 15.86948211)
            {
               return 0.00422300;
            }
            else
            {
               return -0.00490139;
            }
         }
         else
         {
            if(f[12] <= 20.46853850)
            {
               return -0.00667022;
            }
            else
            {
               return 0.00685789;
            }
         }
      }
   }
}

double AQ_M3_Tree_35(const double &f[])
{
   if(f[36] <= 0.01916338)
   {
      if(f[21] <= -0.16843630)
      {
         if(f[10] <= -0.07619131)
         {
            return -0.00684671;
         }
         else
         {
            if(f[16] <= -1.26786631)
            {
               return 0.00877821;
            }
            else
            {
               return -0.00573602;
            }
         }
      }
      else
      {
         if(f[33] <= 2.28716846)
         {
            return 0.00726444;
         }
         else
         {
            if(f[15] <= 2.65779691)
            {
               return -0.00376320;
            }
            else
            {
               return 0.00593724;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.98990319)
      {
         if(f[12] <= 21.79987856)
         {
            if(f[33] <= 1.38755565)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00463843;
            }
         }
         else
         {
            if(f[12] <= 28.80456299)
            {
               return 0.00261959;
            }
            else
            {
               return -0.00081997;
            }
         }
      }
      else
      {
         if(f[14] <= 0.73832535)
         {
            return -0.00232217;
         }
         else
         {
            return -0.01912155;
         }
      }
   }
}

double AQ_M3_Tree_36(const double &f[])
{
   if(f[38] <= 0.94331138)
   {
      if(f[7] <= 0.97388978)
      {
         if(f[10] <= 0.98492147)
         {
            return 0.00045401;
         }
         else
         {
            if(f[37] <= -0.69151306)
            {
               return 0.00198918;
            }
            else
            {
               return -0.00637090;
            }
         }
      }
      else
      {
         if(f[7] <= 1.32769285)
         {
            if(f[24] <= 1.06177814)
            {
               return 0.00224581;
            }
            else
            {
               return 0.01423096;
            }
         }
         else
         {
            if(f[12] <= 22.67312301)
            {
               return -0.00574945;
            }
            else
            {
               return 0.00320953;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 0.49025860)
      {
         if(f[10] <= 1.44492369)
         {
            if(f[6] <= 22.25165124)
            {
               return 0.00344723;
            }
            else
            {
               return -0.00746521;
            }
         }
         else
         {
            return 0.01571794;
         }
      }
      else
      {
         if(f[23] <= 0.64670985)
         {
            return 0.01083390;
         }
         else
         {
            return -0.01139943;
         }
      }
   }
}

double AQ_M3_Tree_37(const double &f[])
{
   if(f[7] <= 1.00811987)
   {
      if(f[7] <= 0.41638475)
      {
         if(f[7] <= -0.92943836)
         {
            if(f[36] <= 0.02421664)
            {
               return 0.00180989;
            }
            else
            {
               return -0.00375899;
            }
         }
         else
         {
            return 0.00128082;
         }
      }
      else
      {
         if(f[33] <= 1.02588954)
         {
            if(f[22] <= 0.22077922)
            {
               return -0.00256149;
            }
            else
            {
               return -0.01199588;
            }
         }
         else
         {
            if(f[10] <= 1.67247145)
            {
               return 0.00095906;
            }
            else
            {
               return -0.01012591;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.01885379)
      {
         if(f[38] <= -0.70710678)
         {
            return 0.01003850;
         }
         else
         {
            if(f[10] <= 1.28789162)
            {
               return -0.00115175;
            }
            else
            {
               return 0.00774644;
            }
         }
      }
      else
      {
         if(f[20] <= 26.93692872)
         {
            return -0.01084450;
         }
         else
         {
            return 0.00275509;
         }
      }
   }
}

double AQ_M3_Tree_38(const double &f[])
{
   if(f[31] <= -0.81916801)
   {
      if(f[10] <= 0.38314347)
      {
         if(f[24] <= 0.89633181)
         {
            if(f[30] <= 0.48342802)
            {
               return 0.01431342;
            }
            else
            {
               return -0.00395462;
            }
         }
         else
         {
            return -0.00045543;
         }
      }
      else
      {
         return 0.01034227;
      }
   }
   else
   {
      if(f[36] <= 0.01899735)
      {
         if(f[10] <= -0.07619131)
         {
            if(f[22] <= 0.27552877)
            {
               return 0.00247866;
            }
            else
            {
               return -0.00569365;
            }
         }
         else
         {
            if(f[20] <= 14.35001887)
            {
               return 0.02078851;
            }
            else
            {
               return 0.00430719;
            }
         }
      }
      else
      {
         if(f[7] <= 2.14023067)
         {
            if(f[7] <= 1.02781443)
            {
               return -0.00147665;
            }
            else
            {
               return 0.00281800;
            }
         }
         else
         {
            if(f[15] <= 1.31456226)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01417923;
            }
         }
      }
   }
}

double AQ_M3_Tree_39(const double &f[])
{
   if(f[36] <= 0.01882683)
   {
      if(f[29] <= -0.33377883)
      {
         return -0.00220344;
      }
      else
      {
         if(f[0] <= 0.83750000)
         {
            return 0.00630356;
         }
         else
         {
            if(f[13] <= 1.12638495)
            {
               return -0.00928019;
            }
            else
            {
               return 0.00942722;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 0.38285103)
      {
         if(f[23] <= 1.23482765)
         {
            if(f[38] <= -0.84915166)
            {
               return 0.00084807;
            }
            else
            {
               return -0.00306538;
            }
         }
         else
         {
            if(f[7] <= -0.27050750)
            {
               return -0.00100271;
            }
            else
            {
               return 0.01023431;
            }
         }
      }
      else
      {
         if(f[13] <= 0.58340023)
         {
            if(f[6] <= 22.25165124)
            {
               return 0.01237013;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= 2.01254143)
            {
               return 0.00025423;
            }
            else
            {
               return -0.01759267;
            }
         }
      }
   }
}

double AQ_M3_Tree_40(const double &f[])
{
   if(f[36] <= 0.01916338)
   {
      if(f[14] <= 0.22314260)
      {
         if(f[10] <= -0.06524186)
         {
            return -0.00420824;
         }
         else
         {
            return 0.00196688;
         }
      }
      else
      {
         if(f[33] <= 0.99026646)
         {
            if(f[0] <= 0.65850000)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01236033;
            }
         }
         else
         {
            return 0.00031840;
         }
      }
   }
   else
   {
      if(f[38] <= 0.95032354)
      {
         if(f[37] <= 0.99512552)
         {
            return 0.00006378;
         }
         else
         {
            if(f[23] <= 0.81161214)
            {
               return 0.00798267;
            }
            else
            {
               return -0.01080670;
            }
         }
      }
      else
      {
         if(f[30] <= 0.40687029)
         {
            if(f[36] <= 0.08404771)
            {
               return -0.00164980;
            }
            else
            {
               return 0.01219341;
            }
         }
         else
         {
            if(f[23] <= 0.69799801)
            {
               return 0.00167490;
            }
            else
            {
               return -0.01020489;
            }
         }
      }
   }
}

double AQ_M3_Tree_41(const double &f[])
{
   if(f[36] <= 0.01916338)
   {
      if(f[15] <= 0.27173491)
      {
         if(f[12] <= 36.68071024)
         {
            if(f[7] <= 0.06996080)
            {
               return 0.00042146;
            }
            else
            {
               return -0.00874243;
            }
         }
         else
         {
            if(f[7] <= -0.01105315)
            {
               return 0.00070014;
            }
            else
            {
               return 0.02217337;
            }
         }
      }
      else
      {
         if(f[33] <= 1.10191027)
         {
            return 0.00998723;
         }
         else
         {
            if(f[8] <= 0.00000000)
            {
               return -0.00461696;
            }
            else
            {
               return 0.00593514;
            }
         }
      }
   }
   else
   {
      if(f[18] <= -0.11346507)
      {
         return 0.00205188;
      }
      else
      {
         if(f[12] <= 11.19643126)
         {
            if(f[33] <= 1.27756335)
            {
               return 0.01009211;
            }
            else
            {
               return -0.00126663;
            }
         }
         else
         {
            if(f[12] <= 21.79987856)
            {
               return -0.00422688;
            }
            else
            {
               return -0.00020851;
            }
         }
      }
   }
}

double AQ_M3_Tree_42(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= 0.37427134)
         {
            if(f[28] <= 1.93750000)
            {
               return -0.00359979;
            }
            else
            {
               return 0.00051638;
            }
         }
         else
         {
            if(f[34] <= 4.01781860)
            {
               return -0.00466536;
            }
            else
            {
               return 0.00584249;
            }
         }
      }
      else
      {
         if(f[13] <= -0.11428331)
         {
            if(f[37] <= -0.00000000)
            {
               return -0.00580208;
            }
            else
            {
               return 0.00524636;
            }
         }
         else
         {
            if(f[12] <= 20.46853850)
            {
               return 0.00056635;
            }
            else
            {
               return 0.00935500;
            }
         }
      }
   }
   else
   {
      if(f[21] <= 0.04725933)
      {
         return 0.00000000;
      }
      else
      {
         if(f[9] <= 44.89271797)
         {
            if(f[13] <= 0.94497085)
            {
               return -0.02043642;
            }
            else
            {
               return -0.00184360;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M3_Tree_43(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.00811987)
      {
         if(f[7] <= 0.37427134)
         {
            if(f[36] <= 0.00708686)
            {
               return 0.01034526;
            }
            else
            {
               return 0.00000404;
            }
         }
         else
         {
            if(f[33] <= 1.05661506)
            {
               return -0.00695722;
            }
            else
            {
               return -0.00114695;
            }
         }
      }
      else
      {
         if(f[9] <= 37.14246697)
         {
            if(f[38] <= 0.52803643)
            {
               return 0.00377097;
            }
            else
            {
               return -0.00653662;
            }
         }
         else
         {
            if(f[34] <= 1.54573205)
            {
               return 0.00183702;
            }
            else
            {
               return 0.01391402;
            }
         }
      }
   }
   else
   {
      if(f[21] <= -0.20751411)
      {
         return 0.00922104;
      }
      else
      {
         if(f[28] <= 2.79487179)
         {
            return -0.01256671;
         }
         else
         {
            if(f[28] <= 3.26069702)
            {
               return 0.00491787;
            }
            else
            {
               return -0.01313113;
            }
         }
      }
   }
}

double AQ_M3_Tree_44(const double &f[])
{
   if(f[26] <= 0.98417367)
   {
      if(f[23] <= 1.12234243)
      {
         if(f[10] <= -2.32619852)
         {
            if(f[30] <= 0.33472431)
            {
               return 0.00516208;
            }
            else
            {
               return -0.01423476;
            }
         }
         else
         {
            if(f[36] <= 0.01709296)
            {
               return 0.00220048;
            }
            else
            {
               return -0.00127905;
            }
         }
      }
      else
      {
         if(f[28] <= 1.92844201)
         {
            return -0.00365060;
         }
         else
         {
            if(f[15] <= 2.84856552)
            {
               return 0.00180793;
            }
            else
            {
               return 0.00957812;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 49.93381380)
      {
         if(f[26] <= 1.65906922)
         {
            if(f[17] <= -0.12721955)
            {
               return 0.00045654;
            }
            else
            {
               return 0.00571678;
            }
         }
         else
         {
            return -0.00208104;
         }
      }
      else
      {
         if(f[23] <= 0.93747260)
         {
            return 0.00429410;
         }
         else
         {
            return -0.01693082;
         }
      }
   }
}

double AQ_M3_Tree_45(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[20] <= 13.68586418)
      {
         return -0.00718449;
      }
      else
      {
         if(f[37] <= 0.07627944)
         {
            if(f[36] <= 0.05572078)
            {
               return -0.00016738;
            }
            else
            {
               return -0.00600675;
            }
         }
         else
         {
            if(f[21] <= -0.09939378)
            {
               return -0.00231066;
            }
            else
            {
               return 0.00414674;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.60162537)
      {
         if(f[9] <= 54.88400461)
         {
            if(f[27] <= 0.10344828)
            {
               return 0.00322265;
            }
            else
            {
               return -0.00051095;
            }
         }
         else
         {
            return -0.01241426;
         }
      }
      else
      {
         if(f[37] <= -0.74455857)
         {
            if(f[9] <= 16.38733688)
            {
               return -0.00021938;
            }
            else
            {
               return 0.01455189;
            }
         }
         else
         {
            if(f[20] <= 16.23173712)
            {
               return 0.01148948;
            }
            else
            {
               return 0.00033911;
            }
         }
      }
   }
}

double AQ_M3_Tree_46(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[38] <= -0.84915166)
      {
         if(f[1] <= 0.00000000)
         {
            return -0.00194263;
         }
         else
         {
            if(f[17] <= 0.41524866)
            {
               return 0.00347842;
            }
            else
            {
               return 0.01913220;
            }
         }
      }
      else
      {
         if(f[6] <= 60.68036220)
         {
            if(f[24] <= 1.59050306)
            {
               return -0.00371086;
            }
            else
            {
               return 0.00225354;
            }
         }
         else
         {
            return 0.01990319;
         }
      }
   }
   else
   {
      if(f[13] <= -0.01690520)
      {
         if(f[12] <= 18.91861358)
         {
            if(f[20] <= 30.13940512)
            {
               return -0.00669048;
            }
            else
            {
               return 0.01884287;
            }
         }
         else
         {
            return 0.01842682;
         }
      }
      else
      {
         if(f[22] <= 0.19731443)
         {
            if(f[38] <= -0.42261826)
            {
               return -0.00053504;
            }
            else
            {
               return 0.00575100;
            }
         }
         else
         {
            return -0.00080549;
         }
      }
   }
}

double AQ_M3_Tree_47(const double &f[])
{
   if(f[13] <= 1.40971230)
   {
      if(f[7] <= 2.28156961)
      {
         if(f[38] <= 0.73727734)
         {
            return 0.00026459;
         }
         else
         {
            if(f[29] <= -0.57250252)
            {
               return 0.00435188;
            }
            else
            {
               return -0.00463325;
            }
         }
      }
      else
      {
         if(f[17] <= -0.23390338)
         {
            return 0.00619469;
         }
         else
         {
            if(f[20] <= 27.06139193)
            {
               return -0.02095676;
            }
            else
            {
               return -0.00036318;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 1.06668174)
      {
         if(f[7] <= -0.38918558)
         {
            if(f[37] <= 0.27982901)
            {
               return 0.01495149;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= 1.76223043)
            {
               return 0.00108394;
            }
            else
            {
               return -0.01114069;
            }
         }
      }
      else
      {
         if(f[7] <= 1.84655270)
         {
            return 0.01654653;
         }
         else
         {
            return -0.00141530;
         }
      }
   }
}

double AQ_M3_Tree_48(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[16] <= 7.51429181)
      {
         if(f[37] <= 0.13052619)
         {
            if(f[12] <= 32.08550190)
            {
               return -0.00087755;
            }
            else
            {
               return -0.00711005;
            }
         }
         else
         {
            if(f[12] <= 35.07261059)
            {
               return -0.00049239;
            }
            else
            {
               return 0.00762550;
            }
         }
      }
      else
      {
         if(f[36] <= 0.03105664)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01649444;
         }
      }
   }
   else
   {
      if(f[13] <= -0.01690520)
      {
         if(f[12] <= 18.91861358)
         {
            return 0.00124443;
         }
         else
         {
            return 0.01589958;
         }
      }
      else
      {
         if(f[12] <= 10.10108729)
         {
            if(f[35] <= 1.32202716)
            {
               return -0.00699656;
            }
            else
            {
               return 0.01653829;
            }
         }
         else
         {
            if(f[9] <= 11.99143560)
            {
               return -0.00815054;
            }
            else
            {
               return 0.00108673;
            }
         }
      }
   }
}

double AQ_M3_Tree_49(const double &f[])
{
   if(f[19] <= 0.39247719)
   {
      if(f[31] <= -0.30029563)
      {
         if(f[12] <= 32.87473546)
         {
            if(f[25] <= 0.54694177)
            {
               return 0.00921899;
            }
            else
            {
               return 0.00221118;
            }
         }
         else
         {
            if(f[7] <= -1.09187640)
            {
               return -0.01114518;
            }
            else
            {
               return 0.00093338;
            }
         }
      }
      else
      {
         if(f[7] <= 2.14023067)
         {
            if(f[7] <= 1.02781443)
            {
               return -0.00128495;
            }
            else
            {
               return 0.00241985;
            }
         }
         else
         {
            if(f[21] <= 0.06530804)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01401124;
            }
         }
      }
   }
   else
   {
      if(f[28] <= 2.68326723)
      {
         if(f[21] <= 0.61457139)
         {
            if(f[7] <= -1.13280531)
            {
               return -0.00835590;
            }
            else
            {
               return 0.00511197;
            }
         }
         else
         {
            return -0.00440085;
         }
      }
      else
      {
         return 0.01273621;
      }
   }
}

double AQ_M3_Tree_50(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[10] <= -2.32619852)
      {
         if(f[36] <= 0.06188347)
         {
            if(f[6] <= 38.66063944)
            {
               return -0.02236714;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[38] <= -0.77296446)
            {
               return 0.01376046;
            }
            else
            {
               return -0.00715440;
            }
         }
      }
      else
      {
         if(f[10] <= -1.54564778)
         {
            if(f[12] <= 35.81949125)
            {
               return 0.00001843;
            }
            else
            {
               return 0.01346332;
            }
         }
         else
         {
            if(f[16] <= -10.84337506)
            {
               return 0.01302239;
            }
            else
            {
               return -0.00099542;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 30.55739666)
      {
         if(f[28] <= 3.32248435)
         {
            if(f[26] <= 1.65906922)
            {
               return 0.00753379;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00373743;
         }
      }
      else
      {
         return -0.00085354;
      }
   }
}

double AQ_M3_Tree_51(const double &f[])
{
   if(f[7] <= 1.00811987)
   {
      if(f[7] <= 0.44335421)
      {
         if(f[28] <= 2.57950366)
         {
            if(f[7] <= -1.11365573)
            {
               return -0.00430115;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[32] <= 1.24290719)
            {
               return 0.00054264;
            }
            else
            {
               return 0.00548824;
            }
         }
      }
      else
      {
         if(f[37] <= 0.87137608)
         {
            return -0.00467812;
         }
         else
         {
            if(f[36] <= 0.02205147)
            {
               return 0.01760997;
            }
            else
            {
               return -0.00057585;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.14023067)
      {
         if(f[9] <= 32.70774186)
         {
            if(f[7] <= 1.32769285)
            {
               return 0.00731802;
            }
            else
            {
               return -0.00274304;
            }
         }
         else
         {
            if(f[13] <= -0.78281491)
            {
               return 0.02198732;
            }
            else
            {
               return 0.00552130;
            }
         }
      }
      else
      {
         return -0.00532351;
      }
   }
}

double AQ_M3_Tree_52(const double &f[])
{
   if(f[28] <= 1.85505538)
   {
      if(f[22] <= 0.38847671)
      {
         return 0.00012578;
      }
      else
      {
         if(f[22] <= 0.54615894)
         {
            if(f[6] <= 15.48530575)
            {
               return 0.00069815;
            }
            else
            {
               return -0.01225994;
            }
         }
         else
         {
            if(f[26] <= 1.26104422)
            {
               return -0.00455557;
            }
            else
            {
               return 0.00714578;
            }
         }
      }
   }
   else
   {
      if(f[17] <= 0.64504242)
      {
         if(f[6] <= 15.48530575)
         {
            if(f[16] <= 1.22631738)
            {
               return -0.00444848;
            }
            else
            {
               return 0.00139431;
            }
         }
         else
         {
            if(f[6] <= 16.04486939)
            {
               return 0.00787446;
            }
            else
            {
               return 0.00038255;
            }
         }
      }
      else
      {
         if(f[9] <= 40.29879441)
         {
            if(f[37] <= -0.96298784)
            {
               return -0.00131274;
            }
            else
            {
               return 0.01132144;
            }
         }
         else
         {
            return -0.00515521;
         }
      }
   }
}

double AQ_M3_Tree_53(const double &f[])
{
   if(f[31] <= -0.49348172)
   {
      if(f[34] <= 0.17165410)
      {
         if(f[29] <= -0.35256631)
         {
            return -0.01325467;
         }
         else
         {
            return 0.00492366;
         }
      }
      else
      {
         if(f[38] <= -0.37256074)
         {
            if(f[33] <= 0.57960275)
            {
               return -0.00619253;
            }
            else
            {
               return 0.00301930;
            }
         }
         else
         {
            if(f[22] <= 0.63709938)
            {
               return 0.00771760;
            }
            else
            {
               return -0.00466601;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.14551813)
      {
         if(f[18] <= 0.01317416)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01817858;
         }
      }
      else
      {
         if(f[26] <= 1.03822971)
         {
            if(f[36] <= 0.01865758)
            {
               return 0.00217642;
            }
            else
            {
               return -0.00097392;
            }
         }
         else
         {
            if(f[18] <= -0.13676417)
            {
               return -0.00559766;
            }
            else
            {
               return 0.00388485;
            }
         }
      }
   }
}

double AQ_M3_Tree_54(const double &f[])
{
   if(f[7] <= 1.02781443)
   {
      if(f[7] <= 0.41638475)
      {
         if(f[36] <= 0.00708686)
         {
            if(f[9] <= 17.62147263)
            {
               return -0.00759895;
            }
            else
            {
               return 0.01297537;
            }
         }
         else
         {
            if(f[7] <= -0.96453933)
            {
               return -0.00218510;
            }
            else
            {
               return 0.00083344;
            }
         }
      }
      else
      {
         return -0.00283332;
      }
   }
   else
   {
      if(f[7] <= 1.35427725)
      {
         if(f[37] <= 0.25881905)
         {
            return 0.00273405;
         }
         else
         {
            if(f[12] <= 35.52654708)
            {
               return 0.01815371;
            }
            else
            {
               return -0.00047643;
            }
         }
      }
      else
      {
         if(f[13] <= -0.08541882)
         {
            if(f[9] <= 32.70774186)
            {
               return -0.01190603;
            }
            else
            {
               return 0.00195616;
            }
         }
         else
         {
            if(f[12] <= 38.02769879)
            {
               return 0.00054264;
            }
            else
            {
               return 0.01111556;
            }
         }
      }
   }
}

double AQ_M3_Tree_55(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= -0.05390597)
         {
            if(f[36] <= 0.04444808)
            {
               return 0.00262007;
            }
            else
            {
               return -0.00133099;
            }
         }
         else
         {
            if(f[6] <= 33.98252651)
            {
               return -0.00238379;
            }
            else
            {
               return 0.00753812;
            }
         }
      }
      else
      {
         if(f[6] <= 18.10824588)
         {
            if(f[37] <= -0.46174861)
            {
               return -0.00085274;
            }
            else
            {
               return 0.01820958;
            }
         }
         else
         {
            if(f[34] <= 1.88079871)
            {
               return 0.00007620;
            }
            else
            {
               return 0.00582304;
            }
         }
      }
   }
   else
   {
      if(f[31] <= -0.60888020)
      {
         return 0.01127675;
      }
      else
      {
         if(f[33] <= 1.87653954)
         {
            if(f[23] <= 0.76457637)
            {
               return 0.01221488;
            }
            else
            {
               return -0.00613011;
            }
         }
         else
         {
            return -0.01255402;
         }
      }
   }
}

double AQ_M3_Tree_56(const double &f[])
{
   if(f[13] <= 1.40971230)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[30] <= 0.65095266)
         {
            if(f[6] <= 28.31332940)
            {
               return 0.00203136;
            }
            else
            {
               return -0.00275385;
            }
         }
         else
         {
            if(f[13] <= -0.08541882)
            {
               return -0.00635459;
            }
            else
            {
               return -0.00086631;
            }
         }
      }
      else
      {
         if(f[10] <= 0.99996663)
         {
            if(f[37] <= 0.99988101)
            {
               return 0.00219149;
            }
            else
            {
               return -0.00738566;
            }
         }
         else
         {
            if(f[16] <= 0.40759416)
            {
               return -0.01099167;
            }
            else
            {
               return -0.00042045;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01490890;
      }
      else
      {
         if(f[10] <= 1.75816899)
         {
            if(f[18] <= -0.01954421)
            {
               return 0.00222795;
            }
            else
            {
               return 0.01117922;
            }
         }
         else
         {
            return -0.00092672;
         }
      }
   }
}

double AQ_M3_Tree_57(const double &f[])
{
   if(f[7] <= 2.28156961)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[6] <= 63.20385272)
         {
            if(f[10] <= 0.98492147)
            {
               return 0.00032516;
            }
            else
            {
               return -0.00314694;
            }
         }
         else
         {
            return 0.02231202;
         }
      }
      else
      {
         if(f[10] <= -0.99609450)
         {
            return 0.02209779;
         }
         else
         {
            if(f[13] <= -0.08541882)
            {
               return -0.00285745;
            }
            else
            {
               return 0.00558499;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 22.72125973)
      {
         if(f[10] <= 1.95932666)
         {
            if(f[24] <= 0.86038991)
            {
               return -0.00239657;
            }
            else
            {
               return -0.02818637;
            }
         }
         else
         {
            return 0.00133806;
         }
      }
      else
      {
         if(f[21] <= 0.10287754)
         {
            return 0.01170817;
         }
         else
         {
            if(f[10] <= 1.12376748)
            {
               return -0.01537347;
            }
            else
            {
               return 0.00059226;
            }
         }
      }
   }
}

double AQ_M3_Tree_58(const double &f[])
{
   if(f[13] <= 1.03827987)
   {
      if(f[12] <= 48.63393147)
      {
         if(f[12] <= 47.37672850)
         {
            return -0.00040234;
         }
         else
         {
            return -0.01345023;
         }
      }
      else
      {
         if(f[38] <= 0.66746801)
         {
            return 0.00031910;
         }
         else
         {
            return 0.02919607;
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[9] <= 17.19652695)
         {
            if(f[16] <= 2.51147273)
            {
               return 0.00221077;
            }
            else
            {
               return -0.01599871;
            }
         }
         else
         {
            if(f[6] <= 36.82836427)
            {
               return 0.01090689;
            }
            else
            {
               return -0.00084303;
            }
         }
      }
      else
      {
         if(f[30] <= 0.55681818)
         {
            if(f[34] <= 3.90238357)
            {
               return -0.00883012;
            }
            else
            {
               return 0.00154853;
            }
         }
         else
         {
            if(f[12] <= 26.63575725)
            {
               return 0.00994322;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M3_Tree_59(const double &f[])
{
   if(f[10] <= -2.25349377)
   {
      if(f[21] <= -0.06398105)
      {
         if(f[32] <= -0.02170250)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01522738;
         }
      }
      else
      {
         if(f[38] <= -0.92794370)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01601821;
         }
      }
   }
   else
   {
      if(f[7] <= 2.20508582)
      {
         if(f[7] <= 1.04740386)
         {
            if(f[10] <= 1.85258284)
            {
               return 0.00015510;
            }
            else
            {
               return -0.00729086;
            }
         }
         else
         {
            if(f[7] <= 1.32769285)
            {
               return 0.00720440;
            }
            else
            {
               return 0.00072643;
            }
         }
      }
      else
      {
         if(f[18] <= -0.03760347)
         {
            if(f[27] <= 0.07695792)
            {
               return -0.00902263;
            }
            else
            {
               return 0.00449026;
            }
         }
         else
         {
            if(f[0] <= 0.69950000)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01879478;
            }
         }
      }
   }
}

double AQ_M3_Tree_60(const double &f[])
{
   if(f[38] <= 0.96298784)
   {
      if(f[19] <= 0.39247719)
      {
         if(f[38] <= 0.22706275)
         {
            if(f[21] <= -0.10836246)
            {
               return -0.00295910;
            }
            else
            {
               return 0.00000001;
            }
         }
         else
         {
            if(f[32] <= -0.25310022)
            {
               return 0.00466424;
            }
            else
            {
               return -0.00007496;
            }
         }
      }
      else
      {
         if(f[29] <= 2.20898222)
         {
            if(f[9] <= 14.50855332)
            {
               return -0.00451138;
            }
            else
            {
               return 0.00890891;
            }
         }
         else
         {
            if(f[37] <= 0.52803643)
            {
               return -0.00627761;
            }
            else
            {
               return 0.00808210;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.59722222)
      {
         return 0.00110446;
      }
      else
      {
         if(f[9] <= 32.50570829)
         {
            if(f[15] <= 2.06598971)
            {
               return -0.00062661;
            }
            else
            {
               return -0.01372415;
            }
         }
         else
         {
            return -0.01806933;
         }
      }
   }
}

double AQ_M3_Tree_61(const double &f[])
{
   if(f[31] <= -0.67793237)
   {
      if(f[7] <= 0.66782884)
      {
         if(f[27] <= 0.65075568)
         {
            if(f[10] <= 0.92328757)
            {
               return 0.00082632;
            }
            else
            {
               return 0.01388734;
            }
         }
         else
         {
            return -0.00642057;
         }
      }
      else
      {
         if(f[34] <= 0.74567785)
         {
            return 0.00028735;
         }
         else
         {
            return 0.01600613;
         }
      }
   }
   else
   {
      if(f[7] <= 2.28156961)
      {
         if(f[38] <= 0.78661891)
         {
            if(f[7] <= 0.99186397)
            {
               return -0.00005064;
            }
            else
            {
               return 0.00332271;
            }
         }
         else
         {
            if(f[19] <= 0.00965368)
            {
               return 0.00263218;
            }
            else
            {
               return -0.00577647;
            }
         }
      }
      else
      {
         if(f[10] <= 1.12376748)
         {
            if(f[26] <= 0.79803179)
            {
               return -0.02348352;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00232341;
         }
      }
   }
}

double AQ_M3_Tree_62(const double &f[])
{
   if(f[33] <= 0.06610468)
   {
      if(f[24] <= 1.25165648)
      {
         if(f[32] <= 0.74407876)
         {
            if(f[18] <= -0.18439053)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01218533;
            }
         }
         else
         {
            return 0.00596010;
         }
      }
      else
      {
         return -0.01615726;
      }
   }
   else
   {
      if(f[31] <= 0.28744638)
      {
         if(f[19] <= 0.39247719)
         {
            if(f[32] <= -0.15089656)
            {
               return 0.00191509;
            }
            else
            {
               return -0.00084737;
            }
         }
         else
         {
            if(f[31] <= 0.01686098)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01922009;
            }
         }
      }
      else
      {
         if(f[7] <= 2.14023067)
         {
            if(f[15] <= -1.17356703)
            {
               return -0.00433226;
            }
            else
            {
               return 0.00004859;
            }
         }
         else
         {
            if(f[21] <= 0.08644325)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01380631;
            }
         }
      }
   }
}

double AQ_M3_Tree_63(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= 0.41638475)
         {
            if(f[13] <= -0.42427623)
            {
               return -0.00113470;
            }
            else
            {
               return 0.00172164;
            }
         }
         else
         {
            if(f[34] <= 4.01781860)
            {
               return -0.00360997;
            }
            else
            {
               return 0.00518520;
            }
         }
      }
      else
      {
         if(f[12] <= 21.09132405)
         {
            if(f[34] <= 1.88079871)
            {
               return -0.00642827;
            }
            else
            {
               return 0.00636446;
            }
         }
         else
         {
            if(f[12] <= 28.80456299)
            {
               return 0.00937966;
            }
            else
            {
               return 0.00217909;
            }
         }
      }
   }
   else
   {
      if(f[21] <= -0.20340835)
      {
         return 0.01383635;
      }
      else
      {
         if(f[20] <= 26.52726825)
         {
            if(f[21] <= 0.06530804)
            {
               return -0.00438507;
            }
            else
            {
               return -0.02084829;
            }
         }
         else
         {
            return -0.00092639;
         }
      }
   }
}

double AQ_M3_Tree_64(const double &f[])
{
   if(f[36] <= 0.01571114)
   {
      if(f[22] <= 0.28000000)
      {
         if(f[38] <= 0.25881905)
         {
            return 0.00198079;
         }
         else
         {
            if(f[0] <= 0.64350000)
            {
               return -0.00159218;
            }
            else
            {
               return 0.01341007;
            }
         }
      }
      else
      {
         if(f[31] <= 0.05187225)
         {
            return -0.00732462;
         }
         else
         {
            return 0.00167041;
         }
      }
   }
   else
   {
      if(f[12] <= 11.15170990)
      {
         if(f[33] <= 1.27756335)
         {
            if(f[33] <= 0.61533580)
            {
               return 0.00165642;
            }
            else
            {
               return 0.01317718;
            }
         }
         else
         {
            if(f[38] <= -0.16288578)
            {
               return 0.00590754;
            }
            else
            {
               return -0.00800095;
            }
         }
      }
      else
      {
         if(f[12] <= 21.79987856)
         {
            if(f[18] <= -0.03569895)
            {
               return 0.00125482;
            }
            else
            {
               return -0.00412820;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
   }
}

double AQ_M3_Tree_65(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[20] <= 13.68586418)
      {
         if(f[36] <= 0.12695543)
         {
            if(f[13] <= -1.71210744)
            {
               return 0.01236921;
            }
            else
            {
               return -0.00604738;
            }
         }
         else
         {
            return -0.02326575;
         }
      }
      else
      {
         if(f[6] <= 60.68036220)
         {
            if(f[37] <= -0.02181489)
            {
               return -0.00265374;
            }
            else
            {
               return 0.00120199;
            }
         }
         else
         {
            return 0.01804671;
         }
      }
   }
   else
   {
      if(f[20] <= 12.20827858)
      {
         if(f[36] <= 0.02189442)
         {
            return 0.02176210;
         }
         else
         {
            return 0.00477605;
         }
      }
      else
      {
         if(f[34] <= 1.00350712)
         {
            if(f[27] <= 0.09090909)
            {
               return 0.00204715;
            }
            else
            {
               return -0.00297598;
            }
         }
         else
         {
            if(f[11] <= -0.00000000)
            {
               return 0.01300753;
            }
            else
            {
               return 0.00161201;
            }
         }
      }
   }
}

double AQ_M3_Tree_66(const double &f[])
{
   if(f[7] <= 2.28156961)
   {
      if(f[10] <= -2.20036799)
      {
         if(f[19] <= -0.12936815)
         {
            return 0.00741731;
         }
         else
         {
            if(f[37] <= 0.25881905)
            {
               return -0.01461737;
            }
            else
            {
               return -0.00021127;
            }
         }
      }
      else
      {
         if(f[12] <= 44.01597804)
         {
            if(f[21] <= -0.15766986)
            {
               return -0.00170573;
            }
            else
            {
               return 0.00071335;
            }
         }
         else
         {
            if(f[8] <= -0.00000000)
            {
               return 0.01238421;
            }
            else
            {
               return 0.00021232;
            }
         }
      }
   }
   else
   {
      if(f[31] <= -0.60888020)
      {
         return 0.01056038;
      }
      else
      {
         if(f[10] <= 1.88617355)
         {
            if(f[0] <= 0.69450000)
            {
               return -0.00142318;
            }
            else
            {
               return -0.01727833;
            }
         }
         else
         {
            if(f[15] <= 1.90649672)
            {
               return 0.01076415;
            }
            else
            {
               return -0.00498591;
            }
         }
      }
   }
}

double AQ_M3_Tree_67(const double &f[])
{
   if(f[36] <= 0.01916338)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[22] <= 0.27552877)
         {
            if(f[6] <= 25.73824783)
            {
               return -0.00179665;
            }
            else
            {
               return 0.00837412;
            }
         }
         else
         {
            return -0.00645616;
         }
      }
      else
      {
         if(f[6] <= 25.82688248)
         {
            if(f[9] <= 19.11376277)
            {
               return 0.00169211;
            }
            else
            {
               return 0.01266284;
            }
         }
         else
         {
            if(f[24] <= 1.01746649)
            {
               return -0.00425693;
            }
            else
            {
               return 0.00541160;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 1.02781443)
      {
         return -0.00107287;
      }
      else
      {
         if(f[7] <= 1.35427725)
         {
            if(f[20] <= 25.72696604)
            {
               return 0.01232664;
            }
            else
            {
               return 0.00082445;
            }
         }
         else
         {
            if(f[13] <= -0.05599290)
            {
               return -0.00865575;
            }
            else
            {
               return 0.00332475;
            }
         }
      }
   }
}

double AQ_M3_Tree_68(const double &f[])
{
   if(f[13] <= 1.03827987)
   {
      if(f[37] <= 0.05451126)
      {
         if(f[30] <= 0.40687029)
         {
            if(f[36] <= 0.03584203)
            {
               return -0.00130113;
            }
            else
            {
               return 0.00447179;
            }
         }
         else
         {
            if(f[12] <= 17.78686726)
            {
               return 0.00089382;
            }
            else
            {
               return -0.00518532;
            }
         }
      }
      else
      {
         if(f[13] <= -1.12563843)
         {
            if(f[17] <= 0.15091073)
            {
               return 0.00160712;
            }
            else
            {
               return 0.01120891;
            }
         }
         else
         {
            return -0.00042162;
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         return 0.00567929;
      }
      else
      {
         if(f[12] <= 27.44686324)
         {
            if(f[12] <= 19.17110839)
            {
               return -0.00603406;
            }
            else
            {
               return 0.00975216;
            }
         }
         else
         {
            if(f[26] <= 1.10263196)
            {
               return -0.00603462;
            }
            else
            {
               return 0.00850186;
            }
         }
      }
   }
}

double AQ_M3_Tree_69(const double &f[])
{
   if(f[7] <= -0.05390597)
   {
      if(f[7] <= -0.92943836)
      {
         if(f[6] <= 22.14521883)
         {
            return -0.00695649;
         }
         else
         {
            if(f[36] <= 0.00666220)
            {
               return 0.01894500;
            }
            else
            {
               return -0.00059648;
            }
         }
      }
      else
      {
         if(f[28] <= 1.88333333)
         {
            return -0.00391991;
         }
         else
         {
            return 0.00304015;
         }
      }
   }
   else
   {
      if(f[23] <= 1.13326312)
      {
         if(f[12] <= 39.98827251)
         {
            if(f[16] <= 1.35368767)
            {
               return -0.00646557;
            }
            else
            {
               return -0.00157137;
            }
         }
         else
         {
            if(f[7] <= 0.80820975)
            {
               return -0.00051960;
            }
            else
            {
               return 0.01034655;
            }
         }
      }
      else
      {
         if(f[20] <= 14.65471384)
         {
            return -0.01289484;
         }
         else
         {
            if(f[38] <= -0.06540313)
            {
               return 0.00690635;
            }
            else
            {
               return -0.00090377;
            }
         }
      }
   }
}

double AQ_M3_Tree_70(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[10] <= 2.34538906)
      {
         if(f[37] <= 0.07627944)
         {
            if(f[30] <= 0.61538462)
            {
               return 0.00020745;
            }
            else
            {
               return -0.00280449;
            }
         }
         else
         {
            if(f[19] <= -0.08848058)
            {
               return -0.00273811;
            }
            else
            {
               return 0.00206320;
            }
         }
      }
      else
      {
         if(f[19] <= 0.05989147)
         {
            if(f[37] <= -0.09801131)
            {
               return 0.01475173;
            }
            else
            {
               return -0.00439202;
            }
         }
         else
         {
            return -0.02230081;
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01599316;
      }
      else
      {
         if(f[23] <= 1.20587731)
         {
            if(f[18] <= -0.08102809)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00846201;
            }
         }
         else
         {
            if(f[32] <= 0.18941893)
            {
               return 0.00362662;
            }
            else
            {
               return -0.01388794;
            }
         }
      }
   }
}

double AQ_M3_Tree_71(const double &f[])
{
   if(f[31] <= -0.67793237)
   {
      if(f[15] <= -4.11782783)
      {
         return -0.00746506;
      }
      else
      {
         if(f[23] <= 0.96811776)
         {
            if(f[15] <= -0.04151285)
            {
               return -0.00273421;
            }
            else
            {
               return 0.00854318;
            }
         }
         else
         {
            if(f[27] <= 0.66069972)
            {
               return 0.01002414;
            }
            else
            {
               return 0.00014319;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.37546834)
      {
         if(f[38] <= 0.86046864)
         {
            if(f[25] <= 0.90068574)
            {
               return 0.00084967;
            }
            else
            {
               return -0.00163576;
            }
         }
         else
         {
            if(f[15] <= 0.59382179)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00644111;
            }
         }
      }
      else
      {
         if(f[21] <= 0.07015546)
         {
            return 0.00005982;
         }
         else
         {
            if(f[9] <= 45.29957759)
            {
               return -0.02013337;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M3_Tree_72(const double &f[])
{
   if(f[7] <= 2.20508582)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= 0.37427134)
         {
            if(f[6] <= 63.20385272)
            {
               return 0.00064212;
            }
            else
            {
               return 0.02052542;
            }
         }
         else
         {
            if(f[6] <= 33.57302422)
            {
               return -0.00421205;
            }
            else
            {
               return 0.00566508;
            }
         }
      }
      else
      {
         if(f[7] <= 1.32769285)
         {
            if(f[36] <= 0.01435813)
            {
               return -0.00662574;
            }
            else
            {
               return 0.00895401;
            }
         }
         else
         {
            if(f[9] <= 33.11671080)
            {
               return -0.00390685;
            }
            else
            {
               return 0.00780600;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 0.76842880)
      {
         if(f[10] <= 0.98492147)
         {
            return -0.00582012;
         }
         else
         {
            return 0.01573372;
         }
      }
      else
      {
         if(f[36] <= 0.01591036)
         {
            return 0.00102902;
         }
         else
         {
            return -0.01274429;
         }
      }
   }
}

double AQ_M3_Tree_73(const double &f[])
{
   if(f[7] <= 2.28156961)
   {
      if(f[21] <= 0.10027598)
      {
         if(f[38] <= 0.22706275)
         {
            if(f[7] <= -2.29141965)
            {
               return 0.00973417;
            }
            else
            {
               return -0.00257829;
            }
         }
         else
         {
            if(f[13] <= -0.08541882)
            {
               return -0.00062546;
            }
            else
            {
               return 0.00449372;
            }
         }
      }
      else
      {
         if(f[38] <= 0.00000000)
         {
            if(f[20] <= 30.77690572)
            {
               return 0.00177584;
            }
            else
            {
               return 0.00821401;
            }
         }
         else
         {
            if(f[13] <= -0.65263694)
            {
               return 0.00419690;
            }
            else
            {
               return -0.00279332;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.82531083)
      {
         return -0.01176806;
      }
      else
      {
         if(f[21] <= 0.17966122)
         {
            if(f[38] <= 0.94331138)
            {
               return 0.02268749;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.01101783;
         }
      }
   }
}

double AQ_M3_Tree_74(const double &f[])
{
   if(f[38] <= 0.97854064)
   {
      if(f[37] <= 0.99940512)
      {
         if(f[13] <= 1.43851228)
         {
            if(f[21] <= 0.42004158)
            {
               return -0.00033741;
            }
            else
            {
               return 0.00394876;
            }
         }
         else
         {
            if(f[6] <= 12.19802508)
            {
               return -0.01700135;
            }
            else
            {
               return 0.00442973;
            }
         }
      }
      else
      {
         if(f[12] <= 34.03533333)
         {
            if(f[19] <= -0.14076648)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01289151;
            }
         }
         else
         {
            return 0.00264709;
         }
      }
   }
   else
   {
      if(f[23] <= 0.68848747)
      {
         if(f[13] <= -0.09667373)
         {
            return -0.00271767;
         }
         else
         {
            return 0.01496216;
         }
      }
      else
      {
         if(f[16] <= -6.52615502)
         {
            return 0.00588151;
         }
         else
         {
            if(f[13] <= -1.12563843)
            {
               return 0.00359191;
            }
            else
            {
               return -0.01170874;
            }
         }
      }
   }
}

double AQ_M3_Tree_75(const double &f[])
{
   if(f[31] <= -0.81916801)
   {
      if(f[31] <= -1.01146582)
      {
         if(f[6] <= 16.92343385)
         {
            if(f[22] <= 0.50410948)
            {
               return 0.01527118;
            }
            else
            {
               return -0.00314367;
            }
         }
         else
         {
            return -0.00130091;
         }
      }
      else
      {
         if(f[34] <= 0.27905862)
         {
            return -0.00560953;
         }
         else
         {
            return 0.01323831;
         }
      }
   }
   else
   {
      if(f[6] <= 17.74281791)
      {
         if(f[7] <= 1.02781443)
         {
            return -0.00262373;
         }
         else
         {
            if(f[37] <= -0.22706275)
            {
               return -0.00439835;
            }
            else
            {
               return 0.01595973;
            }
         }
      }
      else
      {
         if(f[8] <= -0.00000000)
         {
            if(f[7] <= 0.92291811)
            {
               return 0.00171265;
            }
            else
            {
               return 0.01816279;
            }
         }
         else
         {
            if(f[36] <= 0.01967232)
            {
               return 0.00238843;
            }
            else
            {
               return -0.00184008;
            }
         }
      }
   }
}

double AQ_M3_Tree_76(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[27] <= 0.10953905)
         {
            if(f[13] <= 0.30752835)
            {
               return -0.00017253;
            }
            else
            {
               return 0.00583086;
            }
         }
         else
         {
            if(f[25] <= 0.94357672)
            {
               return -0.00000233;
            }
            else
            {
               return -0.00345295;
            }
         }
      }
      else
      {
         if(f[13] <= 1.70589707)
         {
            if(f[25] <= 0.91428571)
            {
               return 0.00397344;
            }
            else
            {
               return -0.00130956;
            }
         }
         else
         {
            if(f[7] <= 1.80660768)
            {
               return 0.01845666;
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
      if(f[31] <= -0.60888020)
      {
         return 0.01116151;
      }
      else
      {
         if(f[28] <= 2.78217822)
         {
            return -0.01173141;
         }
         else
         {
            if(f[14] <= 0.64204672)
            {
               return 0.00711391;
            }
            else
            {
               return -0.00808737;
            }
         }
      }
   }
}

double AQ_M3_Tree_77(const double &f[])
{
   if(f[31] <= -0.81916801)
   {
      if(f[7] <= -0.91567426)
      {
         return -0.00308600;
      }
      else
      {
         if(f[30] <= 0.29729730)
         {
            if(f[24] <= 0.98697008)
            {
               return 0.01134779;
            }
            else
            {
               return -0.00026256;
            }
         }
         else
         {
            return 0.01314025;
         }
      }
   }
   else
   {
      if(f[6] <= 14.95485376)
      {
         if(f[10] <= -0.55043587)
         {
            if(f[13] <= -1.21558831)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01196858;
            }
         }
         else
         {
            if(f[37] <= 0.05451126)
            {
               return -0.00384960;
            }
            else
            {
               return 0.00382664;
            }
         }
      }
      else
      {
         if(f[10] <= -2.49663689)
         {
            if(f[24] <= 1.06580406)
            {
               return -0.02176567;
            }
            else
            {
               return 0.00295851;
            }
         }
         else
         {
            if(f[10] <= -1.54564778)
            {
               return 0.00426759;
            }
            else
            {
               return -0.00003063;
            }
         }
      }
   }
}

double AQ_M3_Tree_78(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[18] <= -0.30822682)
      {
         if(f[37] <= 0.68355163)
         {
            if(f[25] <= 0.79166667)
            {
               return 0.01185784;
            }
            else
            {
               return -0.00026708;
            }
         }
         else
         {
            if(f[7] <= 1.30374480)
            {
               return -0.00935314;
            }
            else
            {
               return 0.00847398;
            }
         }
      }
      else
      {
         if(f[32] <= -2.31620406)
         {
            return -0.00706484;
         }
         else
         {
            if(f[37] <= 0.99940512)
            {
               return -0.00014687;
            }
            else
            {
               return -0.00645863;
            }
         }
      }
   }
   else
   {
      if(f[17] <= -0.43142591)
      {
         return -0.00569598;
      }
      else
      {
         if(f[9] <= 49.93381380)
         {
            if(f[0] <= 0.83950000)
            {
               return 0.00560029;
            }
            else
            {
               return -0.00126142;
            }
         }
         else
         {
            if(f[21] <= 0.06238795)
            {
               return 0.00264095;
            }
            else
            {
               return -0.01797921;
            }
         }
      }
   }
}

double AQ_M3_Tree_79(const double &f[])
{
   if(f[31] <= -0.75890000)
   {
      if(f[23] <= 0.97687812)
      {
         if(f[36] <= 0.08561131)
         {
            return -0.00516766;
         }
         else
         {
            return 0.00529689;
         }
      }
      else
      {
         if(f[15] <= -4.33113562)
         {
            return -0.00525565;
         }
         else
         {
            return 0.00831896;
         }
      }
   }
   else
   {
      if(f[24] <= 0.88396330)
      {
         if(f[32] <= 0.11652115)
         {
            if(f[24] <= 0.61246235)
            {
               return 0.00526873;
            }
            else
            {
               return -0.00188611;
            }
         }
         else
         {
            if(f[36] <= 0.02000937)
            {
               return 0.00267216;
            }
            else
            {
               return -0.00421227;
            }
         }
      }
      else
      {
         if(f[22] <= 0.30196078)
         {
            if(f[32] <= 0.90498224)
            {
               return 0.00027394;
            }
            else
            {
               return 0.00431270;
            }
         }
         else
         {
            if(f[10] <= 1.03211200)
            {
               return 0.00027142;
            }
            else
            {
               return -0.00745748;
            }
         }
      }
   }
}

double AQ_M3_Tree_80(const double &f[])
{
   if(f[26] <= 0.98417367)
   {
      if(f[36] <= 0.01899735)
      {
         if(f[22] <= 0.29705006)
         {
            if(f[38] <= 0.25881905)
            {
               return 0.00064215;
            }
            else
            {
               return 0.00908928;
            }
         }
         else
         {
            if(f[27] <= 0.34877758)
            {
               return 0.00286820;
            }
            else
            {
               return -0.00722425;
            }
         }
      }
      else
      {
         if(f[32] <= -0.13422167)
         {
            if(f[24] <= 0.60587630)
            {
               return 0.00567487;
            }
            else
            {
               return -0.00045657;
            }
         }
         else
         {
            if(f[10] <= 0.57895432)
            {
               return -0.00061541;
            }
            else
            {
               return -0.00562324;
            }
         }
      }
   }
   else
   {
      if(f[18] <= -0.09088873)
      {
         return -0.00199591;
      }
      else
      {
         if(f[19] <= 0.30342286)
         {
            if(f[37] <= 0.07627944)
            {
               return 0.00177264;
            }
            else
            {
               return 0.00912346;
            }
         }
         else
         {
            return -0.00084783;
         }
      }
   }
}

double AQ_M3_Tree_81(const double &f[])
{
   if(f[24] <= 0.14551813)
   {
      if(f[18] <= 0.00000000)
      {
         if(f[6] <= 27.92965795)
         {
            return 0.00602887;
         }
         else
         {
            return -0.00405976;
         }
      }
      else
      {
         if(f[34] <= 0.84962538)
         {
            return 0.00000000;
         }
         else
         {
            return -0.02190536;
         }
      }
   }
   else
   {
      if(f[26] <= 1.03822971)
      {
         if(f[10] <= 0.98492147)
         {
            if(f[16] <= 9.40209695)
            {
               return 0.00034147;
            }
            else
            {
               return -0.01018006;
            }
         }
         else
         {
            if(f[18] <= 0.03511962)
            {
               return 0.00034655;
            }
            else
            {
               return -0.00567632;
            }
         }
      }
      else
      {
         if(f[10] <= -0.13493825)
         {
            if(f[27] <= 0.02743726)
            {
               return -0.00661620;
            }
            else
            {
               return 0.00005409;
            }
         }
         else
         {
            if(f[23] <= 1.21000865)
            {
               return 0.00679853;
            }
            else
            {
               return -0.00209208;
            }
         }
      }
   }
}

double AQ_M3_Tree_82(const double &f[])
{
   if(f[10] <= -1.54564778)
   {
      if(f[7] <= -0.50422407)
      {
         if(f[6] <= 17.09801347)
         {
            if(f[15] <= -1.25715415)
            {
               return 0.00232889;
            }
            else
            {
               return -0.01828044;
            }
         }
         else
         {
            if(f[30] <= 0.66707403)
            {
               return 0.00723303;
            }
            else
            {
               return -0.00163405;
            }
         }
      }
      else
      {
         if(f[36] <= 0.10733798)
         {
            if(f[10] <= -2.03356017)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01676322;
            }
         }
         else
         {
            return -0.00180364;
         }
      }
   }
   else
   {
      if(f[10] <= -1.46873946)
      {
         return -0.01125357;
      }
      else
      {
         if(f[27] <= 0.09090909)
         {
            if(f[27] <= 0.07594937)
            {
               return 0.00058660;
            }
            else
            {
               return 0.00837658;
            }
         }
         else
         {
            if(f[34] <= 0.70500727)
            {
               return -0.00284042;
            }
            else
            {
               return 0.00019975;
            }
         }
      }
   }
}

double AQ_M3_Tree_83(const double &f[])
{
   if(f[7] <= 1.02781443)
   {
      if(f[27] <= 0.15622607)
      {
         if(f[18] <= 0.02310712)
         {
            if(f[33] <= 1.97928628)
            {
               return 0.00565553;
            }
            else
            {
               return -0.00285479;
            }
         }
         else
         {
            if(f[6] <= 17.86444820)
            {
               return -0.00458849;
            }
            else
            {
               return 0.00101806;
            }
         }
      }
      else
      {
         if(f[21] <= 0.15207565)
         {
            return -0.00229099;
         }
         else
         {
            return 0.00103916;
         }
      }
   }
   else
   {
      if(f[7] <= 1.37563967)
      {
         if(f[37] <= 0.25881905)
         {
            return 0.00109682;
         }
         else
         {
            if(f[6] <= 20.57080678)
            {
               return 0.02465760;
            }
            else
            {
               return 0.00610461;
            }
         }
      }
      else
      {
         if(f[20] <= 19.58306787)
         {
            return -0.00592903;
         }
         else
         {
            if(f[27] <= 0.31998043)
            {
               return -0.00042397;
            }
            else
            {
               return 0.00871349;
            }
         }
      }
   }
}

double AQ_M3_Tree_84(const double &f[])
{
   if(f[12] <= 10.10108729)
   {
      if(f[37] <= -0.00000000)
      {
         if(f[32] <= -0.68293291)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01599755;
         }
      }
      else
      {
         if(f[13] <= -0.42427623)
         {
            if(f[38] <= 0.04361939)
            {
               return -0.01921538;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00291986;
         }
      }
   }
   else
   {
      if(f[28] <= 2.06250000)
      {
         if(f[0] <= 0.83950000)
         {
            if(f[29] <= -0.10452960)
            {
               return -0.00412941;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return -0.00860639;
         }
      }
      else
      {
         if(f[36] <= 0.01709296)
         {
            if(f[15] <= 0.73807189)
            {
               return 0.00028161;
            }
            else
            {
               return 0.00741808;
            }
         }
         else
         {
            if(f[32] <= 0.90498224)
            {
               return -0.00116691;
            }
            else
            {
               return 0.00113770;
            }
         }
      }
   }
}

double AQ_M3_Tree_85(const double &f[])
{
   if(f[10] <= -2.25349377)
   {
      if(f[21] <= -0.06398105)
      {
         return 0.00547274;
      }
      else
      {
         if(f[9] <= 59.69435050)
         {
            if(f[22] <= 0.06096074)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01945434;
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
      if(f[26] <= 1.03822971)
      {
         if(f[10] <= -1.54564778)
         {
            if(f[12] <= 35.34356759)
            {
               return 0.00075251;
            }
            else
            {
               return 0.01090777;
            }
         }
         else
         {
            if(f[13] <= 1.40971230)
            {
               return -0.00111028;
            }
            else
            {
               return 0.00279606;
            }
         }
      }
      else
      {
         if(f[18] <= -0.13676417)
         {
            if(f[30] <= 0.23667585)
            {
               return 0.00592219;
            }
            else
            {
               return -0.00618644;
            }
         }
         else
         {
            if(f[27] <= 0.02500000)
            {
               return -0.00068455;
            }
            else
            {
               return 0.00562110;
            }
         }
      }
   }
}

double AQ_M3_Tree_86(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[37] <= 0.07627944)
      {
         if(f[30] <= 0.71166981)
         {
            return -0.00056372;
         }
         else
         {
            if(f[36] <= 0.05433471)
            {
               return -0.00308175;
            }
            else
            {
               return -0.01244861;
            }
         }
      }
      else
      {
         if(f[12] <= 35.07261059)
         {
            if(f[20] <= 14.84343573)
            {
               return -0.00964326;
            }
            else
            {
               return 0.00092167;
            }
         }
         else
         {
            if(f[17] <= 0.05395346)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01475520;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 11.93463240)
      {
         if(f[37] <= 0.34202014)
         {
            return 0.01513550;
         }
         else
         {
            return 0.00046740;
         }
      }
      else
      {
         if(f[34] <= 0.71149919)
         {
            return -0.00162027;
         }
         else
         {
            if(f[36] <= 0.02032601)
            {
               return 0.00622100;
            }
            else
            {
               return 0.00080666;
            }
         }
      }
   }
}

double AQ_M3_Tree_87(const double &f[])
{
   if(f[25] <= 0.90068574)
   {
      if(f[9] <= 14.66335183)
      {
         if(f[16] <= -0.18232169)
         {
            if(f[6] <= 21.71868449)
            {
               return 0.00721668;
            }
            else
            {
               return -0.00619919;
            }
         }
         else
         {
            if(f[7] <= 1.08529618)
            {
               return -0.00820190;
            }
            else
            {
               return 0.00519281;
            }
         }
      }
      else
      {
         if(f[30] <= 0.90046802)
         {
            return 0.00038959;
         }
         else
         {
            if(f[36] <= 0.06400933)
            {
               return 0.00107068;
            }
            else
            {
               return 0.00808992;
            }
         }
      }
   }
   else
   {
      if(f[14] <= 1.52959545)
      {
         if(f[36] <= 0.05164941)
         {
            if(f[14] <= 0.06932837)
            {
               return -0.00217624;
            }
            else
            {
               return 0.00457643;
            }
         }
         else
         {
            return -0.00277160;
         }
      }
      else
      {
         if(f[37] <= 0.31107263)
         {
            return -0.00894464;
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
   if(f[0] <= 0.83750000)
   {
      if(f[18] <= 0.43239223)
      {
         if(f[31] <= -0.81916801)
         {
            if(f[13] <= -1.11088260)
            {
               return -0.00538416;
            }
            else
            {
               return 0.00561713;
            }
         }
         else
         {
            if(f[26] <= 1.03822971)
            {
               return -0.00082584;
            }
            else
            {
               return 0.00225581;
            }
         }
      }
      else
      {
         if(f[10] <= 0.49013221)
         {
            if(f[10] <= -0.86073497)
            {
               return -0.00011643;
            }
            else
            {
               return 0.02207037;
            }
         }
         else
         {
            return -0.00176934;
         }
      }
   }
   else
   {
      if(f[12] <= 26.19190205)
      {
         if(f[38] <= -0.92794370)
         {
            return 0.00412199;
         }
         else
         {
            if(f[37] <= -0.92794370)
            {
               return 0.00164686;
            }
            else
            {
               return -0.01007382;
            }
         }
      }
      else
      {
         if(f[27] <= 0.06896552)
         {
            return -0.00639872;
         }
         else
         {
            return 0.00273930;
         }
      }
   }
}

double AQ_M3_Tree_89(const double &f[])
{
   if(f[31] <= -0.81916801)
   {
      if(f[27] <= 0.63636364)
      {
         if(f[13] <= -0.99397313)
         {
            return -0.00152153;
         }
         else
         {
            if(f[17] <= -0.86705507)
            {
               return -0.00148270;
            }
            else
            {
               return 0.00982174;
            }
         }
      }
      else
      {
         if(f[7] <= 0.64356435)
         {
            return -0.00799553;
         }
         else
         {
            return 0.00784287;
         }
      }
   }
   else
   {
      if(f[13] <= -1.76116260)
      {
         if(f[9] <= 17.81391285)
         {
            return 0.02337978;
         }
         else
         {
            if(f[23] <= 0.77596090)
            {
               return -0.01763976;
            }
            else
            {
               return 0.00446580;
            }
         }
      }
      else
      {
         if(f[24] <= 0.78105624)
         {
            if(f[29] <= -0.26108498)
            {
               return 0.00202175;
            }
            else
            {
               return -0.00353113;
            }
         }
         else
         {
            if(f[14] <= -1.22035408)
            {
               return -0.00502963;
            }
            else
            {
               return 0.00076090;
            }
         }
      }
   }
}

double AQ_M3_Tree_90(const double &f[])
{
   if(f[10] <= -2.20036799)
   {
      if(f[21] <= -0.06398105)
      {
         if(f[32] <= 0.14588347)
         {
            return -0.00018267;
         }
         else
         {
            return 0.01505450;
         }
      }
      else
      {
         if(f[6] <= 20.65708979)
         {
            return 0.00000000;
         }
         else
         {
            if(f[38] <= -0.79989897)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02028135;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.28156961)
      {
         if(f[7] <= 1.02781443)
         {
            if(f[10] <= 1.82754821)
            {
               return 0.00012894;
            }
            else
            {
               return -0.00712871;
            }
         }
         else
         {
            if(f[10] <= -1.09187349)
            {
               return 0.02164116;
            }
            else
            {
               return 0.00196023;
            }
         }
      }
      else
      {
         if(f[18] <= -0.05887304)
         {
            return 0.00000000;
         }
         else
         {
            if(f[21] <= 0.06771866)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01710355;
            }
         }
      }
   }
}

double AQ_M3_Tree_91(const double &f[])
{
   if(f[36] <= 0.05229168)
   {
      if(f[33] <= 3.02799460)
      {
         if(f[38] <= -0.50000000)
         {
            if(f[10] <= 0.99996663)
            {
               return 0.00083077;
            }
            else
            {
               return -0.00707079;
            }
         }
         else
         {
            if(f[20] <= 42.14691655)
            {
               return 0.00275326;
            }
            else
            {
               return 0.01154428;
            }
         }
      }
      else
      {
         if(f[6] <= 44.39257935)
         {
            if(f[20] <= 17.00245342)
            {
               return 0.00612546;
            }
            else
            {
               return -0.00347312;
            }
         }
         else
         {
            return 0.00503629;
         }
      }
   }
   else
   {
      if(f[25] <= 0.87500000)
      {
         if(f[36] <= 0.06400933)
         {
            if(f[10] <= -0.24387873)
            {
               return 0.00375684;
            }
            else
            {
               return -0.00844791;
            }
         }
         else
         {
            return 0.00127928;
         }
      }
      else
      {
         if(f[12] <= 10.10108729)
         {
            return 0.00870638;
         }
         else
         {
            return -0.00391460;
         }
      }
   }
}

double AQ_M3_Tree_92(const double &f[])
{
   if(f[38] <= 0.98658463)
   {
      if(f[0] <= 0.88050000)
      {
         if(f[37] <= 0.07627944)
         {
            if(f[6] <= 14.11510658)
            {
               return -0.00515491;
            }
            else
            {
               return -0.00007882;
            }
         }
         else
         {
            if(f[19] <= -0.05466839)
            {
               return -0.00172982;
            }
            else
            {
               return 0.00259995;
            }
         }
      }
      else
      {
         if(f[38] <= -0.50938663)
         {
            return 0.00000000;
         }
         else
         {
            if(f[21] <= -0.02412191)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01650810;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.12925849)
      {
         if(f[0] <= 0.78550000)
         {
            if(f[6] <= 25.26987378)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01138218;
            }
         }
         else
         {
            if(f[23] <= 0.83624096)
            {
               return 0.01720204;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         return -0.01371966;
      }
   }
}

double AQ_M3_Tree_93(const double &f[])
{
   if(f[33] <= 0.06610468)
   {
      if(f[28] <= 2.59150636)
      {
         if(f[24] <= 0.55756998)
         {
            return 0.00000000;
         }
         else
         {
            if(f[18] <= 0.24649219)
            {
               return -0.01600426;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[24] <= 1.22313022)
         {
            return 0.00371619;
         }
         else
         {
            return -0.00784018;
         }
      }
   }
   else
   {
      if(f[10] <= -2.49663689)
      {
         if(f[24] <= 1.15534105)
         {
            if(f[38] <= -0.74455857)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02053860;
            }
         }
         else
         {
            return 0.00464403;
         }
      }
      else
      {
         if(f[33] <= 0.09442303)
         {
            if(f[18] <= 0.17411483)
            {
               return 0.01248942;
            }
            else
            {
               return -0.00555833;
            }
         }
         else
         {
            if(f[31] <= 0.41801257)
            {
               return 0.00127265;
            }
            else
            {
               return -0.00046068;
            }
         }
      }
   }
}

double AQ_M3_Tree_94(const double &f[])
{
   if(f[31] <= -0.72880362)
   {
      if(f[23] <= 0.96969140)
      {
         return -0.00080342;
      }
      else
      {
         if(f[31] <= -1.05335552)
         {
            if(f[6] <= 27.33579534)
            {
               return 0.00707127;
            }
            else
            {
               return -0.00361221;
            }
         }
         else
         {
            if(f[18] <= 0.02117045)
            {
               return 0.01492736;
            }
            else
            {
               return -0.00006137;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -8.65661501)
      {
         if(f[0] <= 0.66050000)
         {
            return -0.00299569;
         }
         else
         {
            if(f[9] <= 38.00270151)
            {
               return 0.01409813;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[21] <= -0.16104624)
         {
            if(f[38] <= 0.20576497)
            {
               return -0.00506310;
            }
            else
            {
               return 0.00101301;
            }
         }
         else
         {
            if(f[36] <= 0.01728402)
            {
               return 0.00313211;
            }
            else
            {
               return -0.00018822;
            }
         }
      }
   }
}

double AQ_M3_Tree_95(const double &f[])
{
   if(f[16] <= -7.12691589)
   {
      if(f[13] <= 0.20570843)
      {
         if(f[23] <= 0.88677391)
         {
            return -0.00592208;
         }
         else
         {
            if(f[21] <= -0.17658183)
            {
               return -0.00002926;
            }
            else
            {
               return 0.01836641;
            }
         }
      }
      else
      {
         if(f[38] <= 0.52803643)
         {
            return 0.00188870;
         }
         else
         {
            return 0.02269455;
         }
      }
   }
   else
   {
      if(f[24] <= 0.82556558)
      {
         if(f[30] <= 0.27512286)
         {
            return 0.00348030;
         }
         else
         {
            if(f[38] <= -0.11969653)
            {
               return 0.00054286;
            }
            else
            {
               return -0.00407561;
            }
         }
      }
      else
      {
         if(f[16] <= -3.30607647)
         {
            if(f[33] <= 1.33515029)
            {
               return 0.00129954;
            }
            else
            {
               return -0.00617520;
            }
         }
         else
         {
            if(f[13] <= -1.87785010)
            {
               return 0.01256771;
            }
            else
            {
               return 0.00102210;
            }
         }
      }
   }
}

double AQ_M3_Tree_96(const double &f[])
{
   if(f[12] <= 10.62313063)
   {
      if(f[18] <= 0.01147278)
      {
         if(f[31] <= 0.75652821)
         {
            if(f[38] <= -0.71473537)
            {
               return 0.01452631;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[31] <= 1.30028551)
            {
               return -0.01894754;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         return 0.00771421;
      }
   }
   else
   {
      if(f[9] <= 11.07018841)
      {
         if(f[13] <= 0.61538914)
         {
            if(f[24] <= 1.40188973)
            {
               return -0.01526654;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00381551;
         }
      }
      else
      {
         if(f[10] <= -2.32619852)
         {
            if(f[30] <= 0.36443465)
            {
               return 0.00688008;
            }
            else
            {
               return -0.01179488;
            }
         }
         else
         {
            if(f[12] <= 44.01597804)
            {
               return 0.00005451;
            }
            else
            {
               return 0.00449101;
            }
         }
      }
   }
}

double AQ_M3_Tree_97(const double &f[])
{
   if(f[31] <= -0.81916801)
   {
      if(f[7] <= -1.01817252)
      {
         if(f[15] <= -2.32432939)
         {
            if(f[18] <= -0.27798178)
            {
               return -0.00816754;
            }
            else
            {
               return 0.00839088;
            }
         }
         else
         {
            return -0.01215092;
         }
      }
      else
      {
         if(f[37] <= 0.71473537)
         {
            return 0.00810050;
         }
         else
         {
            return -0.00102226;
         }
      }
   }
   else
   {
      if(f[7] <= 2.28156961)
      {
         if(f[38] <= 0.97854064)
         {
            if(f[7] <= -2.70573866)
            {
               return 0.00851972;
            }
            else
            {
               return 0.00001529;
            }
         }
         else
         {
            if(f[14] <= 0.38530775)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01160081;
            }
         }
      }
      else
      {
         if(f[23] <= 0.76842880)
         {
            if(f[20] <= 20.01431924)
            {
               return -0.00219327;
            }
            else
            {
               return 0.01555990;
            }
         }
         else
         {
            return -0.01236470;
         }
      }
   }
}

double AQ_M3_Tree_98(const double &f[])
{
   if(f[33] <= 0.06610468)
   {
      if(f[33] <= 0.01594730)
      {
         if(f[9] <= 29.81252803)
         {
            return -0.00324294;
         }
         else
         {
            return 0.01218622;
         }
      }
      else
      {
         if(f[11] <= -0.00000000)
         {
            return -0.00039827;
         }
         else
         {
            return -0.01003387;
         }
      }
   }
   else
   {
      if(f[12] <= 10.10108729)
      {
         if(f[7] <= 0.11986722)
         {
            if(f[36] <= 0.11206297)
            {
               return -0.00730527;
            }
            else
            {
               return 0.00732840;
            }
         }
         else
         {
            if(f[16] <= 4.67076789)
            {
               return 0.01855966;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[12] <= 21.79987856)
         {
            if(f[18] <= -0.01570176)
            {
               return 0.00134528;
            }
            else
            {
               return -0.00290645;
            }
         }
         else
         {
            if(f[12] <= 29.21332874)
            {
               return 0.00249810;
            }
            else
            {
               return -0.00049903;
            }
         }
      }
   }
}

double AQ_M3_Tree_99(const double &f[])
{
   if(f[26] <= 0.98417367)
   {
      if(f[33] <= 2.59837436)
      {
         if(f[32] <= -3.40999794)
         {
            return 0.01114520;
         }
         else
         {
            if(f[36] <= 0.01899735)
            {
               return 0.00272489;
            }
            else
            {
               return -0.00029741;
            }
         }
      }
      else
      {
         if(f[9] <= 47.12180802)
         {
            if(f[36] <= 0.06261266)
            {
               return -0.00328670;
            }
            else
            {
               return 0.00096377;
            }
         }
         else
         {
            return -0.01057167;
         }
      }
   }
   else
   {
      if(f[23] <= 0.99239505)
      {
         if(f[26] <= 1.53517368)
         {
            if(f[37] <= -0.24825247)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00858701;
            }
         }
         else
         {
            if(f[27] <= 0.01666667)
            {
               return -0.01184337;
            }
            else
            {
               return 0.00317416;
            }
         }
      }
      else
      {
         if(f[33] <= 0.24537756)
         {
            return -0.00885404;
         }
         else
         {
            return 0.00128480;
         }
      }
   }
}

double AQ_M3_Tree_100(const double &f[])
{
   if(f[36] <= 0.01899735)
   {
      if(f[18] <= -0.15305123)
      {
         return -0.00221208;
      }
      else
      {
         if(f[38] <= -0.75894213)
         {
            return -0.00123158;
         }
         else
         {
            if(f[24] <= 0.96905394)
            {
               return 0.00833249;
            }
            else
            {
               return 0.00257241;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.95688340)
      {
         if(f[16] <= -3.17965146)
         {
            if(f[38] <= 0.39271506)
            {
               return -0.00376860;
            }
            else
            {
               return 0.00354805;
            }
         }
         else
         {
            if(f[16] <= 0.12791081)
            {
               return 0.00275452;
            }
            else
            {
               return -0.00057854;
            }
         }
      }
      else
      {
         if(f[14] <= 0.55210906)
         {
            if(f[6] <= 22.25165124)
            {
               return 0.00671962;
            }
            else
            {
               return -0.00495404;
            }
         }
         else
         {
            if(f[6] <= 32.97099836)
            {
               return -0.01302069;
            }
            else
            {
               return 0.00094378;
            }
         }
      }
   }
}

double AQ_M3_Tree_101(const double &f[])
{
   if(f[22] <= 0.45729597)
   {
      if(f[25] <= 0.77227723)
      {
         if(f[0] <= 0.81450000)
         {
            if(f[22] <= 0.08654150)
            {
               return -0.00421027;
            }
            else
            {
               return -0.00033509;
            }
         }
         else
         {
            if(f[0] <= 0.84950000)
            {
               return 0.00986655;
            }
            else
            {
               return -0.00052977;
            }
         }
      }
      else
      {
         if(f[30] <= 0.17431066)
         {
            if(f[24] <= 0.75828246)
            {
               return 0.01537332;
            }
            else
            {
               return 0.00281054;
            }
         }
         else
         {
            if(f[9] <= 58.10706121)
            {
               return 0.00101467;
            }
            else
            {
               return -0.01299775;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.39247719)
      {
         if(f[32] <= 2.03475095)
         {
            return -0.00210195;
         }
         else
         {
            if(f[37] <= 0.94331138)
            {
               return -0.01377182;
            }
            else
            {
               return 0.00256113;
            }
         }
      }
      else
      {
         return 0.00234531;
      }
   }
}

double AQ_M3_Tree_102(const double &f[])
{
   if(f[16] <= 9.76730923)
   {
      if(f[13] <= 2.19131746)
      {
         if(f[10] <= 0.98492147)
         {
            if(f[15] <= 3.19625527)
            {
               return 0.00018184;
            }
            else
            {
               return 0.00431568;
            }
         }
         else
         {
            if(f[10] <= 1.36692695)
            {
               return -0.00581827;
            }
            else
            {
               return 0.00067372;
            }
         }
      }
      else
      {
         return 0.01495185;
      }
   }
   else
   {
      if(f[13] <= -0.01690520)
      {
         if(f[23] <= 0.77974670)
         {
            return 0.00000000;
         }
         else
         {
            if(f[20] <= 47.20401067)
            {
               return -0.02545098;
            }
            else
            {
               return -0.00010959;
            }
         }
      }
      else
      {
         if(f[10] <= 1.82754821)
         {
            if(f[6] <= 37.55908329)
            {
               return -0.01357769;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[31] <= 0.79416304)
            {
               return 0.01296482;
            }
            else
            {
               return -0.00066676;
            }
         }
      }
   }
}

double AQ_M3_Tree_103(const double &f[])
{
   if(f[38] <= 0.99845357)
   {
      if(f[10] <= -1.35042082)
      {
         if(f[37] <= -0.37256074)
         {
            if(f[29] <= 0.13643224)
            {
               return 0.00423052;
            }
            else
            {
               return -0.00656681;
            }
         }
         else
         {
            if(f[25] <= 0.63888889)
            {
               return 0.01223312;
            }
            else
            {
               return 0.00264559;
            }
         }
      }
      else
      {
         if(f[27] <= 0.10953905)
         {
            if(f[23] <= 0.69799801)
            {
               return 0.01308578;
            }
            else
            {
               return 0.00104718;
            }
         }
         else
         {
            if(f[27] <= 0.12000000)
            {
               return -0.00785824;
            }
            else
            {
               return -0.00047775;
            }
         }
      }
   }
   else
   {
      if(f[24] <= 0.73391435)
      {
         if(f[10] <= -0.57643558)
         {
            return 0.00000000;
         }
         else
         {
            if(f[27] <= 0.66926105)
            {
               return -0.01867944;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         return 0.00741785;
      }
   }
}

double AQ_M3_Tree_104(const double &f[])
{
   if(f[13] <= 1.40971230)
   {
      if(f[38] <= 0.87137608)
      {
         if(f[38] <= 0.09801131)
         {
            if(f[19] <= 0.21354854)
            {
               return -0.00199718;
            }
            else
            {
               return 0.00209165;
            }
         }
         else
         {
            if(f[24] <= 1.57639607)
            {
               return 0.00049931;
            }
            else
            {
               return 0.00668128;
            }
         }
      }
      else
      {
         if(f[19] <= -0.25427416)
         {
            return 0.01127716;
         }
         else
         {
            if(f[9] <= 48.85309390)
            {
               return -0.00526178;
            }
            else
            {
               return 0.00823551;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.02108384;
      }
      else
      {
         if(f[23] <= 1.06088830)
         {
            if(f[10] <= 1.78743647)
            {
               return 0.01017430;
            }
            else
            {
               return -0.00200977;
            }
         }
         else
         {
            if(f[20] <= 19.48675892)
            {
               return -0.01442055;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M3_Tree_105(const double &f[])
{
   if(f[12] <= 21.79987856)
   {
      if(f[32] <= -0.15089656)
      {
         if(f[17] <= -0.23891600)
         {
            return -0.00116665;
         }
         else
         {
            return 0.00553072;
         }
      }
      else
      {
         if(f[12] <= 13.35828804)
         {
            if(f[10] <= -0.34633788)
            {
               return 0.00546418;
            }
            else
            {
               return -0.00159374;
            }
         }
         else
         {
            if(f[36] <= 0.02776978)
            {
               return -0.00135685;
            }
            else
            {
               return -0.00782197;
            }
         }
      }
   }
   else
   {
      if(f[7] <= -1.15533184)
      {
         if(f[6] <= 60.68036220)
         {
            if(f[12] <= 22.43676111)
            {
               return 0.01486715;
            }
            else
            {
               return -0.00349032;
            }
         }
         else
         {
            return 0.01276797;
         }
      }
      else
      {
         if(f[6] <= 60.68036220)
         {
            if(f[7] <= -0.25852574)
            {
               return 0.00373972;
            }
            else
            {
               return 0.00065536;
            }
         }
         else
         {
            return -0.01925835;
         }
      }
   }
}

double AQ_M3_Tree_106(const double &f[])
{
   if(f[38] <= 0.97854064)
   {
      if(f[32] <= 1.01033403)
      {
         if(f[37] <= -0.74455857)
         {
            if(f[10] <= 1.26723553)
            {
               return 0.00022472;
            }
            else
            {
               return 0.00927143;
            }
         }
         else
         {
            if(f[17] <= 0.43500036)
            {
               return -0.00147432;
            }
            else
            {
               return 0.00728669;
            }
         }
      }
      else
      {
         if(f[9] <= 48.85309390)
         {
            if(f[37] <= -0.07627944)
            {
               return 0.00012063;
            }
            else
            {
               return 0.00382626;
            }
         }
         else
         {
            if(f[27] <= 0.40625000)
            {
               return -0.01289756;
            }
            else
            {
               return 0.00422824;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 0.49025860)
      {
         if(f[10] <= 1.44492369)
         {
            return -0.00276966;
         }
         else
         {
            return 0.01603469;
         }
      }
      else
      {
         if(f[23] <= 0.67855656)
         {
            return 0.00299269;
         }
         else
         {
            return -0.01365899;
         }
      }
   }
}

double AQ_M3_Tree_107(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[24] <= 1.35263952)
      {
         if(f[13] <= -0.08541882)
         {
            if(f[38] <= 0.78661891)
            {
               return -0.00022619;
            }
            else
            {
               return -0.00618948;
            }
         }
         else
         {
            if(f[37] <= -0.32143947)
            {
               return 0.00477434;
            }
            else
            {
               return -0.00081448;
            }
         }
      }
      else
      {
         if(f[30] <= 0.91304348)
         {
            return -0.00103525;
         }
         else
         {
            if(f[28] <= 1.97007463)
            {
               return 0.00334554;
            }
            else
            {
               return -0.01256968;
            }
         }
      }
   }
   else
   {
      if(f[28] <= 1.49839766)
      {
         return -0.01005828;
      }
      else
      {
         if(f[10] <= -0.13493825)
         {
            if(f[18] <= 0.04473478)
            {
               return -0.00388370;
            }
            else
            {
               return 0.00342222;
            }
         }
         else
         {
            if(f[28] <= 2.53623188)
            {
               return 0.00809656;
            }
            else
            {
               return 0.00032095;
            }
         }
      }
   }
}

double AQ_M3_Tree_108(const double &f[])
{
   if(f[31] <= -0.60888020)
   {
      if(f[23] <= 0.92678301)
      {
         if(f[24] <= 1.39425521)
         {
            return 0.00011585;
         }
         else
         {
            return -0.01026871;
         }
      }
      else
      {
         if(f[31] <= -1.05335552)
         {
            return 0.00070062;
         }
         else
         {
            return 0.00780227;
         }
      }
   }
   else
   {
      if(f[24] <= 1.60251630)
      {
         if(f[13] <= -0.08541882)
         {
            if(f[38] <= 0.78661891)
            {
               return -0.00047529;
            }
            else
            {
               return -0.00683867;
            }
         }
         else
         {
            if(f[23] <= 0.82662991)
            {
               return 0.00443964;
            }
            else
            {
               return -0.00034578;
            }
         }
      }
      else
      {
         if(f[38] <= -0.27982901)
         {
            if(f[30] <= 0.56521739)
            {
               return -0.00853017;
            }
            else
            {
               return 0.00118215;
            }
         }
         else
         {
            if(f[13] <= -0.41248754)
            {
               return 0.01185013;
            }
            else
            {
               return 0.00153328;
            }
         }
      }
   }
}

double AQ_M3_Tree_109(const double &f[])
{
   if(f[7] <= -0.05390597)
   {
      if(f[36] <= 0.03989475)
      {
         if(f[9] <= 24.33812419)
         {
            if(f[13] <= -1.06788181)
            {
               return -0.00592475;
            }
            else
            {
               return 0.00189309;
            }
         }
         else
         {
            if(f[7] <= -1.17480361)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00873095;
            }
         }
      }
      else
      {
         if(f[9] <= 22.08852101)
         {
            return 0.00371375;
         }
         else
         {
            if(f[16] <= -5.82828418)
            {
               return 0.00154401;
            }
            else
            {
               return -0.00555382;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.06953833)
      {
         return -0.00203644;
      }
      else
      {
         if(f[20] <= 40.29791516)
         {
            if(f[13] <= -0.80703991)
            {
               return -0.00608498;
            }
            else
            {
               return 0.00192116;
            }
         }
         else
         {
            if(f[16] <= 8.85038660)
            {
               return 0.01760728;
            }
            else
            {
               return -0.00286237;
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
   if(f[38] <= 0.94331138)
   {
      if(f[12] <= 21.79987856)
      {
         if(f[9] <= 20.78705049)
         {
            if(f[25] <= 0.87500000)
            {
               return -0.28793105;
            }
            else
            {
               return -0.28267280;
            }
         }
         else
         {
            if(f[12] <= 20.52815032)
            {
               return -0.28763037;
            }
            else
            {
               return -0.29431345;
            }
         }
      }
      else
      {
         if(f[32] <= 0.83138863)
         {
            if(f[38] <= -0.49049438)
            {
               return -0.28889650;
            }
            else
            {
               return -0.28465745;
            }
         }
         else
         {
            if(f[32] <= 1.78279029)
            {
               return -0.28029094;
            }
            else
            {
               return -0.28654903;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.12925849)
      {
         if(f[6] <= 21.61924231)
         {
            return -0.28221490;
         }
         else
         {
            return -0.29163595;
         }
      }
      else
      {
         if(f[12] <= 45.58187941)
         {
            return -0.30198490;
         }
         else
         {
            return -0.27829096;
         }
      }
   }
}

double AQ_M4_Tree_1(const double &f[])
{
   if(f[38] <= 0.97854064)
   {
      if(f[11] <= 0.00000000)
      {
         if(f[37] <= -0.25881905)
         {
            if(f[38] <= 0.87137608)
            {
               return -0.00193944;
            }
            else
            {
               return -0.01460260;
            }
         }
         else
         {
            if(f[12] <= 35.07261059)
            {
               return -0.00096501;
            }
            else
            {
               return 0.00787311;
            }
         }
      }
      else
      {
         if(f[12] <= 18.85909695)
         {
            if(f[12] <= 10.02298372)
            {
               return 0.01241563;
            }
            else
            {
               return -0.00385182;
            }
         }
         else
         {
            if(f[7] <= 1.02781443)
            {
               return 0.00243864;
            }
            else
            {
               return 0.00782193;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.13378226)
      {
         if(f[25] <= 0.81818182)
         {
            if(f[7] <= 0.54250024)
            {
               return -0.01215813;
            }
            else
            {
               return 0.00157571;
            }
         }
         else
         {
            return 0.00280739;
         }
      }
      else
      {
         return -0.01846526;
      }
   }
}

double AQ_M4_Tree_2(const double &f[])
{
   if(f[38] <= 0.95688340)
   {
      if(f[36] <= 0.01916338)
      {
         if(f[10] <= -0.07619131)
         {
            if(f[14] <= -0.95903434)
            {
               return -0.01044336;
            }
            else
            {
               return 0.00158831;
            }
         }
         else
         {
            return 0.00704609;
         }
      }
      else
      {
         if(f[12] <= 11.15170990)
         {
            if(f[24] <= 1.18688932)
            {
               return 0.00077051;
            }
            else
            {
               return 0.01090105;
            }
         }
         else
         {
            if(f[12] <= 21.79987856)
            {
               return -0.00257409;
            }
            else
            {
               return 0.00070745;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.13157241)
      {
         if(f[31] <= -0.70384663)
         {
            return 0.01461909;
         }
         else
         {
            return -0.00169635;
         }
      }
      else
      {
         if(f[12] <= 41.23326923)
         {
            if(f[36] <= 0.02710940)
            {
               return -0.00460065;
            }
            else
            {
               return -0.02271755;
            }
         }
         else
         {
            return 0.00450464;
         }
      }
   }
}

double AQ_M4_Tree_3(const double &f[])
{
   if(f[13] <= 1.40971230)
   {
      if(f[38] <= 0.94331138)
      {
         if(f[21] <= 0.42830661)
         {
            return -0.00065420;
         }
         else
         {
            if(f[36] <= 0.01552173)
            {
               return 0.01550300;
            }
            else
            {
               return 0.00225019;
            }
         }
      }
      else
      {
         if(f[19] <= 0.13600791)
         {
            if(f[13] <= -0.27337796)
            {
               return -0.00965659;
            }
            else
            {
               return 0.00233831;
            }
         }
         else
         {
            if(f[12] <= 39.98827251)
            {
               return -0.01703766;
            }
            else
            {
               return 0.00481347;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[9] <= 17.36841455)
         {
            return 0.00000000;
         }
         else
         {
            return 0.01428800;
         }
      }
      else
      {
         if(f[38] <= 0.86046864)
         {
            if(f[18] <= -0.15305123)
            {
               return -0.00679539;
            }
            else
            {
               return 0.00706990;
            }
         }
         else
         {
            return -0.01093015;
         }
      }
   }
}

double AQ_M4_Tree_4(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[6] <= 63.20385272)
         {
            if(f[7] <= -0.05390597)
            {
               return 0.00052032;
            }
            else
            {
               return -0.00248906;
            }
         }
         else
         {
            return 0.02785555;
         }
      }
      else
      {
         if(f[7] <= 1.32769285)
         {
            if(f[37] <= 0.25881905)
            {
               return 0.00501886;
            }
            else
            {
               return 0.01641327;
            }
         }
         else
         {
            if(f[9] <= 32.70774186)
            {
               return -0.00219407;
            }
            else
            {
               return 0.00810097;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 26.52726825)
      {
         if(f[21] <= -0.06398105)
         {
            return 0.00000000;
         }
         else
         {
            return -0.02329069;
         }
      }
      else
      {
         if(f[10] <= 1.14600014)
         {
            if(f[37] <= 0.06540313)
            {
               return -0.01822543;
            }
            else
            {
               return 0.00108169;
            }
         }
         else
         {
            return 0.00885235;
         }
      }
   }
}

double AQ_M4_Tree_5(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[37] <= 0.07627944)
      {
         if(f[38] <= 0.71473537)
         {
            return -0.00202270;
         }
         else
         {
            if(f[30] <= 0.63749040)
            {
               return -0.00204359;
            }
            else
            {
               return -0.01832271;
            }
         }
      }
      else
      {
         if(f[12] <= 35.07261059)
         {
            if(f[36] <= 0.09335404)
            {
               return 0.00060500;
            }
            else
            {
               return -0.00541573;
            }
         }
         else
         {
            if(f[17] <= 0.17970950)
            {
               return 0.00165352;
            }
            else
            {
               return 0.01459740;
            }
         }
      }
   }
   else
   {
      if(f[13] <= 1.43851228)
      {
         if(f[13] <= 0.65606788)
         {
            if(f[37] <= 0.88186879)
            {
               return 0.00270147;
            }
            else
            {
               return 0.01655333;
            }
         }
         else
         {
            return -0.00044207;
         }
      }
      else
      {
         if(f[6] <= 12.19802508)
         {
            return -0.01455537;
         }
         else
         {
            return 0.00751806;
         }
      }
   }
}

double AQ_M4_Tree_6(const double &f[])
{
   if(f[13] <= 1.31589492)
   {
      if(f[38] <= 0.95032354)
      {
         if(f[36] <= 0.00708686)
         {
            return 0.00970619;
         }
         else
         {
            if(f[13] <= -0.08541882)
            {
               return -0.00150414;
            }
            else
            {
               return 0.00080900;
            }
         }
      }
      else
      {
         if(f[15] <= 1.36348229)
         {
            if(f[13] <= -0.29727415)
            {
               return -0.00752197;
            }
            else
            {
               return 0.00160799;
            }
         }
         else
         {
            return -0.01574458;
         }
      }
   }
   else
   {
      if(f[36] <= 0.02049795)
      {
         if(f[16] <= 7.80828422)
         {
            if(f[18] <= -0.08606410)
            {
               return 0.00298330;
            }
            else
            {
               return 0.02107261;
            }
         }
         else
         {
            return -0.00421949;
         }
      }
      else
      {
         if(f[10] <= 2.02018216)
         {
            if(f[9] <= 17.53486437)
            {
               return -0.00468024;
            }
            else
            {
               return 0.00812228;
            }
         }
         else
         {
            return -0.01568104;
         }
      }
   }
}

double AQ_M4_Tree_7(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[38] <= 0.87137608)
      {
         if(f[16] <= 7.99253257)
         {
            if(f[20] <= 13.13358353)
            {
               return -0.00772010;
            }
            else
            {
               return -0.00001611;
            }
         }
         else
         {
            if(f[34] <= 2.50408684)
            {
               return -0.02182851;
            }
            else
            {
               return -0.00124793;
            }
         }
      }
      else
      {
         if(f[19] <= -0.08275070)
         {
            return 0.00166894;
         }
         else
         {
            if(f[25] <= 0.53579973)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01673093;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.32483591)
      {
         if(f[12] <= 18.81097431)
         {
            if(f[20] <= 13.68586418)
            {
               return 0.00745960;
            }
            else
            {
               return -0.00478512;
            }
         }
         else
         {
            return 0.00173835;
         }
      }
      else
      {
         if(f[24] <= 1.72964627)
         {
            return 0.00615591;
         }
         else
         {
            return -0.00373644;
         }
      }
   }
}

double AQ_M4_Tree_8(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[7] <= 2.28156961)
      {
         if(f[10] <= -2.25349377)
         {
            if(f[30] <= 0.36443465)
            {
               return 0.00529861;
            }
            else
            {
               return -0.01292366;
            }
         }
         else
         {
            if(f[21] <= 0.21021911)
            {
               return -0.00093338;
            }
            else
            {
               return 0.00190295;
            }
         }
      }
      else
      {
         if(f[21] <= -0.06681051)
         {
            return 0.00063745;
         }
         else
         {
            if(f[23] <= 0.96512186)
            {
               return -0.02200274;
            }
            else
            {
               return -0.00382277;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01569988;
      }
      else
      {
         if(f[9] <= 17.53486437)
         {
            if(f[22] <= 0.12657242)
            {
               return 0.00966560;
            }
            else
            {
               return -0.00700137;
            }
         }
         else
         {
            if(f[9] <= 28.49931930)
            {
               return 0.01271300;
            }
            else
            {
               return 0.00370619;
            }
         }
      }
   }
}

double AQ_M4_Tree_9(const double &f[])
{
   if(f[13] <= 0.38285103)
   {
      if(f[10] <= 1.03211200)
      {
         if(f[37] <= 0.07627944)
         {
            if(f[12] <= 48.76256546)
            {
               return -0.00299341;
            }
            else
            {
               return 0.01444432;
            }
         }
         else
         {
            if(f[12] <= 35.07261059)
            {
               return -0.00052357;
            }
            else
            {
               return 0.00792119;
            }
         }
      }
      else
      {
         if(f[10] <= 1.46913271)
         {
            if(f[36] <= 0.11902616)
            {
               return -0.01439759;
            }
            else
            {
               return 0.00324930;
            }
         }
         else
         {
            return -0.00173496;
         }
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         return 0.01471288;
      }
      else
      {
         if(f[16] <= -3.11049579)
         {
            if(f[6] <= 36.82836427)
            {
               return -0.00100104;
            }
            else
            {
               return -0.01561237;
            }
         }
         else
         {
            if(f[7] <= 0.31524294)
            {
               return 0.00588068;
            }
            else
            {
               return 0.00064415;
            }
         }
      }
   }
}

double AQ_M4_Tree_10(const double &f[])
{
   if(f[13] <= 1.40971230)
   {
      if(f[7] <= 2.14023067)
      {
         if(f[37] <= 0.07627944)
         {
            if(f[38] <= 0.87137608)
            {
               return -0.00055060;
            }
            else
            {
               return -0.00775750;
            }
         }
         else
         {
            if(f[15] <= -0.64309616)
            {
               return -0.00287756;
            }
            else
            {
               return 0.00315056;
            }
         }
      }
      else
      {
         if(f[31] <= -0.60888020)
         {
            return 0.01132008;
         }
         else
         {
            if(f[15] <= 0.42626930)
            {
               return 0.00103430;
            }
            else
            {
               return -0.01497773;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01520089;
      }
      else
      {
         if(f[37] <= -0.00000000)
         {
            if(f[23] <= 0.92995420)
            {
               return 0.02183986;
            }
            else
            {
               return 0.00672079;
            }
         }
         else
         {
            if(f[24] <= 0.49716975)
            {
               return -0.01397521;
            }
            else
            {
               return 0.00405668;
            }
         }
      }
   }
}

double AQ_M4_Tree_11(const double &f[])
{
   if(f[24] <= 0.82157323)
   {
      if(f[30] <= 0.66707403)
      {
         if(f[31] <= 0.15386856)
         {
            if(f[24] <= 0.60587630)
            {
               return 0.00750266;
            }
            else
            {
               return -0.00080927;
            }
         }
         else
         {
            return -0.00255295;
         }
      }
      else
      {
         if(f[18] <= 0.31703465)
         {
            return -0.00556224;
         }
         else
         {
            return 0.00456028;
         }
      }
   }
   else
   {
      if(f[21] <= -0.16104624)
      {
         if(f[9] <= 36.30277819)
         {
            if(f[12] <= 10.49278294)
            {
               return 0.00827424;
            }
            else
            {
               return -0.00456401;
            }
         }
         else
         {
            return 0.00673360;
         }
      }
      else
      {
         if(f[36] <= 0.01850096)
         {
            if(f[12] <= 11.19643126)
            {
               return -0.01213762;
            }
            else
            {
               return 0.00703877;
            }
         }
         else
         {
            if(f[9] <= 35.25695325)
            {
               return 0.00174662;
            }
            else
            {
               return -0.00279387;
            }
         }
      }
   }
}

double AQ_M4_Tree_12(const double &f[])
{
   if(f[36] <= 0.01709296)
   {
      if(f[16] <= 1.67386526)
      {
         if(f[7] <= 0.06996080)
         {
            if(f[10] <= 0.08015007)
            {
               return -0.00075065;
            }
            else
            {
               return 0.00969897;
            }
         }
         else
         {
            if(f[12] <= 37.39221031)
            {
               return -0.01428712;
            }
            else
            {
               return 0.00947099;
            }
         }
      }
      else
      {
         if(f[23] <= 1.00884822)
         {
            return 0.01769392;
         }
         else
         {
            if(f[12] <= 16.06139824)
            {
               return -0.00878791;
            }
            else
            {
               return 0.00500610;
            }
         }
      }
   }
   else
   {
      if(f[37] <= 0.99940512)
      {
         if(f[12] <= 11.15170990)
         {
            if(f[33] <= 1.30185008)
            {
               return 0.00882709;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[12] <= 21.79987856)
            {
               return -0.00254974;
            }
            else
            {
               return 0.00045075;
            }
         }
      }
      else
      {
         return -0.00930707;
      }
   }
}

double AQ_M4_Tree_13(const double &f[])
{
   if(f[24] <= 0.82157323)
   {
      if(f[32] <= 0.00000000)
      {
         if(f[10] <= 1.28789162)
         {
            if(f[6] <= 28.31332940)
            {
               return 0.00272029;
            }
            else
            {
               return -0.00488758;
            }
         }
         else
         {
            return 0.00973048;
         }
      }
      else
      {
         if(f[12] <= 22.42369420)
         {
            if(f[10] <= 0.88753807)
            {
               return -0.00564575;
            }
            else
            {
               return -0.01680589;
            }
         }
         else
         {
            if(f[6] <= 17.43007500)
            {
               return -0.00838308;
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
      if(f[7] <= 2.14023067)
      {
         if(f[7] <= 0.99186397)
         {
            return 0.00045568;
         }
         else
         {
            if(f[12] <= 20.46853850)
            {
               return -0.00084404;
            }
            else
            {
               return 0.00777245;
            }
         }
      }
      else
      {
         if(f[21] <= -0.19137801)
         {
            return 0.01183256;
         }
         else
         {
            return -0.01048561;
         }
      }
   }
}

double AQ_M4_Tree_14(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[30] <= 0.65095266)
         {
            return -0.00101415;
         }
         else
         {
            if(f[36] <= 0.05572078)
            {
               return -0.00293082;
            }
            else
            {
               return -0.01195056;
            }
         }
      }
      else
      {
         if(f[13] <= -0.78281491)
         {
            return 0.00465440;
         }
         else
         {
            if(f[24] <= 0.70400320)
            {
               return -0.01063135;
            }
            else
            {
               return 0.00034947;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= 0.32706307)
         {
            if(f[36] <= 0.01530846)
            {
               return 0.01031230;
            }
            else
            {
               return 0.00124299;
            }
         }
         else
         {
            return -0.00317123;
         }
      }
      else
      {
         if(f[6] <= 37.79702530)
         {
            return 0.00897271;
         }
         else
         {
            if(f[27] <= 0.35185185)
            {
               return -0.00531881;
            }
            else
            {
               return 0.00733724;
            }
         }
      }
   }
}

double AQ_M4_Tree_15(const double &f[])
{
   if(f[36] <= 0.01899735)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[32] <= -0.68293291)
         {
            return -0.00770059;
         }
         else
         {
            if(f[16] <= 4.11477555)
            {
               return 0.00293156;
            }
            else
            {
               return -0.00962790;
            }
         }
      }
      else
      {
         if(f[20] <= 15.04248085)
         {
            return 0.01806825;
         }
         else
         {
            return 0.00516089;
         }
      }
   }
   else
   {
      if(f[38] <= 0.95032354)
      {
         if(f[10] <= 0.98492147)
         {
            return 0.00065548;
         }
         else
         {
            if(f[30] <= 0.83227810)
            {
               return 0.00060130;
            }
            else
            {
               return -0.00808038;
            }
         }
      }
      else
      {
         if(f[30] <= 0.60185185)
         {
            if(f[36] <= 0.02710940)
            {
               return -0.01256340;
            }
            else
            {
               return 0.00538871;
            }
         }
         else
         {
            if(f[16] <= -4.68699803)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01476479;
            }
         }
      }
   }
}

double AQ_M4_Tree_16(const double &f[])
{
   if(f[38] <= 0.86046864)
   {
      if(f[19] <= 0.38661643)
      {
         if(f[38] <= 0.18436925)
         {
            if(f[15] <= -0.26436236)
            {
               return -0.00341227;
            }
            else
            {
               return 0.00091005;
            }
         }
         else
         {
            if(f[10] <= -2.25349377)
            {
               return -0.01391158;
            }
            else
            {
               return 0.00295807;
            }
         }
      }
      else
      {
         return 0.00646070;
      }
   }
   else
   {
      if(f[19] <= 0.03744109)
      {
         if(f[10] <= 1.44492369)
         {
            if(f[19] <= -0.24828627)
            {
               return 0.00960035;
            }
            else
            {
               return -0.00322343;
            }
         }
         else
         {
            return 0.01499756;
         }
      }
      else
      {
         if(f[36] <= 0.03275876)
         {
            if(f[23] <= 0.97260270)
            {
               return 0.00598636;
            }
            else
            {
               return -0.00906395;
            }
         }
         else
         {
            if(f[36] <= 0.16204438)
            {
               return -0.01516304;
            }
            else
            {
               return 0.00418640;
            }
         }
      }
   }
}

double AQ_M4_Tree_17(const double &f[])
{
   if(f[7] <= 1.00811987)
   {
      if(f[7] <= 0.41638475)
      {
         if(f[11] <= 0.00000000)
         {
            if(f[6] <= 55.48705103)
            {
               return -0.00141481;
            }
            else
            {
               return 0.01115466;
            }
         }
         else
         {
            return 0.00273777;
         }
      }
      else
      {
         if(f[33] <= 1.15180044)
         {
            if(f[6] <= 33.57302422)
            {
               return -0.00883844;
            }
            else
            {
               return 0.00796146;
            }
         }
         else
         {
            if(f[10] <= 1.67247145)
            {
               return 0.00076676;
            }
            else
            {
               return -0.01383526;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 1.35427725)
      {
         if(f[24] <= 1.06177814)
         {
            return 0.00264021;
         }
         else
         {
            return 0.01719334;
         }
      }
      else
      {
         if(f[12] <= 39.98827251)
         {
            if(f[20] <= 19.66654861)
            {
               return -0.00763808;
            }
            else
            {
               return 0.00081171;
            }
         }
         else
         {
            return 0.01302881;
         }
      }
   }
}

double AQ_M4_Tree_18(const double &f[])
{
   if(f[13] <= 1.16663775)
   {
      if(f[36] <= 0.00708686)
      {
         return 0.01125451;
      }
      else
      {
         if(f[31] <= -0.81916801)
         {
            if(f[7] <= -0.98293203)
            {
               return -0.00492669;
            }
            else
            {
               return 0.00720241;
            }
         }
         else
         {
            if(f[38] <= 0.97854064)
            {
               return -0.00095465;
            }
            else
            {
               return -0.00802867;
            }
         }
      }
   }
   else
   {
      if(f[36] <= 0.01967232)
      {
         if(f[6] <= 37.06223619)
         {
            if(f[6] <= 13.55355561)
            {
               return -0.00662325;
            }
            else
            {
               return 0.01460530;
            }
         }
         else
         {
            return -0.00048332;
         }
      }
      else
      {
         if(f[20] <= 17.55185409)
         {
            if(f[22] <= 0.39786262)
            {
               return 0.00997545;
            }
            else
            {
               return -0.00132615;
            }
         }
         else
         {
            if(f[6] <= 22.07058069)
            {
               return -0.00549892;
            }
            else
            {
               return 0.00341228;
            }
         }
      }
   }
}

double AQ_M4_Tree_19(const double &f[])
{
   if(f[7] <= 2.28156961)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= 0.37427134)
         {
            if(f[36] <= 0.01530846)
            {
               return 0.00549529;
            }
            else
            {
               return -0.00003518;
            }
         }
         else
         {
            if(f[6] <= 33.98252651)
            {
               return -0.00415250;
            }
            else
            {
               return 0.00872957;
            }
         }
      }
      else
      {
         if(f[12] <= 21.86562774)
         {
            if(f[25] <= 0.83099140)
            {
               return 0.00390051;
            }
            else
            {
               return -0.00574531;
            }
         }
         else
         {
            if(f[12] <= 24.05398330)
            {
               return 0.01678360;
            }
            else
            {
               return 0.00440776;
            }
         }
      }
   }
   else
   {
      if(f[14] <= 0.51856697)
      {
         if(f[20] <= 22.72125973)
         {
            if(f[23] <= 0.77974670)
            {
               return 0.00253455;
            }
            else
            {
               return -0.01735303;
            }
         }
         else
         {
            return 0.01289589;
         }
      }
      else
      {
         return -0.01695639;
      }
   }
}

double AQ_M4_Tree_20(const double &f[])
{
   if(f[12] <= 21.79987856)
   {
      if(f[32] <= -0.15089656)
      {
         if(f[38] <= -0.37256074)
         {
            return -0.00186600;
         }
         else
         {
            return 0.00493504;
         }
      }
      else
      {
         if(f[9] <= 27.31976454)
         {
            if(f[38] <= -0.82531083)
            {
               return 0.00376542;
            }
            else
            {
               return -0.00336638;
            }
         }
         else
         {
            return -0.00901175;
         }
      }
   }
   else
   {
      if(f[11] <= 0.00000000)
      {
         if(f[38] <= 0.78661891)
         {
            return 0.00083833;
         }
         else
         {
            if(f[12] <= 46.65640832)
            {
               return -0.00938512;
            }
            else
            {
               return 0.01603817;
            }
         }
      }
      else
      {
         if(f[7] <= 1.04740386)
         {
            if(f[7] <= -0.01105315)
            {
               return 0.00445795;
            }
            else
            {
               return -0.00256734;
            }
         }
         else
         {
            if(f[6] <= 37.79702530)
            {
               return 0.01223992;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M4_Tree_21(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[7] <= 2.20508582)
      {
         if(f[34] <= 3.51316275)
         {
            if(f[21] <= -0.16843630)
            {
               return -0.00443618;
            }
            else
            {
               return -0.00028015;
            }
         }
         else
         {
            if(f[7] <= -0.47841824)
            {
               return -0.00020453;
            }
            else
            {
               return 0.00573658;
            }
         }
      }
      else
      {
         if(f[21] <= -0.18788629)
         {
            return 0.00845634;
         }
         else
         {
            if(f[13] <= 0.49357979)
            {
               return -0.01789611;
            }
            else
            {
               return -0.00250431;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01528849;
      }
      else
      {
         if(f[7] <= 1.02781443)
         {
            if(f[10] <= 1.75816899)
            {
               return 0.00536734;
            }
            else
            {
               return -0.00909582;
            }
         }
         else
         {
            if(f[6] <= 38.07831348)
            {
               return 0.01678828;
            }
            else
            {
               return -0.00357881;
            }
         }
      }
   }
}

double AQ_M4_Tree_22(const double &f[])
{
   if(f[13] <= 0.38285103)
   {
      if(f[36] <= 0.03201996)
      {
         if(f[9] <= 25.17981235)
         {
            return -0.00199886;
         }
         else
         {
            return 0.00435210;
         }
      }
      else
      {
         if(f[12] <= 48.63393147)
         {
            if(f[37] <= -0.02181489)
            {
               return -0.00555950;
            }
            else
            {
               return -0.00099181;
            }
         }
         else
         {
            if(f[38] <= 0.69930992)
            {
               return 0.00000682;
            }
            else
            {
               return 0.02793842;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.26932403)
      {
         if(f[24] <= 1.37549285)
         {
            if(f[23] <= 0.90375192)
            {
               return 0.01452002;
            }
            else
            {
               return 0.00514337;
            }
         }
         else
         {
            return -0.00137537;
         }
      }
      else
      {
         if(f[13] <= 0.61538914)
         {
            if(f[37] <= 0.88186879)
            {
               return 0.00369358;
            }
            else
            {
               return 0.01927275;
            }
         }
         else
         {
            return -0.00251601;
         }
      }
   }
}

double AQ_M4_Tree_23(const double &f[])
{
   if(f[13] <= 0.36815025)
   {
      if(f[23] <= 1.07524191)
      {
         if(f[7] <= 2.28156961)
         {
            if(f[38] <= 0.72982065)
            {
               return -0.00134963;
            }
            else
            {
               return -0.00582193;
            }
         }
         else
         {
            if(f[15] <= 0.65770129)
            {
               return 0.00000000;
            }
            else
            {
               return -0.02600252;
            }
         }
      }
      else
      {
         if(f[11] <= 0.00000000)
         {
            return 0.00233806;
         }
         else
         {
            if(f[31] <= -0.60888020)
            {
               return 0.01128451;
            }
            else
            {
               return -0.00893610;
            }
         }
      }
   }
   else
   {
      if(f[23] <= 1.20587731)
      {
         if(f[7] <= 1.00811987)
         {
            if(f[27] <= 0.10953905)
            {
               return 0.00527427;
            }
            else
            {
               return -0.00053143;
            }
         }
         else
         {
            if(f[6] <= 51.82560724)
            {
               return 0.00752154;
            }
            else
            {
               return -0.00910216;
            }
         }
      }
      else
      {
         return -0.00426082;
      }
   }
}

double AQ_M4_Tree_24(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[7] <= 2.01885379)
      {
         if(f[38] <= 0.77296446)
         {
            if(f[20] <= 12.88141537)
            {
               return -0.00676369;
            }
            else
            {
               return 0.00058212;
            }
         }
         else
         {
            if(f[12] <= 46.65640832)
            {
               return -0.00799785;
            }
            else
            {
               return 0.01760428;
            }
         }
      }
      else
      {
         return -0.01706453;
      }
   }
   else
   {
      if(f[34] <= 2.38036153)
      {
         if(f[20] <= 11.93463240)
         {
            return 0.00778525;
         }
         else
         {
            if(f[12] <= 21.09132405)
            {
               return -0.00248526;
            }
            else
            {
               return 0.00131859;
            }
         }
      }
      else
      {
         if(f[37] <= -0.83743053)
         {
            if(f[9] <= 16.54006017)
            {
               return -0.00303916;
            }
            else
            {
               return 0.01451299;
            }
         }
         else
         {
            if(f[10] <= -0.61538914)
            {
               return 0.01113754;
            }
            else
            {
               return 0.00064316;
            }
         }
      }
   }
}

double AQ_M4_Tree_25(const double &f[])
{
   if(f[13] <= 1.40971230)
   {
      if(f[7] <= 2.14023067)
      {
         if(f[37] <= 0.07627944)
         {
            if(f[18] <= -0.01570176)
            {
               return 0.00152774;
            }
            else
            {
               return -0.00348730;
            }
         }
         else
         {
            if(f[21] <= -0.16501238)
            {
               return -0.00235542;
            }
            else
            {
               return 0.00221043;
            }
         }
      }
      else
      {
         if(f[13] <= 0.34740447)
         {
            if(f[21] <= -0.07269774)
            {
               return 0.00186344;
            }
            else
            {
               return -0.01945665;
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
      if(f[37] <= -0.00000000)
      {
         if(f[9] <= 17.19652695)
         {
            return -0.00571860;
         }
         else
         {
            if(f[25] <= 0.90000000)
            {
               return 0.01785403;
            }
            else
            {
               return 0.00421079;
            }
         }
      }
      else
      {
         if(f[22] <= 0.16770954)
         {
            return 0.00664105;
         }
         else
         {
            return -0.00440997;
         }
      }
   }
}

double AQ_M4_Tree_26(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[38] <= 0.71473537)
         {
            return -0.00071845;
         }
         else
         {
            if(f[13] <= -0.08541882)
            {
               return -0.01296473;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[10] <= 0.99996663)
         {
            if(f[10] <= 0.10741285)
            {
               return 0.00000685;
            }
            else
            {
               return 0.00469671;
            }
         }
         else
         {
            return -0.00411322;
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[9] <= 17.19652695)
         {
            return -0.00468086;
         }
         else
         {
            return 0.01310747;
         }
      }
      else
      {
         if(f[22] <= 0.16571985)
         {
            if(f[18] <= -0.14985507)
            {
               return -0.00934304;
            }
            else
            {
               return 0.01244586;
            }
         }
         else
         {
            if(f[13] <= 1.46488066)
            {
               return 0.01562960;
            }
            else
            {
               return -0.00676715;
            }
         }
      }
   }
}

double AQ_M4_Tree_27(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[23] <= 1.13326312)
      {
         if(f[13] <= -0.29727415)
         {
            if(f[21] <= 0.18561453)
            {
               return -0.00455029;
            }
            else
            {
               return 0.00256501;
            }
         }
         else
         {
            if(f[16] <= -8.65661501)
            {
               return 0.01193399;
            }
            else
            {
               return 0.00012929;
            }
         }
      }
      else
      {
         if(f[15] <= -3.29345969)
         {
            return -0.00480147;
         }
         else
         {
            if(f[15] <= 0.31874859)
            {
               return 0.00580305;
            }
            else
            {
               return 0.00084665;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00549723;
      }
      else
      {
         if(f[9] <= 28.49931930)
         {
            if(f[12] <= 48.76256546)
            {
               return 0.01225103;
            }
            else
            {
               return -0.00209824;
            }
         }
         else
         {
            if(f[17] <= 0.23145662)
            {
               return 0.00685923;
            }
            else
            {
               return -0.00555440;
            }
         }
      }
   }
}

double AQ_M4_Tree_28(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[20] <= 12.60159924)
      {
         if(f[6] <= 22.38723505)
         {
            if(f[21] <= 0.16261511)
            {
               return -0.01917620;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[35] <= 1.44601064)
            {
               return -0.01471247;
            }
            else
            {
               return 0.00412697;
            }
         }
      }
      else
      {
         if(f[38] <= 0.82531083)
         {
            if(f[6] <= 60.68036220)
            {
               return 0.00025001;
            }
            else
            {
               return 0.02202398;
            }
         }
         else
         {
            if(f[19] <= -0.08275070)
            {
               return 0.00257026;
            }
            else
            {
               return -0.01055938;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 12.20827858)
      {
         return 0.00915823;
      }
      else
      {
         if(f[34] <= 0.70500727)
         {
            return -0.00181672;
         }
         else
         {
            if(f[36] <= 0.01967232)
            {
               return 0.00763607;
            }
            else
            {
               return 0.00107544;
            }
         }
      }
   }
}

double AQ_M4_Tree_29(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[10] <= -2.20036799)
      {
         if(f[21] <= -0.06398105)
         {
            return 0.00103693;
         }
         else
         {
            return -0.01315582;
         }
      }
      else
      {
         if(f[33] <= 0.92453610)
         {
            if(f[18] <= -0.01570176)
            {
               return 0.00331497;
            }
            else
            {
               return -0.00081858;
            }
         }
         else
         {
            if(f[10] <= 2.34538906)
            {
               return -0.00131231;
            }
            else
            {
               return -0.01269505;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[9] <= 17.19652695)
         {
            return -0.00508991;
         }
         else
         {
            if(f[21] <= 0.29775696)
            {
               return 0.01460582;
            }
            else
            {
               return 0.00015486;
            }
         }
      }
      else
      {
         if(f[37] <= 0.94331138)
         {
            if(f[24] <= 0.86451123)
            {
               return -0.01128989;
            }
            else
            {
               return 0.00023622;
            }
         }
         else
         {
            return 0.00843220;
         }
      }
   }
}

double AQ_M4_Tree_30(const double &f[])
{
   if(f[38] <= 0.94331138)
   {
      if(f[12] <= 21.79987856)
      {
         if(f[32] <= -0.15089656)
         {
            if(f[14] <= -0.95903434)
            {
               return -0.00202997;
            }
            else
            {
               return 0.00457921;
            }
         }
         else
         {
            if(f[9] <= 22.56126833)
            {
               return -0.00074984;
            }
            else
            {
               return -0.00723066;
            }
         }
      }
      else
      {
         if(f[7] <= 0.95367719)
         {
            if(f[7] <= -0.02342870)
            {
               return 0.00221422;
            }
            else
            {
               return -0.00262273;
            }
         }
         else
         {
            if(f[6] <= 54.25543416)
            {
               return 0.00547907;
            }
            else
            {
               return -0.01063438;
            }
         }
      }
   }
   else
   {
      if(f[29] <= -0.47116990)
      {
         return 0.00549086;
      }
      else
      {
         if(f[36] <= 0.02000937)
         {
            return 0.00312235;
         }
         else
         {
            if(f[23] <= 0.69799801)
            {
               return 0.00297495;
            }
            else
            {
               return -0.01154313;
            }
         }
      }
   }
}

double AQ_M4_Tree_31(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[13] <= -0.08541882)
      {
         if(f[16] <= 7.51429181)
         {
            if(f[37] <= 0.07627944)
            {
               return -0.00351742;
            }
            else
            {
               return 0.00094720;
            }
         }
         else
         {
            if(f[36] <= 0.02898476)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01870965;
            }
         }
      }
      else
      {
         if(f[24] <= 1.35263952)
         {
            if(f[37] <= -0.26932403)
            {
               return 0.00467397;
            }
            else
            {
               return 0.00005958;
            }
         }
         else
         {
            return -0.00402980;
         }
      }
   }
   else
   {
      if(f[10] <= -0.87841462)
      {
         return -0.00181747;
      }
      else
      {
         if(f[37] <= 0.61734245)
         {
            if(f[12] <= 29.35953571)
            {
               return 0.00477232;
            }
            else
            {
               return -0.00176610;
            }
         }
         else
         {
            if(f[17] <= -0.12310041)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01350749;
            }
         }
      }
   }
}

double AQ_M4_Tree_32(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[24] <= 0.78105624)
      {
         if(f[29] <= -0.90875566)
         {
            if(f[38] <= 0.24825247)
            {
               return -0.00402041;
            }
            else
            {
               return 0.00971762;
            }
         }
         else
         {
            if(f[38] <= -0.26932403)
            {
               return 0.00218270;
            }
            else
            {
               return -0.00468425;
            }
         }
      }
      else
      {
         if(f[15] <= -3.19591672)
         {
            return -0.00559967;
         }
         else
         {
            if(f[13] <= -1.84416092)
            {
               return 0.00801227;
            }
            else
            {
               return 0.00023928;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 17.53486437)
      {
         return -0.00491537;
      }
      else
      {
         if(f[10] <= 1.78743647)
         {
            if(f[18] <= -0.13676417)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01110574;
            }
         }
         else
         {
            if(f[21] <= 0.02343416)
            {
               return 0.00721766;
            }
            else
            {
               return -0.00736110;
            }
         }
      }
   }
}

double AQ_M4_Tree_33(const double &f[])
{
   if(f[12] <= 10.10108729)
   {
      if(f[10] <= -0.42027230)
      {
         if(f[6] <= 15.57552106)
         {
            return -0.02471246;
         }
         else
         {
            return 0.00468945;
         }
      }
      else
      {
         if(f[23] <= 0.86846890)
         {
            return -0.00254158;
         }
         else
         {
            if(f[34] <= 1.01220293)
            {
               return 0.00000000;
            }
            else
            {
               return 0.02186950;
            }
         }
      }
   }
   else
   {
      if(f[10] <= -2.49663689)
      {
         if(f[38] <= -0.77296446)
         {
            return 0.00695445;
         }
         else
         {
            if(f[24] <= 1.36050635)
            {
               return -0.02270702;
            }
            else
            {
               return 0.00070418;
            }
         }
      }
      else
      {
         if(f[12] <= 40.03281267)
         {
            if(f[7] <= 2.14023067)
            {
               return 0.00016178;
            }
            else
            {
               return -0.00769486;
            }
         }
         else
         {
            if(f[7] <= 1.12321455)
            {
               return 0.00175772;
            }
            else
            {
               return 0.01201988;
            }
         }
      }
   }
}

double AQ_M4_Tree_34(const double &f[])
{
   if(f[31] <= -0.72880362)
   {
      if(f[23] <= 0.92830636)
      {
         if(f[32] <= -0.34050864)
         {
            return -0.00596113;
         }
         else
         {
            return 0.00822747;
         }
      }
      else
      {
         if(f[19] <= -0.33208932)
         {
            return 0.00002794;
         }
         else
         {
            if(f[25] <= 0.37105088)
            {
               return -0.00579983;
            }
            else
            {
               return 0.01106858;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 2.28156961)
      {
         if(f[7] <= 1.02781443)
         {
            if(f[7] <= 0.41638475)
            {
               return -0.00011184;
            }
            else
            {
               return -0.00462520;
            }
         }
         else
         {
            if(f[7] <= 1.32769285)
            {
               return 0.00750210;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[21] <= 0.06530804)
         {
            if(f[25] <= 0.79739358)
            {
               return -0.01244197;
            }
            else
            {
               return 0.00458353;
            }
         }
         else
         {
            return -0.01523481;
         }
      }
   }
}

double AQ_M4_Tree_35(const double &f[])
{
   if(f[38] <= 0.96298784)
   {
      if(f[12] <= 21.86562774)
      {
         if(f[33] <= 1.97928628)
         {
            if(f[26] <= 1.04847959)
            {
               return 0.00003781;
            }
            else
            {
               return 0.00714859;
            }
         }
         else
         {
            if(f[34] <= 3.21561693)
            {
               return -0.00583837;
            }
            else
            {
               return 0.00106589;
            }
         }
      }
      else
      {
         if(f[7] <= 0.99186397)
         {
            if(f[38] <= 0.22706275)
            {
               return -0.00076586;
            }
            else
            {
               return 0.00332717;
            }
         }
         else
         {
            if(f[7] <= 2.01885379)
            {
               return 0.00749716;
            }
            else
            {
               return -0.00190546;
            }
         }
      }
   }
   else
   {
      if(f[30] <= 0.64178681)
      {
         if(f[31] <= 0.19468996)
         {
            return 0.00742928;
         }
         else
         {
            return -0.00402154;
         }
      }
      else
      {
         if(f[36] <= 0.02801505)
         {
            return -0.00206450;
         }
         else
         {
            return -0.01420118;
         }
      }
   }
}

double AQ_M4_Tree_36(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[20] <= 12.88141537)
      {
         if(f[12] <= 37.89944450)
         {
            return -0.01307840;
         }
         else
         {
            return 0.01203112;
         }
      }
      else
      {
         if(f[37] <= 0.13052619)
         {
            if(f[12] <= 13.97661798)
            {
               return 0.00594800;
            }
            else
            {
               return -0.00392108;
            }
         }
         else
         {
            if(f[12] <= 35.07261059)
            {
               return -0.00081899;
            }
            else
            {
               return 0.00917161;
            }
         }
      }
   }
   else
   {
      if(f[34] <= 2.32483591)
      {
         if(f[20] <= 17.55185409)
         {
            if(f[7] <= -1.80248546)
            {
               return 0.01899838;
            }
            else
            {
               return 0.00219989;
            }
         }
         else
         {
            if(f[16] <= 7.25693709)
            {
               return -0.00247795;
            }
            else
            {
               return 0.00760055;
            }
         }
      }
      else
      {
         if(f[23] <= 0.80565534)
         {
            return 0.01254653;
         }
         else
         {
            return 0.00281956;
         }
      }
   }
}

double AQ_M4_Tree_37(const double &f[])
{
   if(f[13] <= 1.15316143)
   {
      if(f[37] <= 0.00000000)
      {
         if(f[14] <= 0.38530775)
         {
            if(f[10] <= 1.38588715)
            {
               return 0.00002449;
            }
            else
            {
               return 0.01288858;
            }
         }
         else
         {
            if(f[36] <= 0.03743927)
            {
               return 0.00000000;
            }
            else
            {
               return -0.00704212;
            }
         }
      }
      else
      {
         if(f[10] <= 0.96178985)
         {
            if(f[15] <= -0.26436236)
            {
               return -0.00037565;
            }
            else
            {
               return 0.00432650;
            }
         }
         else
         {
            if(f[16] <= 0.63102633)
            {
               return -0.01135189;
            }
            else
            {
               return -0.00025998;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.29026741)
      {
         if(f[17] <= 0.31446540)
         {
            return 0.01128213;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[22] <= 0.16770954)
         {
            return 0.00536808;
         }
         else
         {
            return -0.00356359;
         }
      }
   }
}

double AQ_M4_Tree_38(const double &f[])
{
   if(f[7] <= 1.00811987)
   {
      if(f[7] <= 0.31524294)
      {
         if(f[7] <= -0.98293203)
         {
            if(f[16] <= -7.47805169)
            {
               return 0.00290779;
            }
            else
            {
               return -0.00389271;
            }
         }
         else
         {
            if(f[7] <= -0.65480980)
            {
               return 0.00489738;
            }
            else
            {
               return 0.00018823;
            }
         }
      }
      else
      {
         if(f[23] <= 1.29176442)
         {
            return -0.00417332;
         }
         else
         {
            return 0.00840084;
         }
      }
   }
   else
   {
      if(f[7] <= 2.20508582)
      {
         if(f[12] <= 22.67312301)
         {
            if(f[7] <= 1.35427725)
            {
               return 0.00461889;
            }
            else
            {
               return -0.00369148;
            }
         }
         else
         {
            if(f[12] <= 23.24265769)
            {
               return 0.02438321;
            }
            else
            {
               return 0.00472197;
            }
         }
      }
      else
      {
         if(f[29] <= 0.91178194)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01315508;
         }
      }
   }
}

double AQ_M4_Tree_39(const double &f[])
{
   if(f[36] <= 0.01916338)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[18] <= -0.05228272)
         {
            return -0.00669405;
         }
         else
         {
            return 0.00191788;
         }
      }
      else
      {
         if(f[9] <= 18.97894754)
         {
            if(f[10] <= 0.21316603)
            {
               return 0.01031510;
            }
            else
            {
               return -0.00371415;
            }
         }
         else
         {
            if(f[6] <= 26.84932061)
            {
               return 0.01541052;
            }
            else
            {
               return 0.00242237;
            }
         }
      }
   }
   else
   {
      if(f[32] <= -0.23739843)
      {
         if(f[38] <= 0.16288578)
         {
            return -0.00141935;
         }
         else
         {
            return 0.00548044;
         }
      }
      else
      {
         if(f[10] <= 0.61572545)
         {
            if(f[12] <= 35.07261059)
            {
               return -0.00152701;
            }
            else
            {
               return 0.00381008;
            }
         }
         else
         {
            if(f[38] <= -0.74455857)
            {
               return 0.00212889;
            }
            else
            {
               return -0.00804599;
            }
         }
      }
   }
}

double AQ_M4_Tree_40(const double &f[])
{
   if(f[19] <= 0.39247719)
   {
      if(f[22] <= 0.45729597)
      {
         if(f[10] <= -2.49663689)
         {
            return -0.00891066;
         }
         else
         {
            if(f[9] <= 56.61849616)
            {
               return 0.00064331;
            }
            else
            {
               return -0.01048658;
            }
         }
      }
      else
      {
         if(f[14] <= 1.68401083)
         {
            if(f[0] <= 0.77250000)
            {
               return 0.00046331;
            }
            else
            {
               return -0.00841374;
            }
         }
         else
         {
            return -0.01101260;
         }
      }
   }
   else
   {
      if(f[32] <= 3.11218837)
      {
         if(f[25] <= 0.62082922)
         {
            if(f[19] <= 0.46353417)
            {
               return -0.01597208;
            }
            else
            {
               return 0.00545947;
            }
         }
         else
         {
            if(f[0] <= 0.62050000)
            {
               return -0.00382160;
            }
            else
            {
               return 0.01097489;
            }
         }
      }
      else
      {
         if(f[25] <= 0.91150442)
         {
            return 0.00402813;
         }
         else
         {
            return -0.00977015;
         }
      }
   }
}

double AQ_M4_Tree_41(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[7] <= 2.28156961)
      {
         if(f[37] <= 0.13052619)
         {
            if(f[13] <= -0.08541882)
            {
               return -0.00302722;
            }
            else
            {
               return 0.00047535;
            }
         }
         else
         {
            if(f[15] <= -0.26436236)
            {
               return -0.00213605;
            }
            else
            {
               return 0.00282409;
            }
         }
      }
      else
      {
         if(f[31] <= 0.88155740)
         {
            return -0.00142524;
         }
         else
         {
            return -0.01870723;
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[9] <= 17.19652695)
         {
            return -0.00441841;
         }
         else
         {
            if(f[7] <= -0.69134482)
            {
               return 0.02497958;
            }
            else
            {
               return 0.00809045;
            }
         }
      }
      else
      {
         if(f[13] <= 1.46488066)
         {
            return 0.01331453;
         }
         else
         {
            if(f[22] <= 0.16770954)
            {
               return 0.00470466;
            }
            else
            {
               return -0.00582525;
            }
         }
      }
   }
}

double AQ_M4_Tree_42(const double &f[])
{
   if(f[13] <= -0.07641824)
   {
      if(f[16] <= 7.51429181)
      {
         if(f[6] <= 60.68036220)
         {
            if(f[21] <= 0.18561453)
            {
               return -0.00239804;
            }
            else
            {
               return 0.00271322;
            }
         }
         else
         {
            return 0.02091868;
         }
      }
      else
      {
         if(f[20] <= 40.29791516)
         {
            return -0.01852068;
         }
         else
         {
            return 0.00091268;
         }
      }
   }
   else
   {
      if(f[13] <= -0.01690520)
      {
         if(f[12] <= 18.91861358)
         {
            return 0.00042348;
         }
         else
         {
            if(f[16] <= 6.26840907)
            {
               return 0.02075653;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[20] <= 15.32655402)
         {
            if(f[12] <= 27.90935638)
            {
               return 0.00761391;
            }
            else
            {
               return -0.00166265;
            }
         }
         else
         {
            if(f[9] <= 11.99143560)
            {
               return -0.00744582;
            }
            else
            {
               return 0.00014221;
            }
         }
      }
   }
}

double AQ_M4_Tree_43(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= -0.05390597)
         {
            if(f[6] <= 14.95485376)
            {
               return -0.00304688;
            }
            else
            {
               return 0.00202719;
            }
         }
         else
         {
            if(f[23] <= 1.13029488)
            {
               return -0.00303708;
            }
            else
            {
               return 0.00256296;
            }
         }
      }
      else
      {
         if(f[7] <= 1.32769285)
         {
            if(f[38] <= 0.71473537)
            {
               return 0.00973121;
            }
            else
            {
               return -0.00153727;
            }
         }
         else
         {
            if(f[9] <= 25.45027746)
            {
               return -0.00580305;
            }
            else
            {
               return 0.00499957;
            }
         }
      }
   }
   else
   {
      if(f[29] <= 0.92608201)
      {
         if(f[37] <= -0.60003554)
         {
            return -0.01176013;
         }
         else
         {
            return 0.00356929;
         }
      }
      else
      {
         if(f[22] <= 0.19731443)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01737051;
         }
      }
   }
}

double AQ_M4_Tree_44(const double &f[])
{
   if(f[37] <= 0.13052619)
   {
      if(f[13] <= 1.06788181)
      {
         if(f[29] <= -0.90875566)
         {
            if(f[24] <= 0.60587630)
            {
               return 0.01530456;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[7] <= -2.29141965)
            {
               return 0.00909424;
            }
            else
            {
               return -0.00378744;
            }
         }
      }
      else
      {
         if(f[9] <= 17.19652695)
         {
            return -0.00753007;
         }
         else
         {
            if(f[37] <= -0.00000000)
            {
               return 0.00736793;
            }
            else
            {
               return -0.00865707;
            }
         }
      }
   }
   else
   {
      if(f[15] <= 0.97661925)
      {
         if(f[13] <= 0.65606788)
         {
            return 0.00076525;
         }
         else
         {
            return -0.00430318;
         }
      }
      else
      {
         if(f[12] <= 34.03533333)
         {
            if(f[18] <= 0.17675804)
            {
               return -0.00066331;
            }
            else
            {
               return 0.00632387;
            }
         }
         else
         {
            return 0.00985891;
         }
      }
   }
}

double AQ_M4_Tree_45(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[38] <= 0.87137608)
         {
            if(f[12] <= 13.97661798)
            {
               return 0.00483443;
            }
            else
            {
               return -0.00312407;
            }
         }
         else
         {
            if(f[29] <= -0.53646820)
            {
               return 0.00054856;
            }
            else
            {
               return -0.01517130;
            }
         }
      }
      else
      {
         if(f[12] <= 35.07261059)
         {
            if(f[12] <= 32.93945010)
            {
               return 0.00020334;
            }
            else
            {
               return -0.01229654;
            }
         }
         else
         {
            if(f[17] <= 0.04593949)
            {
               return -0.00045058;
            }
            else
            {
               return 0.01471636;
            }
         }
      }
   }
   else
   {
      if(f[33] <= 0.05847179)
      {
         return -0.00791692;
      }
      else
      {
         if(f[12] <= 10.10108729)
         {
            return 0.00905713;
         }
         else
         {
            if(f[12] <= 21.09132405)
            {
               return -0.00129357;
            }
            else
            {
               return 0.00261655;
            }
         }
      }
   }
}

double AQ_M4_Tree_46(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[7] <= 2.28156961)
      {
         if(f[15] <= 3.36557217)
         {
            if(f[7] <= 1.02781443)
            {
               return -0.00119946;
            }
            else
            {
               return 0.00232048;
            }
         }
         else
         {
            if(f[38] <= -0.26932403)
            {
               return 0.01623702;
            }
            else
            {
               return -0.00505316;
            }
         }
      }
      else
      {
         if(f[10] <= 1.95932666)
         {
            if(f[20] <= 22.72125973)
            {
               return -0.02282517;
            }
            else
            {
               return -0.00024153;
            }
         }
         else
         {
            return 0.00245140;
         }
      }
   }
   else
   {
      if(f[26] <= 1.65906922)
      {
         if(f[36] <= 0.02959182)
         {
            return 0.00776788;
         }
         else
         {
            if(f[6] <= 37.06223619)
            {
               return 0.00363579;
            }
            else
            {
               return -0.00633886;
            }
         }
      }
      else
      {
         if(f[12] <= 29.35953571)
         {
            return 0.00137489;
         }
         else
         {
            return -0.00835411;
         }
      }
   }
}

double AQ_M4_Tree_47(const double &f[])
{
   if(f[13] <= 1.40971230)
   {
      if(f[34] <= 2.97476882)
      {
         if(f[16] <= 7.80828422)
         {
            if(f[37] <= 0.07627944)
            {
               return -0.00202474;
            }
            else
            {
               return 0.00082664;
            }
         }
         else
         {
            if(f[13] <= -0.04833708)
            {
               return -0.01945923;
            }
            else
            {
               return 0.00099756;
            }
         }
      }
      else
      {
         if(f[13] <= -0.45227088)
         {
            if(f[37] <= -0.08715574)
            {
               return -0.00627851;
            }
            else
            {
               return 0.00262619;
            }
         }
         else
         {
            if(f[37] <= -0.83743053)
            {
               return 0.01154672;
            }
            else
            {
               return 0.00179244;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.09801131)
      {
         if(f[12] <= 48.76256546)
         {
            return 0.00946473;
         }
         else
         {
            return -0.00557926;
         }
      }
      else
      {
         if(f[31] <= 1.27119749)
         {
            return -0.00175670;
         }
         else
         {
            return 0.00917939;
         }
      }
   }
}

double AQ_M4_Tree_48(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[20] <= 38.57103077)
      {
         if(f[0] <= 0.69850000)
         {
            return -0.00243463;
         }
         else
         {
            return -0.00016926;
         }
      }
      else
      {
         if(f[13] <= -0.07641824)
         {
            if(f[20] <= 40.73520576)
            {
               return 0.00831164;
            }
            else
            {
               return -0.00320375;
            }
         }
         else
         {
            if(f[9] <= 12.43537455)
            {
               return -0.01043783;
            }
            else
            {
               return 0.00749015;
            }
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[23] <= 0.76071840)
         {
            return 0.02818425;
         }
         else
         {
            if(f[25] <= 0.90000000)
            {
               return 0.00900428;
            }
            else
            {
               return -0.00256860;
            }
         }
      }
      else
      {
         if(f[37] <= 0.93585025)
         {
            if(f[13] <= 1.46488066)
            {
               return 0.01098761;
            }
            else
            {
               return -0.00626041;
            }
         }
         else
         {
            return 0.00817172;
         }
      }
   }
}

double AQ_M4_Tree_49(const double &f[])
{
   if(f[13] <= 0.38285103)
   {
      if(f[12] <= 11.39908445)
      {
         if(f[11] <= 0.00000000)
         {
            if(f[15] <= -2.82011118)
            {
               return -0.00926620;
            }
            else
            {
               return 0.00838066;
            }
         }
         else
         {
            return -0.00525677;
         }
      }
      else
      {
         return -0.00112047;
      }
   }
   else
   {
      if(f[37] <= -0.29026741)
      {
         if(f[23] <= 0.90529329)
         {
            if(f[19] <= 0.24776409)
            {
               return 0.01564574;
            }
            else
            {
               return -0.00667917;
            }
         }
         else
         {
            if(f[10] <= 0.87175624)
            {
               return -0.00057645;
            }
            else
            {
               return 0.00742615;
            }
         }
      }
      else
      {
         if(f[9] <= 25.33484460)
         {
            if(f[9] <= 23.01019772)
            {
               return 0.00134230;
            }
            else
            {
               return 0.01154486;
            }
         }
         else
         {
            if(f[13] <= 0.65606788)
            {
               return 0.00502384;
            }
            else
            {
               return -0.00503702;
            }
         }
      }
   }
}

double AQ_M4_Tree_50(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[10] <= 1.03211200)
      {
         if(f[13] <= -0.84646106)
         {
            return 0.00165861;
         }
         else
         {
            if(f[6] <= 14.51776995)
            {
               return -0.00786948;
            }
            else
            {
               return -0.00072810;
            }
         }
      }
      else
      {
         if(f[10] <= 1.46913271)
         {
            if(f[36] <= 0.11902616)
            {
               return -0.01563323;
            }
            else
            {
               return 0.00340407;
            }
         }
         else
         {
            if(f[38] <= -0.83743053)
            {
               return 0.01301251;
            }
            else
            {
               return -0.00389548;
            }
         }
      }
   }
   else
   {
      if(f[20] <= 12.20827858)
      {
         return 0.00991141;
      }
      else
      {
         if(f[12] <= 19.17110839)
         {
            if(f[6] <= 16.41426414)
            {
               return 0.00903357;
            }
            else
            {
               return -0.00724929;
            }
         }
         else
         {
            if(f[12] <= 23.16461169)
            {
               return 0.00795666;
            }
            else
            {
               return 0.00015336;
            }
         }
      }
   }
}

double AQ_M4_Tree_51(const double &f[])
{
   if(f[13] <= 1.15316143)
   {
      if(f[13] <= 1.12638495)
      {
         if(f[36] <= 0.00708686)
         {
            return 0.01139361;
         }
         else
         {
            if(f[37] <= 0.99988101)
            {
               return -0.00073219;
            }
            else
            {
               return -0.00913750;
            }
         }
      }
      else
      {
         return -0.02029015;
      }
   }
   else
   {
      if(f[9] <= 18.31980472)
      {
         if(f[8] <= 0.00000000)
         {
            if(f[6] <= 26.06863486)
            {
               return 0.00869768;
            }
            else
            {
               return -0.01461277;
            }
         }
         else
         {
            if(f[23] <= 0.97551893)
            {
               return -0.01718069;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[37] <= -0.29026741)
         {
            if(f[6] <= 38.07831348)
            {
               return 0.01164450;
            }
            else
            {
               return -0.00050548;
            }
         }
         else
         {
            if(f[9] <= 25.17981235)
            {
               return 0.00790944;
            }
            else
            {
               return -0.00221555;
            }
         }
      }
   }
}

double AQ_M4_Tree_52(const double &f[])
{
   if(f[24] <= 0.86038991)
   {
      if(f[30] <= 0.40687029)
      {
         if(f[24] <= 0.43344664)
         {
            if(f[33] <= 1.11222791)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01549166;
            }
         }
         else
         {
            if(f[37] <= -0.20576497)
            {
               return 0.00366450;
            }
            else
            {
               return -0.00311492;
            }
         }
      }
      else
      {
         if(f[37] <= 0.15212339)
         {
            if(f[6] <= 38.66063944)
            {
               return -0.00627898;
            }
            else
            {
               return 0.00349155;
            }
         }
         else
         {
            if(f[10] <= 1.20769091)
            {
               return 0.00233313;
            }
            else
            {
               return -0.00858879;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.38661643)
      {
         if(f[22] <= 0.46583851)
         {
            return 0.00162067;
         }
         else
         {
            if(f[30] <= 0.84684685)
            {
               return -0.00158269;
            }
            else
            {
               return -0.01057959;
            }
         }
      }
      else
      {
         return 0.00572680;
      }
   }
}

double AQ_M4_Tree_53(const double &f[])
{
   if(f[36] <= 0.02032601)
   {
      if(f[29] <= -0.29843519)
      {
         if(f[10] <= -0.07619131)
         {
            if(f[10] <= -1.02806911)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01225036;
            }
         }
         else
         {
            if(f[7] <= 0.08279457)
            {
               return 0.01171071;
            }
            else
            {
               return -0.00211581;
            }
         }
      }
      else
      {
         return 0.00467009;
      }
   }
   else
   {
      if(f[38] <= 0.94331138)
      {
         if(f[13] <= 0.38285103)
         {
            if(f[13] <= 0.20570843)
            {
               return -0.00055927;
            }
            else
            {
               return -0.00600397;
            }
         }
         else
         {
            if(f[36] <= 0.03275876)
            {
               return -0.00297631;
            }
            else
            {
               return 0.00354477;
            }
         }
      }
      else
      {
         if(f[30] <= 0.59722222)
         {
            return 0.00180587;
         }
         else
         {
            if(f[6] <= 33.77673691)
            {
               return -0.01402369;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M4_Tree_54(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[16] <= 7.51429181)
      {
         if(f[20] <= 12.88141537)
         {
            if(f[12] <= 37.89944450)
            {
               return -0.00967476;
            }
            else
            {
               return 0.01147597;
            }
         }
         else
         {
            if(f[18] <= 0.13514552)
            {
               return -0.00100339;
            }
            else
            {
               return 0.00285711;
            }
         }
      }
      else
      {
         return -0.01135194;
      }
   }
   else
   {
      if(f[34] <= 2.32483591)
      {
         if(f[20] <= 11.93463240)
         {
            if(f[24] <= 0.71971330)
            {
               return -0.00191995;
            }
            else
            {
               return 0.01312536;
            }
         }
         else
         {
            if(f[12] <= 13.97661798)
            {
               return -0.00424665;
            }
            else
            {
               return 0.00063574;
            }
         }
      }
      else
      {
         if(f[37] <= -0.74455857)
         {
            if(f[18] <= 0.09647755)
            {
               return 0.01557183;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00229010;
         }
      }
   }
}

double AQ_M4_Tree_55(const double &f[])
{
   if(f[38] <= 0.94331138)
   {
      if(f[26] <= 1.00111806)
      {
         if(f[15] <= 3.88524641)
         {
            if(f[12] <= 21.79987856)
            {
               return -0.00209252;
            }
            else
            {
               return 0.00026342;
            }
         }
         else
         {
            if(f[38] <= 0.00000000)
            {
               return 0.01317284;
            }
            else
            {
               return -0.00489485;
            }
         }
      }
      else
      {
         if(f[33] <= 0.06610468)
         {
            return -0.00932446;
         }
         else
         {
            return 0.00293168;
         }
      }
   }
   else
   {
      if(f[15] <= 1.13606293)
      {
         if(f[10] <= 1.44492369)
         {
            if(f[10] <= 0.49013221)
            {
               return 0.00070073;
            }
            else
            {
               return -0.01220704;
            }
         }
         else
         {
            return 0.01285684;
         }
      }
      else
      {
         if(f[34] <= 0.43434855)
         {
            return 0.00000000;
         }
         else
         {
            if(f[12] <= 40.47839997)
            {
               return -0.01516387;
            }
            else
            {
               return 0.00023830;
            }
         }
      }
   }
}

double AQ_M4_Tree_56(const double &f[])
{
   if(f[7] <= 1.02781443)
   {
      if(f[7] <= 0.31524294)
      {
         if(f[6] <= 60.68036220)
         {
            if(f[7] <= -0.96453933)
            {
               return -0.00153669;
            }
            else
            {
               return 0.00154909;
            }
         }
         else
         {
            return 0.01808445;
         }
      }
      else
      {
         if(f[12] <= 9.71006745)
         {
            return 0.01356760;
         }
         else
         {
            return -0.00333969;
         }
      }
   }
   else
   {
      if(f[7] <= 1.37563967)
      {
         if(f[6] <= 23.22117836)
         {
            return 0.01395093;
         }
         else
         {
            if(f[10] <= -0.34633788)
            {
               return 0.01696393;
            }
            else
            {
               return 0.00014689;
            }
         }
      }
      else
      {
         if(f[13] <= -0.08541882)
         {
            if(f[36] <= 0.02141979)
            {
               return 0.00808930;
            }
            else
            {
               return -0.00996311;
            }
         }
         else
         {
            if(f[6] <= 60.68036220)
            {
               return 0.00378470;
            }
            else
            {
               return -0.01962316;
            }
         }
      }
   }
}

double AQ_M4_Tree_57(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= -0.05390597)
         {
            if(f[33] <= 0.95103034)
            {
               return 0.00308171;
            }
            else
            {
               return -0.00039022;
            }
         }
         else
         {
            if(f[10] <= -1.21688905)
            {
               return 0.00370166;
            }
            else
            {
               return -0.00313637;
            }
         }
      }
      else
      {
         if(f[9] <= 37.14246697)
         {
            if(f[38] <= 0.54643492)
            {
               return 0.00444886;
            }
            else
            {
               return -0.00524186;
            }
         }
         else
         {
            if(f[9] <= 52.67148357)
            {
               return 0.01079534;
            }
            else
            {
               return -0.00175460;
            }
         }
      }
   }
   else
   {
      if(f[31] <= -0.60888020)
      {
         return 0.01055855;
      }
      else
      {
         if(f[33] <= 1.25487977)
         {
            return -0.00103735;
         }
         else
         {
            if(f[23] <= 0.96089080)
            {
               return -0.01715455;
            }
            else
            {
               return -0.00266397;
            }
         }
      }
   }
}

double AQ_M4_Tree_58(const double &f[])
{
   if(f[38] <= 0.97854064)
   {
      if(f[12] <= 10.62313063)
      {
         if(f[33] <= 1.87653954)
         {
            if(f[23] <= 0.87027512)
            {
               return -0.00386377;
            }
            else
            {
               return 0.01406002;
            }
         }
         else
         {
            if(f[7] <= 0.11986722)
            {
               return -0.00959022;
            }
            else
            {
               return 0.00459772;
            }
         }
      }
      else
      {
         if(f[38] <= 0.22706275)
         {
            if(f[15] <= -0.26436236)
            {
               return -0.00334677;
            }
            else
            {
               return 0.00084745;
            }
         }
         else
         {
            if(f[17] <= -0.08399431)
            {
               return 0.00402059;
            }
            else
            {
               return -0.00028308;
            }
         }
      }
   }
   else
   {
      if(f[14] <= 0.55210906)
      {
         if(f[33] <= 0.99026646)
         {
            return -0.00718296;
         }
         else
         {
            if(f[9] <= 37.79703854)
            {
               return 0.00878589;
            }
            else
            {
               return -0.00810353;
            }
         }
      }
      else
      {
         return -0.01552593;
      }
   }
}

double AQ_M4_Tree_59(const double &f[])
{
   if(f[31] <= -0.60888020)
   {
      if(f[23] <= 1.03438326)
      {
         if(f[7] <= 0.64356435)
         {
            if(f[6] <= 21.61924231)
            {
               return 0.00203056;
            }
            else
            {
               return -0.00713052;
            }
         }
         else
         {
            return 0.00672207;
         }
      }
      else
      {
         return 0.00728141;
      }
   }
   else
   {
      if(f[7] <= 2.14023067)
      {
         if(f[13] <= 1.15316143)
         {
            if(f[37] <= 0.00000000)
            {
               return -0.00236257;
            }
            else
            {
               return 0.00082370;
            }
         }
         else
         {
            if(f[36] <= 0.01950700)
            {
               return 0.00738971;
            }
            else
            {
               return 0.00075236;
            }
         }
      }
      else
      {
         if(f[10] <= 1.85258284)
         {
            if(f[36] <= 0.03432043)
            {
               return -0.00056074;
            }
            else
            {
               return -0.01695507;
            }
         }
         else
         {
            if(f[12] <= 33.13184768)
            {
               return -0.00626792;
            }
            else
            {
               return 0.00975417;
            }
         }
      }
   }
}

double AQ_M4_Tree_60(const double &f[])
{
   if(f[31] <= -0.60888020)
   {
      if(f[16] <= -4.34291514)
      {
         return -0.00199331;
      }
      else
      {
         if(f[23] <= 0.99556204)
         {
            if(f[36] <= 0.08778516)
            {
               return -0.00288973;
            }
            else
            {
               return 0.00775223;
            }
         }
         else
         {
            return 0.00818091;
         }
      }
   }
   else
   {
      if(f[21] <= 0.21347058)
      {
         if(f[23] <= 0.80565534)
         {
            if(f[24] <= 0.54081323)
            {
               return -0.00354048;
            }
            else
            {
               return 0.00330090;
            }
         }
         else
         {
            if(f[27] <= 0.15384615)
            {
               return -0.00000471;
            }
            else
            {
               return -0.00275196;
            }
         }
      }
      else
      {
         if(f[38] <= 0.96298784)
         {
            if(f[27] <= 0.20512821)
            {
               return -0.00001574;
            }
            else
            {
               return 0.00539457;
            }
         }
         else
         {
            if(f[32] <= 0.54934240)
            {
               return 0.00166736;
            }
            else
            {
               return -0.01372095;
            }
         }
      }
   }
}

double AQ_M4_Tree_61(const double &f[])
{
   if(f[0] <= 0.86950000)
   {
      if(f[38] <= 0.98658463)
      {
         if(f[34] <= 0.71149919)
         {
            if(f[32] <= -2.79141662)
            {
               return 0.01005121;
            }
            else
            {
               return -0.00104563;
            }
         }
         else
         {
            if(f[28] <= 1.85505538)
            {
               return -0.00246492;
            }
            else
            {
               return 0.00182588;
            }
         }
      }
      else
      {
         if(f[29] <= 1.09300980)
         {
            return -0.00048917;
         }
         else
         {
            return -0.01581108;
         }
      }
   }
   else
   {
      if(f[24] <= 1.04950914)
      {
         if(f[22] <= 0.30402930)
         {
            if(f[32] <= 0.95229010)
            {
               return -0.00411525;
            }
            else
            {
               return -0.02220797;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[20] <= 14.75086330)
         {
            return 0.01119530;
         }
         else
         {
            if(f[29] <= 0.00000000)
            {
               return 0.00670123;
            }
            else
            {
               return -0.00598928;
            }
         }
      }
   }
}

double AQ_M4_Tree_62(const double &f[])
{
   if(f[36] <= 0.01899735)
   {
      if(f[21] <= -0.16501238)
      {
         if(f[36] <= 0.01816829)
         {
            if(f[36] <= 0.01008604)
            {
               return 0.00183907;
            }
            else
            {
               return -0.00741289;
            }
         }
         else
         {
            return 0.00953038;
         }
      }
      else
      {
         if(f[12] <= 11.19643126)
         {
            return -0.00893855;
         }
         else
         {
            if(f[33] <= 2.63189222)
            {
               return 0.00682803;
            }
            else
            {
               return 0.00021292;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 11.15170990)
      {
         if(f[33] <= 1.81821770)
         {
            return 0.00694990;
         }
         else
         {
            if(f[22] <= 0.43108698)
            {
               return -0.00410246;
            }
            else
            {
               return 0.00941099;
            }
         }
      }
      else
      {
         if(f[18] <= -0.06971349)
         {
            return 0.00096112;
         }
         else
         {
            if(f[12] <= 21.79987856)
            {
               return -0.00435826;
            }
            else
            {
               return -0.00046625;
            }
         }
      }
   }
}

double AQ_M4_Tree_63(const double &f[])
{
   if(f[12] <= 10.77858741)
   {
      if(f[33] <= 1.16289973)
      {
         return 0.00907815;
      }
      else
      {
         if(f[38] <= -0.29026741)
         {
            if(f[30] <= 0.65481443)
            {
               return -0.00405204;
            }
            else
            {
               return 0.01279280;
            }
         }
         else
         {
            return -0.00523419;
         }
      }
   }
   else
   {
      if(f[12] <= 21.79987856)
      {
         if(f[32] <= -0.15089656)
         {
            if(f[38] <= -0.70710678)
            {
               return -0.00370450;
            }
            else
            {
               return 0.00344783;
            }
         }
         else
         {
            if(f[38] <= -0.49049438)
            {
               return 0.00023513;
            }
            else
            {
               return -0.00564440;
            }
         }
      }
      else
      {
         if(f[32] <= 0.83138863)
         {
            if(f[12] <= 22.43676111)
            {
               return 0.00856949;
            }
            else
            {
               return -0.00125190;
            }
         }
         else
         {
            if(f[37] <= 0.61734245)
            {
               return 0.00019899;
            }
            else
            {
               return 0.00582219;
            }
         }
      }
   }
}

double AQ_M4_Tree_64(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[37] <= 0.13052619)
      {
         if(f[12] <= 13.97661798)
         {
            if(f[13] <= -0.13810080)
            {
               return 0.00572728;
            }
            else
            {
               return -0.01240228;
            }
         }
         else
         {
            if(f[30] <= 0.65095266)
            {
               return -0.00133184;
            }
            else
            {
               return -0.00853303;
            }
         }
      }
      else
      {
         if(f[12] <= 35.07261059)
         {
            if(f[12] <= 32.87473546)
            {
               return 0.00057507;
            }
            else
            {
               return -0.01269441;
            }
         }
         else
         {
            if(f[17] <= 0.06118148)
            {
               return -0.00129408;
            }
            else
            {
               return 0.01241153;
            }
         }
      }
   }
   else
   {
      if(f[22] <= 0.19731443)
      {
         return 0.00278832;
      }
      else
      {
         if(f[13] <= -0.01690520)
         {
            if(f[6] <= 20.94623190)
            {
               return 0.02335223;
            }
            else
            {
               return 0.00133714;
            }
         }
         else
         {
            return -0.00090515;
         }
      }
   }
}

double AQ_M4_Tree_65(const double &f[])
{
   if(f[12] <= 10.10108729)
   {
      if(f[13] <= -0.50590383)
      {
         return -0.01317842;
      }
      else
      {
         if(f[35] <= 1.22638053)
         {
            return -0.00102176;
         }
         else
         {
            if(f[34] <= 0.42561928)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01332068;
            }
         }
      }
   }
   else
   {
      if(f[10] <= -2.25349377)
      {
         if(f[14] <= 0.33001616)
         {
            if(f[28] <= 2.57950366)
            {
               return -0.00526899;
            }
            else
            {
               return 0.01149210;
            }
         }
         else
         {
            if(f[38] <= -0.74455857)
            {
               return -0.00105164;
            }
            else
            {
               return -0.02004460;
            }
         }
      }
      else
      {
         if(f[13] <= 1.43851228)
         {
            if(f[10] <= 1.03211200)
            {
               return 0.00033869;
            }
            else
            {
               return -0.00271132;
            }
         }
         else
         {
            if(f[9] <= 17.53486437)
            {
               return -0.00770415;
            }
            else
            {
               return 0.00540968;
            }
         }
      }
   }
}

double AQ_M4_Tree_66(const double &f[])
{
   if(f[36] <= 0.01916338)
   {
      if(f[28] <= 2.06250000)
      {
         return -0.00269670;
      }
      else
      {
         if(f[21] <= 0.15207565)
         {
            return 0.00186601;
         }
         else
         {
            if(f[33] <= 1.18592030)
            {
               return 0.01444292;
            }
            else
            {
               return 0.00161207;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.98492147)
      {
         if(f[37] <= 0.05451126)
         {
            if(f[13] <= -0.52215592)
            {
               return -0.00513168;
            }
            else
            {
               return 0.00012416;
            }
         }
         else
         {
            if(f[13] <= -1.48682068)
            {
               return 0.00908561;
            }
            else
            {
               return 0.00115782;
            }
         }
      }
      else
      {
         if(f[30] <= 0.84684685)
         {
            if(f[37] <= -0.00000000)
            {
               return 0.00363300;
            }
            else
            {
               return -0.00404262;
            }
         }
         else
         {
            if(f[20] <= 30.13940512)
            {
               return -0.01094934;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
   }
}

double AQ_M4_Tree_67(const double &f[])
{
   if(f[10] <= -2.25349377)
   {
      if(f[21] <= -0.06398105)
      {
         if(f[35] <= 1.65441200)
         {
            return 0.01283179;
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         if(f[38] <= -0.78661891)
         {
            return -0.00036354;
         }
         else
         {
            return -0.01908350;
         }
      }
   }
   else
   {
      if(f[10] <= -1.54564778)
      {
         if(f[7] <= -0.50422407)
         {
            if(f[6] <= 17.09801347)
            {
               return -0.01218160;
            }
            else
            {
               return 0.00422723;
            }
         }
         else
         {
            if(f[22] <= 0.10036089)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01450131;
            }
         }
      }
      else
      {
         if(f[10] <= -1.46873946)
         {
            if(f[33] <= 1.91235922)
            {
               return -0.01939303;
            }
            else
            {
               return 0.00095632;
            }
         }
         else
         {
            if(f[7] <= -0.29519509)
            {
               return 0.00186091;
            }
            else
            {
               return -0.00094338;
            }
         }
      }
   }
}

double AQ_M4_Tree_68(const double &f[])
{
   if(f[36] <= 0.01865758)
   {
      if(f[21] <= -0.15766986)
      {
         if(f[18] <= -0.02968863)
         {
            return -0.00679110;
         }
         else
         {
            return 0.00257292;
         }
      }
      else
      {
         if(f[10] <= 0.01806253)
         {
            return 0.00119179;
         }
         else
         {
            return 0.00744659;
         }
      }
   }
   else
   {
      if(f[7] <= 1.02781443)
      {
         if(f[7] <= 0.37427134)
         {
            if(f[6] <= 60.68036220)
            {
               return -0.00035205;
            }
            else
            {
               return 0.01949546;
            }
         }
         else
         {
            if(f[16] <= 0.80752932)
            {
               return 0.00265528;
            }
            else
            {
               return -0.00611484;
            }
         }
      }
      else
      {
         if(f[13] <= -0.05599290)
         {
            if(f[7] <= 1.45132887)
            {
               return 0.00468629;
            }
            else
            {
               return -0.00928233;
            }
         }
         else
         {
            if(f[13] <= 0.01490947)
            {
               return 0.01700308;
            }
            else
            {
               return 0.00336174;
            }
         }
      }
   }
}

double AQ_M4_Tree_69(const double &f[])
{
   if(f[36] <= 0.01865758)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[17] <= -0.57786748)
         {
            return -0.01040740;
         }
         else
         {
            if(f[7] <= -0.40104683)
            {
               return 0.00565145;
            }
            else
            {
               return -0.00390863;
            }
         }
      }
      else
      {
         if(f[7] <= 0.08279457)
         {
            return 0.00931757;
         }
         else
         {
            return 0.00281263;
         }
      }
   }
   else
   {
      if(f[26] <= 1.00111806)
      {
         if(f[32] <= -0.13422167)
         {
            if(f[38] <= 0.20576497)
            {
               return -0.00187264;
            }
            else
            {
               return 0.00439716;
            }
         }
         else
         {
            if(f[7] <= 2.14023067)
            {
               return -0.00172473;
            }
            else
            {
               return -0.01256971;
            }
         }
      }
      else
      {
         if(f[24] <= 0.89238827)
         {
            return -0.00298128;
         }
         else
         {
            if(f[34] <= 3.15134465)
            {
               return 0.00205664;
            }
            else
            {
               return 0.00983936;
            }
         }
      }
   }
}

double AQ_M4_Tree_70(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[16] <= 7.51429181)
      {
         if(f[7] <= 0.85466273)
         {
            if(f[20] <= 12.34800718)
            {
               return -0.00910362;
            }
            else
            {
               return -0.00077216;
            }
         }
         else
         {
            if(f[10] <= -1.02806911)
            {
               return 0.02426791;
            }
            else
            {
               return 0.00199803;
            }
         }
      }
      else
      {
         if(f[19] <= 0.39977814)
         {
            return -0.01557191;
         }
         else
         {
            return 0.00189643;
         }
      }
   }
   else
   {
      if(f[20] <= 15.32655402)
      {
         if(f[36] <= 0.02343795)
         {
            if(f[9] <= 25.45027746)
            {
               return 0.01975848;
            }
            else
            {
               return 0.00031173;
            }
         }
         else
         {
            return 0.00235536;
         }
      }
      else
      {
         if(f[20] <= 38.88038927)
         {
            if(f[16] <= 6.26840907)
            {
               return -0.00127656;
            }
            else
            {
               return 0.00502717;
            }
         }
         else
         {
            return 0.00516624;
         }
      }
   }
}

double AQ_M4_Tree_71(const double &f[])
{
   if(f[10] <= -2.49663689)
   {
      if(f[24] <= 1.09120429)
      {
         if(f[30] <= 0.41569473)
         {
            return 0.00000000;
         }
         else
         {
            return -0.02174360;
         }
      }
      else
      {
         if(f[22] <= 0.20307251)
         {
            return -0.00452313;
         }
         else
         {
            return 0.00707919;
         }
      }
   }
   else
   {
      if(f[31] <= -0.72880362)
      {
         if(f[15] <= -4.33113562)
         {
            if(f[6] <= 26.45697098)
            {
               return -0.01270493;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[6] <= 16.58580304)
            {
               return 0.01059596;
            }
            else
            {
               return 0.00216142;
            }
         }
      }
      else
      {
         if(f[16] <= -8.65661501)
         {
            if(f[15] <= -0.01883278)
            {
               return 0.00869147;
            }
            else
            {
               return -0.01566287;
            }
         }
         else
         {
            if(f[26] <= 1.00111806)
            {
               return -0.00122176;
            }
            else
            {
               return 0.00145453;
            }
         }
      }
   }
}

double AQ_M4_Tree_72(const double &f[])
{
   if(f[24] <= 0.77255126)
   {
      if(f[32] <= 0.11652115)
      {
         if(f[11] <= 0.00000000)
         {
            return -0.00210931;
         }
         else
         {
            if(f[6] <= 24.21257767)
            {
               return 0.00995296;
            }
            else
            {
               return -0.00064744;
            }
         }
      }
      else
      {
         if(f[6] <= 17.43007500)
         {
            if(f[37] <= 0.23768589)
            {
               return -0.01378718;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[7] <= -0.29519509)
            {
               return 0.00165827;
            }
            else
            {
               return -0.00458300;
            }
         }
      }
   }
   else
   {
      if(f[15] <= -2.76116936)
      {
         return -0.00348422;
      }
      else
      {
         if(f[7] <= -1.41343276)
         {
            if(f[9] <= 19.81444261)
            {
               return 0.01194483;
            }
            else
            {
               return -0.00493724;
            }
         }
         else
         {
            if(f[20] <= 33.32783044)
            {
               return 0.00071021;
            }
            else
            {
               return 0.00423421;
            }
         }
      }
   }
}

double AQ_M4_Tree_73(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[16] <= 9.40209695)
      {
         if(f[20] <= 12.88141537)
         {
            if(f[27] <= 0.17647059)
            {
               return -0.00038984;
            }
            else
            {
               return -0.01204997;
            }
         }
         else
         {
            if(f[7] <= -1.15533184)
            {
               return -0.00348354;
            }
            else
            {
               return 0.00097173;
            }
         }
      }
      else
      {
         return -0.01632626;
      }
   }
   else
   {
      if(f[20] <= 12.20827858)
      {
         if(f[37] <= 0.52803643)
         {
            return 0.01134408;
         }
         else
         {
            if(f[13] <= 0.56522530)
            {
               return 0.01200307;
            }
            else
            {
               return -0.01057264;
            }
         }
      }
      else
      {
         if(f[27] <= 0.11111111)
         {
            if(f[7] <= 2.14023067)
            {
               return 0.00372098;
            }
            else
            {
               return -0.00757276;
            }
         }
         else
         {
            if(f[15] <= 3.19625527)
            {
               return -0.00094479;
            }
            else
            {
               return 0.00755840;
            }
         }
      }
   }
}

double AQ_M4_Tree_74(const double &f[])
{
   if(f[13] <= -0.08541882)
   {
      if(f[16] <= 7.51429181)
      {
         if(f[13] <= -0.84646106)
         {
            if(f[13] <= -0.88100360)
            {
               return 0.00074198;
            }
            else
            {
               return 0.01353519;
            }
         }
         else
         {
            if(f[12] <= 13.35828804)
            {
               return 0.00265309;
            }
            else
            {
               return -0.00452907;
            }
         }
      }
      else
      {
         if(f[37] <= 0.37256074)
         {
            return -0.01722727;
         }
         else
         {
            return 0.00000000;
         }
      }
   }
   else
   {
      if(f[16] <= -7.88477586)
      {
         if(f[13] <= 0.02701280)
         {
            return -0.00636579;
         }
         else
         {
            if(f[36] <= 0.03275876)
            {
               return 0.00084646;
            }
            else
            {
               return 0.02142397;
            }
         }
      }
      else
      {
         if(f[13] <= 0.01490947)
         {
            if(f[7] <= 0.31524294)
            {
               return 0.00068834;
            }
            else
            {
               return 0.01421138;
            }
         }
         else
         {
            return 0.00000577;
         }
      }
   }
}

double AQ_M4_Tree_75(const double &f[])
{
   if(f[36] <= 0.01899735)
   {
      if(f[33] <= 2.41955020)
      {
         if(f[15] <= 0.27173491)
         {
            if(f[9] <= 17.30237414)
            {
               return -0.00697658;
            }
            else
            {
               return 0.00397024;
            }
         }
         else
         {
            if(f[22] <= 0.43460765)
            {
               return 0.01092302;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         return -0.00113938;
      }
   }
   else
   {
      if(f[38] <= 0.96298784)
      {
         if(f[38] <= -0.84915166)
         {
            if(f[21] <= 0.39698969)
            {
               return 0.00127450;
            }
            else
            {
               return 0.01401709;
            }
         }
         else
         {
            if(f[29] <= -0.28041051)
            {
               return 0.00165852;
            }
            else
            {
               return -0.00134978;
            }
         }
      }
      else
      {
         if(f[19] <= 0.13600791)
         {
            if(f[36] <= 0.11494443)
            {
               return -0.00420618;
            }
            else
            {
               return 0.00698911;
            }
         }
         else
         {
            return -0.01360665;
         }
      }
   }
}

double AQ_M4_Tree_76(const double &f[])
{
   if(f[13] <= -0.10180113)
   {
      if(f[20] <= 12.73812296)
      {
         if(f[12] <= 37.89944450)
         {
            if(f[38] <= -0.61734245)
            {
               return -0.00166385;
            }
            else
            {
               return -0.01562543;
            }
         }
         else
         {
            return 0.00539978;
         }
      }
      else
      {
         if(f[16] <= 7.80828422)
         {
            if(f[7] <= -1.17480361)
            {
               return -0.00413201;
            }
            else
            {
               return 0.00061441;
            }
         }
         else
         {
            return -0.01044295;
         }
      }
   }
   else
   {
      if(f[20] <= 12.20827858)
      {
         if(f[12] <= 35.36679863)
         {
            return 0.01043209;
         }
         else
         {
            return -0.00002300;
         }
      }
      else
      {
         if(f[34] <= 2.32483591)
         {
            if(f[12] <= 18.81097431)
            {
               return -0.00327371;
            }
            else
            {
               return 0.00063960;
            }
         }
         else
         {
            if(f[7] <= 1.02781443)
            {
               return 0.00123806;
            }
            else
            {
               return 0.00753319;
            }
         }
      }
   }
}

double AQ_M4_Tree_77(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[31] <= -0.72880362)
      {
         if(f[25] <= 0.66093076)
         {
            if(f[25] <= 0.50980392)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01355033;
            }
         }
         else
         {
            return 0.00088097;
         }
      }
      else
      {
         if(f[28] <= 2.23829245)
         {
            if(f[6] <= 28.31332940)
            {
               return -0.00104815;
            }
            else
            {
               return -0.00552427;
            }
         }
         else
         {
            if(f[7] <= -0.05390597)
            {
               return 0.00168541;
            }
            else
            {
               return -0.00113351;
            }
         }
      }
   }
   else
   {
      if(f[6] <= 12.19802508)
      {
         return -0.01625756;
      }
      else
      {
         if(f[35] <= 1.40382242)
         {
            if(f[7] <= 0.66782884)
            {
               return -0.00446618;
            }
            else
            {
               return 0.00583366;
            }
         }
         else
         {
            if(f[12] <= 48.76256546)
            {
               return 0.00819972;
            }
            else
            {
               return -0.00240449;
            }
         }
      }
   }
}

double AQ_M4_Tree_78(const double &f[])
{
   if(f[13] <= 1.15316143)
   {
      if(f[13] <= 1.12638495)
      {
         if(f[30] <= 0.69630531)
         {
            if(f[20] <= 26.93692872)
            {
               return 0.00193689;
            }
            else
            {
               return -0.00190206;
            }
         }
         else
         {
            if(f[37] <= 0.25881905)
            {
               return -0.00379754;
            }
            else
            {
               return 0.00150767;
            }
         }
      }
      else
      {
         return -0.01746908;
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[10] <= -0.86073497)
         {
            return 0.02119522;
         }
         else
         {
            if(f[23] <= 0.76071840)
            {
               return 0.01892425;
            }
            else
            {
               return 0.00292418;
            }
         }
      }
      else
      {
         if(f[22] <= 0.18072289)
         {
            if(f[18] <= -0.14985507)
            {
               return -0.00561212;
            }
            else
            {
               return 0.00697978;
            }
         }
         else
         {
            if(f[17] <= 0.43500036)
            {
               return -0.00843268;
            }
            else
            {
               return 0.00468492;
            }
         }
      }
   }
}

double AQ_M4_Tree_79(const double &f[])
{
   if(f[10] <= -2.32619852)
   {
      if(f[24] <= 1.15534105)
      {
         if(f[38] <= -0.81279832)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01795328;
         }
      }
      else
      {
         if(f[31] <= 0.73036125)
         {
            return 0.01223295;
         }
         else
         {
            return -0.00719965;
         }
      }
   }
   else
   {
      if(f[10] <= -1.54564778)
      {
         if(f[6] <= 17.09801347)
         {
            if(f[31] <= 0.59647055)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01481242;
            }
         }
         else
         {
            if(f[26] <= 1.53517368)
            {
               return 0.00843274;
            }
            else
            {
               return -0.00700405;
            }
         }
      }
      else
      {
         if(f[31] <= -0.60888020)
         {
            if(f[17] <= 0.12438011)
            {
               return 0.00190440;
            }
            else
            {
               return 0.01148186;
            }
         }
         else
         {
            if(f[10] <= -1.46873946)
            {
               return -0.00993697;
            }
            else
            {
               return -0.00024509;
            }
         }
      }
   }
}

double AQ_M4_Tree_80(const double &f[])
{
   if(f[26] <= 0.00904355)
   {
      if(f[21] <= 0.16261511)
      {
         if(f[19] <= -0.11092024)
         {
            return 0.00000000;
         }
         else
         {
            if(f[21] <= 0.01264352)
            {
               return -0.02034432;
            }
            else
            {
               return -0.00266371;
            }
         }
      }
      else
      {
         return 0.00030694;
      }
   }
   else
   {
      if(f[13] <= 2.53554296)
      {
         if(f[16] <= -6.96448500)
         {
            if(f[28] <= 2.68943381)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00873935;
            }
         }
         else
         {
            if(f[31] <= -0.81916801)
            {
               return 0.00349108;
            }
            else
            {
               return -0.00026735;
            }
         }
      }
      else
      {
         return 0.01693918;
      }
   }
}

double AQ_M4_Tree_81(const double &f[])
{
   if(f[13] <= 0.28664224)
   {
      if(f[36] <= 0.00708686)
      {
         return 0.01156976;
      }
      else
      {
         if(f[24] <= 2.16293831)
         {
            if(f[7] <= -1.13280531)
            {
               return -0.00483205;
            }
            else
            {
               return -0.00093095;
            }
         }
         else
         {
            if(f[12] <= 35.07261059)
            {
               return 0.00208041;
            }
            else
            {
               return 0.01688189;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -7.88477586)
      {
         if(f[36] <= 0.03074677)
         {
            return -0.00008305;
         }
         else
         {
            if(f[6] <= 48.19623363)
            {
               return 0.02165913;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[16] <= -3.58385337)
         {
            if(f[18] <= 0.05574238)
            {
               return -0.00791123;
            }
            else
            {
               return 0.00230146;
            }
         }
         else
         {
            if(f[7] <= -0.12145670)
            {
               return 0.00498732;
            }
            else
            {
               return -0.00030368;
            }
         }
      }
   }
}

double AQ_M4_Tree_82(const double &f[])
{
   if(f[10] <= 0.98492147)
   {
      if(f[10] <= 0.87175624)
      {
         if(f[7] <= -2.37884071)
         {
            return 0.00679044;
         }
         else
         {
            return 0.00010178;
         }
      }
      else
      {
         if(f[34] <= 1.01220293)
         {
            return 0.00000000;
         }
         else
         {
            if(f[11] <= 0.00000000)
            {
               return 0.00111379;
            }
            else
            {
               return 0.02179767;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 1.36692695)
      {
         if(f[34] <= 2.53578808)
         {
            if(f[18] <= 0.03700237)
            {
               return -0.00346180;
            }
            else
            {
               return -0.01316547;
            }
         }
         else
         {
            return 0.00067241;
         }
      }
      else
      {
         if(f[22] <= 0.22268184)
         {
            if(f[37] <= -0.30070580)
            {
               return 0.00985646;
            }
            else
            {
               return -0.00021547;
            }
         }
         else
         {
            if(f[7] <= 0.80820975)
            {
               return -0.00805678;
            }
            else
            {
               return 0.00057663;
            }
         }
      }
   }
}

double AQ_M4_Tree_83(const double &f[])
{
   if(f[21] <= 0.21021911)
   {
      if(f[38] <= -0.27982901)
      {
         if(f[37] <= 0.77296446)
         {
            if(f[17] <= 0.43500036)
            {
               return -0.00115640;
            }
            else
            {
               return 0.01406460;
            }
         }
         else
         {
            if(f[16] <= 0.58131481)
            {
               return -0.01133714;
            }
            else
            {
               return 0.00041382;
            }
         }
      }
      else
      {
         if(f[24] <= 0.78503051)
         {
            if(f[19] <= 0.08224193)
            {
               return 0.00088822;
            }
            else
            {
               return -0.00655206;
            }
         }
         else
         {
            return 0.00160652;
         }
      }
   }
   else
   {
      if(f[10] <= 2.34538906)
      {
         if(f[37] <= 0.26932403)
         {
            if(f[36] <= 0.01633454)
            {
               return 0.00832617;
            }
            else
            {
               return -0.00168499;
            }
         }
         else
         {
            if(f[37] <= 0.99845357)
            {
               return 0.00613806;
            }
            else
            {
               return -0.01017114;
            }
         }
      }
      else
      {
         return -0.01715513;
      }
   }
}

double AQ_M4_Tree_84(const double &f[])
{
   if(f[7] <= 1.02781443)
   {
      if(f[6] <= 60.68036220)
      {
         if(f[20] <= 21.54561965)
         {
            if(f[7] <= 0.93754546)
            {
               return 0.00112386;
            }
            else
            {
               return -0.01159232;
            }
         }
         else
         {
            return -0.00144190;
         }
      }
      else
      {
         return 0.01735533;
      }
   }
   else
   {
      if(f[7] <= 1.39919395)
      {
         if(f[20] <= 16.74741017)
         {
            if(f[9] <= 33.67958970)
            {
               return 0.01975896;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[34] <= 1.01220293)
            {
               return -0.00244896;
            }
            else
            {
               return 0.00669735;
            }
         }
      }
      else
      {
         if(f[20] <= 19.74455233)
         {
            if(f[9] <= 36.02472633)
            {
               return -0.01131041;
            }
            else
            {
               return 0.00268262;
            }
         }
         else
         {
            if(f[27] <= 0.35185185)
            {
               return -0.00059146;
            }
            else
            {
               return 0.00831665;
            }
         }
      }
   }
}

double AQ_M4_Tree_85(const double &f[])
{
   if(f[7] <= 2.14023067)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[10] <= 1.03211200)
         {
            if(f[7] <= 0.63233772)
            {
               return 0.00063206;
            }
            else
            {
               return -0.00334347;
            }
         }
         else
         {
            if(f[37] <= 0.33172980)
            {
               return -0.00015444;
            }
            else
            {
               return -0.01000323;
            }
         }
      }
      else
      {
         if(f[10] <= -0.99609450)
         {
            return 0.01871832;
         }
         else
         {
            if(f[9] <= 37.14246697)
            {
               return 0.00000000;
            }
            else
            {
               return 0.00755535;
            }
         }
      }
   }
   else
   {
      if(f[12] <= 32.93945010)
      {
         if(f[21] <= -0.06398105)
         {
            return 0.00000000;
         }
         else
         {
            if(f[20] <= 45.44043523)
            {
               return -0.01933406;
            }
            else
            {
               return 0.00189293;
            }
         }
      }
      else
      {
         if(f[33] <= 1.95751255)
         {
            return 0.01462864;
         }
         else
         {
            return -0.00493248;
         }
      }
   }
}

double AQ_M4_Tree_86(const double &f[])
{
   if(f[13] <= 0.35169686)
   {
      if(f[7] <= 2.01885379)
      {
         if(f[6] <= 60.68036220)
         {
            if(f[13] <= 0.20570843)
            {
               return -0.00015885;
            }
            else
            {
               return -0.00506087;
            }
         }
         else
         {
            return 0.01809131;
         }
      }
      else
      {
         return -0.00896149;
      }
   }
   else
   {
      if(f[20] <= 16.65229420)
      {
         if(f[6] <= 19.70782572)
         {
            if(f[13] <= 0.83178102)
            {
               return 0.01631655;
            }
            else
            {
               return 0.00350108;
            }
         }
         else
         {
            if(f[10] <= -1.28662146)
            {
               return 0.02364389;
            }
            else
            {
               return -0.00127983;
            }
         }
      }
      else
      {
         if(f[20] <= 38.88038927)
         {
            if(f[22] <= 0.50410948)
            {
               return 0.00013545;
            }
            else
            {
               return -0.00650104;
            }
         }
         else
         {
            if(f[9] <= 12.43537455)
            {
               return -0.01096090;
            }
            else
            {
               return 0.00641379;
            }
         }
      }
   }
}

double AQ_M4_Tree_87(const double &f[])
{
   if(f[26] <= 0.98417367)
   {
      if(f[12] <= 21.79987856)
      {
         if(f[35] <= 1.48468495)
         {
            if(f[34] <= 2.97476882)
            {
               return -0.00134135;
            }
            else
            {
               return 0.00545683;
            }
         }
         else
         {
            if(f[21] <= -0.34123960)
            {
               return -0.01313260;
            }
            else
            {
               return -0.00249215;
            }
         }
      }
      else
      {
         if(f[15] <= 3.30457228)
         {
            return -0.00003123;
         }
         else
         {
            return 0.00473657;
         }
      }
   }
   else
   {
      if(f[26] <= 1.87594191)
      {
         if(f[23] <= 0.95522727)
         {
            if(f[28] <= 3.30882353)
            {
               return 0.00738344;
            }
            else
            {
               return -0.00411702;
            }
         }
         else
         {
            if(f[23] <= 1.09467340)
            {
               return -0.00221562;
            }
            else
            {
               return 0.00384763;
            }
         }
      }
      else
      {
         if(f[12] <= 29.35953571)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01387975;
         }
      }
   }
}

double AQ_M4_Tree_88(const double &f[])
{
   if(f[19] <= 0.39247719)
   {
      if(f[19] <= 0.30342286)
      {
         if(f[7] <= -2.89419498)
         {
            return 0.01158982;
         }
         else
         {
            return -0.00019077;
         }
      }
      else
      {
         if(f[38] <= -0.97854064)
         {
            return 0.01025335;
         }
         else
         {
            if(f[30] <= 0.85362749)
            {
               return 0.00400369;
            }
            else
            {
               return -0.00655018;
            }
         }
      }
   }
   else
   {
      if(f[38] <= 0.00000000)
      {
         if(f[29] <= 2.12769423)
         {
            if(f[4] <= 3.50000000)
            {
               return 0.02098989;
            }
            else
            {
               return 0.00607772;
            }
         }
         else
         {
            if(f[13] <= 0.74750096)
            {
               return -0.00702808;
            }
            else
            {
               return 0.01123632;
            }
         }
      }
      else
      {
         if(f[26] <= 0.85800731)
         {
            if(f[18] <= 0.22589024)
            {
               return -0.01616655;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00511411;
         }
      }
   }
}

double AQ_M4_Tree_89(const double &f[])
{
   if(f[0] <= 0.86950000)
   {
      if(f[21] <= -0.15766986)
      {
         if(f[9] <= 43.21891462)
         {
            if(f[38] <= -0.14132479)
            {
               return -0.00508444;
            }
            else
            {
               return 0.00013966;
            }
         }
         else
         {
            if(f[15] <= -2.53539965)
            {
               return -0.00115837;
            }
            else
            {
               return 0.01076491;
            }
         }
      }
      else
      {
         if(f[36] <= 0.01916338)
         {
            if(f[28] <= 2.12870781)
            {
               return -0.00090973;
            }
            else
            {
               return 0.00581894;
            }
         }
         else
         {
            if(f[38] <= -0.10886687)
            {
               return 0.00130357;
            }
            else
            {
               return -0.00169706;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 18.00649904)
      {
         if(f[38] <= -0.70710678)
         {
            return 0.01676462;
         }
         else
         {
            return -0.00567959;
         }
      }
      else
      {
         if(f[7] <= 0.70721600)
         {
            return -0.01046988;
         }
         else
         {
            return 0.00010270;
         }
      }
   }
}

double AQ_M4_Tree_90(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[7] <= 2.20508582)
      {
         if(f[7] <= 1.02781443)
         {
            return -0.00083174;
         }
         else
         {
            return 0.00197624;
         }
      }
      else
      {
         if(f[21] <= -0.06681051)
         {
            return 0.00605277;
         }
         else
         {
            if(f[13] <= 0.49357979)
            {
               return -0.02020924;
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
      if(f[27] <= 0.03030303)
      {
         if(f[24] <= 0.93829220)
         {
            return -0.01110038;
         }
         else
         {
            if(f[24] <= 1.13135596)
            {
               return 0.01036455;
            }
            else
            {
               return -0.00141815;
            }
         }
      }
      else
      {
         if(f[10] <= -0.79116071)
         {
            if(f[24] <= 1.45997768)
            {
               return -0.00457824;
            }
            else
            {
               return 0.00560505;
            }
         }
         else
         {
            if(f[23] <= 1.34570354)
            {
               return 0.00695167;
            }
            else
            {
               return -0.00974897;
            }
         }
      }
   }
}

double AQ_M4_Tree_91(const double &f[])
{
   if(f[38] <= 0.99845357)
   {
      if(f[32] <= 0.90498224)
      {
         if(f[34] <= 2.53578808)
         {
            if(f[7] <= -1.95204784)
            {
               return 0.00555319;
            }
            else
            {
               return -0.00143269;
            }
         }
         else
         {
            if(f[9] <= 40.29879441)
            {
               return 0.00060240;
            }
            else
            {
               return 0.00759881;
            }
         }
      }
      else
      {
         if(f[38] <= 0.79989897)
         {
            if(f[10] <= 2.28051734)
            {
               return 0.00263044;
            }
            else
            {
               return -0.01137737;
            }
         }
         else
         {
            if(f[12] <= 40.88306284)
            {
               return -0.00484332;
            }
            else
            {
               return 0.00896957;
            }
         }
      }
   }
   else
   {
      if(f[4] <= 2.50000000)
      {
         if(f[26] <= 0.23803843)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01803193;
         }
      }
      else
      {
         if(f[18] <= -0.12705002)
         {
            return -0.00695565;
         }
         else
         {
            return 0.00455845;
         }
      }
   }
}

double AQ_M4_Tree_92(const double &f[])
{
   if(f[26] <= 1.00111806)
   {
      if(f[36] <= 0.01899735)
      {
         if(f[21] <= -0.14019260)
         {
            if(f[7] <= 0.06996080)
            {
               return 0.00027252;
            }
            else
            {
               return -0.00900647;
            }
         }
         else
         {
            return 0.00391176;
         }
      }
      else
      {
         if(f[18] <= -0.09749531)
         {
            if(f[37] <= 0.97381904)
            {
               return 0.00188286;
            }
            else
            {
               return -0.00630723;
            }
         }
         else
         {
            if(f[10] <= 0.49013221)
            {
               return -0.00112448;
            }
            else
            {
               return -0.00454355;
            }
         }
      }
   }
   else
   {
      if(f[19] <= 0.30342286)
      {
         if(f[18] <= -0.12978076)
         {
            if(f[31] <= -0.34133998)
            {
               return 0.00802850;
            }
            else
            {
               return -0.00596546;
            }
         }
         else
         {
            return 0.00468471;
         }
      }
      else
      {
         if(f[19] <= 0.39247719)
         {
            return -0.00683762;
         }
         else
         {
            return 0.00225472;
         }
      }
   }
}

double AQ_M4_Tree_93(const double &f[])
{
   if(f[34] <= 2.97476882)
   {
      if(f[13] <= -0.84646106)
      {
         if(f[25] <= 0.60659361)
         {
            return 0.01035227;
         }
         else
         {
            if(f[22] <= 0.08474576)
            {
               return -0.00615615;
            }
            else
            {
               return 0.00194362;
            }
         }
      }
      else
      {
         return -0.00124931;
      }
   }
   else
   {
      if(f[37] <= 0.90159026)
      {
         if(f[13] <= -0.58724046)
         {
            if(f[37] <= 0.07627944)
            {
               return -0.00551983;
            }
            else
            {
               return 0.00565815;
            }
         }
         else
         {
            if(f[22] <= 0.50410948)
            {
               return 0.00596214;
            }
            else
            {
               return -0.00167928;
            }
         }
      }
      else
      {
         if(f[10] <= -0.89703194)
         {
            if(f[37] <= 0.95032354)
            {
               return -0.01157547;
            }
            else
            {
               return 0.01035574;
            }
         }
         else
         {
            if(f[10] <= -0.06524186)
            {
               return -0.01729518;
            }
            else
            {
               return -0.00134987;
            }
         }
      }
   }
}

double AQ_M4_Tree_94(const double &f[])
{
   if(f[13] <= 0.28664224)
   {
      if(f[36] <= 0.00708686)
      {
         if(f[37] <= 0.69930992)
         {
            return 0.00197424;
         }
         else
         {
            return 0.02238970;
         }
      }
      else
      {
         if(f[20] <= 13.13358353)
         {
            if(f[13] <= -0.19065911)
            {
               return -0.01009011;
            }
            else
            {
               return 0.00379803;
            }
         }
         else
         {
            if(f[13] <= 0.20570843)
            {
               return -0.00020173;
            }
            else
            {
               return -0.00710221;
            }
         }
      }
   }
   else
   {
      if(f[16] <= -7.68371081)
      {
         if(f[36] <= 0.03074677)
         {
            return 0.00000000;
         }
         else
         {
            if(f[33] <= 4.20664201)
            {
               return 0.02328972;
            }
            else
            {
               return 0.00106346;
            }
         }
      }
      else
      {
         if(f[6] <= 58.62875644)
         {
            if(f[7] <= -0.91567426)
            {
               return -0.00315836;
            }
            else
            {
               return 0.00182702;
            }
         }
         else
         {
            return -0.01658980;
         }
      }
   }
}

double AQ_M4_Tree_95(const double &f[])
{
   if(f[7] <= -2.70573866)
   {
      if(f[30] <= 0.56935062)
      {
         if(f[13] <= -0.84336904)
         {
            return 0.00000000;
         }
         else
         {
            return 0.02434547;
         }
      }
      else
      {
         if(f[16] <= -8.38621198)
         {
            return -0.00630250;
         }
         else
         {
            return 0.01320565;
         }
      }
   }
   else
   {
      if(f[28] <= 1.88333333)
      {
         if(f[27] <= 0.48463225)
         {
            if(f[27] <= 0.01098901)
            {
               return -0.00794834;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[21] <= -0.48089346)
            {
               return 0.00090664;
            }
            else
            {
               return -0.00895312;
            }
         }
      }
      else
      {
         if(f[31] <= -0.72880362)
         {
            if(f[7] <= 0.88828947)
            {
               return 0.00111484;
            }
            else
            {
               return 0.01207377;
            }
         }
         else
         {
            if(f[7] <= 2.28156961)
            {
               return 0.00003050;
            }
            else
            {
               return -0.00761717;
            }
         }
      }
   }
}

double AQ_M4_Tree_96(const double &f[])
{
   if(f[36] <= 0.02000937)
   {
      if(f[10] <= -0.07619131)
      {
         if(f[7] <= -0.64478547)
         {
            if(f[14] <= -0.98418891)
            {
               return -0.00826689;
            }
            else
            {
               return 0.00760282;
            }
         }
         else
         {
            if(f[10] <= -1.76421694)
            {
               return 0.01790808;
            }
            else
            {
               return -0.00750080;
            }
         }
      }
      else
      {
         if(f[6] <= 25.82688248)
         {
            return 0.00869466;
         }
         else
         {
            if(f[34] <= 2.44780264)
            {
               return -0.00380114;
            }
            else
            {
               return 0.00694431;
            }
         }
      }
   }
   else
   {
      if(f[10] <= 0.31284958)
      {
         if(f[6] <= 14.40678141)
         {
            return -0.00392933;
         }
         else
         {
            return 0.00103271;
         }
      }
      else
      {
         if(f[31] <= -0.49348172)
         {
            if(f[15] <= -3.81644493)
            {
               return -0.01696838;
            }
            else
            {
               return 0.00627887;
            }
         }
         else
         {
            return -0.00294747;
         }
      }
   }
}

double AQ_M4_Tree_97(const double &f[])
{
   if(f[33] <= 0.06610468)
   {
      if(f[28] <= 2.65909091)
      {
         if(f[30] <= 0.23667585)
         {
            return 0.00000000;
         }
         else
         {
            return -0.01252118;
         }
      }
      else
      {
         if(f[34] <= 2.50408684)
         {
            if(f[19] <= -0.03358389)
            {
               return -0.01211548;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            return 0.00692190;
         }
      }
   }
   else
   {
      if(f[33] <= 0.09442303)
      {
         if(f[0] <= 0.75450000)
         {
            if(f[34] <= 2.10243790)
            {
               return -0.00390807;
            }
            else
            {
               return 0.00798803;
            }
         }
         else
         {
            return 0.01994046;
         }
      }
      else
      {
         if(f[37] <= 0.99940512)
         {
            if(f[12] <= 10.77858741)
            {
               return 0.00366275;
            }
            else
            {
               return 0.00006367;
            }
         }
         else
         {
            if(f[20] <= 17.36359226)
            {
               return 0.00447081;
            }
            else
            {
               return -0.01014231;
            }
         }
      }
   }
}

double AQ_M4_Tree_98(const double &f[])
{
   if(f[36] <= 0.01571114)
   {
      if(f[21] <= 0.15740075)
      {
         if(f[32] <= 0.68777818)
         {
            if(f[18] <= -0.14345802)
            {
               return -0.00318148;
            }
            else
            {
               return 0.00441840;
            }
         }
         else
         {
            if(f[0] <= 0.72750000)
            {
               return -0.01175950;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         if(f[29] <= 2.23874143)
         {
            if(f[35] <= 1.39912802)
            {
               return 0.00184143;
            }
            else
            {
               return 0.01488996;
            }
         }
         else
         {
            return -0.00377633;
         }
      }
   }
   else
   {
      if(f[13] <= 2.01254143)
      {
         if(f[13] <= -0.08541882)
         {
            if(f[10] <= -0.27181935)
            {
               return 0.00004920;
            }
            else
            {
               return -0.00363236;
            }
         }
         else
         {
            if(f[13] <= -0.01690520)
            {
               return 0.00754979;
            }
            else
            {
               return 0.00002181;
            }
         }
      }
      else
      {
         return -0.01479720;
      }
   }
}

double AQ_M4_Tree_99(const double &f[])
{
   if(f[26] <= 1.03822971)
   {
      if(f[7] <= 1.02781443)
      {
         if(f[6] <= 63.20385272)
         {
            if(f[15] <= 3.88524641)
            {
               return -0.00143269;
            }
            else
            {
               return 0.00653570;
            }
         }
         else
         {
            return 0.01979134;
         }
      }
      else
      {
         if(f[34] <= 0.56740128)
         {
            if(f[22] <= 0.14200592)
            {
               return -0.01125186;
            }
            else
            {
               return -0.00121760;
            }
         }
         else
         {
            if(f[7] <= 1.35427725)
            {
               return 0.00855223;
            }
            else
            {
               return 0.00063550;
            }
         }
      }
   }
   else
   {
      if(f[22] <= 0.01210654)
      {
         return 0.01797237;
      }
      else
      {
         if(f[37] <= 0.41268248)
         {
            if(f[25] <= 0.90914125)
            {
               return 0.00201843;
            }
            else
            {
               return -0.00340364;
            }
         }
         else
         {
            if(f[18] <= -0.03569895)
            {
               return -0.00332545;
            }
            else
            {
               return 0.00752265;
            }
         }
      }
   }
}

double AQ_M4_Tree_100(const double &f[])
{
   if(f[13] <= 1.43851228)
   {
      if(f[33] <= 2.10258414)
      {
         if(f[12] <= 11.39908445)
         {
            if(f[16] <= -0.27104509)
            {
               return 0.01075659;
            }
            else
            {
               return -0.00017243;
            }
         }
         else
         {
            if(f[36] <= 0.01688044)
            {
               return 0.00396612;
            }
            else
            {
               return -0.00081311;
            }
         }
      }
      else
      {
         if(f[12] <= 21.78434341)
         {
            if(f[34] <= 0.47991904)
            {
               return -0.00922256;
            }
            else
            {
               return -0.00227566;
            }
         }
         else
         {
            return -0.00008480;
         }
      }
   }
   else
   {
      if(f[37] <= -0.00000000)
      {
         if(f[37] <= -0.93585025)
         {
            return -0.00023467;
         }
         else
         {
            return 0.00930843;
         }
      }
      else
      {
         if(f[22] <= 0.16571985)
         {
            if(f[16] <= 0.95521843)
            {
               return 0.01428550;
            }
            else
            {
               return -0.00133621;
            }
         }
         else
         {
            return -0.00497805;
         }
      }
   }
}

double AQ_M4_Tree_101(const double &f[])
{
   if(f[37] <= 0.99845357)
   {
      if(f[33] <= 0.06610468)
      {
         if(f[32] <= 0.71480476)
         {
            if(f[13] <= 1.03827987)
            {
               return -0.01167745;
            }
            else
            {
               return 0.00153046;
            }
         }
         else
         {
            if(f[22] <= 0.21672415)
            {
               return 0.00473890;
            }
            else
            {
               return -0.00591984;
            }
         }
      }
      else
      {
         if(f[36] <= 0.01916338)
         {
            if(f[32] <= -1.60663499)
            {
               return -0.00513979;
            }
            else
            {
               return 0.00364268;
            }
         }
         else
         {
            if(f[13] <= -0.45227088)
            {
               return -0.00169392;
            }
            else
            {
               return 0.00054050;
            }
         }
      }
   }
   else
   {
      if(f[32] <= -0.16748730)
      {
         return 0.00047154;
      }
      else
      {
         if(f[0] <= 0.75950000)
         {
            return -0.01598521;
         }
         else
         {
            if(f[12] <= 24.69936796)
            {
               return -0.01072528;
            }
            else
            {
               return 0.01111821;
            }
         }
      }
   }
}

double AQ_M4_Tree_102(const double &f[])
{
   if(f[10] <= -2.32619852)
   {
      if(f[30] <= 0.59292609)
      {
         if(f[13] <= -1.84416092)
         {
            return -0.01228885;
         }
         else
         {
            if(f[6] <= 19.80588588)
            {
               return -0.00123724;
            }
            else
            {
               return 0.01131631;
            }
         }
      }
      else
      {
         if(f[38] <= -0.66746801)
         {
            return 0.00009738;
         }
         else
         {
            return -0.01945212;
         }
      }
   }
   else
   {
      if(f[7] <= -2.70573866)
      {
         if(f[19] <= 0.17038346)
         {
            if(f[10] <= -1.09187349)
            {
               return 0.00447172;
            }
            else
            {
               return 0.02939691;
            }
         }
         else
         {
            return -0.00882996;
         }
      }
      else
      {
         if(f[10] <= -1.54564778)
         {
            if(f[7] <= -0.44371201)
            {
               return -0.00004041;
            }
            else
            {
               return 0.01112607;
            }
         }
         else
         {
            if(f[26] <= 1.03822971)
            {
               return -0.00057921;
            }
            else
            {
               return 0.00254635;
            }
         }
      }
   }
}

double AQ_M4_Tree_103(const double &f[])
{
   if(f[23] <= 1.13326312)
   {
      if(f[22] <= 0.45729597)
      {
         if(f[38] <= 0.97854064)
         {
            if(f[15] <= -0.26436236)
            {
               return -0.00120107;
            }
            else
            {
               return 0.00102050;
            }
         }
         else
         {
            if(f[33] <= 1.14247481)
            {
               return -0.01012881;
            }
            else
            {
               return -0.00038409;
            }
         }
      }
      else
      {
         if(f[37] <= -0.19509032)
         {
            if(f[15] <= 0.00000000)
            {
               return -0.00018385;
            }
            else
            {
               return -0.01120473;
            }
         }
         else
         {
            if(f[18] <= -0.23752126)
            {
               return -0.00675496;
            }
            else
            {
               return 0.00072238;
            }
         }
      }
   }
   else
   {
      if(f[9] <= 34.05562725)
      {
         return 0.00061778;
      }
      else
      {
         if(f[16] <= 0.76319268)
         {
            return 0.00870899;
         }
         else
         {
            if(f[23] <= 1.21000865)
            {
               return 0.00691058;
            }
            else
            {
               return -0.00647601;
            }
         }
      }
   }
}

double AQ_M4_Tree_104(const double &f[])
{
   if(f[13] <= 2.19131746)
   {
      if(f[38] <= 0.96298784)
      {
         if(f[19] <= 0.39247719)
         {
            if(f[22] <= 0.43108698)
            {
               return 0.00093265;
            }
            else
            {
               return -0.00224833;
            }
         }
         else
         {
            if(f[12] <= 39.17000492)
            {
               return 0.00617364;
            }
            else
            {
               return -0.00707498;
            }
         }
      }
      else
      {
         if(f[30] <= 0.40318411)
         {
            if(f[6] <= 21.43419667)
            {
               return 0.01275980;
            }
            else
            {
               return 0.00000000;
            }
         }
         else
         {
            if(f[13] <= -1.39455446)
            {
               return 0.00328839;
            }
            else
            {
               return -0.00820070;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 1.88206524)
      {
         return 0.02194511;
      }
      else
      {
         return 0.00000000;
      }
   }
}

double AQ_M4_Tree_105(const double &f[])
{
   if(f[38] <= 0.98279652)
   {
      if(f[13] <= 1.15316143)
      {
         if(f[13] <= 1.12638495)
         {
            if(f[36] <= 0.00708686)
            {
               return 0.00716033;
            }
            else
            {
               return -0.00025446;
            }
         }
         else
         {
            return -0.01856900;
         }
      }
      else
      {
         if(f[10] <= 2.02018216)
         {
            if(f[9] <= 17.53486437)
            {
               return -0.00194863;
            }
            else
            {
               return 0.00532905;
            }
         }
         else
         {
            if(f[9] <= 38.54906963)
            {
               return -0.01457908;
            }
            else
            {
               return 0.00065515;
            }
         }
      }
   }
   else
   {
      if(f[31] <= 0.50973098)
      {
         if(f[30] <= 0.63259582)
         {
            if(f[33] <= 0.63712857)
            {
               return -0.00651998;
            }
            else
            {
               return 0.00779605;
            }
         }
         else
         {
            if(f[28] <= 2.15617593)
            {
               return -0.01845410;
            }
            else
            {
               return 0.00000000;
            }
         }
      }
      else
      {
         return -0.01181415;
      }
   }
}

double AQ_M4_Tree_106(const double &f[])
{
   if(f[27] <= 0.02222222)
   {
      if(f[13] <= -0.07641824)
      {
         if(f[7] <= 1.45132887)
         {
            if(f[7] <= 0.61919313)
            {
               return -0.00623769;
            }
            else
            {
               return 0.00561437;
            }
         }
         else
         {
            return -0.01781728;
         }
      }
      else
      {
         return 0.00060164;
      }
   }
   else
   {
      if(f[27] <= 0.08398353)
      {
         if(f[10] <= 0.10741285)
         {
            if(f[30] <= 0.67966900)
            {
               return 0.00344890;
            }
            else
            {
               return -0.00273960;
            }
         }
         else
         {
            if(f[31] <= -0.58715784)
            {
               return 0.02236056;
            }
            else
            {
               return 0.00391368;
            }
         }
      }
      else
      {
         if(f[10] <= -1.04553570)
         {
            if(f[7] <= 0.92291811)
            {
               return 0.00151361;
            }
            else
            {
               return 0.01905217;
            }
         }
         else
         {
            if(f[28] <= 1.56301623)
            {
               return -0.01048586;
            }
            else
            {
               return -0.00043019;
            }
         }
      }
   }
}

double AQ_M4_Tree_107(const double &f[])
{
   if(f[19] <= -0.37711929)
   {
      if(f[16] <= -2.07428471)
      {
         if(f[20] <= 48.42102646)
         {
            if(f[33] <= 1.55825867)
            {
               return 0.00000000;
            }
            else
            {
               return -0.01340902;
            }
         }
         else
         {
            return 0.00000000;
         }
      }
      else
      {
         return 0.00687903;
      }
   }
   else
   {
      if(f[38] <= 0.86046864)
      {
         if(f[4] <= 1.50000000)
         {
            if(f[28] <= 3.27099789)
            {
               return 0.00205035;
            }
            else
            {
               return 0.01310434;
            }
         }
         else
         {
            if(f[38] <= 0.18436925)
            {
               return -0.00019806;
            }
            else
            {
               return 0.00238388;
            }
         }
      }
      else
      {
         if(f[23] <= 0.68848747)
         {
            if(f[13] <= 0.04044543)
            {
               return -0.00399834;
            }
            else
            {
               return 0.01984606;
            }
         }
         else
         {
            if(f[19] <= 0.03272985)
            {
               return 0.00023885;
            }
            else
            {
               return -0.00596524;
            }
         }
      }
   }
}

double AQ_M4_Tree_108(const double &f[])
{
   if(f[7] <= 1.02781443)
   {
      if(f[7] <= 0.41638475)
      {
         return 0.00023805;
      }
      else
      {
         if(f[33] <= 1.15180044)
         {
            if(f[6] <= 33.57302422)
            {
               return -0.00767395;
            }
            else
            {
               return 0.00749103;
            }
         }
         else
         {
            if(f[13] <= 0.02701280)
            {
               return 0.00447754;
            }
            else
            {
               return -0.00428434;
            }
         }
      }
   }
   else
   {
      if(f[7] <= 1.32769285)
      {
         if(f[34] <= 1.08701264)
         {
            return 0.00000000;
         }
         else
         {
            if(f[16] <= 2.86092715)
            {
               return 0.00000000;
            }
            else
            {
               return 0.01520272;
            }
         }
      }
      else
      {
         if(f[13] <= -0.05599290)
         {
            if(f[30] <= 0.39883700)
            {
               return 0.00631785;
            }
            else
            {
               return -0.00839672;
            }
         }
         else
         {
            if(f[16] <= 5.88267986)
            {
               return -0.00345417;
            }
            else
            {
               return 0.00538895;
            }
         }
      }
   }
}

double AQ_M4_Tree_109(const double &f[])
{
   if(f[10] <= -2.32619852)
   {
      if(f[21] <= -0.11486654)
      {
         if(f[12] <= 34.27620984)
         {
            return 0.01042689;
         }
         else
         {
            return -0.00071309;
         }
      }
      else
      {
         if(f[38] <= -0.78661891)
         {
            return 0.00319433;
         }
         else
         {
            return -0.01750270;
         }
      }
   }
   else
   {
      if(f[27] <= 0.10344828)
      {
         if(f[27] <= 0.02380207)
         {
            if(f[6] <= 36.30869345)
            {
               return 0.00046076;
            }
            else
            {
               return -0.00935615;
            }
         }
         else
         {
            if(f[31] <= -0.78875009)
            {
               return 0.01440283;
            }
            else
            {
               return 0.00251102;
            }
         }
      }
      else
      {
         if(f[7] <= 1.02781443)
         {
            if(f[10] <= -1.33094539)
            {
               return 0.00251691;
            }
            else
            {
               return -0.00181444;
            }
         }
         else
         {
            if(f[7] <= 1.32769285)
            {
               return 0.00719586;
            }
            else
            {
               return -0.00011833;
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
