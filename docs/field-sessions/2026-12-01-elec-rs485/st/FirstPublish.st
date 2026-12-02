FUNCTION_BLOCK FirstPublish
VAR_INPUT
    pData: POINTER TO BYTE;                     // call_statemachine.PublishBuf
    DataLen: UDINT;                             // call_statemachine.PublishLen
END_VAR
VAR_OUTPUT
    PublishDone: BOOL;                          // TRUE for the scan a publish completes
    PayloadLength: UDINT;                       // bytes in the message being sent
    RejectedCount: UDINT;                       // broker refused the publish (topic ACL)
END_VAR
VAR
    // ===== MQTT PUBLISHER CORE =====
    publisher: MQTT.MQTTPublish;
    init: BOOL;                                 // One-time initialization flag

    // ===== MESSAGE CONTENT =====
    sendBuf: ARRAY[0..GVL.PUB_BUF_MAX - 1] OF BYTE;   // snapshot, held until done/Rejected

    // ===== PUBLISHING CONTROL =====
    sendTimer: TON;                             // Timer controlling publish frequency
    sendReq: BOOL;                              // Request active until done or Rejected

    // ===== MESSAGE STATISTICS =====
    TicCount: UDINT;
    TicCountOld: UDINT;
    TicsPerSecond: REAL;
    totalMessages: UDINT;
    PulseCount: UDINT;
    previousTotalMessages: UDINT;
    messagesPerSecond: REAL;
    rateTimer: TON;

    // ===== TIMESTAMP GENERATION =====
    dtNowString: STRING;
    RTC: ULINT;

    Pulse: BOOL;
END_VAR
// ---- implementation ----
// ===== SCAN COUNTER =====
TicCount := TicCount + 1;
PublishDone := FALSE;

// ===== ONE-TIME INITIALIZATION =====
IF NOT init THEN
    init := TRUE;
    publisher.SetMqttInOut(MQTT_IN_OUT := POU1.MQTT_PUBLISH);
END_IF

// ===== PUBLISH TIMING CONTROL =====
sendTimer(IN := NOT sendTimer.Q, PT := T#100MS);

// ===== MESSAGE PREPARATION (snapshot once per second) =====
IF sendTimer.Q AND NOT sendReq AND pData <> 0
   AND DataLen > 0 AND DataLen <= GVL.PUB_BUF_MAX THEN
    PulseCount := PulseCount + 1;
    Pulse := NOT Pulse;
    SysTimeRtcHighResGet(pTimestamp := RTC);
    dtNowString := TO_STRING(RTC);

    SysMemCpy(pDest := ADR(sendBuf), pSrc := pData, udiCount := DataLen);
    PayloadLength := DataLen;
    sendReq := TRUE;
END_IF

// ===== MQTT PUBLISH OPERATION (byte mode) =====
publisher(
    Topic := ADR('raw_data'),
    Payload := ADR(sendBuf),
    PayloadLength := PayloadLength,
    PublishAsString := FALSE,
    QoSin := MQTT.QoS.AtMostOnce,
    MRetain := FALSE,
    send := sendReq);

// ===== END REQUEST ON done OR Rejected =====
IF publisher.done OR publisher.Rejected THEN
    IF publisher.Rejected THEN
        RejectedCount := RejectedCount + 1;
    ELSE
        totalMessages := totalMessages + 1;
        PublishDone := TRUE;
    END_IF
    sendReq := FALSE;
    publisher(send := FALSE);                   // re-arm this scan
END_IF

// ===== PUBLISHING RATE MONITORING =====
rateTimer(IN := NOT rateTimer.Q, PT := T#1S);
IF rateTimer.Q THEN
    messagesPerSecond := UDINT_TO_REAL(totalMessages - previousTotalMessages);
    previousTotalMessages := totalMessages;
    TicsPerSecond := UDINT_TO_REAL(TicCount - TicCountOld);
    TicCountOld := TicCount;
END_IF