Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816533;
	b=1MFAv1w9DWRb7Y2Cp5hghPakst5kV6EQnrfq1ZCS9Svi/BYw5WYMDM+49J7MUykoShYG
	 onHp31ENrNPNlcgRKb4Lh0kkt6fw3ryfmmdiVqdUVdBIQtiH/E17BloG6lklYu0dJ2ICb
	 3SqgivEDgVJWoZnKi8CG6NWCx/k8WRyCLoUoacm+QlM9zIoe1Nfrh6fP6Qh/tFbA0Ujxl
	 4OdbJXk+4PPqz2ONvHu9pem1b4K/gES46CuRiFCt4W4jlWToFwBjUl9xVXTQPSraRp+/W
	 tAum71dHAnp+WOc3JAruE6O0AjagfneyD/PG1/3atYK09czIYKuoiECFiy3Hi1/lbOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tzvWQH/YcOCIf0JuqCzQhu2KookYTQreuYpn9XXvbBc=;
	b=mRVwhCjjmeftL44/0v5Xj4v/ptgpfzcvTwquZKpXLPO7oc5wh0tsP3iMgof3PbYCoPpZ
	 4p0j8UoVOwDXxT4fldBUHADrx8z2PnlOkJ9UAUNNaoQDgsKMihId4ZeQFrMz+D48T5V3A
	 +BeCmnwU1pZ/CzRX22hkQguw62QTL3H0ePk2ephyXZH9Kp45SUT2Kkrw21sJztG7FIzCo
	 vzrLSY8/QhTPVOpofZNH4h/kp+CO455hgo6nPkKRojNnnfrSHiYon1hrCWdtdhweNg1jp
	 YK71wUPgQazfdu7iNbapiV1JESfb3HjHL8CsaPUcrmpO+KFkhpgUnHC13FTh3bGWqHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vczcwGvS;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9F1606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A9F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vczcwGvS
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so883485e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 03:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816531; x=1797421331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tzvWQH/YcOCIf0JuqCzQhu2KookYTQreuYpn9XXvbBc=;
        b=vczcwGvSiwx1glHRaXgcZjmzK+KXR1XAknr3lfV1/8q7JLa14zF9zFcrpq3Hx9N5Rx
         4C/pVXOAjePSOdvxf9e90OjmjqGDsLx567dClbV+TdGdMn0fMz1pkAeqS6jEgK4WrSwb
         avDNmNRdy0e2+5RXI6akkJHd1ZEzgs40FXkSPhalPqSxZ+Rhgcajys0q7i6kI/TXWkbd
         5tIdKZaX0k60YF1/ZbhIE+goHjs0IT9VyYz5DGX+QY8LzMV2+Uzw7P+AY0aKxpfuZA2c
         IAXux1U8+WXGaZey1F6IRJtG7QzKSc8kY2XzKO3NuFsWCddsLnKXPZwPwLzqJPy2aWye
         883g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816531; x=1797421331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tzvWQH/YcOCIf0JuqCzQhu2KookYTQreuYpn9XXvbBc=;
        b=HigLbJGp+JCQyM/nxUl9/gqR5khvYKF7KdbYqcAu+1VScTURBB888Kv7whsepQ9lNw
         MPP+xgFkRmhPZ7+pakmPSv4cyXF+VBrq5xPE0cfx27q/opGJwWqraJd3G3OvgC4rtHKo
         lZht/1eLhiXROFYn1y3w/ykX3Rf+H84mmnhwSSVqvSWddTW09Vq9YpihEczTOzKzKd46
         ZzuEdL6InbAzQXsGjeIkGvRLb2UsvuDp/+z5Y/UxuOyYCELliAwT6drBatlRL4j4abaH
         M3rIXg4aU/CxGpF3h0ncz0eeGvdIrtY0r0etbY3F9+Cm/pxs1MAVwAOoiwEnOl1pw2fK
         en8A==
