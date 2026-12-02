METHOD AppendText
VAR_INPUT
    Name: STRING(63);
    Value: STRING(32);
END_VAR
// ---- implementation ----
AppendLine(Name := Name, Value := Value);