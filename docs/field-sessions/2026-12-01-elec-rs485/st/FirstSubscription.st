FUNCTION_BLOCK FirstSubscription
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
    // ===== MQTT SUBSCRIPTION COMPONENTS =====
    collector: MQTT.CallbackCollector;          // Manages multiple callback receivers
    SUB1: MQTT.MQTTSubscribe;                   // Main MQTT subscription function block
    receiver: MQTT.ReceiveString;               // String message receiver/parser

    // ===== READY STATE SUBSCRIPTION =====
    collectorReady: MQTT.CallbackCollector;     // Callback collector for ready messages
    SUB2: MQTT.MQTTSubscribe;                   // Ready state subscription function block
    receiverReady: MQTT.ReceiveString;          // Ready state message receiver/parser

    // ===== INITIALIZATION =====
    init: BOOL;
END_VAR
// ---- implementation ----
// ===== ONE-TIME INITIALIZATION =====
// Configure MQTT subscription and callback system (runs once)
IF NOT init THEN
    init := TRUE;

    // Connect subscriber to main MQTT communication structure
    SUB1.SetMqttInOut(MQTT_IN_OUT := POU1.MQTT_SUBSCRIBE);
    // Register receiver with callback collector for message handling
    collector.put(instance := receiver);
    // Configure receiver to filter for this PLC's command topic
    receiver.initAsFindTopic(
        compString := ADR('plc_commands/ELEC-PLC'),
        returnHit := TRUE
    );

    // Connect ready state subscriber
    SUB2.SetMqttInOut(MQTT_IN_OUT := POU1.MQTT_SUBSCRIBE);
    collectorReady.put(instance := receiverReady);
    // Configure receiver to filter for plant-wide ready state topic
    receiverReady.initAsFindTopic(
        compString := ADR('plc_status/ELEC'),
        returnHit := TRUE
    );

END_IF;

// ===== ACTIVE SUBSCRIPTION =====
// Maintain active subscriptions every scan
SUB1(
    Subscribe := TRUE,
    Topic := ADR('plc_commands/ELEC-PLC'),
    QoSSubscribe := MQTT.QoS.ExactlyOnce,
    ExpectingString := TRUE,
    Callback := collector
);

SUB2(
    Subscribe := TRUE,
    Topic := ADR('plc_status/ELEC'),
    QoSSubscribe := MQTT.QoS.ExactlyOnce,
    ExpectingString := TRUE,
    Callback := collectorReady
);