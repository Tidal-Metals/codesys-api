METHOD AppendDint
VAR_INPUT
    Name: STRING(63);
    Value: DINT;
END_VAR
// ---- implementation ----
AppendLine(Name := Name, Value := DINT_TO_STRING(Value));