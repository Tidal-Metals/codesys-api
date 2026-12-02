METHOD AppendBool
VAR_INPUT
    Name: STRING(63);
    Value: BOOL;
END_VAR
// ---- implementation ----
AppendLine(Name := Name, Value := SEL(Value, '0', '1'));