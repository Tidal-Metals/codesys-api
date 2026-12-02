
// ---- implementation ----
// Bench simulation. TE map updated 11/25 to D5 Ebyte ports. Runs only when Fake_Values = TRUE.
// TEMP SIM: RAW overrides (non-alarming, per ELEC Rev 2_3_2 Tag Specs)
// --- 4-20 mA analog (DINT, 1638-8191) ---
FIT_4122_RAW := 4259;   // 500 scfm
FIT_4703_RAW := 4783;   // 600 scfm
IC_4010_RAW  := 3604;   // 6 A
IC_4011_RAW  := 3604;
IC_4100_RAW  := 3604;
IC_4105_RAW  := 3822;   // 1000 A
IC_4111_RAW  := 4914;   // 10 A
IC_4200_RAW  := 3604;
MC_4106_RAW  := 3768;   // 6.5 A
MC_4500_RAW  := 5734;   // 12.5 A
MC_4509_RAW  := 4259;   // 8 A
MC_4701_RAW  := 4259;   // 8 A
PT_4020_RAW  := 3932;   // 0.75 psig
PT_4021_RAW  := 3932;
PT_4022_RAW  := 3932;
PT_4023_RAW  := 3932;
PT_4120_RAW  := 3932;
PT_4121_RAW  := 3932;
PT_4220_RAW  := 3932;
PT_4221_RAW  := 3932;
PT_4400_RAW  := 3174;   // 22.5
PT_4500_RAW  := 3458;   // -2.5
PT_4503_RAW  := 2252;   // 0
PT_4506_RAW  := 3822;   // 0
PT_4509_RAW  := 3822;
PT_4512_RAW  := 3822;
PT_4513_RAW  := 3822;
PT_4517_RAW  := 3788;   // 37.5
PT_4550_RAW  := 2355;   // 2.5
PT_4560_RAW  := 2457;   // 5
PT_4561_RAW  := 3276;   // 25
PT_4600_RAW  := 3276;   // 25
PT_4800_RAW  := 2232;   // -0.5 (tight: L -1 / H 0)
PT_4801_RAW  := 3822;   // 0
PT_4802_RAW  := 3822;
PT_4803_RAW  := 3822;
PT_4808_RAW  := 2764;   // 12.5
PT_4809_RAW  := 2437;   // 4.5
PT_4810_RAW  := 5181;   // 71.5
VT_4105_RAW  := 2949;   // 2 V
// --- Ebyte NT28B16 thermocouples (INT, degC x10) - 11/25 D5 port map ---
TE_RAW_41[1] := 4750;   // TE-4223 475
TE_RAW_41[2] := 4500;   // TE-4008 450
TE_RAW_41[3] := 2000;   // TE-4134 200
TE_RAW_41[4] := 4750;   // TE-4110 475
TE_RAW_41[5] := 250;    // TE-4036 25
TE_RAW_41[6] := 250;    // TE-4706 25
TE_RAW_41[7] := 250;    // TE-4707 25
TE_RAW_41[8] := 400;    // TE-4007 40
TE_RAW_42[1] := 4000;   // TE-4203 400
TE_RAW_42[2] := 200;    // TE-4116 20
TE_RAW_42[3] := 2000;   // TE-4113 200
TE_RAW_42[4] := 2000;   // TE-4133 200
TE_RAW_42[5] := 2000;   // TE-4114 200
TE_RAW_42[6] := 4750;   // TE-4224 475
TE_RAW_42[7] := 750;    // TE-4107 75
TE_RAW_42[8] := 500;    // TE-4205 50
// --- RS485 WORD, factor 0.1 ---
AIT_4700_V_RAW := 5;    // 0.5 ppm
AIT_4701_V_RAW := 5;
AIT_4702_V_RAW := 5;
AIT_4704_V_RAW := 5;
AIT_4708_RAW := 1638;   // 4 mA (now 4-20 mA on M4.15)
AIT_4709_RAW := 1638;   // 4 mA (now 4-20 mA on M4.16)
AIT_4710_RAW := 1638;   // 4 mA (now 4-20 mA on M4.13)
TE_4011_T_RAW  := 4000; // 400
TE_4012_T_RAW  := 4000;
TE_4102_T_RAW  := 3250; // 325
TE_4112_T_RAW  := 3250;
TE_4204_T_RAW  := 4750;
// --- RS485 IEEE754 float, Swap: [1]=high, [0]=low ---
AIT_4514_V_RAW[1] := 16#4396;  AIT_4514_V_RAW[0] := 0;  // 300.0 mV
AIT_4516_V_RAW[1] := 16#40E0;  AIT_4516_V_RAW[0] := 0;  // 7.0 pH
TE_4514_T_RAW[1]  := 16#41A0;  TE_4514_T_RAW[0]  := 0;  // 20.0 C
TE_4516_T_RAW[1]  := 16#4120;  TE_4516_T_RAW[0]  := 0;  // 10.0 C
// --- No RAW/scaling source in code - direct eng writes ---
AIT_4807_V := 9.0;      // pH  (LL 7 / L 8)
TE_4001_T  := 475.0;    // C   no source yet
TE_4101_T  := 500.0;    // C   other source (pending)
LT_4003_L  := 50.0;     // %   (LL 10 / L 30 / H 70 / HH 80)
LT_4103_L  := 67.5;     // %   (LL 50 / L 65 / H 70 / HH 80 - tight)
LT_4207_L  := 65.0;     // %   (LL 10 / L 50 / H 80 / HH 90)
// --- Digital ---
LS_4804_S := TRUE;      // L alarm on FALSE; only holds if call is after DI read
