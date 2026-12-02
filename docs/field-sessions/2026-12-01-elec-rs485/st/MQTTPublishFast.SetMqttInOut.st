METHOD SetMqttInOut : INT
VAR_INPUT
	MQTT_IN_OUT: REFERENCE TO MQTT.MQTT_IN_OUT;
END_VAR
// ---- implementation ----
// Pass the MQTT interface to the original publisher
originalPublisher.SetMqttInOut(MQTT_IN_OUT := MQTT_IN_OUT);
SetMqttInOut := 0; // Return success