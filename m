Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652829;
	b=oxVgjVeUxt5eiuXtY3fRhhPwPhXJ9CJKdQaZFuoCiyM9VJF5bsO/jVtZR8+oH3s43nw2
	 481xbHC5yxEJRDZcmfNDqt66XeFeWMEhWmimZxs1jJSSaFeSGHgGGM56xq8oGW6R0qvYP
	 4M9aqhkQ//VP31edivIhJxqVheDNPmXDSDvPzMcQ55cuiRt5Ea/dX7H+7sC1l4liuOmC5
	 WvBEHuLn7eUvjjqyGGeM8kdYk09JADmwlzRVruh4ruR4FoUVNgJY2w9lJ+CXXov+bza3U
	 x8hTWNsQ6/1DtzP+7M8OWeJElGrKnNhLHVYUbwJSIekLwMC6aVTzouAVT6KWCwPtlYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cv2iRE4baB2fr4wV+xZFw7wI7k6CGG4IzziWTy0JOag=;
	b=wG8fEgLHQWEctHJoMtCyMeHdXkzIiPkOuxntceG88XCvKQQ1XSHghUbDOMYdznCCyQ/o
	 Npa3NXxLGHB8+JIsq8UEJaDkd4oEvFrGg11KRnvzZd4VkOZIGFnMOXz0rLNftQJFeB4nx
	 9hodMeAFWQ0PDqJ47tiJI8f4rLu+1KZszJaosMdregmX5XyfSEIW2YlQTWQI1XohYDJuG
	 QnqVu3Q426Mxv7snJdaOWaQyx8G7pgTpMI2F4LPnNMsPR6isG1DMUnEYV6IfDCNbhZ727
	 A+pvU01gtOQTR1dMt530WHblZrrMT17xh+papkZFV2g2yDf4MJZUV0VE+xj1jntOzrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dD6yfMSm;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8228B606A321
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8228B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dD6yfMSm
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb8ecdcbb8so925135e9.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652828; x=1797257628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cv2iRE4baB2fr4wV+xZFw7wI7k6CGG4IzziWTy0JOag=;
        b=dD6yfMSmppZBsN/blKScD5jhcs+5Zew7PMTfutd6HV9GDgdZIBwIqUAPu4986UyFg6
         kMF996e2S3cI/O5LTksW8ixc91O8Vr+RUh3bHav28pB3vzXWLyEOnLtZp9yh5dtud2Ur
         8zdhw33QRUd2BTXeHo04CQSRfEhFHfMLtaI3cvgti84oDt4ciHRmNoDa6cjX+YdZF9Yo
         seuPZDGYeRDFPmbX4Mz3ugjThJQGXE2LBFvf/xiZ+VM4CEYcNUtbqryYx/VOP8OmGoMk
         jTXoSybQjY9ER3HSeOuS0m5tIpSDE58gfvy8Kv6YOgpnFKUMK9xb5qnP5DYJyKNhzFOc
         +sYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652828; x=1797257628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cv2iRE4baB2fr4wV+xZFw7wI7k6CGG4IzziWTy0JOag=;
        b=oDmFryB0EusQzbaoxeSzIilcDJkiHUDnNtOf/MTWE1ckAKB+U6yCnEC2nxOZtn75yr
         uZSZwdqahONwKgSx4EYCv1gl8qKPFPlAbgCy4M8pzK9vvvP+kzEKg9L+rhbhmw4klzGG
         O42TyqFMt5nMM+b/TB5A0E6jhb0XJTk+x7iJSgTyY0s96RCu0vbZSbRnHw+Zgb9haayn
         5WqE0MXdZJiA8X8RIBTKE4K8a59g2AJoTjg7Dnaqc9KGWWVvDrauF4gZ3Iu19IBO97Ui
         Zqz6f+bkdAEgvOUSXjqifbTEMoc5WFAS1xVeWysvsGEji1qY0ERw1EOtDNIBvuX97lRG
         emrQ==
