
// ---- implementation ----
// ===== PSU CONTROL (PS-4105) - Manual 3 + 4 =====
// Called from the FB after the analog/TE reads, before 485 scaling.
// Order: interlock -> trip -> auto entry -> manual mode -> auto cycle
// --- Interlock clear (must match the matrix PS-4105 column: 76 terms, 12-01-26 sheet) ---
PSU_Interlock_Clear := NOT (
    TE_4101LL OR TE_4101HH OR TE_4102HH OR LT_4103LL OR LT_4103HH OR IC_4105HH OR
    VT_4105HH OR MC_4106LL OR TE_4107HH OR PT_4120LL OR PT_4120HH OR PT_4121LL OR
    PT_4121HH OR TE_4110HH OR TE_4112HH OR TE_4113HH OR TE_4114HH OR TE_4133HH OR
    TE_4134HH OR TE_4116HH OR PT_4500LL OR PT_4500HH OR MC_4500L OR MC_4509L OR
    LS_4501H OR TE_4502HH OR PT_4503HH OR LS_4505HH OR PT_4506LL OR PT_4506HH OR
    LS_4508HH OR PT_4509LL OR PT_4509HH OR LS_4511HH OR PT_4512LL OR PT_4512HH OR
    PT_4513HH OR AIT_4514HH OR TE_4514HH OR TE_4515HH OR AIT_4516HH OR PT_4517LL OR
    PT_4517HH OR SC_4700RLHH OR AIT_4700H OR AIT_4700HH OR AIT_4701H OR AIT_4701HH OR
    AIT_4702H OR AIT_4702HH OR FIT_4703LL OR FIT_4703L OR AIT_4704H OR AIT_4704HH OR
    AIT_4708H OR AIT_4708HH OR AIT_4709H OR AIT_4709HH OR AIT_4710H OR AIT_4710HH OR
    AIT_4713LL OR AIT_4713HH OR AIT_4714H OR AIT_4714HH OR AIT_4715H OR AIT_4715HH OR
    AIT_4716H OR AIT_4716HH OR MC_4701LL OR MC_4701L OR DS_4711L OR DS_4712L OR
    LS_4804L OR H_E_STOPH OR S_E_STOPH OR LSS_E_STOPH); // TRUE = no PS-4105 trips active

// --- Trip: force PSU off AND drop out of auto (old ELEC parity) ---
// Re-asserted every scan while tripped, so auto can't be re-armed until clear
IF NOT PSU_Interlock_Clear AND NOT GLOBAL_BYPASS THEN
    PS_4105 := FALSE;
    PS_4105A := FALSE;
END_IF;

// --- Entering auto: require operator On press to start the cycle ---
IF PS_4105A AND NOT PS_4105A_PREV THEN
    PS_4105 := FALSE;
END_IF;
PS_4105A_PREV := PS_4105A;

// --- Manual mode (CV = voltage, CC = current); skipped while auto owns the PSU ---
PS_4105SP_INPUT := PS_4105SP;   // generated subscriber writes PS_4105SP
IF NOT PS_4105A THEN
    IF PS_4105M <> PS_4105M_PREV THEN
        PS_4105SP := 0.0;        // zero SP on mode change (published back to HMI)
        PS_4105SP_INPUT := 0.0;
    END_IF;
    PS_4105M_PREV := PS_4105M;
    IF PS_4105M = FALSE THEN
        PS_4105SP_OUTPUT := (PS_4105SP_INPUT / 10.0) * 65535;    // CV: 0-10V
    ELSE
        PS_4105SP_OUTPUT := (PS_4105SP_INPUT / 2500.0) * 65535;  // CC: 0-2500A
    END_IF;
    PS_4105SP_OUTPUT_DWORD := REAL_TO_DWORD(PS_4105SP_OUTPUT);
END_IF;

// --- Auto cycle ---
IF NOT PS_4105A THEN
    PSU_Auto_Timer(IN := FALSE, PT := T#0S);
    PSU_Auto_Phase := FALSE;
ELSIF NOT PS_4105 THEN
    // Auto armed, waiting for operator On press
    PSU_Auto_Timer(IN := FALSE, PT := T#0S);
    PSU_Auto_Phase := FALSE;
ELSIF NOT PSU_Auto_Phase THEN
    // OFF phase - 0.1V standby for PS_4105ASP2 seconds
    PS_4105M := FALSE;
    PS_4105SP_OUTPUT := (0.1 / 10.0) * 65535;
    PS_4105SP_OUTPUT_DWORD := REAL_TO_DWORD(PS_4105SP_OUTPUT);
    PSU_Auto_Timer(IN := TRUE, PT := DINT_TO_TIME(REAL_TO_DINT(PS_4105ASP2 * 1000.0)));
    IF PSU_Auto_Timer.Q AND (PSU_Interlock_Clear OR GLOBAL_BYPASS) THEN
        PSU_Auto_Timer(IN := FALSE, PT := T#0S);
        PSU_Auto_Phase := TRUE;
    END_IF;
ELSE
    // ON phase - target voltage for PS_4105ASP seconds
    PS_4105M := FALSE;
    PS_4105SP_OUTPUT := (PS_4105SP_INPUT / 10.0) * 65535;
    PS_4105SP_OUTPUT_DWORD := REAL_TO_DWORD(PS_4105SP_OUTPUT);
    PSU_Auto_Timer(IN := TRUE, PT := DINT_TO_TIME(REAL_TO_DINT(PS_4105ASP * 1000.0)));
    IF PSU_Auto_Timer.Q THEN
        PSU_Auto_Timer(IN := FALSE, PT := T#0S);
        PSU_Auto_Phase := FALSE;
    END_IF;
END_IF;
