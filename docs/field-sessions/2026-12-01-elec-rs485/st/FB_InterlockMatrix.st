FUNCTION_BLOCK FB_InterlockMatrix

VAR_INPUT
    Enable: BOOL := TRUE;                           // Enable interlock processing
    CurrentMqttMessage: STRING;                     // MQTT commands from subscriber
    CurrentMqttMessageReady: STRING(255);           // Ready state message from ready subscriber
END_VAR

VAR

    // ----- Raw ADC Input Variables (4-20mA devices only) -----
    AIT_4708_RAW: DINT := 0;                            // AIT-4708 raw ADC value
    AIT_4709_RAW: DINT := 0;                            // AIT-4709 raw ADC value
    AIT_4710_RAW: DINT := 0;                            // AIT-4710 raw ADC value
    AIT_4713_RAW: DINT := 0;                            // AIT-4713 raw ADC value
    AIT_4714_RAW: DINT := 0;                            // AIT-4714 raw ADC value
    AIT_4715_RAW: DINT := 0;                            // AIT-4715 raw ADC value
    AIT_4716_RAW: DINT := 0;                            // AIT-4716 raw ADC value
    AIT_4807_RAW: DINT := 0;                            // AIT-4807 raw ADC value
    FIT_4122_RAW: DINT := 0;                            // FIT-4122 raw ADC value
    FIT_4703_RAW: DINT := 0;                            // FIT-4703 raw ADC value
    IC_4010_RAW: DINT := 0;                             // IC-4010 raw ADC value
    IC_4011_RAW: DINT := 0;                             // IC-4011 raw ADC value
    IC_4100_RAW: DINT := 0;                             // IC-4100 raw ADC value
    IC_4105_RAW: DINT := 0;                             // IC-4105 raw ADC value
    IC_4111_RAW: DINT := 0;                             // IC-4111 raw ADC value
    IC_4200_RAW: DINT := 0;                             // IC-4200 raw ADC value
    MC_4106_RAW: DINT := 0;                             // MC-4106 raw ADC value
    MC_4500_RAW: DINT := 0;                             // MC-4500 raw ADC value
    MC_4509_RAW: DINT := 0;                             // MC-4509 raw ADC value
    MC_4701_RAW: DINT := 0;                             // MC-4701 raw ADC value
    PT_4020_RAW: DINT := 0;                             // PT-4020 raw ADC value
    PT_4021_RAW: DINT := 0;                             // PT-4021 raw ADC value
    PT_4022_RAW: DINT := 0;                             // PT-4022 raw ADC value
    PT_4023_RAW: DINT := 0;                             // PT-4023 raw ADC value
    PT_4120_RAW: DINT := 0;                             // PT-4120 raw ADC value
    PT_4121_RAW: DINT := 0;                             // PT-4121 raw ADC value
    PT_4220_RAW: DINT := 0;                             // PT-4220 raw ADC value
    PT_4221_RAW: DINT := 0;                             // PT-4221 raw ADC value
    PT_4362_RAW: DINT := 0;                             // PT-4362 raw ADC value
    PT_4400_RAW: DINT := 0;                             // PT-4400 raw ADC value
    PT_4500_RAW: DINT := 0;                             // PT-4500 raw ADC value
    PT_4503_RAW: DINT := 0;                             // PT-4503 raw ADC value
    PT_4506_RAW: DINT := 0;                             // PT-4506 raw ADC value
    PT_4509_RAW: DINT := 0;                             // PT-4509 raw ADC value
    PT_4512_RAW: DINT := 0;                             // PT-4512 raw ADC value
    PT_4513_RAW: DINT := 0;                             // PT-4513 raw ADC value
    PT_4517_RAW: DINT := 0;                             // PT-4517 raw ADC value
    PT_4550_RAW: DINT := 0;                             // PT-4550 raw ADC value
    PT_4560_RAW: DINT := 0;                             // PT-4560 raw ADC value
    PT_4561_RAW: DINT := 0;                             // PT-4561 raw ADC value
    PT_4600_RAW: DINT := 0;                             // PT-4600 raw ADC value
    PT_4800_RAW: DINT := 0;                             // PT-4800 raw ADC value
    PT_4801_RAW: DINT := 0;                             // PT-4801 raw ADC value
    PT_4802_RAW: DINT := 0;                             // PT-4802 raw ADC value
    PT_4803_RAW: DINT := 0;                             // PT-4803 raw ADC value
    PT_4808_RAW: DINT := 0;                             // PT-4808 raw ADC value
    PT_4809_RAW: DINT := 0;                             // PT-4809 raw ADC value
    PT_4810_RAW: DINT := 0;                             // PT-4810 raw ADC value
    VT_4105_RAW: DINT := 0;                             // VT-4105 raw ADC value
    VT_4133_RAW: DINT := 0;                             // VT-4133 raw ADC value
    VT_4134_RAW: DINT := 0;                             // VT-4134 raw ADC value

    // ----- Analog Input Devices (REAL - standard 4-20mA) -----
    AIT_4708_V: REAL := 0.0;                              // AIT-4708 sensor
    AIT_4709_V: REAL := 0.0;                              // AIT-4709 sensor
    AIT_4710_V: REAL := 0.0;                              // AIT-4710 sensor
    AIT_4713_V: REAL := 0.0;                              // AIT-4713 sensor
    AIT_4714_V: REAL := 0.0;                              // AIT-4714 sensor
    AIT_4715_V: REAL := 0.0;                              // AIT-4715 sensor
    AIT_4716_V: REAL := 0.0;                              // AIT-4716 sensor
    AIT_4807_V: REAL := 0.0;                              // AIT-4807 sensor
    DPT_4032_P1A_V: REAL := 0.0;                          // DPT-4032_P1A sensor
    DPT_4032_P1B_V: REAL := 0.0;                          // DPT-4032_P1B sensor
    DPT_4032_P2_V: REAL := 0.0;                           // DPT-4032_P2 sensor
    DPT_4129_P1A_V: REAL := 0.0;                          // DPT-4129_P1A sensor
    DPT_4129_P1B_V: REAL := 0.0;                          // DPT-4129_P1B sensor
    DPT_4129_P2_V: REAL := 0.0;                           // DPT-4129_P2 sensor
    FIT_4122_F: REAL := 0.0;                              // FIT-4122 sensor
    FIT_4703_F: REAL := 0.0;                              // FIT-4703 sensor
    IC_4010_I: REAL := 0.0;                               // IC-4010 sensor
    IC_4011_I: REAL := 0.0;                               // IC-4011 sensor
    IC_4100_I: REAL := 0.0;                               // IC-4100 sensor
    IC_4105_I: REAL := 0.0;                               // IC-4105 sensor
    IC_4111_I: REAL := 0.0;                               // IC-4111 sensor
    IC_4200_I: REAL := 0.0;                               // IC-4200 sensor
    LT_4003_L: REAL := 0.0;                               // LT-4003 sensor
    LT_4103_L: REAL := 0.0;                               // LT-4103 sensor
    LT_4207_L: REAL := 0.0;                               // LT-4207 sensor
    MC_4106_M: REAL := 0.0;                               // MC-4106 sensor
    MC_4500_M: REAL := 0.0;                               // MC-4500 sensor
    MC_4509_M: REAL := 0.0;                               // MC-4509 sensor
    MC_4701_M: REAL := 0.0;                               // MC-4701 sensor
    PT_4020_P: REAL := 0.0;                               // PT-4020 sensor
    PT_4021_P: REAL := 0.0;                               // PT-4021 sensor
    PT_4022_P: REAL := 0.0;                               // PT-4022 sensor
    PT_4023_P: REAL := 0.0;                               // PT-4023 sensor
    PT_4120_P: REAL := 0.0;                               // PT-4120 sensor
    PT_4121_P: REAL := 0.0;                               // PT-4121 sensor
    PT_4220_P: REAL := 0.0;                               // PT-4220 sensor
    PT_4221_P: REAL := 0.0;                               // PT-4221 sensor
    PT_4362_P: REAL := 0.0;                               // PT-4362 sensor
    PT_4400_P: REAL := 0.0;                               // PT-4400 sensor
    PT_4500_P: REAL := 0.0;                               // PT-4500 sensor
    PT_4503_P: REAL := 0.0;                               // PT-4503 sensor
    PT_4506_P: REAL := 0.0;                               // PT-4506 sensor
    PT_4509_P: REAL := 0.0;                               // PT-4509 sensor
    PT_4512_P: REAL := 0.0;                               // PT-4512 sensor
    PT_4513_P: REAL := 0.0;                               // PT-4513 sensor
    PT_4517_P: REAL := 0.0;                               // PT-4517 sensor
    PT_4550_P: REAL := 0.0;                               // PT-4550 sensor
    PT_4560_P: REAL := 0.0;                               // PT-4560 sensor
    PT_4561_P: REAL := 0.0;                               // PT-4561 sensor
    PT_4600_P: REAL := 0.0;                               // PT-4600 sensor
    PT_4800_P: REAL := 0.0;                               // PT-4800 sensor
    PT_4801_P: REAL := 0.0;                               // PT-4801 sensor
    PT_4802_P: REAL := 0.0;                               // PT-4802 sensor
    PT_4803_P: REAL := 0.0;                               // PT-4803 sensor
    PT_4808_P: REAL := 0.0;                               // PT-4808 sensor
    PT_4809_P: REAL := 0.0;                               // PT-4809 sensor
    PT_4810_P: REAL := 0.0;                               // PT-4810 sensor
    SP_4001_V: REAL := 0.0;                               // SP-4001 sensor
    SP_4102_V: REAL := 0.0;                               // SP-4102 sensor
    SP_4203_V: REAL := 0.0;                               // SP-4203 sensor
    SP_4205_V: REAL := 0.0;                               // SP-4205 sensor
    TE_4001_T: REAL := 0.0;                               // TE-4001 sensor
    TE_4007_T: REAL := 0.0;                               // TE-4007 sensor
    TE_4008_T: REAL := 0.0;                               // TE-4008 sensor
    TE_4036_T: REAL := 0.0;                               // TE-4036 sensor
    TE_4101_T: REAL := 0.0;                               // TE-4101 sensor
    TE_4107_T: REAL := 0.0;                               // TE-4107 sensor
    TE_4110_T: REAL := 0.0;                               // TE-4110 sensor
    TE_4113_T: REAL := 0.0;                               // TE-4113 sensor
    TE_4114_T: REAL := 0.0;                               // TE-4114 sensor
    TE_4116_T: REAL := 0.0;                               // TE-4116 sensor
    TE_4133_T: REAL := 0.0;                               // TE-4133 sensor
    TE_4134_T: REAL := 0.0;                               // TE-4134 sensor
    TE_4203_T: REAL := 0.0;                               // TE-4203 sensor
    TE_4205_T: REAL := 0.0;                               // TE-4205 sensor
    TE_4223_T: REAL := 0.0;                               // TE-4223 sensor
    TE_4224_T: REAL := 0.0;                               // TE-4224 sensor
    TE_4502_T: REAL := 0.0;                               // TE-4502 sensor
    TE_4515_T: REAL := 0.0;                               // TE-4515 sensor
    TE_4706_T: REAL := 0.0;                               // TE-4706 sensor
    TE_4707_T: REAL := 0.0;                               // TE-4707 sensor
    TE_4807_T: REAL := 0.0;                               // TE-4807 sensor
    TE_HCP_T: REAL := 0.0;                                // TE-HCP sensor
    TE_MCP_T: REAL := 0.0;                                // TE-MCP sensor
    TE_PLC_T: REAL := 0.0;                                // TE-PLC sensor
    VT_4105_V: REAL := 0.0;                               // VT-4105 sensor
    VT_4133_V: REAL := 0.0;                               // VT-4133 sensor
    VT_4134_V: REAL := 0.0;                               // VT-4134 sensor

    // ----- Word Order Input Devices (IEEE 754 float, ARRAY[0..1] OF WORD + UNION) -----
    // Swap (1-0-3-2): [1]=high, [0]=low  |  Standard (0-1-2-3): [0]=high, [1]=low
    // Uses pre-defined U_DwordToReal UNION type
    AIT_4514_V_RAW: ARRAY[0..1] OF WORD;                          // AIT-4514 Modbus raw words (swap)
    uAIT_4514_V: U_DwordToReal;                             // AIT-4514 UNION converter
    AIT_4514_V: REAL := 0.0;                              // AIT-4514 final value
    AIT_4516_V_RAW: ARRAY[0..1] OF WORD;                          // AIT-4516 Modbus raw words (swap)
    uAIT_4516_V: U_DwordToReal;                             // AIT-4516 UNION converter
    AIT_4516_V: REAL := 0.0;                              // AIT-4516 final value
    TE_4514_T_RAW: ARRAY[0..1] OF WORD;                           // TE-4514 Modbus raw words (swap)
    uTE_4514_T: U_DwordToReal;                              // TE-4514 UNION converter
    TE_4514_T: REAL := 0.0;                               // TE-4514 final value
    TE_4516_T_RAW: ARRAY[0..1] OF WORD;                           // TE-4516 Modbus raw words (swap)
    uTE_4516_T: U_DwordToReal;                              // TE-4516 UNION converter
    TE_4516_T: REAL := 0.0;                               // TE-4516 final value

    AIT_4807_V_RAW: ARRAY[0..1] OF WORD;                          // AIT-4807 Modbus raw words (swap) - ORPH2 ORP_Val
    uAIT_4807_V: U_DwordToReal;                             // AIT-4807 UNION converter
    TE_4807_T_RAW: ARRAY[0..1] OF WORD;                           // TE-4807 Modbus raw words (swap) - ORPH2 ORP_Temp
    uTE_4807_T: U_DwordToReal;                              // TE-4807 UNION converter


    // ----- 485 Scaled Input Devices (WORD _RAW with scale factor) -----
    AIT_4700_V_RAW: WORD := 0;                          // AIT-4700 RS485 raw (x0.1 for value)
    AIT_4700_V: REAL := 0.0;                              // AIT-4700 scaled value
    AIT_4701_V_RAW: WORD := 0;                          // AIT-4701 RS485 raw (x0.1 for value)
    AIT_4701_V: REAL := 0.0;                              // AIT-4701 scaled value
    AIT_4702_V_RAW: WORD := 0;                          // AIT-4702 RS485 raw (x0.1 for value)
    AIT_4702_V: REAL := 0.0;                              // AIT-4702 scaled value
    AIT_4704_V_RAW: WORD := 0;                          // AIT-4704 RS485 raw (x0.1 for value)
    AIT_4704_V: REAL := 0.0;                              // AIT-4704 scaled value
    TE_4011_T_RAW: WORD := 0;                           // TE-4011 RS485 raw (x0.1 for value)
    TE_4011_T: REAL := 0.0;                               // TE-4011 scaled value
    TE_4012_T_RAW: WORD := 0;                           // TE-4012 RS485 raw (x0.1 for value)
    TE_4012_T: REAL := 0.0;                               // TE-4012 scaled value
    TE_4102_T_RAW: WORD := 0;                           // TE-4102 RS485 raw (x0.1 for value)
    TE_4102_T: REAL := 0.0;                               // TE-4102 scaled value
    TE_4112_T_RAW: WORD := 0;                           // TE-4112 RS485 raw (x0.1 for value)
    TE_4112_T: REAL := 0.0;                               // TE-4112 scaled value
    TE_4204_T_RAW: WORD := 0;                           // TE-4204 RS485 raw (x0.1 for value)
    TE_4204_T: REAL := 0.0;                               // TE-4204 scaled value

    // ----- Derived Input Devices (REAL, computed from formula) -----
    DPT_4032_DENS_V: REAL := 0.0;                         // DPT-4032-DENS derived value
    DPT_4032_LVL_V: REAL := 0.0;                          // DPT-4032-LVL derived value
    DPT_4032_LVLPCT_V: REAL := 0.0;                       // DPT-4032-LVLPCT derived value
    DPT_4032_VOL_V: REAL := 0.0;                          // DPT-4032-VOL derived value
    DPT_4032_VOLPCT_V: REAL := 0.0;                       // DPT-4032-VOLPCT derived value
    DPT_4129_DENS_V: REAL := 0.0;                         // DPT-4129-DENS derived value
    DPT_4129_LVL_V: REAL := 0.0;                          // DPT-4129-LVL derived value
    DPT_4129_LVLPCT_V: REAL := 0.0;                       // DPT-4129-LVLPCT derived value
    DPT_4129_VOL_V: REAL := 0.0;                          // DPT-4129-VOL derived value
    DPT_4129_VOLPCT_V: REAL := 0.0;                       // DPT-4129-VOLPCT derived value
    DP_4504_P: REAL := 0.0;                               // DP-4504 derived value

    // ----- Digital Input Devices (BOOL) -----
    DS_4711_V: BOOL := FALSE;                               // DS-4711 sensor
    DS_4712_V: BOOL := FALSE;                               // DS-4712 sensor
    DS_4713_V: BOOL := FALSE;                               // DS-4713 sensor
    HE_4010: BOOL := FALSE;                                 // HE-4010 sensor
    HE_4011: BOOL := FALSE;                                 // HE-4011 sensor
    HE_4100: BOOL := FALSE;                                 // HE-4100 sensor
    HE_4111: BOOL := FALSE;                                 // HE-4111 sensor
    HE_4200: BOOL := FALSE;                                 // HE-4200 sensor
    H_E_STOP: BOOL := FALSE;                                // H-E-STOP sensor
    LSS_E_STOP: BOOL := FALSE;                              // LSS-E-STOP sensor
    LS_4401_S: BOOL := FALSE;                               // LS-4401 sensor
    LS_4402_S: BOOL := FALSE;                               // LS-4402 sensor
    LS_4403_S: BOOL := FALSE;                               // LS-4403 sensor
    LS_4404_S: BOOL := FALSE;                               // LS-4404 sensor
    LS_4501_S: BOOL := FALSE;                               // LS-4501 sensor
    LS_4504_S: BOOL := FALSE;                               // LS-4504 sensor
    LS_4505_S: BOOL := FALSE;                               // LS-4505 sensor
    LS_4507_S: BOOL := FALSE;                               // LS-4507 sensor
    LS_4508_S: BOOL := FALSE;                               // LS-4508 sensor
    LS_4510_S: BOOL := FALSE;                               // LS-4510 sensor
    LS_4511_S: BOOL := FALSE;                               // LS-4511 sensor
    LS_4601_S: BOOL := FALSE;                               // LS-4601 sensor
    LS_4602_S: BOOL := FALSE;                               // LS-4602 sensor
    LS_4603_S: BOOL := FALSE;                               // LS-4603 sensor
    LS_4604_S: BOOL := FALSE;                               // LS-4604 sensor
    LS_4804_S: BOOL := FALSE;                               // LS-4804 sensor
    LS_4805_S: BOOL := FALSE;                               // LS-4805 sensor
    LS_4806_S: BOOL := FALSE;                               // LS-4806 sensor
    SC_4700RL_S: BOOL := FALSE;                             // SC-4700RL sensor
    S_E_STOP: BOOL := FALSE;                                // S-E-STOP sensor

    // ----- Permissive Flags (BOOL, written by hand-written permissive logic) -----
    PERMISSIVE_1: BOOL := FALSE;                            // PERMISSIVE-1 (TRUE = blocking)
    PERMISSIVE_2: BOOL := FALSE;                            // PERMISSIVE-2 (TRUE = blocking)
    PERMISSIVE_3: BOOL := FALSE;                            // PERMISSIVE-3 (TRUE = blocking)
    PERMISSIVE_4: BOOL := FALSE;                            // PERMISSIVE-4 (TRUE = blocking)
    PERMISSIVE_5: BOOL := FALSE;                            // PERMISSIVE-5 (TRUE = blocking)
    PERMISSIVE_6: BOOL := FALSE;                            // PERMISSIVE-6 (TRUE = blocking)
    PERMISSIVE_7: BOOL := FALSE;                            // PERMISSIVE-7 (TRUE = blocking)
    PERMISSIVE_8: BOOL := FALSE;                            // PERMISSIVE-8 (TRUE = blocking)
    PERMISSIVE_9: BOOL := FALSE;                            // PERMISSIVE-9 (TRUE = blocking)
    PERMISSIVE_10: BOOL := FALSE;                           // PERMISSIVE-10 (TRUE = blocking)
    PERMISSIVE_11: BOOL := FALSE;                           // PERMISSIVE-11 (TRUE = blocking)
    PERMISSIVE_12: BOOL := FALSE;                           // PERMISSIVE-12 (TRUE = blocking)
    PERMISSIVE_13: BOOL := FALSE;                           // PERMISSIVE-13 (TRUE = blocking)
    PERMISSIVE_14: BOOL := FALSE;                           // PERMISSIVE-14 (TRUE = blocking)
    PERMISSIVE_15: BOOL := FALSE;                           // PERMISSIVE-15 (TRUE = blocking)
    PERMISSIVE_16: BOOL := FALSE;                           // PERMISSIVE-16 (TRUE = blocking)

    // ----- Alarm Definitions -----
    AIT_4514H: BOOL := FALSE;                               // AIT-4514 H alarm
    AIT_4514HH: BOOL := FALSE;                              // AIT-4514 HH alarm
    AIT_4516H: BOOL := FALSE;                               // AIT-4516 H alarm
    AIT_4516HH: BOOL := FALSE;                              // AIT-4516 HH alarm
    AIT_4516L: BOOL := FALSE;                               // AIT-4516 L alarm
    AIT_4700H: BOOL := FALSE;                               // AIT-4700 H alarm
    AIT_4700HH: BOOL := FALSE;                              // AIT-4700 HH alarm
    AIT_4701H: BOOL := FALSE;                               // AIT-4701 H alarm
    AIT_4701HH: BOOL := FALSE;                              // AIT-4701 HH alarm
    AIT_4702H: BOOL := FALSE;                               // AIT-4702 H alarm
    AIT_4702HH: BOOL := FALSE;                              // AIT-4702 HH alarm
    AIT_4704H: BOOL := FALSE;                               // AIT-4704 H alarm
    AIT_4704HH: BOOL := FALSE;                              // AIT-4704 HH alarm
    AIT_4708H: BOOL := FALSE;                               // AIT-4708 H alarm
    AIT_4708HH: BOOL := FALSE;                              // AIT-4708 HH alarm
    AIT_4709H: BOOL := FALSE;                               // AIT-4709 H alarm
    AIT_4709HH: BOOL := FALSE;                              // AIT-4709 HH alarm
    AIT_4710H: BOOL := FALSE;                               // AIT-4710 H alarm
    AIT_4710HH: BOOL := FALSE;                              // AIT-4710 HH alarm
    AIT_4713H: BOOL := FALSE;                               // AIT-4713 H alarm
    AIT_4713HH: BOOL := FALSE;                              // AIT-4713 HH alarm
    AIT_4713L: BOOL := FALSE;                               // AIT-4713 L alarm
    AIT_4713LL: BOOL := FALSE;                              // AIT-4713 LL alarm
    AIT_4714H: BOOL := FALSE;                               // AIT-4714 H alarm
    AIT_4714HH: BOOL := FALSE;                              // AIT-4714 HH alarm
    AIT_4715H: BOOL := FALSE;                               // AIT-4715 H alarm
    AIT_4715HH: BOOL := FALSE;                              // AIT-4715 HH alarm
    AIT_4716H: BOOL := FALSE;                               // AIT-4716 H alarm
    AIT_4716HH: BOOL := FALSE;                              // AIT-4716 HH alarm
    AIT_4807L: BOOL := FALSE;                               // AIT-4807 L alarm
    AIT_4807LL: BOOL := FALSE;                              // AIT-4807 LL alarm
    DP_4504H: BOOL := FALSE;                                // DP-4504 H alarm
    DP_4504L: BOOL := FALSE;                                // DP-4504 L alarm
    DS_4711L: BOOL := FALSE;                                // DS-4711 L alarm
    DS_4712L: BOOL := FALSE;                                // DS-4712 L alarm
    DS_4713L: BOOL := FALSE;                                // DS-4713 L alarm
    FIT_4703L: BOOL := FALSE;                               // FIT-4703 L alarm
    FIT_4703LL: BOOL := FALSE;                              // FIT-4703 LL alarm
    H_E_STOPH: BOOL := FALSE;                               // H-E-STOP H alarm
    IC_4010H: BOOL := FALSE;                                // IC-4010 H alarm
    IC_4010HH: BOOL := FALSE;                               // IC-4010 HH alarm
    IC_4011H: BOOL := FALSE;                                // IC-4011 H alarm
    IC_4011HH: BOOL := FALSE;                               // IC-4011 HH alarm
    IC_4100H: BOOL := FALSE;                                // IC-4100 H alarm
    IC_4100HH: BOOL := FALSE;                               // IC-4100 HH alarm
    IC_4105H: BOOL := FALSE;                                // IC-4105 H alarm
    IC_4105HH: BOOL := FALSE;                               // IC-4105 HH alarm
    IC_4111H: BOOL := FALSE;                                // IC-4111 H alarm
    IC_4111HH: BOOL := FALSE;                               // IC-4111 HH alarm
    IC_4200H: BOOL := FALSE;                                // IC-4200 H alarm
    IC_4200HH: BOOL := FALSE;                               // IC-4200 HH alarm
    LSS_E_STOPH: BOOL := FALSE;                             // LSS-E-STOP H alarm
    LS_4401H: BOOL := FALSE;                                // LS-4401 H alarm
    LS_4401HH: BOOL := FALSE;                               // LS-4401 HH alarm
    LS_4402H: BOOL := FALSE;                                // LS-4402 H alarm
    LS_4403H: BOOL := FALSE;                                // LS-4403 H alarm
    LS_4404HH: BOOL := FALSE;                               // LS-4404 HH alarm
    LS_4501H: BOOL := FALSE;                                // LS-4501 H alarm
    LS_4504H: BOOL := FALSE;                                // LS-4504 H alarm
    LS_4505HH: BOOL := FALSE;                               // LS-4505 HH alarm
    LS_4507H: BOOL := FALSE;                                // LS-4507 H alarm
    LS_4508HH: BOOL := FALSE;                               // LS-4508 HH alarm
    LS_4510H: BOOL := FALSE;                                // LS-4510 H alarm
    LS_4511HH: BOOL := FALSE;                               // LS-4511 HH alarm
    LS_4601H: BOOL := FALSE;                                // LS-4601 H alarm
    LS_4602H: BOOL := FALSE;                                // LS-4602 H alarm
    LS_4603H: BOOL := FALSE;                                // LS-4603 H alarm
    LS_4604HH: BOOL := FALSE;                               // LS-4604 HH alarm
    LS_4804L: BOOL := FALSE;                                // LS-4804 L alarm
    LS_4805H: BOOL := FALSE;                                // LS-4805 H alarm
    LS_4806HH: BOOL := FALSE;                               // LS-4806 HH alarm
    LT_4003H: BOOL := FALSE;                                // LT-4003 H alarm
    LT_4003HH: BOOL := FALSE;                               // LT-4003 HH alarm
    LT_4003L: BOOL := FALSE;                                // LT-4003 L alarm
    LT_4003LL: BOOL := FALSE;                               // LT-4003 LL alarm
    LT_4103H: BOOL := FALSE;                                // LT-4103 H alarm
    LT_4103HH: BOOL := FALSE;                               // LT-4103 HH alarm
    LT_4103L: BOOL := FALSE;                                // LT-4103 L alarm
    LT_4103LL: BOOL := FALSE;                               // LT-4103 LL alarm
    MC_4106H: BOOL := FALSE;                                // MC-4106 H alarm
    MC_4106HH: BOOL := FALSE;                               // MC-4106 HH alarm
    MC_4106L: BOOL := FALSE;                                // MC-4106 L alarm
    MC_4106LL: BOOL := FALSE;                               // MC-4106 LL alarm
    MC_4500H: BOOL := FALSE;                                // MC-4500 H alarm
    MC_4500L: BOOL := FALSE;                                // MC-4500 L alarm
    MC_4509L: BOOL := FALSE;                                // MC-4509 L alarm
    MC_4701L: BOOL := FALSE;                                // MC-4701 L alarm
    MC_4701LL: BOOL := FALSE;                               // MC-4701 LL alarm
    PT_4020H: BOOL := FALSE;                                // PT-4020 H alarm
    PT_4020HH: BOOL := FALSE;                               // PT-4020 HH alarm
    PT_4020L: BOOL := FALSE;                                // PT-4020 L alarm
    PT_4020LL: BOOL := FALSE;                               // PT-4020 LL alarm
    PT_4021H: BOOL := FALSE;                                // PT-4021 H alarm
    PT_4021HH: BOOL := FALSE;                               // PT-4021 HH alarm
    PT_4021L: BOOL := FALSE;                                // PT-4021 L alarm
    PT_4021LL: BOOL := FALSE;                               // PT-4021 LL alarm
    PT_4022H: BOOL := FALSE;                                // PT-4022 H alarm
    PT_4022HH: BOOL := FALSE;                               // PT-4022 HH alarm
    PT_4022L: BOOL := FALSE;                                // PT-4022 L alarm
    PT_4022LL: BOOL := FALSE;                               // PT-4022 LL alarm
    PT_4023H: BOOL := FALSE;                                // PT-4023 H alarm
    PT_4023HH: BOOL := FALSE;                               // PT-4023 HH alarm
    PT_4023L: BOOL := FALSE;                                // PT-4023 L alarm
    PT_4023LL: BOOL := FALSE;                               // PT-4023 LL alarm
    PT_4120H: BOOL := FALSE;                                // PT-4120 H alarm
    PT_4120HH: BOOL := FALSE;                               // PT-4120 HH alarm
    PT_4120L: BOOL := FALSE;                                // PT-4120 L alarm
    PT_4120LL: BOOL := FALSE;                               // PT-4120 LL alarm
    PT_4121H: BOOL := FALSE;                                // PT-4121 H alarm
    PT_4121HH: BOOL := FALSE;                               // PT-4121 HH alarm
    PT_4121L: BOOL := FALSE;                                // PT-4121 L alarm
    PT_4121LL: BOOL := FALSE;                               // PT-4121 LL alarm
    PT_4220H: BOOL := FALSE;                                // PT-4220 H alarm
    PT_4220HH: BOOL := FALSE;                               // PT-4220 HH alarm
    PT_4220L: BOOL := FALSE;                                // PT-4220 L alarm
    PT_4220LL: BOOL := FALSE;                               // PT-4220 LL alarm
    PT_4221H: BOOL := FALSE;                                // PT-4221 H alarm
    PT_4221HH: BOOL := FALSE;                               // PT-4221 HH alarm
    PT_4221L: BOOL := FALSE;                                // PT-4221 L alarm
    PT_4221LL: BOOL := FALSE;                               // PT-4221 LL alarm
    PT_4362H: BOOL := FALSE;                                // PT-4362 H alarm
    PT_4362HH: BOOL := FALSE;                               // PT-4362 HH alarm
    PT_4362L: BOOL := FALSE;                                // PT-4362 L alarm
    PT_4362LL: BOOL := FALSE;                               // PT-4362 LL alarm
    PT_4400H: BOOL := FALSE;                                // PT-4400 H alarm
    PT_4400HH: BOOL := FALSE;                               // PT-4400 HH alarm
    PT_4400L: BOOL := FALSE;                                // PT-4400 L alarm
    PT_4400LL: BOOL := FALSE;                               // PT-4400 LL alarm
    PT_4500H: BOOL := FALSE;                                // PT-4500 H alarm
    PT_4500HH: BOOL := FALSE;                               // PT-4500 HH alarm
    PT_4500L: BOOL := FALSE;                                // PT-4500 L alarm
    PT_4500LL: BOOL := FALSE;                               // PT-4500 LL alarm
    PT_4503H: BOOL := FALSE;                                // PT-4503 H alarm
    PT_4503HH: BOOL := FALSE;                               // PT-4503 HH alarm
    PT_4506H: BOOL := FALSE;                                // PT-4506 H alarm
    PT_4506HH: BOOL := FALSE;                               // PT-4506 HH alarm
    PT_4506L: BOOL := FALSE;                                // PT-4506 L alarm
    PT_4506LL: BOOL := FALSE;                               // PT-4506 LL alarm
    PT_4509H: BOOL := FALSE;                                // PT-4509 H alarm
    PT_4509HH: BOOL := FALSE;                               // PT-4509 HH alarm
    PT_4509L: BOOL := FALSE;                                // PT-4509 L alarm
    PT_4509LL: BOOL := FALSE;                               // PT-4509 LL alarm
    PT_4512H: BOOL := FALSE;                                // PT-4512 H alarm
    PT_4512HH: BOOL := FALSE;                               // PT-4512 HH alarm
    PT_4512L: BOOL := FALSE;                                // PT-4512 L alarm
    PT_4512LL: BOOL := FALSE;                               // PT-4512 LL alarm
    PT_4513H: BOOL := FALSE;                                // PT-4513 H alarm
    PT_4513HH: BOOL := FALSE;                               // PT-4513 HH alarm
    PT_4517H: BOOL := FALSE;                                // PT-4517 H alarm
    PT_4517HH: BOOL := FALSE;                               // PT-4517 HH alarm
    PT_4517L: BOOL := FALSE;                                // PT-4517 L alarm
    PT_4517LL: BOOL := FALSE;                               // PT-4517 LL alarm
    PT_4550H: BOOL := FALSE;                                // PT-4550 H alarm
    PT_4550HH: BOOL := FALSE;                               // PT-4550 HH alarm
    PT_4550L: BOOL := FALSE;                                // PT-4550 L alarm
    PT_4550LL: BOOL := FALSE;                               // PT-4550 LL alarm
    PT_4560H: BOOL := FALSE;                                // PT-4560 H alarm
    PT_4560HH: BOOL := FALSE;                               // PT-4560 HH alarm
    PT_4560L: BOOL := FALSE;                                // PT-4560 L alarm
    PT_4560LL: BOOL := FALSE;                               // PT-4560 LL alarm
    PT_4600H: BOOL := FALSE;                                // PT-4600 H alarm
    PT_4600HH: BOOL := FALSE;                               // PT-4600 HH alarm
    PT_4600L: BOOL := FALSE;                                // PT-4600 L alarm
    PT_4600LL: BOOL := FALSE;                               // PT-4600 LL alarm
    PT_4800H: BOOL := FALSE;                                // PT-4800 H alarm
    PT_4800HH: BOOL := FALSE;                               // PT-4800 HH alarm
    PT_4800L: BOOL := FALSE;                                // PT-4800 L alarm
    PT_4800LL: BOOL := FALSE;                               // PT-4800 LL alarm
    PT_4801H: BOOL := FALSE;                                // PT-4801 H alarm
    PT_4801HH: BOOL := FALSE;                               // PT-4801 HH alarm
    PT_4801L: BOOL := FALSE;                                // PT-4801 L alarm
    PT_4801LL: BOOL := FALSE;                               // PT-4801 LL alarm
    PT_4802H: BOOL := FALSE;                                // PT-4802 H alarm
    PT_4802HH: BOOL := FALSE;                               // PT-4802 HH alarm
    PT_4802L: BOOL := FALSE;                                // PT-4802 L alarm
    PT_4802LL: BOOL := FALSE;                               // PT-4802 LL alarm
    PT_4803H: BOOL := FALSE;                                // PT-4803 H alarm
    PT_4803HH: BOOL := FALSE;                               // PT-4803 HH alarm
    PT_4803L: BOOL := FALSE;                                // PT-4803 L alarm
    PT_4803LL: BOOL := FALSE;                               // PT-4803 LL alarm
    PT_4808H: BOOL := FALSE;                                // PT-4808 H alarm
    PT_4808HH: BOOL := FALSE;                               // PT-4808 HH alarm
    PT_4808L: BOOL := FALSE;                                // PT-4808 L alarm
    PT_4808LL: BOOL := FALSE;                               // PT-4808 LL alarm
    PT_4809H: BOOL := FALSE;                                // PT-4809 H alarm
    PT_4809HH: BOOL := FALSE;                               // PT-4809 HH alarm
    PT_4809L: BOOL := FALSE;                                // PT-4809 L alarm
    PT_4809LL: BOOL := FALSE;                               // PT-4809 LL alarm
    PT_4810H: BOOL := FALSE;                                // PT-4810 H alarm
    PT_4810HH: BOOL := FALSE;                               // PT-4810 HH alarm
    PT_4810L: BOOL := FALSE;                                // PT-4810 L alarm
    PT_4810LL: BOOL := FALSE;                               // PT-4810 LL alarm
    SC_4700RLHH: BOOL := FALSE;                             // SC-4700RL HH alarm
    S_E_STOPH: BOOL := FALSE;                               // S-E-STOP H alarm
    TE_4001H: BOOL := FALSE;                                // TE-4001 H alarm
    TE_4001HH: BOOL := FALSE;                               // TE-4001 HH alarm
    TE_4001L: BOOL := FALSE;                                // TE-4001 L alarm
    TE_4007H: BOOL := FALSE;                                // TE-4007 H alarm
    TE_4007HH: BOOL := FALSE;                               // TE-4007 HH alarm
    TE_4008H: BOOL := FALSE;                                // TE-4008 H alarm
    TE_4008HH: BOOL := FALSE;                               // TE-4008 HH alarm
    TE_4008L: BOOL := FALSE;                                // TE-4008 L alarm
    TE_4008LL: BOOL := FALSE;                               // TE-4008 LL alarm
    TE_4011H: BOOL := FALSE;                                // TE-4011 H alarm
    TE_4011HH: BOOL := FALSE;                               // TE-4011 HH alarm
    TE_4012H: BOOL := FALSE;                                // TE-4012 H alarm
    TE_4012HH: BOOL := FALSE;                               // TE-4012 HH alarm
    TE_4101H: BOOL := FALSE;                                // TE-4101 H alarm
    TE_4101HH: BOOL := FALSE;                               // TE-4101 HH alarm
    TE_4101L: BOOL := FALSE;                                // TE-4101 L alarm
    TE_4101LL: BOOL := FALSE;                               // TE-4101 LL alarm
    TE_4102H: BOOL := FALSE;                                // TE-4102 H alarm
    TE_4102HH: BOOL := FALSE;                               // TE-4102 HH alarm
    TE_4107H: BOOL := FALSE;                                // TE-4107 H alarm
    TE_4107HH: BOOL := FALSE;                               // TE-4107 HH alarm
    TE_4110H: BOOL := FALSE;                                // TE-4110 H alarm
    TE_4110HH: BOOL := FALSE;                               // TE-4110 HH alarm
    TE_4110L: BOOL := FALSE;                                // TE-4110 L alarm
    TE_4110LL: BOOL := FALSE;                               // TE-4110 LL alarm
    TE_4112H: BOOL := FALSE;                                // TE-4112 H alarm
    TE_4112HH: BOOL := FALSE;                               // TE-4112 HH alarm
    TE_4113H: BOOL := FALSE;                                // TE-4113 H alarm
    TE_4113HH: BOOL := FALSE;                               // TE-4113 HH alarm
    TE_4114H: BOOL := FALSE;                                // TE-4114 H alarm
    TE_4114HH: BOOL := FALSE;                               // TE-4114 HH alarm
    TE_4116H: BOOL := FALSE;                                // TE-4116 H alarm
    TE_4116HH: BOOL := FALSE;                               // TE-4116 HH alarm
    TE_4133H: BOOL := FALSE;                                // TE-4133 H alarm
    TE_4133HH: BOOL := FALSE;                               // TE-4133 HH alarm
    TE_4134H: BOOL := FALSE;                                // TE-4134 H alarm
    TE_4134HH: BOOL := FALSE;                               // TE-4134 HH alarm
    TE_4203H: BOOL := FALSE;                                // TE-4203 H alarm
    TE_4203HH: BOOL := FALSE;                               // TE-4203 HH alarm
    TE_4203L: BOOL := FALSE;                                // TE-4203 L alarm
    TE_4204H: BOOL := FALSE;                                // TE-4204 H alarm
    TE_4204HH: BOOL := FALSE;                               // TE-4204 HH alarm
    TE_4204L: BOOL := FALSE;                                // TE-4204 L alarm
    TE_4204LL: BOOL := FALSE;                               // TE-4204 LL alarm
    TE_4205H: BOOL := FALSE;                                // TE-4205 H alarm
    TE_4205HH: BOOL := FALSE;                               // TE-4205 HH alarm
    TE_4223H: BOOL := FALSE;                                // TE-4223 H alarm
    TE_4223HH: BOOL := FALSE;                               // TE-4223 HH alarm
    TE_4223L: BOOL := FALSE;                                // TE-4223 L alarm
    TE_4223LL: BOOL := FALSE;                               // TE-4223 LL alarm
    TE_4224H: BOOL := FALSE;                                // TE-4224 H alarm
    TE_4224HH: BOOL := FALSE;                               // TE-4224 HH alarm
    TE_4224L: BOOL := FALSE;                                // TE-4224 L alarm
    TE_4224LL: BOOL := FALSE;                               // TE-4224 LL alarm
    TE_4502H: BOOL := FALSE;                                // TE-4502 H alarm
    TE_4502HH: BOOL := FALSE;                               // TE-4502 HH alarm
    TE_4514H: BOOL := FALSE;                                // TE-4514 H alarm
    TE_4514HH: BOOL := FALSE;                               // TE-4514 HH alarm
    TE_4515H: BOOL := FALSE;                                // TE-4515 H alarm
    TE_4515HH: BOOL := FALSE;                               // TE-4515 HH alarm
    TE_4516H: BOOL := FALSE;                                // TE-4516 H alarm
    TE_4516HH: BOOL := FALSE;                               // TE-4516 HH alarm
    TE_4706H: BOOL := FALSE;                                // TE-4706 H alarm
    TE_4706HH: BOOL := FALSE;                               // TE-4706 HH alarm
    TE_4707H: BOOL := FALSE;                                // TE-4707 H alarm
    TE_4707HH: BOOL := FALSE;                               // TE-4707 HH alarm
    TE_4807HH: BOOL := FALSE;                               // TE-4807 HH alarm
    TE_HCPHH: BOOL := FALSE;                                // TE-HCP HH alarm
    TE_MCPHH: BOOL := FALSE;                                // TE-MCP HH alarm
    TE_PLCHH: BOOL := FALSE;                                // TE-PLC HH alarm
    TIC_4010FA: BOOL := FALSE;                              // TIC-4010  alarm
    TIC_4011FA: BOOL := FALSE;                              // TIC-4011  alarm
    TIC_4100FA: BOOL := FALSE;                              // TIC-4100  alarm
    TIC_4111FA: BOOL := FALSE;                              // TIC-4111  alarm
    TIC_4200FA: BOOL := FALSE;                              // TIC-4200  alarm
    VT_4105H: BOOL := FALSE;                                // VT-4105 H alarm
    VT_4105HH: BOOL := FALSE;                               // VT-4105 HH alarm

    // ----- Setpoint Definitions -----
    AIT_4514_H_SP: REAL := 530.0;                           // AIT-4514 H setpoint
    AIT_4514_HH_SP: REAL := 570.0;                          // AIT-4514 HH setpoint
    AIT_4516_H_SP: REAL := 8.0;                           // AIT-4516 H setpoint
    AIT_4516_HH_SP: REAL := 9.0;                          // AIT-4516 HH setpoint
    AIT_4516_L_SP: REAL := 6.0;                           // AIT-4516 L setpoint
    AIT_4700_H_SP: REAL := 1.0;                           // AIT-4700 H setpoint
    AIT_4700_HH_SP: REAL := 5.0;                          // AIT-4700 HH setpoint
    AIT_4701_H_SP: REAL := 1.0;                           // AIT-4701 H setpoint
    AIT_4701_HH_SP: REAL := 5.0;                          // AIT-4701 HH setpoint
    AIT_4702_H_SP: REAL := 1.0;                           // AIT-4702 H setpoint
    AIT_4702_HH_SP: REAL := 5.0;                          // AIT-4702 HH setpoint
    AIT_4704_H_SP: REAL := 1.0;                           // AIT-4704 H setpoint
    AIT_4704_HH_SP: REAL := 5.0;                          // AIT-4704 HH setpoint
    AIT_4708_H_SP: REAL := 1.0;                           // AIT-4708 H setpoint
    AIT_4708_HH_SP: REAL := 5.0;                          // AIT-4708 HH setpoint
    AIT_4709_H_SP: REAL := 0.3;                           // AIT-4709 H setpoint
    AIT_4709_HH_SP: REAL := 1.0;                          // AIT-4709 HH setpoint
    AIT_4710_H_SP: REAL := 0.5;                           // AIT-4710 H setpoint
    AIT_4710_HH_SP: REAL := 1.0;                          // AIT-4710 HH setpoint
    AIT_4713_H_SP: REAL := 21.5;                           // AIT-4713 H setpoint
    AIT_4713_HH_SP: REAL := 22.0;                          // AIT-4713 HH setpoint
    AIT_4713_L_SP: REAL := 19.5;                           // AIT-4713 L setpoint
    AIT_4713_LL_SP: REAL := 19.0;                          // AIT-4713 LL setpoint
    AIT_4714_H_SP: REAL := 0.3;                           // AIT-4714 H setpoint
    AIT_4714_HH_SP: REAL := 1.0;                          // AIT-4714 HH setpoint
    AIT_4715_H_SP: REAL := 0.3;                           // AIT-4715 H setpoint
    AIT_4715_HH_SP: REAL := 1.0;                          // AIT-4715 HH setpoint
    AIT_4716_H_SP: REAL := 0.3;                           // AIT-4716 H setpoint
    AIT_4716_HH_SP: REAL := 1.0;                          // AIT-4716 HH setpoint
    AIT_4807_L_SP: REAL := 8.0;                           // AIT-4807 L setpoint
    AIT_4807_LL_SP: REAL := 7.0;                          // AIT-4807 LL setpoint
    DP_4504_H_SP: REAL := 60.0;                            // DP-4504 H setpoint
    DP_4504_L_SP: REAL := 30.0;                            // DP-4504 L setpoint
    FIT_4703_L_SP: REAL := 350.0;                           // FIT-4703 L setpoint
    FIT_4703_LL_SP: REAL := 300.0;                          // FIT-4703 LL setpoint
    IC_4010_H_SP: REAL := 12.0;                            // IC-4010 H setpoint
    IC_4010_HH_SP: REAL := 14.0;                           // IC-4010 HH setpoint
    IC_4011_H_SP: REAL := 12.0;                            // IC-4011 H setpoint
    IC_4011_HH_SP: REAL := 14.0;                           // IC-4011 HH setpoint
    IC_4100_H_SP: REAL := 12.0;                            // IC-4100 H setpoint
    IC_4100_HH_SP: REAL := 14.0;                           // IC-4100 HH setpoint
    IC_4105_H_SP: REAL := 2550.0;                            // IC-4105 H setpoint
    IC_4105_HH_SP: REAL := 2600.0;                           // IC-4105 HH setpoint
    IC_4111_H_SP: REAL := 12.0;                            // IC-4111 H setpoint
    IC_4111_HH_SP: REAL := 14.0;                           // IC-4111 HH setpoint
    IC_4200_H_SP: REAL := 12.0;                            // IC-4200 H setpoint
    IC_4200_HH_SP: REAL := 14.0;                           // IC-4200 HH setpoint
    LT_4003_H_SP: REAL := 70.0;                            // LT-4003 H setpoint
    LT_4003_HH_SP: REAL := 80.0;                           // LT-4003 HH setpoint
    LT_4003_L_SP: REAL := 30.0;                            // LT-4003 L setpoint
    LT_4003_LL_SP: REAL := 10.0;                           // LT-4003 LL setpoint
    LT_4103_H_SP: REAL := 70.0;                            // LT-4103 H setpoint
    LT_4103_HH_SP: REAL := 80.0;                           // LT-4103 HH setpoint
    LT_4103_L_SP: REAL := 65.0;                            // LT-4103 L setpoint
    LT_4103_LL_SP: REAL := 50.0;                           // LT-4103 LL setpoint
    MC_4106_H_SP: REAL := 10.0;                            // MC-4106 H setpoint
    MC_4106_HH_SP: REAL := 13.0;                           // MC-4106 HH setpoint
    MC_4106_L_SP: REAL := 3.0;                            // MC-4106 L setpoint
    MC_4106_LL_SP: REAL := 0.0;                           // MC-4106 LL setpoint
    MC_4500_H_SP: REAL := 15.0;                            // MC-4500 H setpoint
    MC_4500_L_SP: REAL := 10.0;                            // MC-4500 L setpoint
    MC_4509_L_SP: REAL := 4.0;                            // MC-4509 L setpoint
    MC_4701_L_SP: REAL := 4.1;                            // MC-4701 L setpoint
    MC_4701_LL_SP: REAL := 4.0;                           // MC-4701 LL setpoint
    PT_4020_H_SP: REAL := 3.0;                            // PT-4020 H setpoint
    PT_4020_HH_SP: REAL := 5.5;                           // PT-4020 HH setpoint
    PT_4020_L_SP: REAL := -1.5;                            // PT-4020 L setpoint
    PT_4020_LL_SP: REAL := -4.0;                           // PT-4020 LL setpoint
    PT_4021_H_SP: REAL := 3.0;                            // PT-4021 H setpoint
    PT_4021_HH_SP: REAL := 5.5;                           // PT-4021 HH setpoint
    PT_4021_L_SP: REAL := -1.5;                            // PT-4021 L setpoint
    PT_4021_LL_SP: REAL := -4.0;                           // PT-4021 LL setpoint
    PT_4022_H_SP: REAL := 3.0;                            // PT-4022 H setpoint
    PT_4022_HH_SP: REAL := 5.5;                           // PT-4022 HH setpoint
    PT_4022_L_SP: REAL := -1.5;                            // PT-4022 L setpoint
    PT_4022_LL_SP: REAL := -4.0;                           // PT-4022 LL setpoint
    PT_4023_H_SP: REAL := 3.0;                            // PT-4023 H setpoint
    PT_4023_HH_SP: REAL := 5.5;                           // PT-4023 HH setpoint
    PT_4023_L_SP: REAL := -1.5;                            // PT-4023 L setpoint
    PT_4023_LL_SP: REAL := -4.0;                           // PT-4023 LL setpoint
    PT_4120_H_SP: REAL := 3.0;                            // PT-4120 H setpoint
    PT_4120_HH_SP: REAL := 5.5;                           // PT-4120 HH setpoint
    PT_4120_L_SP: REAL := -1.5;                            // PT-4120 L setpoint
    PT_4120_LL_SP: REAL := -4.0;                           // PT-4120 LL setpoint
    PT_4121_H_SP: REAL := 3.0;                            // PT-4121 H setpoint
    PT_4121_HH_SP: REAL := 5.5;                           // PT-4121 HH setpoint
    PT_4121_L_SP: REAL := -1.5;                            // PT-4121 L setpoint
    PT_4121_LL_SP: REAL := -4.0;                           // PT-4121 LL setpoint
    PT_4220_H_SP: REAL := 3.0;                            // PT-4220 H setpoint
    PT_4220_HH_SP: REAL := 5.5;                           // PT-4220 HH setpoint
    PT_4220_L_SP: REAL := -1.5;                            // PT-4220 L setpoint
    PT_4220_LL_SP: REAL := -4.0;                           // PT-4220 LL setpoint
    PT_4221_H_SP: REAL := 3.0;                            // PT-4221 H setpoint
    PT_4221_HH_SP: REAL := 5.5;                           // PT-4221 HH setpoint
    PT_4221_L_SP: REAL := -1.5;                            // PT-4221 L setpoint
    PT_4221_LL_SP: REAL := -4.0;                           // PT-4221 LL setpoint
    PT_4362_H_SP: REAL := 12.0;                            // PT-4362 H setpoint
    PT_4362_HH_SP: REAL := 15.0;                           // PT-4362 HH setpoint
    PT_4362_L_SP: REAL := 1.0;                            // PT-4362 L setpoint
    PT_4362_LL_SP: REAL := 0.0;                           // PT-4362 LL setpoint
    PT_4400_H_SP: REAL := 40.0;                            // PT-4400 H setpoint
    PT_4400_HH_SP: REAL := 50.0;                           // PT-4400 HH setpoint
    PT_4400_L_SP: REAL := 5.0;                            // PT-4400 L setpoint
    PT_4400_LL_SP: REAL := 0.0;                           // PT-4400 LL setpoint
    PT_4500_H_SP: REAL := 2.0;                            // PT-4500 H setpoint
    PT_4500_HH_SP: REAL := 3.0;                           // PT-4500 HH setpoint
    PT_4500_L_SP: REAL := -7.0;                            // PT-4500 L setpoint
    PT_4500_LL_SP: REAL := -15.0;                           // PT-4500 LL setpoint
    PT_4503_H_SP: REAL := 2.0;                            // PT-4503 H setpoint
    PT_4503_HH_SP: REAL := 4.0;                           // PT-4503 HH setpoint
    PT_4506_H_SP: REAL := 1.0;                            // PT-4506 H setpoint
    PT_4506_HH_SP: REAL := 2.0;                           // PT-4506 HH setpoint
    PT_4506_L_SP: REAL := -1.0;                            // PT-4506 L setpoint
    PT_4506_LL_SP: REAL := -2.0;                           // PT-4506 LL setpoint
    PT_4509_H_SP: REAL := 1.0;                            // PT-4509 H setpoint
    PT_4509_HH_SP: REAL := 2.0;                           // PT-4509 HH setpoint
    PT_4509_L_SP: REAL := -1.0;                            // PT-4509 L setpoint
    PT_4509_LL_SP: REAL := -2.0;                           // PT-4509 LL setpoint
    PT_4512_H_SP: REAL := 1.0;                            // PT-4512 H setpoint
    PT_4512_HH_SP: REAL := 2.0;                           // PT-4512 HH setpoint
    PT_4512_L_SP: REAL := -1.0;                            // PT-4512 L setpoint
    PT_4512_LL_SP: REAL := -2.0;                           // PT-4512 LL setpoint
    PT_4513_H_SP: REAL := 2.0;                            // PT-4513 H setpoint
    PT_4513_HH_SP: REAL := 7.0;                           // PT-4513 HH setpoint
    PT_4517_H_SP: REAL := 45.0;                            // PT-4517 H setpoint
    PT_4517_HH_SP: REAL := 60.0;                           // PT-4517 HH setpoint
    PT_4517_L_SP: REAL := 30.0;                            // PT-4517 L setpoint
    PT_4517_LL_SP: REAL := 15.0;                           // PT-4517 LL setpoint
    PT_4550_H_SP: REAL := 5.0;                            // PT-4550 H setpoint
    PT_4550_HH_SP: REAL := 9.0;                           // PT-4550 HH setpoint
    PT_4550_L_SP: REAL := 0.0;                            // PT-4550 L setpoint
    PT_4550_LL_SP: REAL := -3.0;                           // PT-4550 LL setpoint
    PT_4560_H_SP: REAL := 10.0;                            // PT-4560 H setpoint
    PT_4560_HH_SP: REAL := 20.0;                           // PT-4560 HH setpoint
    PT_4560_L_SP: REAL := 0.0;                            // PT-4560 L setpoint
    PT_4560_LL_SP: REAL := -5.0;                           // PT-4560 LL setpoint
    PT_4600_H_SP: REAL := 50.0;                            // PT-4600 H setpoint
    PT_4600_HH_SP: REAL := 80.0;                           // PT-4600 HH setpoint
    PT_4600_L_SP: REAL := 0.0;                            // PT-4600 L setpoint
    PT_4600_LL_SP: REAL := -5.0;                           // PT-4600 LL setpoint
    PT_4800_H_SP: REAL := 0.0;                            // PT-4800 H setpoint
    PT_4800_HH_SP: REAL := 7.0;                           // PT-4800 HH setpoint
    PT_4800_L_SP: REAL := -1.0;                            // PT-4800 L setpoint
    PT_4800_LL_SP: REAL := -5.0;                           // PT-4800 LL setpoint
    PT_4801_H_SP: REAL := 1.0;                            // PT-4801 H setpoint
    PT_4801_HH_SP: REAL := 3.0;                           // PT-4801 HH setpoint
    PT_4801_L_SP: REAL := -1.0;                            // PT-4801 L setpoint
    PT_4801_LL_SP: REAL := -5.0;                           // PT-4801 LL setpoint
    PT_4802_H_SP: REAL := 1.0;                            // PT-4802 H setpoint
    PT_4802_HH_SP: REAL := 2.0;                           // PT-4802 HH setpoint
    PT_4802_L_SP: REAL := -1.0;                            // PT-4802 L setpoint
    PT_4802_LL_SP: REAL := -5.0;                           // PT-4802 LL setpoint
    PT_4803_H_SP: REAL := 1.0;                            // PT-4803 H setpoint
    PT_4803_HH_SP: REAL := 2.0;                           // PT-4803 HH setpoint
    PT_4803_L_SP: REAL := -1.0;                            // PT-4803 L setpoint
    PT_4803_LL_SP: REAL := -5.0;                           // PT-4803 LL setpoint
    PT_4808_H_SP: REAL := 30.0;                            // PT-4808 H setpoint
    PT_4808_HH_SP: REAL := 40.0;                           // PT-4808 HH setpoint
    PT_4808_L_SP: REAL := -1.0;                            // PT-4808 L setpoint
    PT_4808_LL_SP: REAL := -5.0;                           // PT-4808 LL setpoint
    PT_4809_H_SP: REAL := 10.0;                            // PT-4809 H setpoint
    PT_4809_HH_SP: REAL := 20.0;                           // PT-4809 HH setpoint
    PT_4809_L_SP: REAL := -1.0;                            // PT-4809 L setpoint
    PT_4809_LL_SP: REAL := -5.0;                           // PT-4809 LL setpoint
    PT_4810_H_SP: REAL := 75.0;                            // PT-4810 H setpoint
    PT_4810_HH_SP: REAL := 80.0;                           // PT-4810 HH setpoint
    PT_4810_L_SP: REAL := 68.0;                            // PT-4810 L setpoint
    PT_4810_LL_SP: REAL := 61.0;                           // PT-4810 LL setpoint
    TE_4001_H_SP: REAL := 650.0;                            // TE-4001 H setpoint
    TE_4001_HH_SP: REAL := 700.0;                           // TE-4001 HH setpoint
    TE_4001_L_SP: REAL := 300.0;                            // TE-4001 L setpoint
    TE_4007_H_SP: REAL := 80.0;                            // TE-4007 H setpoint
    TE_4007_HH_SP: REAL := 100.0;                           // TE-4007 HH setpoint
    TE_4008_H_SP: REAL := 600.0;                            // TE-4008 H setpoint
    TE_4008_HH_SP: REAL := 700.0;                           // TE-4008 HH setpoint
    TE_4008_L_SP: REAL := 300.0;                            // TE-4008 L setpoint
    TE_4008_LL_SP: REAL := 200.0;                           // TE-4008 LL setpoint
    TE_4011_H_SP: REAL := 800.0;                            // TE-4011 H setpoint
    TE_4011_HH_SP: REAL := 900.0;                           // TE-4011 HH setpoint
    TE_4012_H_SP: REAL := 800.0;                            // TE-4012 H setpoint
    TE_4012_HH_SP: REAL := 900.0;                           // TE-4012 HH setpoint
    TE_4101_H_SP: REAL := 700.0;                            // TE-4101 H setpoint
    TE_4101_HH_SP: REAL := 760.0;                           // TE-4101 HH setpoint
    TE_4101_L_SP: REAL := 300.0;                            // TE-4101 L setpoint
    TE_4101_LL_SP: REAL := 100.0;                           // TE-4101 LL setpoint
    TE_4102_H_SP: REAL := 650.0;                            // TE-4102 H setpoint
    TE_4102_HH_SP: REAL := 700.0;                           // TE-4102 HH setpoint
    TE_4107_H_SP: REAL := 150.0;                            // TE-4107 H setpoint
    TE_4107_HH_SP: REAL := 200.0;                           // TE-4107 HH setpoint
    TE_4110_H_SP: REAL := 650.0;                            // TE-4110 H setpoint
    TE_4110_HH_SP: REAL := 700.0;                           // TE-4110 HH setpoint
    TE_4110_L_SP: REAL := 300.0;                            // TE-4110 L setpoint
    TE_4110_LL_SP: REAL := 100.0;                           // TE-4110 LL setpoint
    TE_4112_H_SP: REAL := 650.0;                            // TE-4112 H setpoint
    TE_4112_HH_SP: REAL := 700.0;                           // TE-4112 HH setpoint
    TE_4113_H_SP: REAL := 400.0;                            // TE-4113 H setpoint
    TE_4113_HH_SP: REAL := 500.0;                           // TE-4113 HH setpoint
    TE_4114_H_SP: REAL := 400.0;                            // TE-4114 H setpoint
    TE_4114_HH_SP: REAL := 500.0;                           // TE-4114 HH setpoint
    TE_4116_H_SP: REAL := 30.0;                            // TE-4116 H setpoint
    TE_4116_HH_SP: REAL := 50.0;                           // TE-4116 HH setpoint
    TE_4133_H_SP: REAL := 400.0;                            // TE-4133 H setpoint
    TE_4133_HH_SP: REAL := 500.0;                           // TE-4133 HH setpoint
    TE_4134_H_SP: REAL := 400.0;                            // TE-4134 H setpoint
    TE_4134_HH_SP: REAL := 500.0;                           // TE-4134 HH setpoint
    TE_4203_H_SP: REAL := 500.0;                            // TE-4203 H setpoint
    TE_4203_HH_SP: REAL := 700.0;                           // TE-4203 HH setpoint
    TE_4203_L_SP: REAL := 300.0;                            // TE-4203 L setpoint
    TE_4204_H_SP: REAL := 650.0;                            // TE-4204 H setpoint
    TE_4204_HH_SP: REAL := 750.0;                           // TE-4204 HH setpoint
    TE_4204_L_SP: REAL := 300.0;                            // TE-4204 L setpoint
    TE_4204_LL_SP: REAL := 100.0;                           // TE-4204 LL setpoint
    TE_4205_H_SP: REAL := 100.0;                            // TE-4205 H setpoint
    TE_4205_HH_SP: REAL := 200.0;                           // TE-4205 HH setpoint
    TE_4223_H_SP: REAL := 650.0;                            // TE-4223 H setpoint
    TE_4223_HH_SP: REAL := 700.0;                           // TE-4223 HH setpoint
    TE_4223_L_SP: REAL := 300.0;                            // TE-4223 L setpoint
    TE_4223_LL_SP: REAL := 100.0;                           // TE-4223 LL setpoint
    TE_4224_H_SP: REAL := 650.0;                            // TE-4224 H setpoint
    TE_4224_HH_SP: REAL := 700.0;                           // TE-4224 HH setpoint
    TE_4224_L_SP: REAL := 300.0;                            // TE-4224 L setpoint
    TE_4224_LL_SP: REAL := 100.0;                           // TE-4224 LL setpoint
    TE_4502_H_SP: REAL := 24.0;                            // TE-4502 H setpoint
    TE_4502_HH_SP: REAL := 27.0;                           // TE-4502 HH setpoint
    TE_4514_H_SP: REAL := 24.0;                            // TE-4514 H setpoint
    TE_4514_HH_SP: REAL := 27.0;                           // TE-4514 HH setpoint
    TE_4515_H_SP: REAL := 24.0;                            // TE-4515 H setpoint
    TE_4515_HH_SP: REAL := 27.0;                           // TE-4515 HH setpoint
    TE_4516_H_SP: REAL := 15.0;                            // TE-4516 H setpoint
    TE_4516_HH_SP: REAL := 22.0;                           // TE-4516 HH setpoint
    TE_4706_H_SP: REAL := 80.0;                            // TE-4706 H setpoint
    TE_4706_HH_SP: REAL := 100.0;                           // TE-4706 HH setpoint
    TE_4707_H_SP: REAL := 80.0;                            // TE-4707 H setpoint
    TE_4707_HH_SP: REAL := 100.0;                           // TE-4707 HH setpoint
    TE_4807_HH_SP: REAL := 50.0;                           // TE-4807 HH setpoint
    TE_HCP_HH_SP: REAL := 75.0;                            // TE-HCP HH setpoint
    TE_MCP_HH_SP: REAL := 75.0;                            // TE-MCP HH setpoint
    TE_PLC_HH_SP: REAL := 75.0;                            // TE-PLC HH setpoint
    VT_4105_H_SP: REAL := 4.5;                            // VT-4105 H setpoint
    VT_4105_HH_SP: REAL := 5.5;                           // VT-4105 HH setpoint

    // ----- Output Device Definitions -----
    AG_4037: BOOL := FALSE;                                 // AG-4037 control
    BL_4106: BOOL := FALSE;                                 // BL-4106 control
    BL_4701: BOOL := FALSE;                                 // BL-4701 control
    ELEC_E_STOP: BOOL := FALSE;                             // ELEC-E-STOP control
    GL_4705: BOOL := FALSE;                                 // GL-4705 control
    HEX_4500: BOOL := FALSE;                                // HEX-4500 control
    HS_4705: BOOL := FALSE;                                 // HS-4705 control
    H_4705: BOOL := FALSE;                                  // H-4705 control
    MPV_4002: BOOL := FALSE;                                // MPV-4002 control
    MPV_4102: BOOL := FALSE;                                // MPV-4102 control
    MV_4401: BOOL := FALSE;                                 // MV-4401 control
    MV_4404: BOOL := FALSE;                                 // MV-4404 control
    MV_4407: BOOL := FALSE;                                 // MV-4407 control
    MV_4412: BOOL := FALSE;                                 // MV-4412 control
    MV_4504: BOOL := FALSE;                                 // MV-4504 control
    MV_4505: BOOL := FALSE;                                 // MV-4505 control
    MV_4513: BOOL := FALSE;                                 // MV-4513 control
    MV_4514: BOOL := FALSE;                                 // MV-4514 control
    MV_4515: BOOL := FALSE;                                 // MV-4515 control
    MV_4516: BOOL := FALSE;                                 // MV-4516 control
    MV_4524: BOOL := FALSE;                                 // MV-4524 control
    MV_4525: BOOL := FALSE;                                 // MV-4525 control
    MV_4526: BOOL := FALSE;                                 // MV-4526 control
    MV_4527: BOOL := FALSE;                                 // MV-4527 control
    MV_4535: BOOL := FALSE;                                 // MV-4535 control
    MV_4536: BOOL := FALSE;                                 // MV-4536 control
    MV_4538: BOOL := FALSE;                                 // MV-4538 control
    MV_4539: BOOL := FALSE;                                 // MV-4539 control
    MV_4540: BOOL := FALSE;                                 // MV-4540 control
    MV_4605: BOOL := FALSE;                                 // MV-4605 control
    MV_4609: BOOL := FALSE;                                 // MV-4609 control
    MV_4701: BOOL := FALSE;                                 // MV-4701 control
    MV_4702: BOOL := FALSE;                                 // MV-4702 control
    MV_4703: BOOL := FALSE;                                 // MV-4703 control
    MV_4804: BOOL := FALSE;                                 // MV-4804 control
    MV_4805: BOOL := FALSE;                                 // MV-4805 control
    MV_4806: BOOL := FALSE;                                 // MV-4806 control
    PS_4105: BOOL := FALSE;                                 // PS-4105 control
    PS_4105A: BOOL := FALSE;                                // PS-4105A control
    PS_4105ASP: REAL := 0.0;                                // PS-4105ASP setpoint
    PS_4105ASP2: REAL := 0.0;                               // PS-4105ASP2 setpoint
    PS_4105M: BOOL := FALSE;                                // PS-4105M control
    PS_4105SP: REAL := 0.0;                                 // PS-4105SP setpoint
    P_4509: BOOL := FALSE;                                  // P-4509 control
    RL_4705: BOOL := FALSE;                                 // RL-4705 control
    SP_4010: REAL := 0.0;                                   // SP-4010 (RS485 float)
    SP_4011: REAL := 0.0;                                   // SP-4011 (RS485 float)
    SP_4100: REAL := 0.0;                                   // SP-4100 (RS485 float)
    SP_4111: REAL := 0.0;                                   // SP-4111 (RS485 float)
    SP_4200: REAL := 0.0;                                   // SP-4200 (RS485 float)
    SV_4020: BOOL := FALSE;                                 // SV-4020 control
    SV_4021: BOOL := FALSE;                                 // SV-4021 control
    SV_4022: BOOL := FALSE;                                 // SV-4022 control
    SV_4023: BOOL := FALSE;                                 // SV-4023 control
    SV_4024: BOOL := FALSE;                                 // SV-4024 control
    SV_4025: BOOL := FALSE;                                 // SV-4025 control
    SV_4027: BOOL := FALSE;                                 // SV-4027 control
    SV_4030: BOOL := FALSE;                                 // SV-4030 control
    SV_4034: BOOL := FALSE;                                 // SV-4034 control
    SV_4120: BOOL := FALSE;                                 // SV-4120 control
    SV_4121: BOOL := FALSE;                                 // SV-4121 control
    SV_4122: BOOL := FALSE;                                 // SV-4122 control
    SV_4124: BOOL := FALSE;                                 // SV-4124 control
    SV_4127: BOOL := FALSE;                                 // SV-4127 control
    SV_4131: BOOL := FALSE;                                 // SV-4131 control
    SV_4220: BOOL := FALSE;                                 // SV-4220 control
    SV_4221: BOOL := FALSE;                                 // SV-4221 control
    SV_4222: BOOL := FALSE;                                 // SV-4222 control
    SV_4308: BOOL := FALSE;                                 // SV-4308 control
    SV_4316: BOOL := FALSE;                                 // SV-4316 control
    SV_4317: BOOL := FALSE;                                 // SV-4317 control
    SV_4319: BOOL := FALSE;                                 // SV-4319 control
    SV_4331: BOOL := FALSE;                                 // SV-4331 control
    SV_4340: BOOL := FALSE;                                 // SV-4340 control
    SV_4342: BOOL := FALSE;                                 // SV-4342 control
    SV_4343: BOOL := FALSE;                                 // SV-4343 control
    SV_4353: BOOL := FALSE;                                 // SV-4353 control
    SV_4355: BOOL := FALSE;                                 // SV-4355 control
    SV_4356: BOOL := FALSE;                                 // SV-4356 control
    SV_4502: BOOL := FALSE;                                 // SV-4502 control
    SV_4508: BOOL := FALSE;                                 // SV-4508 control
    SV_4509: BOOL := FALSE;                                 // SV-4509 control
    SV_4519: BOOL := FALSE;                                 // SV-4519 control
    SV_4520: BOOL := FALSE;                                 // SV-4520 control
    SV_4530: BOOL := FALSE;                                 // SV-4530 control
    SV_4531: BOOL := FALSE;                                 // SV-4531 control
    SV_4550: BOOL := FALSE;                                 // SV-4550 control
    SV_4801: BOOL := FALSE;                                 // SV-4801 control
    SV_4808: BOOL := FALSE;                                 // SV-4808 control
    SV_4810: BOOL := FALSE;                                 // SV-4810 control
    TIC_4010: BOOL := FALSE;                                // TIC-4010 control
    TIC_4011: BOOL := FALSE;                                // TIC-4011 control
    TIC_4100: BOOL := FALSE;                                // TIC-4100 control
    TIC_4111: BOOL := FALSE;                                // TIC-4111 control
    TIC_4200: BOOL := FALSE;                                // TIC-4200 control
    YL_4705: BOOL := FALSE;                                 // YL-4705 control

    // ----- Output Device Output Variables -----
    // NOTE: E-STOP inputs are published directly in ALARM string, no OUTPUT variables needed
    // NOTE: RS485 outputs (TIC, PU_G, PU_H) write directly, no _OUTPUT copy needed
    // NOTE: RS485 Float devices (VFD feedback etc.) have no _OUTPUT copy needed
    // NOTE: READY tags have no _OUTPUT copy — own READY is declared above, foreign READYs are subscriber-set
    AG_4037_OUTPUT: BOOL := FALSE;                          // AG-4037 output
    BL_4106_OUTPUT: BOOL := FALSE;                          // BL-4106 output
    BL_4701_OUTPUT: BOOL := FALSE;                          // BL-4701 output
    GL_4705_OUTPUT: BOOL := FALSE;                          // GL-4705 output
    HEX_4500_OUTPUT: BOOL := FALSE;                         // HEX-4500 output
    HS_4705_OUTPUT: BOOL := FALSE;                          // HS-4705 output
    H_4705_OUTPUT: BOOL := FALSE;                           // H-4705 output
    MPV_4002_OUTPUT: BOOL := FALSE;                         // MPV-4002 output
    MPV_4102_OUTPUT: BOOL := FALSE;                         // MPV-4102 output
    MV_4401_OUTPUT: BOOL := FALSE;                          // MV-4401 output
    MV_4404_OUTPUT: BOOL := FALSE;                          // MV-4404 output
    MV_4407_OUTPUT: BOOL := FALSE;                          // MV-4407 output
    MV_4412_OUTPUT: BOOL := FALSE;                          // MV-4412 output
    MV_4504_OUTPUT: BOOL := FALSE;                          // MV-4504 output
    MV_4505_OUTPUT: BOOL := FALSE;                          // MV-4505 output
    MV_4513_OUTPUT: BOOL := FALSE;                          // MV-4513 output
    MV_4514_OUTPUT: BOOL := FALSE;                          // MV-4514 output
    MV_4515_OUTPUT: BOOL := FALSE;                          // MV-4515 output
    MV_4516_OUTPUT: BOOL := FALSE;                          // MV-4516 output
    MV_4524_OUTPUT: BOOL := FALSE;                          // MV-4524 output
    MV_4525_OUTPUT: BOOL := FALSE;                          // MV-4525 output
    MV_4526_OUTPUT: BOOL := FALSE;                          // MV-4526 output
    MV_4527_OUTPUT: BOOL := FALSE;                          // MV-4527 output
    MV_4535_OUTPUT: BOOL := FALSE;                          // MV-4535 output
    MV_4536_OUTPUT: BOOL := FALSE;                          // MV-4536 output
    MV_4538_OUTPUT: BOOL := FALSE;                          // MV-4538 output
    MV_4539_OUTPUT: BOOL := FALSE;                          // MV-4539 output
    MV_4540_OUTPUT: BOOL := FALSE;                          // MV-4540 output
    MV_4605_OUTPUT: BOOL := FALSE;                          // MV-4605 output
    MV_4609_OUTPUT: BOOL := FALSE;                          // MV-4609 output
    MV_4701_OUTPUT: BOOL := FALSE;                          // MV-4701 output
    MV_4702_OUTPUT: BOOL := FALSE;                          // MV-4702 output
    MV_4703_OUTPUT: BOOL := FALSE;                          // MV-4703 output
    MV_4804_OUTPUT: BOOL := FALSE;                          // MV-4804 output
    MV_4805_OUTPUT: BOOL := FALSE;                          // MV-4805 output
    MV_4806_OUTPUT: BOOL := FALSE;                          // MV-4806 output
    PS_4105_OUTPUT: BOOL := FALSE;                          // PS-4105 output
    PS_4105A_OUTPUT: BOOL := FALSE;                         // PS-4105A output
    PS_4105M_OUTPUT: BOOL := FALSE;                         // PS-4105M output
    P_4509_OUTPUT: BOOL := FALSE;                           // P-4509 output
    RL_4705_OUTPUT: BOOL := FALSE;                          // RL-4705 output
    SV_4020_OUTPUT: BOOL := FALSE;                          // SV-4020 output
    SV_4021_OUTPUT: BOOL := FALSE;                          // SV-4021 output
    SV_4022_OUTPUT: BOOL := FALSE;                          // SV-4022 output
    SV_4023_OUTPUT: BOOL := FALSE;                          // SV-4023 output
    SV_4024_OUTPUT: BOOL := FALSE;                          // SV-4024 output
    SV_4025_OUTPUT: BOOL := FALSE;                          // SV-4025 output
    SV_4027_OUTPUT: BOOL := FALSE;                          // SV-4027 output
    SV_4030_OUTPUT: BOOL := FALSE;                          // SV-4030 output
    SV_4034_OUTPUT: BOOL := FALSE;                          // SV-4034 output
    SV_4120_OUTPUT: BOOL := FALSE;                          // SV-4120 output
    SV_4121_OUTPUT: BOOL := FALSE;                          // SV-4121 output
    SV_4122_OUTPUT: BOOL := FALSE;                          // SV-4122 output
    SV_4124_OUTPUT: BOOL := FALSE;                          // SV-4124 output
    SV_4127_OUTPUT: BOOL := FALSE;                          // SV-4127 output
    SV_4131_OUTPUT: BOOL := FALSE;                          // SV-4131 output
    SV_4220_OUTPUT: BOOL := FALSE;                          // SV-4220 output
    SV_4221_OUTPUT: BOOL := FALSE;                          // SV-4221 output
    SV_4222_OUTPUT: BOOL := FALSE;                          // SV-4222 output
    SV_4308_OUTPUT: BOOL := FALSE;                          // SV-4308 output
    SV_4316_OUTPUT: BOOL := FALSE;                          // SV-4316 output
    SV_4317_OUTPUT: BOOL := FALSE;                          // SV-4317 output
    SV_4319_OUTPUT: BOOL := FALSE;                          // SV-4319 output
    SV_4331_OUTPUT: BOOL := FALSE;                          // SV-4331 output
    SV_4340_OUTPUT: BOOL := FALSE;                          // SV-4340 output
    SV_4342_OUTPUT: BOOL := FALSE;                          // SV-4342 output
    SV_4343_OUTPUT: BOOL := FALSE;                          // SV-4343 output
    SV_4353_OUTPUT: BOOL := FALSE;                          // SV-4353 output
    SV_4355_OUTPUT: BOOL := FALSE;                          // SV-4355 output
    SV_4356_OUTPUT: BOOL := FALSE;                          // SV-4356 output
    SV_4502_OUTPUT: BOOL := FALSE;                          // SV-4502 output
    SV_4508_OUTPUT: BOOL := FALSE;                          // SV-4508 output
    SV_4509_OUTPUT: BOOL := FALSE;                          // SV-4509 output
    SV_4519_OUTPUT: BOOL := FALSE;                          // SV-4519 output
    SV_4520_OUTPUT: BOOL := FALSE;                          // SV-4520 output
    SV_4530_OUTPUT: BOOL := FALSE;                          // SV-4530 output
    SV_4531_OUTPUT: BOOL := FALSE;                          // SV-4531 output
    SV_4550_OUTPUT: BOOL := FALSE;                          // SV-4550 output
    SV_4801_OUTPUT: BOOL := FALSE;                          // SV-4801 output
    SV_4808_OUTPUT: BOOL := FALSE;                          // SV-4808 output
    SV_4810_OUTPUT: BOOL := FALSE;                          // SV-4810 output
    YL_4705_OUTPUT: BOOL := FALSE;                          // YL-4705 output

    // ----- Global Bypass Variable -----
    // When TRUE, bypass disables ALL interlock protection
    GLOBAL_BYPASS: BOOL := FALSE;                    // Master interlock bypass
    MCP_CONTACTOR: BOOL := TRUE;                     // MCP Contactor

    // ----- PLC Status Tag -----
    ELEC_PLC_STATUS: BOOL := FALSE;                         // This PLC's status (published in STATUS_STRING)

    // ----- PLC Heartbeat Tag -----
    ELEC_PLC_HEARTBEAT: DINT := 0;                      // Heartbeat counter readback (assigned := Heartbeat)

    // ----- LCP (Lock Closed Pulse) Variables -----
    AIT_4516HH_LCP_TRIGGERED: BOOL := FALSE;                // Tracks if AIT-4516HH has triggered
    LS_4504H_LCP_TRIGGERED: BOOL := FALSE;                  // Tracks if LS-4504H has triggered
    LS_4505HH_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if LS-4505HH has triggered
    LS_4507H_LCP_TRIGGERED: BOOL := FALSE;                  // Tracks if LS-4507H has triggered
    LS_4508HH_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if LS-4508HH has triggered
    LS_4510H_LCP_TRIGGERED: BOOL := FALSE;                  // Tracks if LS-4510H has triggered
    LS_4511HH_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if LS-4511HH has triggered
    LT_4003HH_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if LT-4003HH has triggered
    LT_4103HH_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if LT-4103HH has triggered
    PT_4400HH_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4400HH has triggered
    PT_4400LL_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4400LL has triggered
    PT_4500HH_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4500HH has triggered
    PT_4513HH_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4513HH has triggered
    PT_4517HH_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4517HH has triggered
    PT_4550HH_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4550HH has triggered
    PT_4550L_LCP_TRIGGERED: BOOL := FALSE;                  // Tracks if PT-4550L has triggered
    PT_4600HH_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4600HH has triggered
    PT_4600LL_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4600LL has triggered
    PT_4808HH_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4808HH has triggered
    TE_4008LL_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if TE-4008LL has triggered
    TE_4101LL_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if TE-4101LL has triggered
    TE_4110LL_LCP_TRIGGERED: BOOL := FALSE;                 // Tracks if TE-4110LL has triggered
    TE_4203L_LCP_TRIGGERED: BOOL := FALSE;                  // Tracks if TE-4203L has triggered
    TE_4204L_LCP_TRIGGERED: BOOL := FALSE;                  // Tracks if TE-4204L has triggered

    // ----- LOP (Lock Open Pulse) Variables -----
    PT_4506HH_LOP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4506HH has triggered
    PT_4506LL_LOP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4506LL has triggered
    PT_4509HH_LOP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4509HH has triggered
    PT_4509LL_LOP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4509LL has triggered
    PT_4512HH_LOP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4512HH has triggered
    PT_4512LL_LOP_TRIGGERED: BOOL := FALSE;                 // Tracks if PT-4512LL has triggered
    PT_4801L_LOP_TRIGGERED: BOOL := FALSE;                  // Tracks if PT-4801L has triggered

    // ----- RS485 Scaled Writeable RAW Registers -----
    // Modbus master sends this WORD to the device; eng->raw conversion
    // happens in the FB body next to the read-direction (raw->eng) block.
    SP_4010_V_RAW: WORD := 0;                           // PID Setpoint writeable RAW register
    SP_4011_V_RAW: WORD := 0;                           // PID Setpoint writeable RAW register
    SP_4100_V_RAW: WORD := 0;                           // PID Setpoint writeable RAW register
    SP_4111_V_RAW: WORD := 0;                           // PID Setpoint writeable RAW register
    SP_4200_V_RAW: WORD := 0;                           // PID Setpoint writeable RAW register

    // ----- RS485 Write Trigger Variables -----
    // These triggers fire the Modbus write command (rising edge)
    // Triggers held TRUE for 20 scans to ensure Modbus master catches them
    SP_4010_TRIGGER: BOOL := FALSE;                         // PID Setpoint RS485 write trigger
    SP_4011_TRIGGER: BOOL := FALSE;                         // PID Setpoint RS485 write trigger
    SP_4100_TRIGGER: BOOL := FALSE;                         // PID Setpoint RS485 write trigger
    SP_4111_TRIGGER: BOOL := FALSE;                         // PID Setpoint RS485 write trigger
    SP_4200_TRIGGER: BOOL := FALSE;                         // PID Setpoint RS485 write trigger
    TIC_4010_RUN_TRIGGER: BOOL := FALSE;           // TIC-4010 Runmode write trigger
    TIC_4011_RUN_TRIGGER: BOOL := FALSE;           // TIC-4011 Runmode write trigger
    TIC_4100_RUN_TRIGGER: BOOL := FALSE;           // TIC-4100 Runmode write trigger
    TIC_4111_RUN_TRIGGER: BOOL := FALSE;           // TIC-4111 Runmode write trigger
    TIC_4200_RUN_TRIGGER: BOOL := FALSE;           // TIC-4200 Runmode write trigger

    // ----- RS485 Trigger Countdown Variables -----
    // Countdown to hold triggers TRUE for multiple scans
    SP_4010_TRIGGER_COUNT: INT := 0;                   // PID Setpoint trigger hold counter
    SP_4011_TRIGGER_COUNT: INT := 0;                   // PID Setpoint trigger hold counter
    SP_4100_TRIGGER_COUNT: INT := 0;                   // PID Setpoint trigger hold counter
    SP_4111_TRIGGER_COUNT: INT := 0;                   // PID Setpoint trigger hold counter
    SP_4200_TRIGGER_COUNT: INT := 0;                   // PID Setpoint trigger hold counter
    TIC_4010_RUN_TRIGGER_COUNT: INT := 0;          // TIC-4010 Runmode trigger hold counter
    TIC_4011_RUN_TRIGGER_COUNT: INT := 0;          // TIC-4011 Runmode trigger hold counter
    TIC_4100_RUN_TRIGGER_COUNT: INT := 0;          // TIC-4100 Runmode trigger hold counter
    TIC_4111_RUN_TRIGGER_COUNT: INT := 0;          // TIC-4111 Runmode trigger hold counter
    TIC_4200_RUN_TRIGGER_COUNT: INT := 0;          // TIC-4200 Runmode trigger hold counter

    // ----- RS485 Previous State Variables (for change detection) -----
    // Watched by RS485TriggerMaintenance action to fire triggers on value change
    SP_4010_V_RAW_PREV: WORD := 0;                      // PID Setpoint RAW previous (change detect)
    SP_4011_V_RAW_PREV: WORD := 0;                      // PID Setpoint RAW previous (change detect)
    SP_4100_V_RAW_PREV: WORD := 0;                      // PID Setpoint RAW previous (change detect)
    SP_4111_V_RAW_PREV: WORD := 0;                      // PID Setpoint RAW previous (change detect)
    SP_4200_V_RAW_PREV: WORD := 0;                      // PID Setpoint RAW previous (change detect)
    TIC_4010_PREV: BOOL := FALSE;                           // PID Controller previous state (change detect)
    TIC_4011_PREV: BOOL := FALSE;                           // PID Controller previous state (change detect)
    TIC_4100_PREV: BOOL := FALSE;                           // PID Controller previous state (change detect)
    TIC_4111_PREV: BOOL := FALSE;                           // PID Controller previous state (change detect)
    TIC_4200_PREV: BOOL := FALSE;                           // PID Controller previous state (change detect)

    // ----- NC / STOP Raw Inputs -----
    // Invert-logic NC contacts: raw input TRUE when OK, FALSE when triggered
    // STOP-family devices: always routed through _INPUT to prevent
    //   subscriber writes from being overwritten by the front-door recompute
    ELEC_E_STOP_INPUT: BOOL := TRUE;                       // ELEC-E-STOP raw input (NC: TRUE=OK)
    H_E_STOP_INPUT: BOOL := TRUE;                          // H-E-STOP raw input (NC: TRUE=OK)
    LSS_E_STOP_INPUT: BOOL := TRUE;                        // LSS-E-STOP raw input (NC: TRUE=OK)
    S_E_STOP_INPUT: BOOL := FALSE;                          // S-E-STOP raw input (idle until first message)

    // ----- Subscriber Variable Definitions -----
    // Message format: 'Tag=value,timestamp' (e.g., 'SV-4017=true,1769612037947')
    metricName: STRING;                            // Parsed metric name (tag)
    metricValue: STRING;                           // Parsed metric value
    colonPos: INT;                                 // Position of '=' in message
    commaPos: INT;                                 // Position of ',' in message
    lastProcessedMessage: STRING;                  // Last processed MQTT message
    // ----- MQTT Message Change Detection -----
    lastMqttMessage: STRING;                       // Last MQTT message for change detection
    mqttMessageChanged: BOOL := FALSE;             // Flag indicating new message
    // ----- Ready Tag Subscriber Variables -----
    // Message format: '[ReadyTags = TRUE,FALSE,TRUE,...]'
    lastMqttMessageReady: STRING;                  // Last ready message for change detection
    mqttMessageChangedReady: BOOL := FALSE;        // Flag indicating new ready message
    lastProcessedMessageReady: STRING;             // Last processed ready message
    colonPosReady: INT;                            // Position of '= ' in ready message
    commaPosReady: INT;                            // Position of ',' in ready payload
    metricValueReady: STRING;                      // Stripped ready payload
    metricTokenReady: STRING;                      // Current extracted ready token

    // ----- Status String Variables -----
    Heartbeat: DINT := 0;                          // Heartbeat counter
    Heartbeat_Timer: TON;                          // Timer controlling heartbeat

    // ===== MANUAL DEFINITIONS (ELEC Run 3) =====
    TE_RAW_41: ARRAY[1..8] OF INT;                   // Ebyte NT28B16 - Modbus address 41  // Manual 2
    TE_RAW_42: ARRAY[1..8] OF INT;                   // Ebyte NT28B16 - Modbus address 42

    PS_4105M_PREV: BOOL := FALSE;                    // Manual 3
    PS_4105SP_INPUT: REAL := 0;
    PS_4105SP_OUTPUT: REAL := 0;
    PS_4105SP_OUTPUT_DWORD: DWORD := 0;

    PS_4105A_PREV: BOOL := FALSE;                    // Manual 4
    PSU_Auto_Phase: BOOL := FALSE;                   // FALSE = OFF/standby, TRUE = ON
    PSU_Auto_Timer: TON;
    PSU_Interlock_Clear: BOOL := FALSE;

    HS_4705_PREV: BOOL := FALSE;                     // Manual 6
    HORN_DEMAND: BOOL := FALSE;
    HornAlarms: ARRAY[1..91] OF BOOL;
    HornAlarmsPrev: ARRAY[1..91] OF BOOL;
    HornAlarmsSilenced: ARRAY[1..91] OF BOOL;
    i_array: INT;

    // Manual 7: PERMISSIVE_1..16 are now generated (Permissive Flags block) - do not redeclare
    SV_4023_PREV: BOOL := FALSE;                     // Manual 7 owner check
    SV_4024_PREV: BOOL := FALSE;
    SV_4121_PREV: BOOL := FALSE;
    SV_4221_PREV: BOOL := FALSE;
    SV_4808_PREV: BOOL := FALSE;
    MV_4805_PREV: BOOL := FALSE;
    MV_4806_PREV: BOOL := FALSE;

    RS485_FirstScanDone: BOOL := FALSE;              // Manual 13 first-scan RUN sync
    TE_4011_H_SP_RAW: WORD := 0;                     // Manual 13: TIC-4010 AL1 register (x0.1)
    TE_4011_H_SP_RAW_PREV: WORD := 0;
    TE_4011_H_SP_TRIGGER: BOOL := FALSE;
    TE_4011_H_SP_TRIGGER_COUNT: INT := 0;
    TE_4012_H_SP_RAW: WORD := 0;                     // TIC-4011 AL1
    TE_4012_H_SP_RAW_PREV: WORD := 0;
    TE_4012_H_SP_TRIGGER: BOOL := FALSE;
    TE_4012_H_SP_TRIGGER_COUNT: INT := 0;
    TE_4102_H_SP_RAW: WORD := 0;                     // TIC-4100 AL1
    TE_4102_H_SP_RAW_PREV: WORD := 0;
    TE_4102_H_SP_TRIGGER: BOOL := FALSE;
    TE_4102_H_SP_TRIGGER_COUNT: INT := 0;
    TE_4112_H_SP_RAW: WORD := 0;                     // TIC-4111 AL1
    TE_4112_H_SP_RAW_PREV: WORD := 0;
    TE_4112_H_SP_TRIGGER: BOOL := FALSE;
    TE_4112_H_SP_TRIGGER_COUNT: INT := 0;
    TE_4204_H_SP_RAW: WORD := 0;                     // TIC-4200 AL1
    TE_4204_H_SP_RAW_PREV: WORD := 0;
    TE_4204_H_SP_TRIGGER: BOOL := FALSE;
    TE_4204_H_SP_TRIGGER_COUNT: INT := 0;

    Fake_Values: BOOL := FALSE;                      // Manual 14: bench sim. FALSE for production

    WATCHDOG_PULSE: BOOL := FALSE;                   // Manual 15: M6 Ch31 watchdog relay, = Heartbeat.0 (1 s on / 1 s off)

    // ----- Byte-Buffer Publish -----
    Pub: FB_PubBuilder;                            // byte-buffer publish builder

