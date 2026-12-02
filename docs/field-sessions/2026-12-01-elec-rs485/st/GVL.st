{attribute 'qualified_only'}
VAR_GLOBAL
	Result2Global: STRING;
	ResultTimeGlobal: STRING;
	
	MyStateGlobal : INT;
	
      // ===== Rack analog/THM images - each channel mapped by NAME (P2_15B_GVL_mapping.csv), no AT =====
    // Discrete I/O is mapped straight to the FB tag variables in the same CSV - no GVL vars needed.
    M2_AI  : ARRAY[1..16] OF DWORD;   // Module_2  P2-16AD-1  16-bit (4 mA = 13107)
    M3_AI  : ARRAY[1..16] OF DWORD;   // Module_3  P2-16ADL-1 13-bit (4 mA = 1638)
    M4_AI  : ARRAY[1..16] OF DWORD;   // Module_4  P2-16ADL-1 13-bit
    M11_TC : ARRAY[1..8]  OF REAL;    // Module_11 P2-08THM
    M12_TC : ARRAY[1..8]  OF REAL;    // Module_12 P2-08THM
	
	
END_VAR

VAR_GLOBAL CONSTANT
    PUB_BUF_MAX: UDINT := 33000;     // bytes in one publish payload
END_VAR


// GVL - direct-addressed analog/THM input images (no per-channel I/O mapping)
// Addresses confirmed 11/25 after the 08TRS swap. CODESYS re-packs these on ANY device-tree change - re-check after edits.
// M2 %ID25 | M3 %ID44 | M4 %ID63 | M11 %ID84 | M12 %ID95 | M5 %IB328 | M6 %QB60 | M7 %QB64 | M8 %QB65
// M9 %QB66 | M10 %QB68 | M13 %QB70 | M14 %QB72 | M15 %QB74
{attribute 'qualified_only'}
// ---- implementation ----
