METHOD AppendReal
VAR_INPUT
    Name: STRING(63);
    Value: REAL;
END_VAR
// ---- implementation ----
// 2-decimal rounding away from zero; values >= 2e7 skip rounding (TRUNC to DINT would overflow)
IF ABS(Value) < 2.0E7 THEN
    rounded := DINT_TO_REAL(TRUNC(Value * 100.0 + SEL(Value >= 0.0, -0.5, 0.5))) / 100.0;
ELSE
    rounded := Value;
END_IF
valueText := REAL_TO_STRING(rounded);
AppendLine(Name := Name, Value := valueText);