Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807103;
	b=exQUbojrcNfVLJn19oOf0ss8z+Kurz+3bv1HosG9cd+BfgWFaP2iY3y94UDM3JOBpX4x
	 rcuk9zt+BC3yHtqbZmNWtkx+JlC7lP+NT/IMkUnUvnldojOpRm5bMtN806dvNhZYebmS5
	 nLPKKM7ehIsWap9odMJzGHjMOwiqmVYLUUa7M0A21k5h+uuxkTSInhp3jIKvU1AJB7MzT
	 2FjIlSnvq/T29S4/PEuhWRxLQwYYvRYaQ+++YsV7z5p8R/1FZwRmcHB1FLNxRVngGFFj/
	 X1CBrJ0ID/Sa9d6xe+ms+2gApNcZoqQme+AVitA6s1bj7aSHOB/ZAIK9llLeHBgzKzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3IOR+os24RHD2FoBc5dkYJm/ueP39bZTm2PwG3NAecw=;
	b=fO7Wq5Jw4ikKoxzwoEhh1PhNesRQH0FcGS+VEtxbgn1p/V1ajlhXohAPeKdaNlzbTBTh
	 4BR4EhboAYBuboelDps2HUbiFfWM8uriOa2K5DZlldb6PJ2jR2RpgXgf+ESwsJvBhimar
	 2JVmBxinYj/TL2iwK6pjhP0htuRQZ3h4A77f6JLkodu9X7emKvUJ+uVAjLGlXXPELF7PR
	 vIAQbosgDmHmKlTQ7UWL1t1+JA77Dhk2vSc+rPbi5qrj+g+7IF5w0rx1ZdCUvE9LJXmDf
	 o8Jo8Fy2X0aHvp9Q5hSG8fOix52WqZH9l2PVhN/5KU0qZnvEEbwwhnkcxZ1uicNbI4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZ4IjYP8;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17EB8606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17EB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZ4IjYP8
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a41f145599so25078f8f.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807101; x=1797411901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IOR+os24RHD2FoBc5dkYJm/ueP39bZTm2PwG3NAecw=;
        b=gZ4IjYP8gzKRtfFYJ41rBKbujXRuZVH7eDFk8SW38Xq8/T8AUZALGnIDqlUfDT+S+B
         kh0xpSm6f0vX3peZM/MljVz4X8hDR9TnGVM7J2UHj7dv5yOGQ+csFmwJTFHF+3SsPh+a
         AdbGjIK1zAe1jfvPO9Vnw9W4Lm8nRyzB5+F5U//7uJ8L/7mFFYTybEpwhWWRTYxP4GhX
         fF4upgjLfwbG/7LVTX3+AWP/pZ3EDzNfHukGD5QTH8RsIALL4iKvVc1nFjh75vwngv4L
         IjuayLNiWTnT+s6uTA/8B9qIsF1918SF3QSolCtWviAotv0n7JWgd1HxhsSg2M5PE9Ck
         EbPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807101; x=1797411901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3IOR+os24RHD2FoBc5dkYJm/ueP39bZTm2PwG3NAecw=;
        b=E/C/Wee73ZHwPAj6TumFMwnyz0y6x8J5D5CwCGmAv2iyILH9c06HWoieXW9ZFRRNH+
         HNhfGuNH0172ulUlHKI29EZ3wdG0h9lJp5cgHec2Ih8oLC8JcDprV9uDYEPE/+fFtswH
         OX/jXVEYGbWMZJDJZeSYdCSnVx990FFsntr+5Ha1h5nzAfvVAlIktSTwlQ/i4qYccIGL
         c9BRwBGKYi/FQr+ESDYNxL8IBMoQz0UY5HTHQc8lPCFtDhGgwNKUQW7M9eNguGUpA36u
         8ogUQNc302x+kD2sQY71uf1JJ3T/r1wZTGtEKw/SD1sZIibqUAvEiXEn5e5dLA5JfCp3
         2Pxw==
X-Gm-Message-State: AB4q+uEsi2RRMUigWKPxwjNeRpkWswZPmbhGYgXjDMQ9ZlNiD33ujjSp
	Im6BOcRTtqjpufkCE470/bYVnR+YZ5TyzG/zAAgrrt5xXVZTHCQIiLtezccdr74IF4s=