END_VAR

VAR_OUTPUT
    PublishBuf: ARRAY[0..GVL.PUB_BUF_MAX - 1] OF BYTE;   // 'TAG:value\n' lines
    PublishLen: UDINT;                                  // bytes written this scan
    PublishOverflow: BOOL;                              // TRUE if a line did not fit
END_VAR

// ---- implementation ----
// ===== PROGRAM LOGIC =====

IF NOT Enable THEN
    RETURN;
END_IF;

IngestAI();
IF Fake_Values THEN                                  // Manual 14
    FakeRaw();
END_IF;

// ----- Analog Input Scaling (4-20mA to Engineering Units) -----
// RAW format per Tag Specs 'ADC Bits': blank = Ebyte uA (4000-20000),
// 13 = 13-bit card (1638-8191), 16 = 16-bit card (13107-65535)
AIT_4708_V := ((DINT_TO_REAL(AIT_4708_RAW) - 1638.0) / 6553.0) * (25.0 - 0.0) + 0.0;  // 13-bit
AIT_4709_V := ((DINT_TO_REAL(AIT_4709_RAW) - 1638.0) / 6553.0) * (10.0 - 0.0) + 0.0;  // 13-bit
AIT_4710_V := ((DINT_TO_REAL(AIT_4710_RAW) - 1638.0) / 6553.0) * (10.0 - 0.0) + 0.0;  // 13-bit
AIT_4713_V := ((DINT_TO_REAL(AIT_4713_RAW) - 1638.0) / 6553.0) * (25.0 - 0.0) + 0.0;  // 13-bit
AIT_4714_V := ((DINT_TO_REAL(AIT_4714_RAW) - 1638.0) / 6553.0) * (10.0 - 0.0) + 0.0;  // 13-bit
AIT_4715_V := ((DINT_TO_REAL(AIT_4715_RAW) - 1638.0) / 6553.0) * (10.0 - 0.0) + 0.0;  // 13-bit
AIT_4716_V := ((DINT_TO_REAL(AIT_4716_RAW) - 1638.0) / 6553.0) * (10.0 - 0.0) + 0.0;  // 13-bit
FIT_4122_F := ((DINT_TO_REAL(FIT_4122_RAW) - 1638.0) / 6553.0) * (1250.0 - 0.0) + 0.0;  // 13-bit
FIT_4703_F := ((DINT_TO_REAL(FIT_4703_RAW) - 1638.0) / 6553.0) * (1250.0 - 0.0) + 0.0;  // 13-bit
IC_4010_I := ((DINT_TO_REAL(IC_4010_RAW) - 1638.0) / 6553.0) * (20.0 - 0.0) + 0.0;  // 13-bit
IC_4011_I := ((DINT_TO_REAL(IC_4011_RAW) - 1638.0) / 6553.0) * (20.0 - 0.0) + 0.0;  // 13-bit
IC_4100_I := ((DINT_TO_REAL(IC_4100_RAW) - 1638.0) / 6553.0) * (20.0 - 0.0) + 0.0;  // 13-bit
IC_4105_I := ((DINT_TO_REAL(IC_4105_RAW) - 13107.0) / 52428.0) * (3000.0 - 0.0) + 0.0;  // 16-bit
IC_4111_I := ((DINT_TO_REAL(IC_4111_RAW) - 1638.0) / 6553.0) * (20.0 - 0.0) + 0.0;  // 13-bit
IC_4200_I := ((DINT_TO_REAL(IC_4200_RAW) - 1638.0) / 6553.0) * (20.0 - 0.0) + 0.0;  // 13-bit
MC_4106_M := ((DINT_TO_REAL(MC_4106_RAW) - 1638.0) / 6553.0) * (20.0 - 0.0) + 0.0;  // 13-bit
MC_4500_M := ((DINT_TO_REAL(MC_4500_RAW) - 1638.0) / 6553.0) * (20.0 - 0.0) + 0.0;  // 13-bit
MC_4509_M := ((DINT_TO_REAL(MC_4509_RAW) - 1638.0) / 6553.0) * (20.0 - 0.0) + 0.0;  // 13-bit
MC_4701_M := ((DINT_TO_REAL(MC_4701_RAW) - 1638.0) / 6553.0) * (20.0 - 0.0) + 0.0;  // 13-bit
PT_4020_P := ((DINT_TO_REAL(PT_4020_RAW) - 13107.0) / 52428.0) * (30.0 - -15.0) + -15.0;  // 16-bit
PT_4021_P := ((DINT_TO_REAL(PT_4021_RAW) - 13107.0) / 52428.0) * (30.0 - -15.0) + -15.0;  // 16-bit
PT_4022_P := ((DINT_TO_REAL(PT_4022_RAW) - 13107.0) / 52428.0) * (30.0 - -15.0) + -15.0;  // 16-bit
PT_4023_P := ((DINT_TO_REAL(PT_4023_RAW) - 13107.0) / 52428.0) * (30.0 - -15.0) + -15.0;  // 16-bit
PT_4120_P := ((DINT_TO_REAL(PT_4120_RAW) - 13107.0) / 52428.0) * (30.0 - -15.0) + -15.0;  // 16-bit
PT_4121_P := ((DINT_TO_REAL(PT_4121_RAW) - 13107.0) / 52428.0) * (30.0 - -15.0) + -15.0;  // 16-bit
PT_4220_P := ((DINT_TO_REAL(PT_4220_RAW) - 1638.0) / 6553.0) * (30.0 - -15.0) + -15.0;  // 13-bit
PT_4221_P := ((DINT_TO_REAL(PT_4221_RAW) - 13107.0) / 52428.0) * (30.0 - -15.0) + -15.0;  // 16-bit
PT_4362_P := ((DINT_TO_REAL(PT_4362_RAW) - 1638.0) / 6553.0) * (30.0 - 15.0) + 15.0;  // 13-bit
PT_4400_P := ((DINT_TO_REAL(PT_4400_RAW) - 13107.0) / 52428.0) * (145.0 - -15.0) + -15.0;  // 16-bit
PT_4500_P := ((DINT_TO_REAL(PT_4500_RAW) - 1638.0) / 6553.0) * (30.0 - -15.0) + -15.0;  // 13-bit
PT_4503_P := ((DINT_TO_REAL(PT_4503_RAW) - 1638.0) / 6553.0) * (145.0 - -15.0) + -15.0;  // 13-bit
PT_4506_P := ((DINT_TO_REAL(PT_4506_RAW) - 1638.0) / 6553.0) * (30.0 - -15.0) + -15.0;  // 13-bit
PT_4509_P := ((DINT_TO_REAL(PT_4509_RAW) - 1638.0) / 6553.0) * (30.0 - -15.0) + -15.0;  // 13-bit
PT_4512_P := ((DINT_TO_REAL(PT_4512_RAW) - 1638.0) / 6553.0) * (30.0 - -15.0) + -15.0;  // 13-bit
PT_4513_P := ((DINT_TO_REAL(PT_4513_RAW) - 1638.0) / 6553.0) * (30.0 - -15.0) + -15.0;  // 13-bit
PT_4517_P := ((DINT_TO_REAL(PT_4517_RAW) - 1638.0) / 6553.0) * (145.0 - -15.0) + -15.0;  // 13-bit
PT_4550_P := ((DINT_TO_REAL(PT_4550_RAW) - 1638.0) / 6553.0) * (145.0 - -15.0) + -15.0;  // 13-bit
PT_4560_P := ((DINT_TO_REAL(PT_4560_RAW) - 13107.0) / 52428.0) * (145.0 - -15.0) + -15.0;  // 16-bit
PT_4561_P := ((DINT_TO_REAL(PT_4561_RAW) - 1638.0) / 6553.0) * (145.0 - -15.0) + -15.0;  // 13-bit
PT_4600_P := ((DINT_TO_REAL(PT_4600_RAW) - 13107.0) / 52428.0) * (145.0 - -15.0) + -15.0;  // 16-bit
PT_4800_P := ((DINT_TO_REAL(PT_4800_RAW) - 13107.0) / 52428.0) * (145.0 - -15.0) + -15.0;  // 16-bit
PT_4801_P := ((DINT_TO_REAL(PT_4801_RAW) - 1638.0) / 6553.0) * (30.0 - -15.0) + -15.0;  // 13-bit
PT_4802_P := ((DINT_TO_REAL(PT_4802_RAW) - 1638.0) / 6553.0) * (30.0 - -15.0) + -15.0;  // 13-bit
PT_4803_P := ((DINT_TO_REAL(PT_4803_RAW) - 1638.0) / 6553.0) * (30.0 - -15.0) + -15.0;  // 13-bit
PT_4808_P := ((DINT_TO_REAL(PT_4808_RAW) - 1638.0) / 6553.0) * (145.0 - -15.0) + -15.0;  // 13-bit
PT_4809_P := ((DINT_TO_REAL(PT_4809_RAW) - 13107.0) / 52428.0) * (145.0 - -15.0) + -15.0;  // 16-bit
PT_4810_P := ((DINT_TO_REAL(PT_4810_RAW) - 13107.0) / 52428.0) * (145.0 - -15.0) + -15.0;  // 16-bit
VT_4105_V := ((DINT_TO_REAL(VT_4105_RAW) - 13107.0) / 52428.0) * (10.0 - 0.0) + 0.0;  // 16-bit
VT_4133_V := ((DINT_TO_REAL(VT_4133_RAW) - 1638.0) / 6553.0) * (10.0 - 0.0) + 0.0;  // 13-bit
VT_4134_V := ((DINT_TO_REAL(VT_4134_RAW) - 1638.0) / 6553.0) * (10.0 - 0.0) + 0.0;  // 13-bit