X-Gm-Message-State: APuU4Z+7bmAuTA4iHJ4C+WRLwdasbFq7Rs3VtHs1Nls9W/g1HXv8ba+w
	uVZ5lxRu5U17a6WNSxeAnJUU2whisCgqjniaUxW1ClT/4p916o8Eqh7bk2c2ycIM
X-Gm-Gg: AZFdTZemL5RuCPFlARn5LTXz/2UZD60zuLCQ0OQ0TIO/CRnzhw5nrzi94fIAK6y24ep
	9UweXazGQozIMb7YOLXovkIljEBqE7shX0KVrMUZ5tf91v/uXLRgsLsUO7K8/5KJcSGzGmJa9fn
	vP6fQr0zQ0BW6sihyPNInZx185/NXxdJCwuqrp/yqXQVGG+JM1KdMcQwXyBGpJc6VQSqlO0uvYe
	h5u3Tzf64ideAX1VZgMjwb/V3ODWbQZoMDrsaPV5u0+MuRWy46QVOEgOv/Qub+GGOJxcjADhIVU
	ZK/YPjIpxf0c6E8YSMGCgV47iiILC/qNy9XmCsv87jPDWkSRhR+mph4knKpkyBRu+iVxtlOgiTW
	NhsxauPb60avGmdabDTgMdpWsgBnu32wnxp9N5KdkEbfcxMLEO5MKlY4nZIBINQubvKr0wu418q
	lv7DOq3F6htY4lSsYSZlRGWUF4ycZRYpd2TNRp5LKG20BeDouMCqVhkUoy8ZVLW/3xZfitnqFXK
	71FX/c3EA9uGN8hqIqr2oCchCNvx/9Gpqryj8a0LV3BkCLGZ2FGPa8rmP1zY1F3iOpBY9hEsNha
	5vNJHts+GUfJ1qce1DEoClDnFGgkmCdeRKM04SJUxmus6bW76w==
X-Received: by 2002:a05:600c:8a6:b0:4bb:e1df:7a9a with SMTP id 5b1f17b1804b1-4bbf109d60bmr103069485e9.1.1796652827808;
        Mon, 07 Dec 2026 06:13:47 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm299174495e9.2.2026.12.07.06.13.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:13:47 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v4 01/12] doc/mgmt: Add PA and PAwR commands and events
Date: Mon,  7 Dec 2026 15:13:20 +0100
Message-ID: <20261207141331.389383-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207141331.389383-1-rolandschober1968@gmail.com>
References: <20261207141331.389383-1-rolandschober1968@gmail.com>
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
The train starts when Add Extended Advertising Data enables the
instance, and it goes on when the advertising of the instance times
out. Add Periodic Advertising Data sets the data of a periodic
advertising train. Set Periodic Advertising Subevent Data and the
events Periodic Advertising Subevent Data Request and Periodic
Advertising Response Report carry the data of the subevents and the
responses to them.

Assisted-by: Claude:claude-fable-5-2
---
 doc/mgmt-protocol.rst | 256 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 256 insertions(+)

diff --git a/doc/mgmt-protocol.rst b/doc/mgmt-protocol.rst
index c4e1421e3..744bd5e45 100644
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
@@ -4278,6 +4285,194 @@ Possible errors:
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
+not been sent. It fails with Busy while the instance is advertising or its
+periodic advertising is enabled, and while Global Advertising uses the
+advertising set of the instance (see Set Advertising command): to change the
+parameters of a running train the instance has to be removed and added again.
+It also fails with Busy for an instance which a broadcast (BIG) made periodic.
+
+The command may be longer than the parameters above, so that parameters can
+be added to it later. Octets after the known parameters are ignored.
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
+has to be removed first.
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
 
@@ -5599,3 +5794,64 @@ Possible values for the Encryption type:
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

