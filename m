Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735677;
	b=y89vPu3yGQwGI6iq5MKS4L0TPSZFR/w5fb9D9Xg7aSEHo2VyMc2k+C+WRn17ZSEsdXI9
	 xQbxrouIdQ2T2WOynTaoztPsjLXaEGG8Xt8GoozPo2K7Asom76A/lpFTqmVvqjoQFIEW2
	 wZWGC0qpZmdBC18v+qhCAErePPJpVvaukI801feHdszDpIbU37EzqkaIe5b7YsjY54/V0
	 DFXRM2Q1X9ZePqnLdHt88vaUf1gi3aQgX4GPxk2vJ7eeXywa6cHXcbMTqUZDCDXtVkGGn
	 CwSPqrNS0V92uKiKw1sa5mjd+KLBWR+TlvCx/3jY8+wbXllOWxKWa6vxyAX1yqQsMOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uaefP9Xsu6kxroVy00T70p2E3jq8Vl7tTXoXudfsWSk=;
	b=0RXfMOC3wit+QltVGDnW3C6hvqNyqxCqF7A9mM7l9mEMSyu0GC+iezzUYzRkP6zM02A+
	 RdoblnYmVElVdSmrEzzrJytxqefWXn0OKxyJrBiTyVgWXRq0j57k9kvuMs1giA5g37ivo
	 4dbHQ8foql4aZKZQGL9Zj0c/XXKbzxWEj7yrRQvBJSmTWJjTddFVb/3gN69mWN0MQyj2j
	 sm0Tpzspjgeg3mynt0PKYb4za2V9i1PcbDYrMQSrFfYlNZL7ao/NSllI7QhYDZXVV3Q30
	 Lx7YJmvTB6DYJFN/IKzhu/WG3kefhh+BhHgwd+gwqD/kMvRFrceX7Uhw4m6SEClrtdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vn7bWgj5;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB48E606A338
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB48E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vn7bWgj5
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so2038125e9.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735675; x=1797340475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uaefP9Xsu6kxroVy00T70p2E3jq8Vl7tTXoXudfsWSk=;
        b=Vn7bWgj5NqQA5YvOGkXTWxWpJb5+OU/xRKjU4uzQx2RqMaU4Z0YthLTJmG7Gns/Eal
         pLjkf6ecikI3OQS4dqeH7DRfRkEs94Mt6ylymeVA5isBGkAU4zakDIPofPKtLIMNGpNA
         P/TScS68xrdbDXNLtIa/d6kXwIChpBq/rmfa2g8JlquJOOBsarjDGlIKNyvB44sAoQg/
         +AmmReWml86vuasIoIlr4+2dTa7g5mnR4NTrjmNwwM557b+/3Y55IiYlr2vCPFOpDcgG
         5B22iYLb/cU5EKdGYkQxv/tcD+CBoSnQc45OkiaFiCptmRlF/WW7TxhsthRBRZ6M9dwK
         hvlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735675; x=1797340475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uaefP9Xsu6kxroVy00T70p2E3jq8Vl7tTXoXudfsWSk=;
        b=CikOyjtGxXIp8QJoJzRNuDHg1wAgUuvO1CJReqZEwJ3p7pU/Iv0RO1VyXOBtP1kwh4
         SmsImrvGxfYxYcFvMOKvX3Ds+diTdwfipBWoGmDpoatO4mgncvKCZlj0ajIkwTV0F+oN
         1gd/CzOzN6BqA4xQ5jGYDgcMNajSVB6UVJD+wQ8Ws+SJka6ZEFXNezZXnpqgr3jgAnvt
         oYdgidQhmr3G1g4W9YgNR/q0QN36Uv5uM5QEhdQCqUW0p7M9x1V8LjkQSYTU/DHSSthB
         BwJfbPEoewIQ/Eh03jo2p/MosjxDMkETrUBUGaLRLGWky3IKCz0/5COTiMolOR1s40LN
         jbPg==
