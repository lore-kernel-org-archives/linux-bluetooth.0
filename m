Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821008;
	b=hHuxyHigIj/Y2ByOWZa7XTDvzGa5xcL6wtDVqteSHamEvo9sxbby2f9CBhv4OcUu0YIQ
	 j+4J3gWG6rf9sAKibTodTviDp1tgSjUeonKd4FMq0VlupGvv2lw7O1PWPkt1BbGHFr0p0
	 7wvVUu7JPLtkF0Awyefi2WNUAJUa+P1C4PYV+ZVxlXhguWOQO4Uc8FQn0fwaJW/J7hqi6
	 GZJ24JjDV0LVAdHVdBYadZ5aHb2n6uDzTc96MBa4odmBEjo38y2cq0D/PXIqYZklGlYIA
	 u1+sCGrV9AxeCfhMLHsvy/nMg74Ur4RSn2Vgw0pqdhnCadQXXD9MLzyizgvH5ENsqkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tzvWQH/YcOCIf0JuqCzQhu2KookYTQreuYpn9XXvbBc=;
	b=D5GiTQlz04WZQrWymIIWLhyBtYzR4coWsJmj69v+ksGxpC7TvqcLSmTiaHZ2aDrYD4lH
	 o/lyYNms1DKBQglU0pXdgW2J2mHuquwGeML4LR9nS6j4jZW1KsGLNvQXjPRNAXCU+F0tU
	 Py4vnWoDAFDxHjn1rnuPwU5wn3nhGNfYhWcIV2JRdKfAJ5oadq7hZ3cS30v1iq2Eq/hji
	 MhZf8TPhBm0EjGZRHOKMcvknA62Z4cQ/oNqXy9B0YE9Lu8zUtcO1a97sj2qLYBOsCcu1w
	 g7HKS8FG9aM22x5XoqPhBQX2HN8zHG5+xn8pYojKQovpdhs6lI7gJn4A19GKbVbtvoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEljJovd;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60D1606A336
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60D1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEljJovd
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48df3912dd2so118418f8f.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821006; x=1797425806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tzvWQH/YcOCIf0JuqCzQhu2KookYTQreuYpn9XXvbBc=;
        b=uEljJovdKClq1sVRTLAjP2B4pPJaFtwGi54HmT3D+q/oq52JL+BVKmkgV5kx9nanYi
         6ANP6lTn59WMfA0dJxwBHZ2+BitPhE88+oy5cDFjnhnobkn9jZJVpumVhCkIQRLXVpv4
         TeehzisFI2bAA0g3oDmjV52ZhiapYGLaah12kqQuVVAFH1G10NWpoREMHWpMcjeGUFqb
         kiSRE2hdaxXfnR/rJXgfHWDHX+kd6l9OHcvRIMP6SH+90QowZaaMoXEIRllRsZv5BKoH
         dhE8EUplNouL6sb3DlP6r3DC25m7pCorv8sZPCume4BQFvyIl/zfCGG0/TkvKW8O7WDW
         W0cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821006; x=1797425806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tzvWQH/YcOCIf0JuqCzQhu2KookYTQreuYpn9XXvbBc=;
        b=Bq3qmG6bsa/3kKD6wyt2D3tTbHbt6z/MIo1sXKJtu1TTLReURrfQZNHJjYwAWwyYXL
         XZGtI6rOyXxKDvWb1H0c7FoGc6WSWa5DqISOwbRJYbcjOaTlzeR0uWpU1UMorIvzKMlZ
         cnDm8GVzasveOibM6bHnRQuXrLA/GPNDI+4/6EDzDbUa3YskVokHtmxIhEJSPGpPRvge
         odgui0Bffs3Po2VlDLRFjhMzp+Aq9yFL1BAHUEv5uXtBBTPfGCa/dOtnmAK6Hvhsiyn8
         jPAbzP2dofRlSLMBLzt6p2v7NTutqvFigLBoTt20ETv547+xxV1udlfa7qERvDZQ/QBG
         GZ+Q==
X-Gm-Message-State: AB4q+uER/Gx//QD0zkkYLZP1Oe6ubUAsfMKYoq38QG/HJHhtxjqA3RVL
	w/Mf39xC0aOxGrGjjj/9TMXCNTeNzl0T7qeEBs4SzKp90HtUNaoU8ZxvyPNa/0FUmA2COg==
X-Gm-Gg: AZFdTZc1zEQfuwS+KTBus7xojRG+RS+Fl7jRbUF4YdYOEtNDj5hoo90APVROdxSLTda
	LhrOGbrp+OnFpdv1+fmIeJZuCs68EL/HZInvscAIXk7I+shrWtL00tX2rLl5Um7WaLzWaHPEwCd
	LnfnUWPFhi+aNHY3rdzTHTPnJVwr6DnC7gkyryqfXPzHeAWm30pVbwQ25KwsSadmJHlugJsbLuX
	9sgoVD57tWWSkQ24yrgVc9RyC30m6nGcFYUCKJSDRAynfBTuvjAfWoDr1DPg08py8O5vyo3gn5W
	fhm6bgRNcb2lZSffzWBzzTJx08qNql2Nm/gYPSPgn4AaY/OC6L0MuGxR31bnuk+3Vlz9Sfss+aS
	+g1+5xnDHHtlx+ny3teRe3mPPqGa5T78miiafcx6ZoZTQC7IxXnGVyv7FNh2KRpdqgSiN1M+RCH
	2hakjf8OnSjXdt4KWX3lOgVYBpToZdZ1Q+AN5Xd0gUTRB+fAIxsf47DmQFdlE/AU5tSKSABL25X
	4yDBsm1tdf4oGbaXenJB178CsVk7KFLF7yNMHYMwPPXXNLNXkOK1wG57MG58cpuRt7RNyL2NopU
	lNGjoQNoFui0OsOrnchTFa2kJwrlpY59xy+gqFtmBN9y1W8oB45jST4XE8c=
X-Received: by 2002:a05:6000:605:b0:48e:5d5e:c27b with SMTP id ffacd0b85a97d-4e04e0acb95mr5176396f8f.6.1796821005747;
        Wed, 09 Dec 2026 04:56:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6575952f8f.54.2026.12.09.04.56.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:45 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v8 01/14] doc/mgmt: Add PA and PAwR commands and events
Date: Wed,  9 Dec 2026 13:56:18 +0100
Message-ID: <20261209125631.602766-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209125631.602766-1-rolandschober1968@gmail.com>
References: <20261209125631.602766-1-rolandschober1968@gmail.com>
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