// Thermocouple reads from Ebyte NT28B16 modules - Manual 2 (port map per Benjamin 12/01/26; all 16 ports are Ebyte, none are separate RS485 rows)
// Module address 41 (THM1 -> TE_RAW_41)
TE_4223_T := INT_TO_REAL(TE_RAW_41[1]) / 10.0;
TE_4008_T := INT_TO_REAL(TE_RAW_41[2]) / 10.0;
TE_4134_T := INT_TO_REAL(TE_RAW_41[3]) / 10.0;
TE_4110_T := INT_TO_REAL(TE_RAW_41[4]) / 10.0;
TE_4036_T := INT_TO_REAL(TE_RAW_41[5]) / 10.0;
TE_4706_T := INT_TO_REAL(TE_RAW_41[6]) / 10.0;
TE_4707_T := INT_TO_REAL(TE_RAW_41[7]) / 10.0;
TE_4007_T := INT_TO_REAL(TE_RAW_41[8]) / 10.0;
// Module address 42 (THM2 -> TE_RAW_42)
TE_4203_T := INT_TO_REAL(TE_RAW_42[1]) / 10.0;
TE_4116_T := INT_TO_REAL(TE_RAW_42[2]) / 10.0;
TE_4113_T := INT_TO_REAL(TE_RAW_42[3]) / 10.0;
TE_4133_T := INT_TO_REAL(TE_RAW_42[4]) / 10.0;
TE_4114_T := INT_TO_REAL(TE_RAW_42[5]) / 10.0;
TE_4224_T := INT_TO_REAL(TE_RAW_42[6]) / 10.0;
TE_4107_T := INT_TO_REAL(TE_RAW_42[7]) / 10.0;
TE_4205_T := INT_TO_REAL(TE_RAW_42[8]) / 10.0;
// Not on Ebyte: TE-4011/4012/4102/4112/4204 (SOLO RS485), TE-4502/4515/MCP/HCP/PLC (THM cards, IngestAI),
//   TE-4514/4516 (Supmea RS485), TE-4001/4101 (Modbus TCP gateways, TT-9512), TE-4807 (no source yet)

