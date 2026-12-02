
FUNCTION_BLOCK MQTTPublishFast
VAR_INPUT
	(*here your topic*)
	Topic: POINTER TO STRING;
	(*here the payload String*)
	PayloadString: POINTER TO STRING;
	(*set this to true to publish a string, else the data is expected on Payload*)
	PublishAsString: BOOL;
	(*binary payload*)
	Payload: POINTER TO BYTE;
	(*length of binary payload*)
	PayloadLength: UDINT;
	(*QoS Level*)
	QoSIn: MQTT.QoS;
	//Message is retain?
	MRetain: BOOL;
	//send on positive edge
	send: BOOL;
END_VAR
VAR_OUTPUT
	//successfully transmitted
	done: BOOL;
	//trying to send
	sendActive: BOOL;
	//Timeout of sending while connection
	SendTimeout: BOOL;
	//count of publish send successful
	CountSend: ULINT;
END_VAR
VAR
	originalPublisher: MQTT.MQTTPublish;
	sendEdgeTrigger: BOOL;
	send_prev: BOOL;
	sendEdgeTrigger_prev: BOOL;  // Add this for immediate completion
END_VAR
// ---- implementation ----
// Detect rising edge of send signal
sendEdgeTrigger := send AND NOT send_prev;
send_prev := send;

// For QoS 0, immediate completion (no timer)
IF QoSIn = MQTT.QoS.AtMostOnce THEN
	IF sendEdgeTrigger THEN
		sendActive := TRUE;
		done := FALSE;
		CountSend := CountSend + 1;
	ELSE
		sendActive := FALSE;
		done := sendEdgeTrigger_prev;  // done one cycle after trigger
	END_IF
	sendEdgeTrigger_prev := sendEdgeTrigger;
	
	// Still call original publisher but ignore its done/sendActive outputs
	originalPublisher(
		Topic := Topic,
		PayloadString := PayloadString,
		PublishAsString := PublishAsString,
		Payload := Payload,
		PayloadLength := PayloadLength,
		QoSIn := QoSIn,
		MRetain := MRetain,
		send := sendEdgeTrigger);
		
	SendTimeout := originalPublisher.SendTimeout;
	
ELSE
	// QoS 1 and 2 - use original behavior
	originalPublisher(
		Topic := Topic,
		PayloadString := PayloadString,
		PublishAsString := PublishAsString,
		Payload := Payload,
		PayloadLength := PayloadLength,
		QoSIn := QoSIn,
		MRetain := MRetain,
		send := send);
		
	done := originalPublisher.done;
	sendActive := originalPublisher.sendActive;
	SendTimeout := originalPublisher.SendTimeout;
	CountSend := originalPublisher.CountSend;
END_IF