
// ---- implementation ----
// ProcessMQTTMessages Action - Simplified
// ===== MQTT MESSAGE CHANGE DETECTION =====
mqttMessageChanged := (CurrentMqttMessage <> lastMqttMessage) AND (LEN(CurrentMqttMessage) > 0);

// ===== DIRECT MESSAGE PROCESSING =====
IF mqttMessageChanged THEN
    lastMqttMessage := CurrentMqttMessage;
    ProcessMQTTMessage(); // Simple action call, no parameters needed
END_IF;