X-Gm-Message-State: APuU4Z/e3gemI4Jn4mCQmEcDfE1e1sXe++GKBMaW4eP8vSrrKok/Ujo5
	rug/r2IdaawJe6+z4qNXXC3/CvUbxCnL3U8SP7zYSJKFQNmSxMIZ8ErydLYIWYYB
X-Gm-Gg: AZFdTZdF0JknLhPO38LFwzwubU3uyasNaYwxqZ695c8c/cqup7cjla+y7ZQ7gv2EpdE
	751KXRZdh3MH4HjcM4JVvS+Dzx+UvFCfIWFN/WkPkqdaSWqCW19Lgei1O9RBZZAbtGSU9vwVu6P
	PK569qKuPhPEEAWNu0DeLDo0r6Xm3JVd39hERCk5O3BfsLuTHizWkgYHRjnvUFpAzqovE4tvOiz
	ZQEgs9A+BwLPw0qYU8OxLJLE/e6LG4DJwtNzMl6qXqp0BjGz0D7xY1SHyQ3ERGwBlHFVWa0ykCB
	YQUxvr1UBUbx8tl2rgWjjq1UJumOXP1MYC8sgE/kOsV0bEwcsx3kGGqsV21PANcaRhzgYwC/Osq
	K7A+ecoekBhaJhUMXH883g4HtMEvotgy7ZY2Hd0mK6G1Itf1vYKBUVEN03AkBI9hQ1T278CAjgI
	4pAxCSg84ErhKPoZQHLYQu9fkfH5kO5Nc1QTB6QKGQ9+Wlj9RNWVBaHFVBeAYzrEX7py0VCd919
	/AQjr8IHJtVPLlejrTxwKgFkDbopOvnoAeS1f0nXGu0eElUpU5sun4rXu/L/R2CPE9ssSIzJTdN
	rVlGqCe9bSvi/L4jrf7jZalVyEy/yDLbRjGOvdGz3c7P1u6Wkw==
X-Received: by 2002:a05:600c:e547:10b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bc0a43112amr19422515e9.1.1796735675161;
        Tue, 08 Dec 2026 05:14:35 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm89663575e9.2.2026.12.08.05.14.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:14:34 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v5 01/13] doc/mgmt: Add PA and PAwR commands and events
Date: Tue,  8 Dec 2026 14:14:09 +0100
Message-ID: <20261208131421.363040-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208131421.363040-1-rolandschober1968@gmail.com>
References: <20261208131421.363040-1-rolandschober1968@gmail.com>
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
Add Extended Advertising Data enables the instance, and it goes on
when the advertising of the instance times out. Add Periodic
Advertising Data sets the data of a periodic advertising train. Set
Periodic Advertising Subevent Data and the events Periodic
Advertising Subevent Data Request and Periodic Advertising Response
Report carry the data of the subevents and the responses to them.
The two events are not sent while the controller is suspended.

Set Advertising fails with Busy while a periodic instance uses the
only advertising set of the controller.

Assisted-by: Claude:claude-fable-5-2
---
 doc/mgmt-protocol.rst | 272 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 272 insertions(+)

diff --git a/doc/mgmt-protocol.rst b/doc/mgmt-protocol.rst
index c4e1421e3..ac09fb0e0 100644
--- a/doc/mgmt-protocol.rst
+++ b/doc/mgmt-protocol.rst
@@ -3976,6 +3976,13 @@ larger than zero and connectable flag is not set and the global advertising is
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
@@ -4278,6 +4285,206 @@ Possible errors:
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
+which a broadcast (BIG) made periodic.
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
+If the instance has a timeout, only its advertising ends with it: the
+instance stays, no Advertising Removed event is sent, and its periodic
+advertising goes on. Add Extended Advertising Data starts its advertising
+again, for another timeout.
+
+Remove Advertising stops the periodic advertising and removes the instance.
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
 
@@ -5599,3 +5806,68 @@ Possible values for the Encryption type:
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

