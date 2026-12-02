
// ---- implementation ----
// ===== HornSilenceTracker - Manual 6 =====
// Horn demand as computed by the matrix + LOP blocks this scan
HORN_DEMAND := H_4705;

HornAlarms[1] := TE_4001HH;
HornAlarms[2] := PT_4021LL;
HornAlarms[3] := PT_4021HH;
HornAlarms[4] := TE_4007HH;
HornAlarms[5] := IC_4010HH;
HornAlarms[6] := IC_4011HH;
HornAlarms[7] := PT_4020LL;
HornAlarms[8] := PT_4020HH;
HornAlarms[9] := PT_4022LL;
HornAlarms[10] := PT_4022HH;
HornAlarms[11] := PT_4023LL;
HornAlarms[12] := PT_4023HH;
HornAlarms[13] := TE_4101HH;
HornAlarms[14] := TE_4102HH;
HornAlarms[15] := IC_4100HH;
HornAlarms[16] := LT_4103HH;
HornAlarms[17] := IC_4105HH;
HornAlarms[18] := VT_4105HH;
HornAlarms[19] := TE_4107HH;
HornAlarms[20] := PT_4120LL;
HornAlarms[21] := PT_4120HH;
HornAlarms[22] := PT_4121LL;
HornAlarms[23] := PT_4121HH;
HornAlarms[24] := IC_4111HH;
HornAlarms[25] := TE_4112HH;
HornAlarms[26] := TE_4113HH;
HornAlarms[27] := TE_4114HH;
HornAlarms[28] := TE_4133HH;
HornAlarms[29] := TE_4134HH;
HornAlarms[30] := TE_4116HH;
HornAlarms[31] := TE_4203HH;
HornAlarms[32] := TE_4204HH;
HornAlarms[33] := IC_4200HH;
HornAlarms[34] := TE_4205HH;
HornAlarms[35] := PT_4220LL;
HornAlarms[36] := PT_4220HH;
HornAlarms[37] := PT_4221LL;
HornAlarms[38] := PT_4221HH;
HornAlarms[39] := PT_4362HH;
HornAlarms[40] := LS_4404HH;
HornAlarms[41] := PT_4500LL;
HornAlarms[42] := PT_4500HH;
HornAlarms[43] := LS_4501H;
HornAlarms[44] := TE_4502HH;
HornAlarms[45] := PT_4503HH;
HornAlarms[46] := LS_4505HH;
HornAlarms[47] := PT_4506LL;
HornAlarms[48] := PT_4506HH;
HornAlarms[49] := LS_4508HH;
HornAlarms[50] := PT_4509LL;
HornAlarms[51] := PT_4509HH;
HornAlarms[52] := LS_4511HH;
HornAlarms[53] := PT_4512LL;
HornAlarms[54] := PT_4512HH;
HornAlarms[55] := PT_4513HH;
HornAlarms[56] := AIT_4514HH;
HornAlarms[57] := TE_4514HH;
HornAlarms[58] := TE_4515HH;
HornAlarms[59] := AIT_4516HH;
HornAlarms[60] := TE_4516HH;
HornAlarms[61] := PT_4550LL;
HornAlarms[62] := PT_4550HH;
HornAlarms[63] := SC_4700RLHH;
HornAlarms[64] := AIT_4700HH;
HornAlarms[65] := AIT_4701HH;
HornAlarms[66] := AIT_4702HH;
HornAlarms[67] := AIT_4704HH;
HornAlarms[68] := AIT_4708HH;
HornAlarms[69] := AIT_4709H;
HornAlarms[70] := AIT_4709HH;
HornAlarms[71] := AIT_4710H;
HornAlarms[72] := AIT_4710HH;
HornAlarms[73] := AIT_4713LL;
HornAlarms[74] := AIT_4713L;
HornAlarms[75] := AIT_4713HH;
HornAlarms[76] := AIT_4714H;
HornAlarms[77] := AIT_4714HH;
HornAlarms[78] := AIT_4715H;
HornAlarms[79] := AIT_4715HH;
HornAlarms[80] := AIT_4716H;
HornAlarms[81] := AIT_4716HH;
HornAlarms[82] := PT_4800HH;
HornAlarms[83] := PT_4802HH;
HornAlarms[84] := AIT_4807LL;
HornAlarms[85] := TE_4807HH;
HornAlarms[86] := PT_4808HH;
HornAlarms[87] := PT_4809HH;
HornAlarms[88] := PT_4810HH;
HornAlarms[89] := H_E_STOPH;
HornAlarms[90] := S_E_STOPH;
HornAlarms[91] := LSS_E_STOPH;

// Rising edge of silence button: silence every currently active alarm
IF HS_4705 AND NOT HS_4705_PREV THEN
    FOR i_array := 1 TO 91 DO
        IF HornAlarms[i_array] THEN
            HornAlarmsSilenced[i_array] := TRUE;
        END_IF;
    END_FOR;
END_IF;
HS_4705_PREV := HS_4705;

// Falling edge of an alarm: clear its silence so a re-trip sounds again
FOR i_array := 1 TO 91 DO
    IF NOT HornAlarms[i_array] AND HornAlarmsPrev[i_array] THEN
        HornAlarmsSilenced[i_array] := FALSE;
    END_IF;
    HornAlarmsPrev[i_array] := HornAlarms[i_array];
END_FOR;

// Horn sounds only if demanded AND at least one active alarm is unsilenced
H_4705 := FALSE;
IF HORN_DEMAND THEN
    FOR i_array := 1 TO 91 DO
        IF HornAlarms[i_array] AND NOT HornAlarmsSilenced[i_array] THEN
            H_4705 := TRUE;
        END_IF;
    END_FOR;
END_IF;
