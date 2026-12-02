PROGRAM POU1
VAR
    // ===== MQTT COMMUNICATION VARIABLES =====
    MQTT_PUBLISH: MQTT.MQTT_IN_OUT;              // Publish client (one publisher, byte payload)
    MQTT_SUBSCRIBE: MQTT.MQTT_IN_OUT;            // Subscribe client (commands + ready)
    FirstPublish: FirstPublish;                  // MQTT publisher function block
    FirstSubscription: FirstSubscription;        // MQTT subscriber function block

    // ===== MESSAGE HANDLING VARIABLES =====
    Result: STRING;                              // MQTT received message (legacy - not used)
    Sent: STRING;                                // Last sent message payload
    currentMessage: STRING(255);                 // Current MQTT message from subscriber
    currentMessageInter: STRING(255);

    // ===== INITIALIZATION FLAGS =====
    commsInit: BOOL := FALSE;                    // One-time client setup (ClientID, COM_CONFIG slots)
    init_mqtt: BOOL := FALSE;                    // MQTT initialization flag (unused)

    // ===== INTERLOCK MATRIX =====
    call_statemachine: FB_InterlockMatrix;       // Main interlock safety logic function block

    // ===== UTILITY/TEST VARIABLES =====
    RI: INT;                                     // General purpose integer (unused)
    delayTimer: TON;                             // Timer for delays (unused)
    i: INT;                                      // Loop counter (unused)

    // ===== SNTP TIME SYNCHRONIZATION =====
    SNTPGetUTCTImeTest: SNTP.SNTPGetUTCTime;     // SNTP time synchronization FB
    SNTPServerString: STRING(255);               // SNTP server address
    ActivateSNTP: BOOL;                          // Enable SNTP synchronization
    SNTPDone: BOOL;                              // SNTP operation complete flag
    SNTPError: BOOL;                             // SNTP error flag
    UTI_Time: ULINT;                             // UTC time from SNTP
    uliTimestampTest: ULINT;                     // Test timestamp variable
END_VAR
VAR CONSTANT
    BROKER_URL: STRING(255) := '10.2.40.121:1883';
    // Alternates: '10.2.60.20:1883', '192.168.50.240:1883'
END_VAR
// ---- implementation ----
// ===== ONE-TIME SETUP (before first client call) =====
IF NOT commsInit THEN
    commsInit := TRUE;

    MQTT_PUBLISH.ClientID := 'ELEC_PLC_PUB';
    MQTT_PUBLISH.COM_CONFIG.CountSlotsIn    := 4;    // QoS 0 publish: nothing comes back
    MQTT_PUBLISH.COM_CONFIG.CountSlotsOut   := 4;    // one publisher

    MQTT_SUBSCRIBE.ClientID := 'ELEC_PLC_SUB';
    MQTT_SUBSCRIBE.COM_CONFIG.CountSlotsIn  := 20;   // command burst arrives whole
    MQTT_SUBSCRIBE.COM_CONFIG.CountSlotsOut := 4;    // SUBSCRIBE + acks only
END_IF

// ===== CLIENT CALLS (every scan, start of comms) =====
MQTT_PUBLISH.clientFB(
    MQTT_IN_OUT := MQTT_PUBLISH,
    ENABLE := TRUE,
    URL := BROKER_URL,
    TIMEOUT := T#10S,
    TLS := FALSE);

MQTT_SUBSCRIBE.clientFB(
    MQTT_IN_OUT := MQTT_SUBSCRIBE,
    ENABLE := TRUE,
    URL := BROKER_URL,
    TIMEOUT := T#10S,
    TLS := FALSE);

// ===== SUBSCRIPTIONS (every scan) =====
FirstSubscription();

// ===== MQTT MESSAGE PROCESSING =====
currentMessage := POU1.FirstSubscription.receiver.MQTTReceived;
currentMessageInter := POU1.FirstSubscription.receiverReady.MQTTReceived;

// ===== INTERLOCK MATRIX EXECUTION =====
// Builds call_statemachine.PublishBuf / PublishLen every scan
call_statemachine(
    Enable := TRUE,
    CurrentMqttMessage := currentMessage,
    CurrentMqttMessageReady := currentMessageInter
);

// ===== MQTT PUBLISHING LOGIC =====
FirstPublish(
    pData := ADR(call_statemachine.PublishBuf),
    DataLen := call_statemachine.PublishLen);

// ===== REPLY CALLS (send this scan's acks and publish now) =====
MQTT_SUBSCRIBE.clientFB(
    MQTT_IN_OUT := MQTT_SUBSCRIBE,
    ENABLE := TRUE,
    URL := BROKER_URL,
    TIMEOUT := T#10S,
    TLS := FALSE);

MQTT_PUBLISH.clientFB(
    MQTT_IN_OUT := MQTT_PUBLISH,
    ENABLE := TRUE,
    URL := BROKER_URL,
    TIMEOUT := T#10S,
    TLS := FALSE);