// ----- Control PSU Behavior and Pulsing ----- Manual 3+4
PSUControl();

// ----- 485 Scale Factor Conversion (RAW to Scaled) -----
// Value = WORD_TO_REAL(Value_RAW) * Factor  (factor=1.0 means direct conversion)
AIT_4700_V := WORD_TO_REAL(AIT_4700_V_RAW) * 0.1;
AIT_4701_V := WORD_TO_REAL(AIT_4701_V_RAW) * 0.1;
AIT_4702_V := WORD_TO_REAL(AIT_4702_V_RAW) * 0.1;
AIT_4704_V := WORD_TO_REAL(AIT_4704_V_RAW) * 0.1;
TE_4011_T := WORD_TO_REAL(TE_4011_T_RAW) * 0.1;
TE_4012_T := WORD_TO_REAL(TE_4012_T_RAW) * 0.1;
TE_4102_T := WORD_TO_REAL(TE_4102_T_RAW) * 0.1;
TE_4112_T := WORD_TO_REAL(TE_4112_T_RAW) * 0.1;
TE_4204_T := WORD_TO_REAL(TE_4204_T_RAW) * 0.1;

// ----- Gas Sensor Overflow Clamping - Manual 12 -----
// Values > 5000 are invalid reads (out of 2^16 range) - force to 0
IF AIT_4700_V > 5000.0 THEN AIT_4700_V := 0.0; END_IF;
IF AIT_4701_V > 5000.0 THEN AIT_4701_V := 0.0; END_IF;
IF AIT_4702_V > 5000.0 THEN AIT_4702_V := 0.0; END_IF;
IF AIT_4704_V > 5000.0 THEN AIT_4704_V := 0.0; END_IF;
IF AIT_4708_V > 5000.0 THEN AIT_4708_V := 0.0; END_IF;
IF AIT_4709_V > 5000.0 THEN AIT_4709_V := 0.0; END_IF;