X-Gm-Message-State: APuU4Z8ILRnqVqWMJcxgQqIZdnrWafaedC967PsIfNB7zE35tRyuPabg
	TU049y679DliGWdn8rBFJryeWNFpW8v7YH/tJHkwH1/MGqyg8XDqGjLza9rZUToN
X-Gm-Gg: AZFdTZca311zCqf7eOLoTnhTu6IMIf2+B14XRVW4mF/EnQck/uQ4jRlkTwcE1Y7K2J8
	ZkCuhrq+0+gvOcaWD5pNzVQLFV2mM9wIscDJK/BO+lDYjUubpfncZ4KAH/RN79NhF2qsOX8VRrw
	w+e8pxL0oqXdq6kA2v41Ek3VXSIzDyPreHA1udLOfHPnEIw3YegllMNZilI/s1UonQiNnrqK9Ev
	DgqXhDYIm/WyfND/0JcvXh/STJMgi0Vy5DmEd1GOnoxZPHkmG9iDGfoGeU1283dU45929UE6N4V
	GVncC63mSGYNt4j3KYAukcYpErkscwmiFUVnaFDf5iwhqvf5q/Mv2SJb049G1cGmUpYDBnu+QRm
	RKM/0nDr+FwHbuyNHIF6duI3BI+a51MFlDVXdMK7YAyVQa/IQ6n4ekC41G5XAjhdfl5IDX3vvmP
	hiCCPRMUjR0iGzsEi6xmbSAI3mcy/q0Gvm1DrIjg5Vxuq3/s9kewFnbB1PerhC6Cz4lt3P3/17v
	NRpnY+nlFFR/D+SzkxVUgnZcqT89AZMgW//r7XHIRXiBFEq5Wuuq01dmrRqghuHwmP7jkLqS0Yr
	dGjp8IZC8owBK/8Z4wCfKnAxg0rG1c64EU6sqKsTCWBj6gUbjmOWekI=
X-Received: by 2002:a05:600d:82c1:b0:4bb:b20d:bc4f with SMTP id 5b1f17b1804b1-4bc11ee141cmr20267855e9.1.1796816530633;
        Wed, 09 Dec 2026 03:42:10 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c21:9035:1c71:6374:8d37:f532])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm44566875e9.5.2026.12.09.03.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:42:10 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v7 01/14] doc/mgmt: Add PA and PAwR commands and events
Date: Wed,  9 Dec 2026 12:41:44 +0100
Message-ID: <20261209114157.419428-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209114157.419428-1-rolandschober1968@gmail.com>
References: <20261209114157.419428-1-rolandschober1968@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add Periodic Advertising Parameters makes an advertising instance
periodic and, with subevents, Periodic Advertising with Responses.
It is allowed while the instance waits for Add Extended Advertising
Data, and such an instance is not advertised. The train starts when
Add Extended Advertising Data enables the instance. An instance with
a timeout cannot be made periodic: the controller would go on with
the train when the timeout ends. Add Periodic Advertising Data sets
the data of a periodic advertising train. Set Periodic Advertising
Subevent Data and the events Periodic Advertising Subevent Data
Request and Periodic Advertising Response Report carry the data of
the subevents and the responses to them. The two events are not sent
while the controller is suspended.

Set Advertising fails with Busy while a periodic instance uses the
only advertising set of the controller. A periodic instance is
removed when the controller is reset, and a Broadcast Isochronous
Group cannot use it. Remove Advertising fails with Busy for an
instance which such a group uses: the controller refuses it.

Assisted-by: Claude:claude-fable-5-2
---
 doc/mgmt-protocol.rst | 283 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 283 insertions(+)

diff --git a/doc/mgmt-protocol.rst b/doc/mgmt-protocol.rst
index c4e1421e3..dedc79336 100644
--- a/doc/mgmt-protocol.rst
+++ b/doc/mgmt-protocol.rst
@@ -2909,6 +2909,12 @@ Removing an instance while it is being advertised will immediately cancel the
 instance, even when it has been advertised less then its configured Timeout or
 Duration.
 
