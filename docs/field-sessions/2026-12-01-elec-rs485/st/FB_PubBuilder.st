FUNCTION_BLOCK FB_PubBuilder
VAR_OUTPUT
    Length: UDINT;          // bytes written since Begin
    Overflow: BOOL;         // TRUE if any line did not fit (that line and later ones are dropped)
END_VAR
VAR
    pBuf: POINTER TO BYTE;
    BufSize: UDINT;
    valueText: STRING(32);
    rounded: REAL;
END_VAR
// ---- implementation ----