// ----- 485 Scale Factor — Write Direction (Eng -> RAW) -----
// Writeable scaled setpoints: eng value -> raw WORD register every scan
// (subscriber writes eng; this block computes raw; Modbus master writes raw)
SP_4010_V_RAW := REAL_TO_WORD(SP_4010 / 0.1);
SP_4011_V_RAW := REAL_TO_WORD(SP_4011 / 0.1);
SP_4100_V_RAW := REAL_TO_WORD(SP_4100 / 0.1);
SP_4111_V_RAW := REAL_TO_WORD(SP_4111 / 0.1);
SP_4200_V_RAW := REAL_TO_WORD(SP_4200 / 0.1);

// ----- Word Order Conversion (IEEE 754 float via UNION) -----
// Swap    (1-0-3-2): [1]=high word, [0]=low word  (e.g. Supmea sensors)
// Standard (0-1-2-3): [0]=high word, [1]=low word  (standard big-endian)
uAIT_4514_V.dwValue := SHL(WORD_TO_DWORD(AIT_4514_V_RAW[1]), 16) OR WORD_TO_DWORD(AIT_4514_V_RAW[0]);
AIT_4514_V := uAIT_4514_V.rValue;
uAIT_4516_V.dwValue := SHL(WORD_TO_DWORD(AIT_4516_V_RAW[1]), 16) OR WORD_TO_DWORD(AIT_4516_V_RAW[0]);
AIT_4516_V := uAIT_4516_V.rValue;
uTE_4514_T.dwValue := SHL(WORD_TO_DWORD(TE_4514_T_RAW[1]), 16) OR WORD_TO_DWORD(TE_4514_T_RAW[0]);
TE_4514_T := uTE_4514_T.rValue;
uTE_4516_T.dwValue := SHL(WORD_TO_DWORD(TE_4516_T_RAW[1]), 16) OR WORD_TO_DWORD(TE_4516_T_RAW[0]);
TE_4516_T := uTE_4516_T.rValue;

uAIT_4807_V.dwValue := SHL(WORD_TO_DWORD(AIT_4807_V_RAW[1]), 16) OR WORD_TO_DWORD(AIT_4807_V_RAW[0]);
AIT_4807_V := uAIT_4807_V.rValue;
uTE_4807_T.dwValue := SHL(WORD_TO_DWORD(TE_4807_T_RAW[1]), 16) OR WORD_TO_DWORD(TE_4807_T_RAW[0]);
TE_4807_T := uTE_4807_T.rValue;


// ----- Parent Tag Assignments -----
// ReadOnly status devices assigned from their parent output device
HE_4010 := TIC_4010;
HE_4011 := TIC_4011;
HE_4100 := TIC_4100;
HE_4111 := TIC_4111;
HE_4200 := TIC_4200;

// ----- Heartbeat Tag Assignment -----
ELEC_PLC_HEARTBEAT := Heartbeat;