+An instance which a Broadcast Isochronous Group uses carries the periodic
+advertising of the group and is removed when the group is terminated. The
+controller does not remove its advertising set before that: the command fails
+with Busy for such an instance, and with an Instance parameter of zero as long
+as there is one.
+
 This command can be used when the controller is not powered and all settings
 will be programmed once powered.
 
@@ -2917,6 +2923,7 @@ event on failure.
 
 Possible errors:
 
+:Busy:
 :Invalid Parameters:
 :Invalid Index:
 
@@ -3976,6 +3983,13 @@ larger than zero and connectable flag is not set and the global advertising is
 off, then scannable advertising is used. This small difference is supported to
 provide less air traffic for devices implementing broadcaster role.
 
+For an instance made periodic with Add Periodic Advertising Parameters this
+call also enables its periodic advertising, once the instance is enabled. Such
+an instance takes no scan response: with a Scan_Rsp_Len larger than zero an
+"Invalid Parameters" status will be returned. If Global Advertising uses its
+advertising set, a "Busy" status will be returned. A periodic instance is kept
+when this call is refused.
+
 If the Instance provided does not match a known instance, or if the provided
 advertising data or scan response are in an unrecognized format, an
 "Invalid Parameters" status will be returned.
@@ -4278,6 +4292,210 @@ Possible errors:
 :Invalid Index:
 :Not Supported:
 
