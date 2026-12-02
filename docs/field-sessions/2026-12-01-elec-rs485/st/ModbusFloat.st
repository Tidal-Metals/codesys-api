TYPE ModbusFloat :
UNION
	AsWord: ARRAY[0..1] OF WORD;
	AsReal: REAL;
END_UNION
END_TYPE

// ---- implementation ----