// ----- Derived Field Calculations -----
// Values calculated from other sensor values (from Derived column in Tag Specs)
DPT_4032_DENS_V := 101.9716*(DPT_4032_P1A_V-DPT_4032_P1B_V)/1000;  // Derived: 101.9716*(DPT-4032_P1A-DPT-4032_P1B)/1000
DPT_4032_LVL_V := 8.7 + 10.0 * (DPT_4032_P1A_V - DPT_4032_P2_V) / (DPT_4032_P1A_V - DPT_4032_P1B_V);  // Derived: 8.7 + 10.0 * (DPT-4032_P1A - DPT-4032_P2) / (DPT-4032_P1A - DPT-4032_P1B)
DPT_4032_LVLPCT_V := 100 * DPT_4032_LVL_V / 60.84;  // Derived: 100 * DPT-4032_Lvl / 60.84
DPT_4032_VOL_V := 0.0040641 * EXPT(DPT_4032_LVL_V, 2.0) + 1.62047 * DPT_4032_LVL_V;  // Derived: 0.0040641 * DPT-4032_Lvl^2 + 1.62047 * DPT-4032_Lvl
DPT_4032_VOLPCT_V := 100 * DPT_4032_VOL_V / 113.9;  // Derived: 100 * DPT-4032_Vol / 113.9
DPT_4129_DENS_V := 101.9716*(DPT_4129_P1A_V-DPT_4129_P1B_V)/1000;  // Derived: 101.9716*(DPT-4129_P1A-DPT-4129_P1B)/1000
DPT_4129_LVL_V := 8.7 + 10.0 * (DPT_4129_P1A_V - DPT_4129_P2_V) / (DPT_4129_P1A_V - DPT_4129_P1B_V);  // Derived: 8.7 + 10.0 * (DPT-4129_P1A - DPT-4129_P2) / (DPT-4129_P1A - DPT-4129_P1B)
DPT_4129_LVLPCT_V := 100 * DPT_4129_LVL_V / 60.54;  // Derived: 100 * DPT-4129_Lvl / 60.54
DPT_4129_VOL_V := 0.0040006 * EXPT(DPT_4129_LVL_V, 2.0) + 1.40394 * DPT_4129_LVL_V;  // Derived: 0.0040006 * DPT-4129_Lvl^2 + 1.40394 * DPT-4129_Lvl
DPT_4129_VOLPCT_V := 100 * DPT_4129_VOL_V / 100.5;  // Derived: 100 * DPT-4129_Vol / 100.5
DP_4504_P := PT_4517_P - PT_4503_P;  // Derived: (PT-4517 - PT-4503)

// ----- Front-Door Recompute (NC inverts + STOP-family) -----
// Inverted: sensor := NOT raw_input  (NC contact gives TRUE when OK)
// Non-inverted STOPs: sensor := raw_input  (direct copy from subscriber)
// Runs every scan BEFORE alarm computations so alarms see fresh values.
ELEC_E_STOP := NOT ELEC_E_STOP_INPUT;
H_E_STOP := NOT H_E_STOP_INPUT;
LSS_E_STOP := NOT LSS_E_STOP_INPUT;
S_E_STOP := S_E_STOP_INPUT;
// S-E-STOP mirrors H-E-STOP (always) and LSS-E-STOP (bypassable) - Manual 1
IF H_E_STOP OR (LSS_E_STOP AND NOT GLOBAL_BYPASS) THEN
    S_E_STOP := TRUE;
END_IF;

// ----- Alarm Condition Logic -----
AIT_4514H := (AIT_4514_V >= AIT_4514_H_SP);  // Word Swap float
AIT_4514HH := (AIT_4514_V >= AIT_4514_HH_SP);  // Word Swap float
AIT_4516H := (AIT_4516_V >= AIT_4516_H_SP);  // Word Swap float
AIT_4516HH := (AIT_4516_V >= AIT_4516_HH_SP);  // Word Swap float
AIT_4516L := (AIT_4516_V <= AIT_4516_L_SP);  // Word Swap float
AIT_4700H := (AIT_4700_V >= AIT_4700_H_SP);  // 485 scaled
AIT_4700HH := (AIT_4700_V >= AIT_4700_HH_SP);  // 485 scaled
AIT_4701H := (AIT_4701_V >= AIT_4701_H_SP);  // 485 scaled
AIT_4701HH := (AIT_4701_V >= AIT_4701_HH_SP);  // 485 scaled
AIT_4702H := (AIT_4702_V >= AIT_4702_H_SP);  // 485 scaled
AIT_4702HH := (AIT_4702_V >= AIT_4702_HH_SP);  // 485 scaled
AIT_4704H := (AIT_4704_V >= AIT_4704_H_SP);  // 485 scaled
AIT_4704HH := (AIT_4704_V >= AIT_4704_HH_SP);  // 485 scaled
AIT_4708H := (AIT_4708_V >= AIT_4708_H_SP);
AIT_4708HH := (AIT_4708_V >= AIT_4708_HH_SP);
AIT_4709H := (AIT_4709_V >= AIT_4709_H_SP);
AIT_4709HH := (AIT_4709_V >= AIT_4709_HH_SP);
AIT_4710H := (AIT_4710_V >= AIT_4710_H_SP);
AIT_4710HH := (AIT_4710_V >= AIT_4710_HH_SP);
AIT_4713H := (AIT_4713_V >= AIT_4713_H_SP);
AIT_4713HH := (AIT_4713_V >= AIT_4713_HH_SP);
AIT_4713L := (AIT_4713_V <= AIT_4713_L_SP);
AIT_4713LL := (AIT_4713_V <= AIT_4713_LL_SP);
AIT_4714H := (AIT_4714_V >= AIT_4714_H_SP);
AIT_4714HH := (AIT_4714_V >= AIT_4714_HH_SP);
AIT_4715H := (AIT_4715_V >= AIT_4715_H_SP);
AIT_4715HH := (AIT_4715_V >= AIT_4715_HH_SP);
AIT_4716H := (AIT_4716_V >= AIT_4716_H_SP);
AIT_4716HH := (AIT_4716_V >= AIT_4716_HH_SP);
AIT_4807L := (AIT_4807_V <= AIT_4807_L_SP);
AIT_4807LL := (AIT_4807_V <= AIT_4807_LL_SP);
DP_4504H := (DP_4504_P >= DP_4504_H_SP);
DP_4504L := (DP_4504_P <= DP_4504_L_SP);
DS_4711L := NOT DS_4711_V;                                // fires when DS_4711_V = FALSE
DS_4712L := NOT DS_4712_V;                                // fires when DS_4712_V = FALSE
DS_4713L := NOT DS_4713_V;                                // fires when DS_4713_V = FALSE
FIT_4703L := (FIT_4703_F <= FIT_4703_L_SP);
FIT_4703LL := (FIT_4703_F <= FIT_4703_LL_SP);
H_E_STOPH := H_E_STOP;                               // fires when H_E_STOP = TRUE
IC_4010H := (IC_4010_I >= IC_4010_H_SP);
IC_4010HH := (IC_4010_I >= IC_4010_HH_SP);
IC_4011H := (IC_4011_I >= IC_4011_H_SP);
IC_4011HH := (IC_4011_I >= IC_4011_HH_SP);
IC_4100H := (IC_4100_I >= IC_4100_H_SP);
IC_4100HH := (IC_4100_I >= IC_4100_HH_SP);
IC_4105H := (IC_4105_I >= IC_4105_H_SP);
IC_4105HH := (IC_4105_I >= IC_4105_HH_SP);
IC_4111H := (IC_4111_I >= IC_4111_H_SP);
IC_4111HH := (IC_4111_I >= IC_4111_HH_SP);
IC_4200H := (IC_4200_I >= IC_4200_H_SP);
IC_4200HH := (IC_4200_I >= IC_4200_HH_SP);
LSS_E_STOPH := LSS_E_STOP;                             // fires when LSS_E_STOP = TRUE
LS_4401H := LS_4401_S;                                // fires when LS_4401_S = TRUE
LS_4401HH := LS_4401_S;                               // fires when LS_4401_S = TRUE
LS_4402H := LS_4402_S;                                // fires when LS_4402_S = TRUE
LS_4403H := LS_4403_S;                                // fires when LS_4403_S = TRUE
LS_4404HH := LS_4404_S;                               // fires when LS_4404_S = TRUE
LS_4501H := LS_4501_S;                                // fires when LS_4501_S = TRUE
LS_4504H := LS_4504_S;                                // fires when LS_4504_S = TRUE
LS_4505HH := LS_4505_S;                               // fires when LS_4505_S = TRUE
LS_4507H := LS_4507_S;                                // fires when LS_4507_S = TRUE
LS_4508HH := LS_4508_S;                               // fires when LS_4508_S = TRUE
LS_4510H := LS_4510_S;                                // fires when LS_4510_S = TRUE
LS_4511HH := LS_4511_S;                               // fires when LS_4511_S = TRUE
LS_4601H := LS_4601_S;                                // fires when LS_4601_S = TRUE
LS_4602H := LS_4602_S;                                // fires when LS_4602_S = TRUE
LS_4603H := LS_4603_S;                                // fires when LS_4603_S = TRUE
LS_4604HH := LS_4604_S;                               // fires when LS_4604_S = TRUE
LS_4804L := NOT LS_4804_S;                                // fires when LS_4804_S = FALSE
LS_4805H := LS_4805_S;                                // fires when LS_4805_S = TRUE
LS_4806HH := LS_4806_S;                               // fires when LS_4806_S = TRUE
LT_4003H := (LT_4003_L >= LT_4003_H_SP);
LT_4003HH := (LT_4003_L >= LT_4003_HH_SP);
LT_4003L := (LT_4003_L <= LT_4003_L_SP);
LT_4003LL := (LT_4003_L <= LT_4003_LL_SP);
LT_4103H := (LT_4103_L >= LT_4103_H_SP);
LT_4103HH := (LT_4103_L >= LT_4103_HH_SP);
LT_4103L := (LT_4103_L <= LT_4103_L_SP);
LT_4103LL := (LT_4103_L <= LT_4103_LL_SP);
MC_4106H := (MC_4106_M >= MC_4106_H_SP);
MC_4106HH := (MC_4106_M >= MC_4106_HH_SP);
MC_4106L := (MC_4106_M <= MC_4106_L_SP);
MC_4106LL := (MC_4106_M <= MC_4106_LL_SP);
MC_4500H := (MC_4500_M >= MC_4500_H_SP);
MC_4500L := (MC_4500_M <= MC_4500_L_SP);
MC_4509L := (MC_4509_M <= MC_4509_L_SP);
MC_4701L := (MC_4701_M <= MC_4701_L_SP);
MC_4701LL := (MC_4701_M <= MC_4701_LL_SP);
PT_4020H := (PT_4020_P >= PT_4020_H_SP);
PT_4020HH := (PT_4020_P >= PT_4020_HH_SP);
PT_4020L := (PT_4020_P <= PT_4020_L_SP);
PT_4020LL := (PT_4020_P <= PT_4020_LL_SP);
PT_4021H := (PT_4021_P >= PT_4021_H_SP);
PT_4021HH := (PT_4021_P >= PT_4021_HH_SP);
PT_4021L := (PT_4021_P <= PT_4021_L_SP);
PT_4021LL := (PT_4021_P <= PT_4021_LL_SP);
PT_4022H := (PT_4022_P >= PT_4022_H_SP);
PT_4022HH := (PT_4022_P >= PT_4022_HH_SP);
PT_4022L := (PT_4022_P <= PT_4022_L_SP);
PT_4022LL := (PT_4022_P <= PT_4022_LL_SP);
PT_4023H := (PT_4023_P >= PT_4023_H_SP);
PT_4023HH := (PT_4023_P >= PT_4023_HH_SP);
PT_4023L := (PT_4023_P <= PT_4023_L_SP);
PT_4023LL := (PT_4023_P <= PT_4023_LL_SP);
PT_4120H := (PT_4120_P >= PT_4120_H_SP);
PT_4120HH := (PT_4120_P >= PT_4120_HH_SP);
PT_4120L := (PT_4120_P <= PT_4120_L_SP);
PT_4120LL := (PT_4120_P <= PT_4120_LL_SP);
PT_4121H := (PT_4121_P >= PT_4121_H_SP);
PT_4121HH := (PT_4121_P >= PT_4121_HH_SP);
PT_4121L := (PT_4121_P <= PT_4121_L_SP);
PT_4121LL := (PT_4121_P <= PT_4121_LL_SP);
PT_4220H := (PT_4220_P >= PT_4220_H_SP);
PT_4220HH := (PT_4220_P >= PT_4220_HH_SP);
PT_4220L := (PT_4220_P <= PT_4220_L_SP);
PT_4220LL := (PT_4220_P <= PT_4220_LL_SP);
PT_4221H := (PT_4221_P >= PT_4221_H_SP);
PT_4221HH := (PT_4221_P >= PT_4221_HH_SP);
PT_4221L := (PT_4221_P <= PT_4221_L_SP);
PT_4221LL := (PT_4221_P <= PT_4221_LL_SP);
PT_4362H := (PT_4362_P >= PT_4362_H_SP);
PT_4362HH := (PT_4362_P >= PT_4362_HH_SP);
PT_4362L := (PT_4362_P <= PT_4362_L_SP);
PT_4362LL := (PT_4362_P <= PT_4362_LL_SP);
PT_4400H := (PT_4400_P >= PT_4400_H_SP);
PT_4400HH := (PT_4400_P >= PT_4400_HH_SP);
PT_4400L := (PT_4400_P <= PT_4400_L_SP);
PT_4400LL := (PT_4400_P <= PT_4400_LL_SP);
PT_4500H := (PT_4500_P >= PT_4500_H_SP);
PT_4500HH := (PT_4500_P >= PT_4500_HH_SP);
PT_4500L := (PT_4500_P <= PT_4500_L_SP);
PT_4500LL := (PT_4500_P <= PT_4500_LL_SP);
PT_4503H := (PT_4503_P >= PT_4503_H_SP);
PT_4503HH := (PT_4503_P >= PT_4503_HH_SP);
PT_4506H := (PT_4506_P >= PT_4506_H_SP);
PT_4506HH := (PT_4506_P >= PT_4506_HH_SP);
PT_4506L := (PT_4506_P <= PT_4506_L_SP);
PT_4506LL := (PT_4506_P <= PT_4506_LL_SP);
PT_4509H := (PT_4509_P >= PT_4509_H_SP);
PT_4509HH := (PT_4509_P >= PT_4509_HH_SP);
PT_4509L := (PT_4509_P <= PT_4509_L_SP);
PT_4509LL := (PT_4509_P <= PT_4509_LL_SP);
PT_4512H := (PT_4512_P >= PT_4512_H_SP);
PT_4512HH := (PT_4512_P >= PT_4512_HH_SP);
PT_4512L := (PT_4512_P <= PT_4512_L_SP);
PT_4512LL := (PT_4512_P <= PT_4512_LL_SP);
PT_4513H := (PT_4513_P >= PT_4513_H_SP);
PT_4513HH := (PT_4513_P >= PT_4513_HH_SP);
PT_4517H := (PT_4517_P >= PT_4517_H_SP);
PT_4517HH := (PT_4517_P >= PT_4517_HH_SP);
PT_4517L := (PT_4517_P <= PT_4517_L_SP);
PT_4517LL := (PT_4517_P <= PT_4517_LL_SP);
PT_4550H := (PT_4550_P >= PT_4550_H_SP);
PT_4550HH := (PT_4550_P >= PT_4550_HH_SP);
PT_4550L := (PT_4550_P <= PT_4550_L_SP);
PT_4550LL := (PT_4550_P <= PT_4550_LL_SP);
PT_4560H := (PT_4560_P >= PT_4560_H_SP);
PT_4560HH := (PT_4560_P >= PT_4560_HH_SP);
PT_4560L := (PT_4560_P <= PT_4560_L_SP);
PT_4560LL := (PT_4560_P <= PT_4560_LL_SP);
PT_4600H := (PT_4600_P >= PT_4600_H_SP);
PT_4600HH := (PT_4600_P >= PT_4600_HH_SP);
PT_4600L := (PT_4600_P <= PT_4600_L_SP);
PT_4600LL := (PT_4600_P <= PT_4600_LL_SP);
PT_4800H := (PT_4800_P >= PT_4800_H_SP);
PT_4800HH := (PT_4800_P >= PT_4800_HH_SP);
PT_4800L := (PT_4800_P <= PT_4800_L_SP);
PT_4800LL := (PT_4800_P <= PT_4800_LL_SP);
PT_4801H := (PT_4801_P >= PT_4801_H_SP);
PT_4801HH := (PT_4801_P >= PT_4801_HH_SP);
PT_4801L := (PT_4801_P <= PT_4801_L_SP);
PT_4801LL := (PT_4801_P <= PT_4801_LL_SP);
PT_4802H := (PT_4802_P >= PT_4802_H_SP);
PT_4802HH := (PT_4802_P >= PT_4802_HH_SP);
PT_4802L := (PT_4802_P <= PT_4802_L_SP);
PT_4802LL := (PT_4802_P <= PT_4802_LL_SP);
PT_4803H := (PT_4803_P >= PT_4803_H_SP);
PT_4803HH := (PT_4803_P >= PT_4803_HH_SP);
PT_4803L := (PT_4803_P <= PT_4803_L_SP);
PT_4803LL := (PT_4803_P <= PT_4803_LL_SP);
PT_4808H := (PT_4808_P >= PT_4808_H_SP);
PT_4808HH := (PT_4808_P >= PT_4808_HH_SP);
PT_4808L := (PT_4808_P <= PT_4808_L_SP);
PT_4808LL := (PT_4808_P <= PT_4808_LL_SP);
PT_4809H := (PT_4809_P >= PT_4809_H_SP);
PT_4809HH := (PT_4809_P >= PT_4809_HH_SP);
PT_4809L := (PT_4809_P <= PT_4809_L_SP);
PT_4809LL := (PT_4809_P <= PT_4809_LL_SP);
PT_4810H := (PT_4810_P >= PT_4810_H_SP);
PT_4810HH := (PT_4810_P >= PT_4810_HH_SP);
PT_4810L := (PT_4810_P <= PT_4810_L_SP);
PT_4810LL := (PT_4810_P <= PT_4810_LL_SP);
SC_4700RLHH := SC_4700RL_S;                             // fires when SC_4700RL_S = TRUE
S_E_STOPH := S_E_STOP;                               // fires when S_E_STOP = TRUE
TE_4001H := (TE_4001_T >= TE_4001_H_SP);
TE_4001HH := (TE_4001_T >= TE_4001_HH_SP);
TE_4001L := (TE_4001_T <= TE_4001_L_SP);
TE_4007H := (TE_4007_T >= TE_4007_H_SP);
TE_4007HH := (TE_4007_T >= TE_4007_HH_SP);
TE_4008H := (TE_4008_T >= TE_4008_H_SP);
TE_4008HH := (TE_4008_T >= TE_4008_HH_SP);
TE_4008L := (TE_4008_T <= TE_4008_L_SP);
TE_4008LL := (TE_4008_T <= TE_4008_LL_SP);
TE_4011H := (TE_4011_T >= TE_4011_H_SP);  // 485 scaled
TE_4011HH := (TE_4011_T >= TE_4011_HH_SP);  // 485 scaled
TE_4012H := (TE_4012_T >= TE_4012_H_SP);  // 485 scaled
TE_4012HH := (TE_4012_T >= TE_4012_HH_SP);  // 485 scaled
TE_4101H := (TE_4101_T >= TE_4101_H_SP);
TE_4101HH := (TE_4101_T >= TE_4101_HH_SP);
TE_4101L := (TE_4101_T <= TE_4101_L_SP);
TE_4101LL := (TE_4101_T <= TE_4101_LL_SP);
TE_4102H := (TE_4102_T >= TE_4102_H_SP);  // 485 scaled
TE_4102HH := (TE_4102_T >= TE_4102_HH_SP);  // 485 scaled
TE_4107H := (TE_4107_T >= TE_4107_H_SP);
TE_4107HH := (TE_4107_T >= TE_4107_HH_SP);
TE_4110H := (TE_4110_T >= TE_4110_H_SP);
TE_4110HH := (TE_4110_T >= TE_4110_HH_SP);
TE_4110L := (TE_4110_T <= TE_4110_L_SP);
TE_4110LL := (TE_4110_T <= TE_4110_LL_SP);
TE_4112H := (TE_4112_T >= TE_4112_H_SP);  // 485 scaled
TE_4112HH := (TE_4112_T >= TE_4112_HH_SP);  // 485 scaled
TE_4113H := (TE_4113_T >= TE_4113_H_SP);
TE_4113HH := (TE_4113_T >= TE_4113_HH_SP);
TE_4114H := (TE_4114_T >= TE_4114_H_SP);
TE_4114HH := (TE_4114_T >= TE_4114_HH_SP);
TE_4116H := (TE_4116_T >= TE_4116_H_SP);
TE_4116HH := (TE_4116_T >= TE_4116_HH_SP);
TE_4133H := (TE_4133_T >= TE_4133_H_SP);
TE_4133HH := (TE_4133_T >= TE_4133_HH_SP);
TE_4134H := (TE_4134_T >= TE_4134_H_SP);
TE_4134HH := (TE_4134_T >= TE_4134_HH_SP);
TE_4203H := (TE_4203_T >= TE_4203_H_SP);
TE_4203HH := (TE_4203_T >= TE_4203_HH_SP);
TE_4203L := (TE_4203_T <= TE_4203_L_SP);
TE_4204H := (TE_4204_T >= TE_4204_H_SP);  // 485 scaled
TE_4204HH := (TE_4204_T >= TE_4204_HH_SP);  // 485 scaled
TE_4204L := (TE_4204_T <= TE_4204_L_SP);  // 485 scaled
TE_4204LL := (TE_4204_T <= TE_4204_LL_SP);  // 485 scaled
TE_4205H := (TE_4205_T >= TE_4205_H_SP);
TE_4205HH := (TE_4205_T >= TE_4205_HH_SP);
TE_4223H := (TE_4223_T >= TE_4223_H_SP);
TE_4223HH := (TE_4223_T >= TE_4223_HH_SP);
TE_4223L := (TE_4223_T <= TE_4223_L_SP);
TE_4223LL := (TE_4223_T <= TE_4223_LL_SP);
TE_4224H := (TE_4224_T >= TE_4224_H_SP);
TE_4224HH := (TE_4224_T >= TE_4224_HH_SP);
TE_4224L := (TE_4224_T <= TE_4224_L_SP);
TE_4224LL := (TE_4224_T <= TE_4224_LL_SP);
TE_4502H := (TE_4502_T >= TE_4502_H_SP);
TE_4502HH := (TE_4502_T >= TE_4502_HH_SP);
TE_4514H := (TE_4514_T >= TE_4514_H_SP);  // Word Swap float
TE_4514HH := (TE_4514_T >= TE_4514_HH_SP);  // Word Swap float
TE_4515H := (TE_4515_T >= TE_4515_H_SP);
TE_4515HH := (TE_4515_T >= TE_4515_HH_SP);
TE_4516H := (TE_4516_T >= TE_4516_H_SP);  // Word Swap float
TE_4516HH := (TE_4516_T >= TE_4516_HH_SP);  // Word Swap float
TE_4706H := (TE_4706_T >= TE_4706_H_SP);
TE_4706HH := (TE_4706_T >= TE_4706_HH_SP);
TE_4707H := (TE_4707_T >= TE_4707_H_SP);
TE_4707HH := (TE_4707_T >= TE_4707_HH_SP);
TE_4807HH := (TE_4807_T >= TE_4807_HH_SP);
TE_HCPHH := (TE_HCP_T >= TE_HCP_HH_SP);
TE_MCPHH := (TE_MCP_T >= TE_MCP_HH_SP);
TE_PLCHH := (TE_PLC_T >= TE_PLC_HH_SP);
VT_4105H := (VT_4105_V >= VT_4105_H_SP);
VT_4105HH := (VT_4105_V >= VT_4105_HH_SP);