+Add Periodic Advertising Parameters
+```````````````````````````````````
+
+:Command Code:		0x005D
+:Controller Index:	<controller id>
+:Command Parameters:	Instance (1 Octet)
+:...:			Min_Interval (2 Octets)
+:...:			Max_Interval (2 Octets)
+:...:			Num_Subevents (1 Octet)
+:...:			Subevent_Interval (1 Octet)
+:...:			Response_Slot_Delay (1 Octet)
+:...:			Response_Slot_Spacing (1 Octet)
+:...:			Num_Response_Slots (1 Octet)
+:Return Parameters:	Instance (1 Octet)
+
+This command is used to make an advertising instance a periodic advertising
+instance. The instance has to exist: the command is sent between Add Extended
+Advertising Parameters, which creates the instance, and Add Extended
+Advertising Data, which enables it and starts its periodic advertising:
+
+.. csv-table::
+	:header: "Step", "Command"
+	:widths: auto
+
+	1, Add Extended Advertising Parameters
+	2, Add Periodic Advertising Parameters
+	3, Add Periodic Advertising Data (optional)
+	4, Add Extended Advertising Data
+
+The instance must use one of the secondary channel flags (Secondary Channel
+with LE 1M, LE 2M or LE Coded) and must be neither connectable nor scannable:
+without the flags which add a scan response, and Add Extended Advertising
+Data has to be sent without scan response data.
+
+The command may be sent again as long as Add Extended Advertising Data has
+not been sent. It fails with Busy once the instance has been advertised, also
+while its advertising is paused, while its periodic advertising is enabled,
+and while Global Advertising uses the advertising set of the instance (see Set
+Advertising command): to change the parameters of a running train the instance
+has to be removed and added again. It also fails with Busy for an instance
+which a broadcast (BIG) made periodic, and while an earlier Add Periodic
+Advertising Parameters for the instance has not completed. A broadcast in turn
+cannot use an instance which this command made periodic.
+
+Until Add Extended Advertising Data has been sent the instance is not
+advertised, also not when Set Advertising is switched off or advertising is
+resumed after a pause.
+
+The command may be longer than the parameters above, so that parameters can
+be added to it later. Octets after the known parameters have to be 0: any
+other value fails with Invalid Parameters.
+
+The Min_Interval and Max_Interval parameters specify the range of the periodic
+advertising interval in units of 1.25 ms (range: 0x0006 to 0xFFFF).
+
+A Num_Subevents of 0 makes the instance plain periodic advertising, and the
+remaining parameters have to be 0. Any other value (range: 0x01 to 0x80) makes
+it Periodic Advertising with Responses, which requires the controller to
+support the Periodic Advertising with Responses - Advertiser feature. The
+remaining parameters are then those of the HCI command LE Set Periodic
+Advertising Parameters [v2]:
+
+.. csv-table::
+	:header: "Parameter", "Unit", "Description"
+	:widths: auto
+
+	Subevent_Interval, 1.25 ms, Time between the subevents of one periodic advertising event
+	Response_Slot_Delay, 1.25 ms, Time from the start of a subevent to its first response slot
+	Response_Slot_Spacing, 0.125 ms, Time between the starts of two response slots
+	Num_Response_Slots, , Number of response slots of a subevent
+
+Values which cannot be right are refused with Invalid Parameters before
+anything is sent to the controller: a Subevent_Interval below 0x06 for more
+than one subevent, subevents which do not fit into Min_Interval, response
+slots without a Response_Slot_Delay and response slots which do not fit into
+a subevent. The controller may refuse more. The data of the subevents is
+requested with the Periodic Advertising Subevent Data Request event.
+
+An instance stays periodic until it is removed. Add Advertising and Add
+Extended Advertising Parameters for a periodic instance fail with Busy: it
+has to be removed first. This also holds when they were sent before the
+command which made the instance periodic has completed.
+
+If the controller supports a single advertising set, the instance shares it
+with the advertising of the Set Advertising command, which cannot take it
+from a periodic instance: Set Advertising fails with Busy until the instance
+is removed.
+
+An instance with a timeout cannot be made periodic: the command fails with
+Invalid Parameters. When a timeout ends, the controller stops only the
+advertising of the set and goes on with the periodic advertising.
+
+Remove Advertising stops the periodic advertising and removes the instance.
+The controller loses its periodic advertising when it is reset or closed
+without being powered off: the instance is removed then, and an Advertising
+Removed event is sent.
+
+This command can only be used when the controller is powered.
+
+This command generates a Command Complete event on success or a Command Status
+event on failure.
+
+Possible errors:
+
+:Failed:
+:Busy:
+:Rejected:
+:Not Supported:
+:Invalid Parameters:
+:Invalid Index:
+
+Add Periodic Advertising Data
+`````````````````````````````
+
+:Command Code:		0x005E
+:Controller Index:	<controller id>
+:Command Parameters:	Instance (1 Octet)
+:...:			Data_Length (1 Octet)
+:...:			Data (0-252 Octets)
+:Return Parameters:	Instance (1 Octet)
+
+This command is used to set the data of the periodic advertising train of an
+instance which was made periodic with Add Periodic Advertising Parameters. It
+may be sent again to change the data while the train is running.
+
+The Data parameter holds advertising data structures, each with its length
+and type. The kernel does not add anything to it. A structure which does not
+end within the data fails with Invalid Parameters.
+
+An instance with Periodic Advertising with Responses has no such data: the
+data of its subevents is set with Set Periodic Advertising Subevent Data.
+
+The command fails with Busy while Global Advertising uses the advertising set
+of the instance (see Set Advertising command).
+
+This command can only be used when the controller is powered.
+
+This command generates a Command Complete event on success or a Command Status
+event on failure.
+
+Possible errors:
+
+:Failed:
+:Busy:
+:Rejected:
+:Not Supported:
+:Invalid Parameters:
+:Invalid Index:
+
+Set Periodic Advertising Subevent Data
+``````````````````````````````````````
+
+:Command Code:		0x005F
+:Controller Index:	<controller id>
+:Command Parameters:	Instance (1 Octet)
+:...:			Num_Subevents (1 Octet)
+:...:			Subevent[] (1 Octet)
+:...:			Response_Slot_Start[] (1 Octet)
+:...:			Response_Slot_Count[] (1 Octet)
+:...:			Data_Length[] (1 Octet)
+:...:			Data[] (variable)
+:...:			...[]
+:Return Parameters:	Instance (1 Octet)
+
+This command is used to set the data of subevents of an instance with
+Periodic Advertising with Responses. It is the answer to the Periodic
+Advertising Subevent Data Request event and may hold the data of any number of
+the requested subevents.
+
+The Response_Slot_Start and Response_Slot_Count parameters specify the
+response slots of the subevent the controller listens to. A count of 0 means
+that no response is expected.
+
+All entries of one command are sent to the controller in a single HCI command,
+which takes the data of up to 15 subevents: the entries, each with its four
+octets of header, are limited to 253 octets in total.
+
+The command fails with Invalid Parameters, and nothing is sent to the
+controller, if it does not hold 1 to 15 entries of that size, if a Subevent
+is not one of the instance or is named twice, or if Response_Slot_Start plus
+Response_Slot_Count is more than the number of response slots of the
+instance.
+
+The controller accepts the data of a subevent only for a limited time before
+the subevent. Data which arrives too late fails the command, and nothing is
+transmitted in that subevent. The command waits for the commands which were
+sent to the controller before it, so it can be late if one of them takes
+long, such as one which creates a connection. Data for a subevent which was
+not requested, or which has its data already, fails the command with Busy.
+
+This command can only be used when the controller is powered.
+
+This command generates a Command Complete event on success or a Command Status
+event on failure.
+
+Possible errors:
+
+:Failed:
+:Busy:
+:Rejected:
+:Not Supported:
+:Invalid Parameters:
+:Invalid Index:
+
 Events
 ------
 
