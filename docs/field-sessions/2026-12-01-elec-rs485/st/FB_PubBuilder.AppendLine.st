METHOD PRIVATE AppendLine
VAR_INPUT
    Name: STRING(63);
    Value: STRING(32);
END_VAR
VAR
    nName: UDINT;
    nValue: UDINT;
END_VAR
// ---- implementation ----
nName := INT_TO_UDINT(LEN(Name));
nValue := INT_TO_UDINT(LEN(Value));
IF Overflow OR pBuf = 0 OR Length + nName + nValue + 2 > BufSize THEN
    Overflow := TRUE;
    RETURN;
END_IF
SysMemCpy(pDest := pBuf + Length, pSrc := ADR(Name), udiCount := nName);
Length := Length + nName;
pBuf[Length] := 16#3A;                      // ':'
Length := Length + 1;
SysMemCpy(pDest := pBuf + Length, pSrc := ADR(Value), udiCount := nValue);
Length := Length + nValue;
pBuf[Length] := 16#0A;                      // newline
Length := Length + 1;