X-Gm-Gg: AZFdTZfM2kd3tw3BzoSmCmhj8XQNOEIxJD37a5FhQ2lielGlOeh/ieamUV0J1pwmSsz
	LqoR6oG+ShvhmlRSeRgSpVuGd66pH7tC3ZPyg3VTHavsYWM2oqLiDlDI2/YDbIy0C/6xk1zlgSZ
	2gSd1XObQDoVcysvlAhfF8y5aKi28f7fMsh0PAYLGcDVXhityi/hgNeh0sXpHCLZCM9ff+uUzaG
	kiT82DSgcRRS4ECugSbAvmBvk84L/TvTJjSpPjUYExDF9DJjYElluzn1E7s5stDIgoteUu90PWl
	gJZwnJR4XG/Y22BT3CSV0GFsBF+3eG4ApQ0DAGpYTVICpQgZTOW1dFQ4N0ZPrrTyqvYYCVonUxf
	8Zz1KgKZ+LJ69+wrqPm3z3P0wQzEq69Mep6hbudDnwBIGHHihEsc5r52X7PsqrUpNc/jrxPfEyx
	V8uf7QSPh2EhSvyTMXK8oSczT3kFVZviBvrfQ0vHHG0CltOxjjgQbUGjRk/6MFegjpfU+ZrvNFq
	FuNPW3Y+Z3MfoPzr0NY00RSvUyklyKkt1aODUBOd0V/Vf6Xg0rH4Uc6hPlP0VWnMY31KoYu1uNx
	SoNlxno4r80Tg+okZwllMujH+0scu/xJBVo=
X-Received: by 2002:a05:6000:2689:b0:4cd:6af4:aff9 with SMTP id ffacd0b85a97d-4e0f947b8efmr1317794f8f.6.1796807101218;
        Wed, 09 Dec 2026 01:05:01 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm4719519f8f.28.2026.12.09.01.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:05:00 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v6 01/14] doc/mgmt: Add PA and PAwR commands and events
Date: Wed,  9 Dec 2026 10:04:36 +0100
Message-ID: <20261209090449.175073-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209090449.175073-1-rolandschober1968@gmail.com>
References: <20261209090449.175073-1-rolandschober1968@gmail.com>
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
the train when the timeout ends. Add Periodic
Advertising Data sets the data of a periodic advertising train. Set
Periodic Advertising Subevent Data and the events Periodic
Advertising Subevent Data Request and Periodic Advertising Response
Report carry the data of the subevents and the responses to them.
The two events are not sent while the controller is suspended.

Set Advertising fails with Busy while a periodic instance uses the
only advertising set of the controller. Remove Advertising fails with
Busy for an instance which a Broadcast Isochronous Group uses.

Assisted-by: Claude:claude-fable-5-2
---
 doc/mgmt-protocol.rst | 277 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 277 insertions(+)

diff --git a/doc/mgmt-protocol.rst b/doc/mgmt-protocol.rst
index c4e1421e3..4166f7a53 100644
--- a/doc/mgmt-protocol.rst
+++ b/doc/mgmt-protocol.rst
@@ -2909,6 +2909,11 @@ Removing an instance while it is being advertised will immediately cancel the
 instance, even when it has been advertised less then its configured Timeout or
 Duration.
 
+An instance which a Broadcast Isochronous Group uses carries the periodic
+advertising of the group and is removed when the group is terminated. The
+command fails with Busy for such an instance, and with an Instance parameter
+of zero as long as there is one.
+
 This command can be used when the controller is not powered and all settings
 will be programmed once powered.
 
@@ -2917,6 +2922,7 @@ event on failure.
 
 Possible errors:
 
+:Busy:
 :Invalid Parameters:
 :Invalid Index:
 
@@ -3976,6 +3982,13 @@ larger than zero and connectable flag is not set and the global advertising is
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
@@ -4278,6 +4291,205 @@ Possible errors:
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
+An instance with a timeout cannot be made periodic: the command fails with
+Invalid Parameters. When a timeout ends, the controller stops only the
+advertising of the set and goes on with the periodic advertising.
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
 
@@ -5599,3 +5811,68 @@ Possible values for the Encryption type:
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