@@ -5599,3 +5817,68 @@ Possible values for the Encryption type:
 	0x02, AES-CCM encryption
 
 This event will be sent to all management sockets.
+
+Periodic Advertising Subevent Data Request
+``````````````````````````````````````````
+
+:Event Code:		0x0035
+:Controller Index:	<controller id>
+:Event Parameters:	Instance (1 Octet)
+:...:			Subevent_Start (1 Octet)
+:...:			Subevent_Data_Count (1 Octet)
+
+This event indicates that the controller is ready to accept the data of
+Subevent_Data_Count subevents of an instance with Periodic Advertising with
+Responses, starting with the subevent Subevent_Start and wrapping to subevent
+0 after the last one. The data is set with the Set
+Periodic Advertising Subevent Data command.
+
+While the controller is suspended for host suspend, neither this event nor
+the Periodic Advertising Response Report event is sent. The train is not
+stopped: its subevents carry no data until the host has resumed.
+
+This event will be sent to all management sockets.
+
+Periodic Advertising Response Report
+````````````````````````````````````
+
+:Event Code:		0x0036
+:Controller Index:	<controller id>
+:Event Parameters:	Instance (1 Octet)
+:...:			Subevent (1 Octet)
+:...:			TX_Status (1 Octet)
+:...:			Num_Responses (1 Octet)
+:...:			TX_Power[] (1 Octet)
+:...:			RSSI[] (1 Octet)
+:...:			CTE_Type[] (1 Octet)
+:...:			Response_Slot[] (1 Octet)
+:...:			Data_Status[] (1 Octet)
+:...:			Data_Length[] (1 Octet)
+:...:			Data[] (variable)
+:...:			...[]
+
+This event reports the responses received in the response slots of a subevent
+of an instance with Periodic Advertising with Responses.
+
+Possible values for the TX_Status parameter:
+
+.. csv-table::
+	:header: "Value", "Description"
+	:widths: auto
+
+	0x00, The subevent was transmitted
+	0x01, The subevent was not transmitted
+
+The parameters of a response are those of the HCI event LE Periodic
+Advertising Response Report. TX_Power and RSSI are in dBm, with 0x7F for a
+value which is not available. Possible values for the Data_Status parameter:
+
+.. csv-table::
+	:header: "Value", "Description"
+	:widths: auto
+
+	0x00, Data complete
+	0x01, "Data incomplete, more data to come"
+	0xFF, Failed to receive the response
+
+This event will be sent to all management sockets.
-- 
2.47.3