// ----- Custom Alarm Logic (XX column) -----
// Fault window: 16#8000..16#8007 (32768..32775)
// Source device resolved from the Parent Tag column in Tag Specs
IF (TE_4011_T_RAW >= 16#8000) AND (TE_4011_T_RAW <= 16#8007) THEN
    TIC_4010FA := TRUE;   // TE_4011_T_RAW reporting fault code
ELSE
    TIC_4010FA := FALSE;
END_IF;
IF (TE_4012_T_RAW >= 16#8000) AND (TE_4012_T_RAW <= 16#8007) THEN
    TIC_4011FA := TRUE;   // TE_4012_T_RAW reporting fault code
ELSE
    TIC_4011FA := FALSE;
END_IF;
IF (TE_4102_T_RAW >= 16#8000) AND (TE_4102_T_RAW <= 16#8007) THEN
    TIC_4100FA := TRUE;   // TE_4102_T_RAW reporting fault code
ELSE
    TIC_4100FA := FALSE;
END_IF;
IF (TE_4112_T_RAW >= 16#8000) AND (TE_4112_T_RAW <= 16#8007) THEN
    TIC_4111FA := TRUE;   // TE_4112_T_RAW reporting fault code
ELSE
    TIC_4111FA := FALSE;
END_IF;
IF (TE_4204_T_RAW >= 16#8000) AND (TE_4204_T_RAW <= 16#8007) THEN
    TIC_4200FA := TRUE;   // TE_4204_T_RAW reporting fault code
ELSE
    TIC_4200FA := FALSE;
END_IF;

// ----- Interlock Conditions -----
// NOTE: GLOBAL_BYPASS disables ALL interlock protection when TRUE
// OFF in Excel = device forced FALSE, ON in Excel = device forced TRUE

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    AG_4037 := FALSE;
END_IF;

IF (AIT_4514H OR AIT_4514HH OR AIT_4516H OR AIT_4516HH OR AIT_4516L OR AIT_4700H OR AIT_4700HH OR AIT_4701H OR AIT_4701HH OR AIT_4702H OR AIT_4702HH OR AIT_4704H OR AIT_4704HH OR AIT_4708H OR AIT_4708HH OR AIT_4709H OR AIT_4709HH OR AIT_4710H OR AIT_4710HH OR AIT_4713H OR AIT_4713HH OR AIT_4713L OR AIT_4713LL OR AIT_4714H OR AIT_4714HH OR AIT_4715H OR AIT_4715HH OR AIT_4716H OR AIT_4716HH OR AIT_4807L OR AIT_4807LL OR DP_4504H OR DP_4504L OR DS_4711L OR DS_4712L OR FIT_4703L OR FIT_4703LL OR H_E_STOPH OR IC_4010H OR IC_4010HH OR IC_4011H OR IC_4011HH OR IC_4100H OR IC_4100HH OR IC_4105H OR IC_4105HH OR IC_4111H OR IC_4111HH OR IC_4200H OR IC_4200HH OR LSS_E_STOPH OR LS_4404HH OR LS_4501H OR LS_4504H OR LS_4505HH OR LS_4507H OR LS_4508HH OR LS_4510H OR LS_4511HH OR LS_4601H OR LS_4602H OR LS_4603H OR LS_4604HH OR LS_4804L OR LS_4805H OR LS_4806HH OR LT_4003H OR LT_4003HH OR LT_4003L OR LT_4003LL OR LT_4103H OR LT_4103HH OR LT_4103L OR LT_4103LL OR MC_4106H OR MC_4106HH OR MC_4106L OR MC_4106LL OR MC_4500H OR MC_4500L OR MC_4509L OR MC_4701L OR MC_4701LL OR PT_4020H OR PT_4020HH OR PT_4020L OR PT_4020LL OR PT_4021H OR PT_4021HH OR PT_4021L OR PT_4021LL OR PT_4022H OR PT_4022HH OR PT_4022L OR PT_4022LL OR PT_4023H OR PT_4023HH OR PT_4023L OR PT_4023LL OR PT_4120H OR PT_4120HH OR PT_4120L OR PT_4120LL OR PT_4121H OR PT_4121HH OR PT_4121L OR PT_4121LL OR PT_4220H OR PT_4220HH OR PT_4220L OR PT_4220LL OR PT_4221H OR PT_4221HH OR PT_4221L OR PT_4221LL OR PT_4362H OR PT_4362HH OR PT_4362L OR PT_4362LL OR PT_4400H OR PT_4400HH OR PT_4400L OR PT_4400LL OR PT_4500H OR PT_4500HH OR PT_4500L OR PT_4500LL OR PT_4503H OR PT_4503HH OR PT_4506H OR PT_4506HH OR PT_4506L OR PT_4506LL OR PT_4509H OR PT_4509HH OR PT_4509L OR PT_4509LL OR PT_4512H OR PT_4512HH OR PT_4512L OR PT_4512LL OR PT_4513H OR PT_4513HH OR PT_4517H OR PT_4517HH OR PT_4517L OR PT_4517LL OR PT_4550H OR PT_4550HH OR PT_4550L OR PT_4550LL OR PT_4560H OR PT_4560HH OR PT_4560L OR PT_4560LL OR PT_4600H OR PT_4600HH OR PT_4600L OR PT_4600LL OR PT_4800H OR PT_4800HH OR PT_4800L OR PT_4800LL OR PT_4801H OR PT_4801HH OR PT_4801L OR PT_4801LL OR PT_4802H OR PT_4802HH OR PT_4802L OR PT_4802LL OR PT_4803H OR PT_4803HH OR PT_4803L OR PT_4803LL OR PT_4808H OR PT_4808HH OR PT_4808L OR PT_4808LL OR PT_4809H OR PT_4809HH OR PT_4809L OR PT_4809LL OR PT_4810H OR PT_4810HH OR PT_4810L OR PT_4810LL OR SC_4700RLHH OR S_E_STOPH OR TE_4001H OR TE_4001HH OR TE_4001L OR TE_4007H OR TE_4007HH OR TE_4008H OR TE_4008HH OR TE_4008L OR TE_4008LL OR TE_4011H OR TE_4011HH OR TE_4012H OR TE_4012HH OR TE_4101H OR TE_4101HH OR TE_4101L OR TE_4101LL OR TE_4102H OR TE_4102HH OR TE_4107H OR TE_4107HH OR TE_4110H OR TE_4110HH OR TE_4110L OR TE_4110LL OR TE_4112H OR TE_4112HH OR TE_4113H OR TE_4113HH OR TE_4114H OR TE_4114HH OR TE_4116H OR TE_4116HH OR TE_4133H OR TE_4133HH OR TE_4134H OR TE_4134HH OR TE_4203H OR TE_4203HH OR TE_4203L OR TE_4204H OR TE_4204HH OR TE_4204L OR TE_4204LL OR TE_4205H OR TE_4205HH OR TE_4223H OR TE_4223HH OR TE_4223L OR TE_4223LL OR TE_4224H OR TE_4224HH OR TE_4224L OR TE_4224LL OR TE_4502H OR TE_4502HH OR TE_4514H OR TE_4514HH OR TE_4515H OR TE_4515HH OR TE_4516H OR TE_4516HH OR TE_4706H OR TE_4706HH OR TE_4707H OR TE_4707HH OR TE_4807HH OR TIC_4010FA OR TIC_4011FA OR TIC_4100FA OR TIC_4111FA OR TIC_4200FA OR VT_4105H OR VT_4105HH) AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;
ELSE
    GL_4705 := TRUE;
END_IF;

IF (AIT_4516HH OR H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    HEX_4500 := FALSE;
END_IF;

IF (AIT_4514HH OR AIT_4516HH OR AIT_4700HH OR AIT_4701HH OR AIT_4702HH OR AIT_4704HH OR AIT_4708HH OR AIT_4709H OR AIT_4709HH OR AIT_4710H OR AIT_4710HH OR AIT_4713HH OR AIT_4713L OR AIT_4713LL OR AIT_4714H OR AIT_4714HH OR AIT_4715H OR AIT_4715HH OR AIT_4716H OR AIT_4716HH OR AIT_4807LL OR H_E_STOPH OR IC_4010HH OR IC_4011HH OR IC_4100HH OR IC_4105HH OR IC_4111HH OR IC_4200HH OR LSS_E_STOPH OR LS_4404HH OR LS_4501H OR LS_4505HH OR LS_4508HH OR LS_4511HH OR LT_4103HH OR PT_4020HH OR PT_4020LL OR PT_4021HH OR PT_4021LL OR PT_4022HH OR PT_4022LL OR PT_4023HH OR PT_4023LL OR PT_4120HH OR PT_4120LL OR PT_4121HH OR PT_4121LL OR PT_4220HH OR PT_4220LL OR PT_4221HH OR PT_4221LL OR PT_4362HH OR PT_4500HH OR PT_4500LL OR PT_4503HH OR PT_4506HH OR PT_4506LL OR PT_4509HH OR PT_4509LL OR PT_4512HH OR PT_4512LL OR PT_4513HH OR PT_4550HH OR PT_4550LL OR PT_4800HH OR PT_4802HH OR PT_4808HH OR PT_4809HH OR PT_4810HH OR SC_4700RLHH OR S_E_STOPH OR TE_4001HH OR TE_4007HH OR TE_4101HH OR TE_4102HH OR TE_4107HH OR TE_4112HH OR TE_4113HH OR TE_4114HH OR TE_4116HH OR TE_4133HH OR TE_4134HH OR TE_4203HH OR TE_4204HH OR TE_4205HH OR TE_4502HH OR TE_4514HH OR TE_4515HH OR TE_4516HH OR TE_4807HH OR VT_4105HH) AND NOT GLOBAL_BYPASS THEN
    H_4705 := TRUE;
ELSE
    H_4705 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MPV_4002 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH OR TE_4204LL) AND NOT GLOBAL_BYPASS THEN
    MPV_4102 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4401 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4404 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4407 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4412 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LS_4504H OR LS_4505HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4504 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4505 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LS_4508HH OR LS_4511HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4513 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LS_4604HH OR PT_4506LL OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4514 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LS_4507H OR LS_4508HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4515 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4516 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LS_4505HH OR LS_4511HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4524 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LS_4604HH OR PT_4509LL OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4525 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LS_4510H OR LS_4511HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4526 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4527 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LS_4505HH OR LS_4508HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4535 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LS_4604HH OR PT_4512LL OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4536 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LS_4501H OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4538 := FALSE;
END_IF;

IF (AIT_4516HH OR H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4539 := FALSE;
END_IF;

IF (AIT_4516HH OR H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4540 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4605 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LS_4604HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4609 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4702 := TRUE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4703 := TRUE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4804 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LS_4806HH OR PT_4808HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4805 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    MV_4806 := FALSE;
END_IF;

IF (AIT_4514HH OR AIT_4516HH OR AIT_4700H OR AIT_4700HH OR AIT_4701H OR AIT_4701HH OR AIT_4702H OR AIT_4702HH OR AIT_4704H OR AIT_4704HH OR AIT_4708H OR AIT_4708HH OR AIT_4709H OR AIT_4709HH OR AIT_4710H OR AIT_4710HH OR AIT_4713HH OR AIT_4713LL OR AIT_4714H OR AIT_4714HH OR AIT_4715H OR AIT_4715HH OR AIT_4716H OR AIT_4716HH OR DS_4711L OR DS_4712L OR FIT_4703L OR FIT_4703LL OR H_E_STOPH OR IC_4105HH OR LSS_E_STOPH OR LS_4501H OR LS_4505HH OR LS_4508HH OR LS_4511HH OR LS_4804L OR LT_4103HH OR LT_4103LL OR MC_4106LL OR MC_4500L OR MC_4509L OR MC_4701L OR MC_4701LL OR PT_4120HH OR PT_4120LL OR PT_4121HH OR PT_4121LL OR PT_4500HH OR PT_4500LL OR PT_4503HH OR PT_4506HH OR PT_4506LL OR PT_4509HH OR PT_4509LL OR PT_4512HH OR PT_4512LL OR PT_4513HH OR PT_4517HH OR PT_4517LL OR SC_4700RLHH OR S_E_STOPH OR TE_4101HH OR TE_4101LL OR TE_4102HH OR TE_4107HH OR TE_4110HH OR TE_4112HH OR TE_4113HH OR TE_4114HH OR TE_4116HH OR TE_4133HH OR TE_4134HH OR TE_4502HH OR TE_4514HH OR TE_4515HH OR VT_4105HH) AND NOT GLOBAL_BYPASS THEN
    PS_4105 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    P_4509 := FALSE;
END_IF;

IF (AIT_4514HH OR AIT_4516HH OR AIT_4700HH OR AIT_4701HH OR AIT_4702HH OR AIT_4704HH OR AIT_4708HH OR AIT_4709HH OR AIT_4710HH OR AIT_4713HH OR AIT_4713LL OR AIT_4714HH OR AIT_4715HH OR AIT_4716HH OR AIT_4807LL OR DS_4711L OR DS_4712L OR FIT_4703LL OR H_E_STOPH OR IC_4010HH OR IC_4011HH OR IC_4100HH OR IC_4105HH OR IC_4111HH OR IC_4200HH OR LSS_E_STOPH OR LS_4404HH OR LS_4501H OR LS_4505HH OR LS_4508HH OR LS_4511HH OR LS_4604HH OR LS_4804L OR LS_4806HH OR LT_4003HH OR LT_4103HH OR MC_4106LL OR MC_4701LL OR PT_4020HH OR PT_4020LL OR PT_4021HH OR PT_4021LL OR PT_4022HH OR PT_4022LL OR PT_4023HH OR PT_4023LL OR PT_4120HH OR PT_4120LL OR PT_4121HH OR PT_4121LL OR PT_4220HH OR PT_4220LL OR PT_4221HH OR PT_4221LL OR PT_4362HH OR PT_4400HH OR PT_4400LL OR PT_4500HH OR PT_4500LL OR PT_4503HH OR PT_4506HH OR PT_4506LL OR PT_4509HH OR PT_4509LL OR PT_4512HH OR PT_4512LL OR PT_4513HH OR PT_4517HH OR PT_4517LL OR PT_4550HH OR PT_4550LL OR PT_4560HH OR PT_4560LL OR PT_4600HH OR PT_4600LL OR PT_4800HH OR PT_4800LL OR PT_4801HH OR PT_4801LL OR PT_4802HH OR PT_4802LL OR PT_4803HH OR PT_4803LL OR PT_4808HH OR PT_4808LL OR PT_4809HH OR PT_4809LL OR PT_4810HH OR PT_4810LL OR SC_4700RLHH OR S_E_STOPH OR TE_4001HH OR TE_4007HH OR TE_4008HH OR TE_4008LL OR TE_4011HH OR TE_4012HH OR TE_4101HH OR TE_4101LL OR TE_4102HH OR TE_4107HH OR TE_4110HH OR TE_4110LL OR TE_4112HH OR TE_4113HH OR TE_4114HH OR TE_4116HH OR TE_4133HH OR TE_4134HH OR TE_4203HH OR TE_4204HH OR TE_4205HH OR TE_4223HH OR TE_4224HH OR TE_4502HH OR TE_4514HH OR TE_4515HH OR TE_4516HH OR TE_4706HH OR TE_4707HH OR TE_4807HH OR TIC_4010FA OR TIC_4011FA OR VT_4105HH) AND NOT GLOBAL_BYPASS THEN
    RL_4705 := TRUE;
ELSE
    RL_4705 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4020HH OR PT_4021HH OR PT_4022HH OR PT_4023HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4020 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4020HH OR PT_4021HH OR PT_4022HH OR PT_4023HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4021 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4022L OR PT_4022LL OR PT_4023L OR PT_4023LL OR PT_4802HH OR PT_4803HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4022 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4020HH OR PT_4021HH OR PT_4022HH OR PT_4022LL OR PT_4023HH OR PT_4023LL OR PT_4800H OR PT_4800HH OR PT_4801L OR PT_4801LL OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4023 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4020HH OR PT_4021HH OR PT_4022HH OR PT_4022LL OR PT_4023HH OR PT_4023LL OR PT_4800H OR PT_4800HH OR PT_4801L OR PT_4801LL OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4024 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4022L OR PT_4022LL OR PT_4023L OR PT_4023LL OR PT_4802HH OR PT_4803HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4025 := FALSE;
END_IF;

IF (PT_4020HH OR PT_4021HH OR PT_4022HH OR PT_4023HH) AND NOT GLOBAL_BYPASS THEN
    SV_4027 := FALSE;
END_IF;

IF (PT_4020HH OR PT_4021HH OR PT_4022HH OR PT_4023HH) AND NOT GLOBAL_BYPASS THEN
    SV_4030 := FALSE;
END_IF;

IF (PT_4020HH OR PT_4021HH OR PT_4022HH OR PT_4023HH) AND NOT GLOBAL_BYPASS THEN
    SV_4034 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4120HH OR PT_4121HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4120 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4120HH OR PT_4120LL OR PT_4121HH OR PT_4121LL OR PT_4800H OR PT_4800HH OR PT_4801L OR PT_4801LL OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4121 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4121L OR PT_4121LL OR PT_4802HH OR PT_4803HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4122 := FALSE;
END_IF;

IF (PT_4120HH OR PT_4121HH) AND NOT GLOBAL_BYPASS THEN
    SV_4124 := FALSE;
END_IF;

IF (PT_4120HH OR PT_4121HH) AND NOT GLOBAL_BYPASS THEN
    SV_4127 := FALSE;
END_IF;

IF (PT_4120HH OR PT_4121HH) AND NOT GLOBAL_BYPASS THEN
    SV_4131 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4220HH OR PT_4221HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4220 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4220HH OR PT_4220LL OR PT_4221HH OR PT_4221LL OR PT_4800H OR PT_4800HH OR PT_4801L OR PT_4801LL OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4221 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4221L OR PT_4221LL OR PT_4802HH OR PT_4803HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4222 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4308 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4316 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4317 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4319 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4121H OR PT_4121HH OR PT_4802HH OR PT_4803HH OR PT_4810HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4331 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LS_4501H OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4340 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4342 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4220LL OR S_E_STOPH OR TE_4502HH) AND NOT GLOBAL_BYPASS THEN
    SV_4343 := FALSE;
END_IF;

IF (AIT_4700H OR AIT_4700HH OR AIT_4701H OR AIT_4701HH OR AIT_4702H OR AIT_4702HH OR AIT_4704H OR AIT_4704HH OR AIT_4708H OR AIT_4708HH OR AIT_4709H OR AIT_4709HH OR AIT_4710H OR AIT_4710HH OR AIT_4713H OR AIT_4713HH OR AIT_4713L OR AIT_4713LL OR AIT_4714H OR AIT_4714HH OR AIT_4715H OR AIT_4715HH OR AIT_4716H OR AIT_4716HH OR FIT_4703L OR FIT_4703LL OR H_E_STOPH OR LSS_E_STOPH OR MC_4701L OR MC_4701LL OR PT_4400HH OR SC_4700RLHH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4355 := FALSE;
END_IF;

IF (AIT_4700H OR AIT_4700HH OR AIT_4701H OR AIT_4701HH OR AIT_4702H OR AIT_4702HH OR AIT_4704H OR AIT_4704HH OR AIT_4708H OR AIT_4708HH OR AIT_4709H OR AIT_4709HH OR AIT_4710H OR AIT_4710HH OR AIT_4713H OR AIT_4713HH OR AIT_4713L OR AIT_4713LL OR AIT_4714H OR AIT_4714HH OR AIT_4715H OR AIT_4715HH OR AIT_4716H OR AIT_4716HH OR FIT_4703L OR FIT_4703LL OR H_E_STOPH OR LSS_E_STOPH OR MC_4701L OR MC_4701LL OR PT_4506LL OR PT_4509LL OR PT_4512LL OR PT_4600HH OR PT_4803HH OR SC_4700RLHH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4356 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LS_4501H OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4502 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4506H OR PT_4506HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4508 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4509 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4509H OR PT_4509HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4519 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4520 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4512H OR PT_4512HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4530 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4531 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR LT_4003HH OR PT_4500HH OR PT_4550LL OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4550 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4802HH OR PT_4809HH OR PT_4809L OR PT_4809LL OR PT_4810HH OR PT_4810LL OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4801 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR PT_4800H OR PT_4800HH OR PT_4801LL OR PT_4802HH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4808 := FALSE;
END_IF;

IF (H_E_STOPH OR LSS_E_STOPH OR S_E_STOPH) AND NOT GLOBAL_BYPASS THEN
    SV_4810 := FALSE;
END_IF;

IF (PT_4801LL) AND NOT GLOBAL_BYPASS THEN
    SV_4810 := TRUE;
END_IF;

IF (AIT_4709HH OR DS_4711L OR H_E_STOPH OR IC_4010HH OR LSS_E_STOPH OR LS_4804L OR S_E_STOPH OR TE_4001HH OR TE_4007HH OR TE_4008HH OR TE_4011HH OR TIC_4010FA) AND NOT GLOBAL_BYPASS THEN
    TIC_4010 := FALSE;
END_IF;

IF (AIT_4709HH OR DS_4711L OR H_E_STOPH OR IC_4011HH OR LSS_E_STOPH OR LS_4804L OR S_E_STOPH OR TE_4001HH OR TE_4007HH OR TE_4008HH OR TE_4012HH OR TIC_4011FA) AND NOT GLOBAL_BYPASS THEN
    TIC_4011 := FALSE;
END_IF;

IF (AIT_4709HH OR DS_4711L OR H_E_STOPH OR IC_4100HH OR LSS_E_STOPH OR LS_4804L OR MC_4106LL OR S_E_STOPH OR TE_4101HH OR TE_4102HH OR TE_4110HH OR TE_4112H OR TE_4112HH OR TIC_4100FA) AND NOT GLOBAL_BYPASS THEN
    TIC_4100 := FALSE;
END_IF;

IF (AIT_4709HH OR DS_4711L OR H_E_STOPH OR IC_4111HH OR LSS_E_STOPH OR LS_4804L OR MC_4106LL OR S_E_STOPH OR TE_4101HH OR TE_4102HH OR TE_4110HH OR TE_4112H OR TE_4112HH OR TIC_4111FA) AND NOT GLOBAL_BYPASS THEN
    TIC_4111 := FALSE;
END_IF;

IF (DS_4711L OR DS_4712L OR H_E_STOPH OR IC_4200HH OR LSS_E_STOPH OR S_E_STOPH OR TE_4203HH OR TE_4204HH OR TE_4205HH OR TIC_4200FA) AND NOT GLOBAL_BYPASS THEN
    TIC_4200 := FALSE;
END_IF;

IF (AIT_4514H OR AIT_4516H OR AIT_4516L OR AIT_4700H OR AIT_4701H OR AIT_4702H OR AIT_4704H OR AIT_4708H OR AIT_4709H OR AIT_4710H OR AIT_4713H OR AIT_4713L OR AIT_4714H OR AIT_4715H OR AIT_4716H OR AIT_4807L OR DP_4504H OR DP_4504L OR FIT_4703L OR IC_4010H OR IC_4011H OR IC_4100H OR IC_4105H OR IC_4111H OR IC_4200H OR LS_4504H OR LS_4507H OR LS_4510H OR LS_4805H OR LT_4003H OR LT_4003L OR LT_4003LL OR LT_4103H OR LT_4103L OR LT_4103LL OR MC_4106H OR MC_4106HH OR MC_4106L OR MC_4500H OR MC_4500L OR MC_4509L OR MC_4701L OR PT_4020H OR PT_4020L OR PT_4021H OR PT_4021L OR PT_4022H OR PT_4022L OR PT_4023H OR PT_4023L OR PT_4120H OR PT_4120L OR PT_4121H OR PT_4121L OR PT_4220H OR PT_4220L OR PT_4221H OR PT_4221L OR PT_4362H OR PT_4362L OR PT_4362LL OR PT_4400H OR PT_4400L OR PT_4500H OR PT_4500L OR PT_4503H OR PT_4506H OR PT_4506L OR PT_4509H OR PT_4509L OR PT_4512H OR PT_4512L OR PT_4513H OR PT_4517H OR PT_4517L OR PT_4550H OR PT_4550L OR PT_4560H OR PT_4560L OR PT_4600H OR PT_4600L OR PT_4800H OR PT_4800L OR PT_4801H OR PT_4801L OR PT_4802H OR PT_4802L OR PT_4803H OR PT_4803L OR PT_4808H OR PT_4808L OR PT_4809H OR PT_4809L OR PT_4810H OR PT_4810L OR TE_4001H OR TE_4001L OR TE_4007H OR TE_4008H OR TE_4008L OR TE_4011H OR TE_4012H OR TE_4101H OR TE_4101L OR TE_4102H OR TE_4107H OR TE_4110H OR TE_4110L OR TE_4112H OR TE_4113H OR TE_4114H OR TE_4116H OR TE_4133H OR TE_4134H OR TE_4203H OR TE_4203L OR TE_4204H OR TE_4204L OR TE_4204LL OR TE_4205H OR TE_4223H OR TE_4223L OR TE_4223LL OR TE_4224H OR TE_4224L OR TE_4224LL OR TE_4502H OR TE_4514H OR TE_4515H OR TE_4516H OR TE_4706H OR TE_4707H OR TIC_4100FA OR TIC_4111FA OR TIC_4200FA OR VT_4105H) AND NOT GLOBAL_BYPASS THEN
    YL_4705 := TRUE;
ELSE
    YL_4705 := FALSE;
END_IF;

// ----- LCP (Lock Closed Pulse) Interlock Logic -----
// NOTE: LCP interlocks also respect GLOBAL_BYPASS

// AIT-4516HH - triggers once per alarm event
IF AIT_4516HH AND NOT AIT_4516HH_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    HEX_4500 := FALSE;  //LCP
    MV_4539 := FALSE;  //LCP
    MV_4540 := FALSE;  //LCP
    PS_4105 := FALSE;  //LCP
    SV_4340 := FALSE;  //LCP
    AIT_4516HH_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT AIT_4516HH THEN
    AIT_4516HH_LCP_TRIGGERED := FALSE;
END_IF;

// LS-4504H - triggers once per alarm event
IF LS_4504H AND NOT LS_4504H_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MV_4504 := FALSE;  //LCP
    SV_4355 := FALSE;  //LCP
    LS_4504H_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT LS_4504H THEN
    LS_4504H_LCP_TRIGGERED := FALSE;
END_IF;

// LS-4505HH - triggers once per alarm event
IF LS_4505HH AND NOT LS_4505HH_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MV_4504 := FALSE;  //LCP
    MV_4524 := FALSE;  //LCP
    MV_4535 := FALSE;  //LCP
    PS_4105 := FALSE;  //LCP
    SV_4355 := FALSE;  //LCP
    LS_4505HH_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT LS_4505HH THEN
    LS_4505HH_LCP_TRIGGERED := FALSE;
END_IF;

// LS-4507H - triggers once per alarm event
IF LS_4507H AND NOT LS_4507H_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MV_4515 := FALSE;  //LCP
    SV_4355 := FALSE;  //LCP
    LS_4507H_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT LS_4507H THEN
    LS_4507H_LCP_TRIGGERED := FALSE;
END_IF;

// LS-4508HH - triggers once per alarm event
IF LS_4508HH AND NOT LS_4508HH_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MV_4513 := FALSE;  //LCP
    MV_4515 := FALSE;  //LCP
    MV_4535 := FALSE;  //LCP
    PS_4105 := FALSE;  //LCP
    SV_4355 := FALSE;  //LCP
    LS_4508HH_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT LS_4508HH THEN
    LS_4508HH_LCP_TRIGGERED := FALSE;
END_IF;

// LS-4510H - triggers once per alarm event
IF LS_4510H AND NOT LS_4510H_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MV_4526 := FALSE;  //LCP
    SV_4355 := FALSE;  //LCP
    LS_4510H_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT LS_4510H THEN
    LS_4510H_LCP_TRIGGERED := FALSE;
END_IF;

// LS-4511HH - triggers once per alarm event
IF LS_4511HH AND NOT LS_4511HH_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MV_4513 := FALSE;  //LCP
    MV_4524 := FALSE;  //LCP
    MV_4526 := FALSE;  //LCP
    PS_4105 := FALSE;  //LCP
    SV_4355 := FALSE;  //LCP
    LS_4511HH_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT LS_4511HH THEN
    LS_4511HH_LCP_TRIGGERED := FALSE;
END_IF;

// LT-4003HH - triggers once per alarm event
IF LT_4003HH AND NOT LT_4003HH_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MPV_4002 := FALSE;  //LCP
    SV_4550 := FALSE;  //LCP
    LT_4003HH_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT LT_4003HH THEN
    LT_4003HH_LCP_TRIGGERED := FALSE;
END_IF;

// LT-4103HH - triggers once per alarm event
IF LT_4103HH AND NOT LT_4103HH_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MPV_4002 := FALSE;  //LCP
    PS_4105 := FALSE;  //LCP
    LT_4103HH_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT LT_4103HH THEN
    LT_4103HH_LCP_TRIGGERED := FALSE;
END_IF;

// PT-4400HH - triggers once per alarm event
IF PT_4400HH AND NOT PT_4400HH_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MV_4401 := FALSE;  //LCP
    SV_4355 := FALSE;  //LCP
    PT_4400HH_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4400HH THEN
    PT_4400HH_LCP_TRIGGERED := FALSE;
END_IF;

// PT-4400LL - triggers once per alarm event
IF PT_4400LL AND NOT PT_4400LL_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    SV_4355 := FALSE;  //LCP
    PT_4400LL_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4400LL THEN
    PT_4400LL_LCP_TRIGGERED := FALSE;
END_IF;

// PT-4500HH - triggers once per alarm event
IF PT_4500HH AND NOT PT_4500HH_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    PS_4105 := FALSE;  //LCP
    SV_4120 := FALSE;  //LCP
    SV_4502 := FALSE;  //LCP
    SV_4550 := FALSE;  //LCP
    PT_4500HH_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4500HH THEN
    PT_4500HH_LCP_TRIGGERED := FALSE;
END_IF;

// PT-4513HH - triggers once per alarm event
IF PT_4513HH AND NOT PT_4513HH_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    PS_4105 := FALSE;  //LCP
    SV_4340 := FALSE;  //LCP
    PT_4513HH_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4513HH THEN
    PT_4513HH_LCP_TRIGGERED := FALSE;
END_IF;

// PT-4517HH - triggers once per alarm event
IF PT_4517HH AND NOT PT_4517HH_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    PS_4105 := FALSE;  //LCP
    SV_4340 := FALSE;  //LCP
    PT_4517HH_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4517HH THEN
    PT_4517HH_LCP_TRIGGERED := FALSE;
END_IF;

// PT-4550HH - triggers once per alarm event
IF PT_4550HH AND NOT PT_4550HH_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    SV_4550 := FALSE;  //LCP
    PT_4550HH_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4550HH THEN
    PT_4550HH_LCP_TRIGGERED := FALSE;
END_IF;

// PT-4550L - triggers once per alarm event
IF PT_4550L AND NOT PT_4550L_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    SV_4550 := FALSE;  //LCP
    PT_4550L_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4550L THEN
    PT_4550L_LCP_TRIGGERED := FALSE;
END_IF;

// PT-4600HH - triggers once per alarm event
IF PT_4600HH AND NOT PT_4600HH_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MV_4514 := FALSE;  //LCP
    MV_4525 := FALSE;  //LCP
    MV_4536 := FALSE;  //LCP
    MV_4609 := FALSE;  //LCP
    SV_4356 := FALSE;  //LCP
    PT_4600HH_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4600HH THEN
    PT_4600HH_LCP_TRIGGERED := FALSE;
END_IF;

// PT-4600LL - triggers once per alarm event
IF PT_4600LL AND NOT PT_4600LL_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    SV_4356 := FALSE;  //LCP
    PT_4600LL_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4600LL THEN
    PT_4600LL_LCP_TRIGGERED := FALSE;
END_IF;

// PT-4808HH - triggers once per alarm event
IF PT_4808HH AND NOT PT_4808HH_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MV_4805 := FALSE;  //LCP
    MV_4806 := FALSE;  //LCP
    PT_4808HH_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4808HH THEN
    PT_4808HH_LCP_TRIGGERED := FALSE;
END_IF;

// TE-4008LL - triggers once per alarm event
IF TE_4008LL AND NOT TE_4008LL_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MPV_4002 := FALSE;  //LCP
    TE_4008LL_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT TE_4008LL THEN
    TE_4008LL_LCP_TRIGGERED := FALSE;
END_IF;

// TE-4101LL - triggers once per alarm event
IF TE_4101LL AND NOT TE_4101LL_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MPV_4002 := FALSE;  //LCP
    PS_4105 := FALSE;  //LCP
    TE_4101LL_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT TE_4101LL THEN
    TE_4101LL_LCP_TRIGGERED := FALSE;
END_IF;

// TE-4110LL - triggers once per alarm event
IF TE_4110LL AND NOT TE_4110LL_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MPV_4102 := FALSE;  //LCP
    TE_4110LL_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT TE_4110LL THEN
    TE_4110LL_LCP_TRIGGERED := FALSE;
END_IF;

// TE-4203L - triggers once per alarm event
IF TE_4203L AND NOT TE_4203L_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MPV_4102 := FALSE;  //LCP
    TE_4203L_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT TE_4203L THEN
    TE_4203L_LCP_TRIGGERED := FALSE;
END_IF;

// TE-4204L - triggers once per alarm event
IF TE_4204L AND NOT TE_4204L_LCP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    GL_4705 := FALSE;  //LCP
    MPV_4102 := FALSE;  //LCP
    TE_4204L_LCP_TRIGGERED := TRUE;
END_IF;

IF NOT TE_4204L THEN
    TE_4204L_LCP_TRIGGERED := FALSE;
END_IF;

// ----- LOP (Lock Open Pulse) Interlock Logic -----
// NOTE: LOP interlocks also respect GLOBAL_BYPASS
// LOP sets device TRUE (open) once per alarm event

// PT-4506HH - triggers once per alarm event (opens device)
IF PT_4506HH AND NOT PT_4506HH_LOP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    H_4705 := TRUE;  //LOP
    RL_4705 := TRUE;  //LOP
    SV_4509 := TRUE;  //LOP
    PT_4506HH_LOP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4506HH THEN
    PT_4506HH_LOP_TRIGGERED := FALSE;
END_IF;

// PT-4506LL - triggers once per alarm event (opens device)
IF PT_4506LL AND NOT PT_4506LL_LOP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    H_4705 := TRUE;  //LOP
    RL_4705 := TRUE;  //LOP
    SV_4508 := TRUE;  //LOP
    PT_4506LL_LOP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4506LL THEN
    PT_4506LL_LOP_TRIGGERED := FALSE;
END_IF;

// PT-4509HH - triggers once per alarm event (opens device)
IF PT_4509HH AND NOT PT_4509HH_LOP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    H_4705 := TRUE;  //LOP
    RL_4705 := TRUE;  //LOP
    SV_4520 := TRUE;  //LOP
    PT_4509HH_LOP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4509HH THEN
    PT_4509HH_LOP_TRIGGERED := FALSE;
END_IF;

// PT-4509LL - triggers once per alarm event (opens device)
IF PT_4509LL AND NOT PT_4509LL_LOP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    H_4705 := TRUE;  //LOP
    RL_4705 := TRUE;  //LOP
    SV_4519 := TRUE;  //LOP
    PT_4509LL_LOP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4509LL THEN
    PT_4509LL_LOP_TRIGGERED := FALSE;
END_IF;

// PT-4512HH - triggers once per alarm event (opens device)
IF PT_4512HH AND NOT PT_4512HH_LOP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    H_4705 := TRUE;  //LOP
    RL_4705 := TRUE;  //LOP
    SV_4531 := TRUE;  //LOP
    PT_4512HH_LOP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4512HH THEN
    PT_4512HH_LOP_TRIGGERED := FALSE;
END_IF;

// PT-4512LL - triggers once per alarm event (opens device)
IF PT_4512LL AND NOT PT_4512LL_LOP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    H_4705 := TRUE;  //LOP
    RL_4705 := TRUE;  //LOP
    SV_4530 := TRUE;  //LOP
    PT_4512LL_LOP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4512LL THEN
    PT_4512LL_LOP_TRIGGERED := FALSE;
END_IF;

// PT-4801L - triggers once per alarm event (opens device)
IF PT_4801L AND NOT PT_4801L_LOP_TRIGGERED AND NOT GLOBAL_BYPASS THEN
    SV_4810 := TRUE;  //LOP
    YL_4705 := TRUE;  //LOP
    PT_4801L_LOP_TRIGGERED := TRUE;
END_IF;

IF NOT PT_4801L THEN
    PT_4801L_LOP_TRIGGERED := FALSE;
END_IF;

// ----- READY Tag Logic -----
ELEC_PLC_STATUS := TRUE;  // No interlock conditions — always ready

// ----- All Permissives Action (16 permissives) ----- Manual 7
PermissivesCheck();
// ----- Horn Silencer ----- Manual 6
HornSilenceTracker();

// ----- Output Assignments -----
// NOTE: E-STOP inputs are published directly in ALARM string, no OUTPUT assignments needed

// Heater Outputs
HEX_4500_OUTPUT := HEX_4500;

// Valve Outputs
AG_4037_OUTPUT := AG_4037;
MV_4401_OUTPUT := MV_4401;
MV_4404_OUTPUT := MV_4404;
MV_4407_OUTPUT := MV_4407;
MV_4412_OUTPUT := MV_4412;
MV_4504_OUTPUT := MV_4504;
MV_4505_OUTPUT := MV_4505;
MV_4513_OUTPUT := MV_4513;
MV_4514_OUTPUT := MV_4514;
MV_4515_OUTPUT := MV_4515;
MV_4516_OUTPUT := MV_4516;
MV_4524_OUTPUT := MV_4524;
MV_4525_OUTPUT := MV_4525;
MV_4526_OUTPUT := MV_4526;
MV_4527_OUTPUT := MV_4527;
MV_4535_OUTPUT := MV_4535;
MV_4536_OUTPUT := MV_4536;
MV_4538_OUTPUT := MV_4538;
MV_4539_OUTPUT := MV_4539;
MV_4540_OUTPUT := MV_4540;
MV_4605_OUTPUT := MV_4605;
MV_4609_OUTPUT := MV_4609;
MV_4804_OUTPUT := MV_4804;
MV_4805_OUTPUT := MV_4805;
MV_4806_OUTPUT := MV_4806;
SV_4020_OUTPUT := SV_4020;
SV_4021_OUTPUT := SV_4021;
SV_4022_OUTPUT := SV_4022;
SV_4023_OUTPUT := SV_4023;
SV_4024_OUTPUT := SV_4024;
SV_4025_OUTPUT := SV_4025;
SV_4027_OUTPUT := SV_4027;
SV_4030_OUTPUT := SV_4030;
SV_4034_OUTPUT := SV_4034;
SV_4120_OUTPUT := SV_4120;
SV_4121_OUTPUT := SV_4121;
SV_4122_OUTPUT := SV_4122;
SV_4124_OUTPUT := SV_4124;
SV_4127_OUTPUT := SV_4127;
SV_4131_OUTPUT := SV_4131;
SV_4220_OUTPUT := SV_4220;
SV_4221_OUTPUT := SV_4221;
SV_4222_OUTPUT := SV_4222;
SV_4308_OUTPUT := SV_4308;
SV_4316_OUTPUT := SV_4316;
SV_4317_OUTPUT := SV_4317;
SV_4319_OUTPUT := SV_4319;
SV_4331_OUTPUT := SV_4331;
SV_4340_OUTPUT := SV_4340;
SV_4342_OUTPUT := SV_4342;
SV_4343_OUTPUT := SV_4343;
SV_4353_OUTPUT := SV_4353;
SV_4355_OUTPUT := SV_4355;
SV_4356_OUTPUT := SV_4356;
SV_4502_OUTPUT := SV_4502;
SV_4508_OUTPUT := SV_4508;
SV_4509_OUTPUT := SV_4509;
SV_4519_OUTPUT := SV_4519;
SV_4520_OUTPUT := SV_4520;
SV_4530_OUTPUT := SV_4530;
SV_4531_OUTPUT := SV_4531;
SV_4550_OUTPUT := SV_4550;
SV_4801_OUTPUT := SV_4801;
SV_4808_OUTPUT := SV_4808;
SV_4810_OUTPUT := SV_4810;

// MV-4701/MV-4702/MV-4703 Inverted Outputs (normally open valves)
// (Configured via 'Invert Logic' column in Tag Specs)
MV_4701_OUTPUT := NOT MV_4701;
MV_4702_OUTPUT := NOT MV_4702;
MV_4703_OUTPUT := NOT MV_4703;

// Pump Outputs
BL_4106_OUTPUT := BL_4106;
BL_4701_OUTPUT := BL_4701;
P_4509_OUTPUT := P_4509;

// TIC (PID Controller) - RS485 direct write, no _OUTPUT copy
// TIC values are written directly via RS485 triggers

// Indicator Outputs (Lights/Horn)
GL_4705_OUTPUT := GL_4705;
H_4705_OUTPUT := H_4705;
RL_4705_OUTPUT := RL_4705;
YL_4705_OUTPUT := YL_4705;

// Other Outputs
HS_4705_OUTPUT := HS_4705;
MPV_4002_OUTPUT := MPV_4002;
MPV_4102_OUTPUT := MPV_4102;
PS_4105_OUTPUT := PS_4105;
PS_4105A_OUTPUT := PS_4105A;
PS_4105M_OUTPUT := PS_4105M;

// ===== HEARTBEAT TIMER =====
// Increments heartbeat counter every 1 second
Heartbeat_Timer(IN := NOT Heartbeat_Timer.Q, PT := T#1S);
IF Heartbeat_Timer.Q THEN
    Heartbeat := Heartbeat + 1;
END_IF;

WATCHDOG_PULSE := Heartbeat.0;                     // Manual 15: independent watchdog toggle (1 s on / 1 s off) -> M6 Ch31

// ===== CALL STRING PUBLICATION ACTION =====
RS485TriggerMaintenance();
ProcessMQTTMessage();
StringPublication();