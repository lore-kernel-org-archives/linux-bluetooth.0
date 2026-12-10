Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921432;
	b=Mrq7OowWRlf237w3R3o3drg8zlEvaLOv2e0MO244rvNLfEgfbJojfRv0JiUuywXhzg8F
	 t4aWyoW5532bVhdgaXQPtmSDPBXJy2P4/vx3CP8S9pu9AloIxbnRh4kKkO0DRO/lEvWax
	 pgbjc7j1k/ZCPcXCmOwnviVgVMlfhbrB79ycANXK2jejgr5JrBqGCIo48Q6iNkOh0Q4va
	 2cqCm6pBSrQDBcH/yiBui+uK8Q67W3CivfOwWImspndBGuGVVJtp/egzE9xKQb1+vCmQK
	 3rWVNfjDXBASFExhgoPzL+XeISIK8nggZw9SqFrZcJF6LBUdalrnnPWR/uJQZf8L/TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uLtWGrJbzkgqrh4gYGjA0fjo5h5UDoYSUnGTNlL7CrQ=;
	b=Rj22jjc/4rxIzbUaaBew28jlcoaenrDvmauXxjyfm6J9FarJIQsTKI0IavzaIdJHyCdc
	 PyrSIP5IOvsFnqPAMXDNTBJN+Mdw6JR0VdPXwXhSJ7SKE8APNqPGBHaHQkw4uUMo+5kBC
	 G62RUPrEfpn/Z30wgVSJuTWtUlw6p7OXJ2vJ3ZT2KafX/bqPzAkVprYtlMOsNUnzF2bNK
	 /o/2e/k6Zeb0ooWoMSUiIWBtAxHeDFJAAqLC5LWaLDf8bTIbC7ePKlDfXHLUxlxIqOYGO
	 rZRcch1RtrHxUn8yLr1V0ekW63mpUe5uK+7EdiKpPikI8jAvfSQDQUFNw19D5F/Fo5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VA6ye+vV;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC99606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC99606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VA6ye+vV
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7db23484485so40665137.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921431; x=1797526231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uLtWGrJbzkgqrh4gYGjA0fjo5h5UDoYSUnGTNlL7CrQ=;
        b=VA6ye+vVlUVn5uUKRSLYVBh7m58Ap1NrZgzbxNSF068UrqcM+VxJ1i32ulTY8gNi85
         N5Dvl/RWTpwtDeUcDW9+G5Ydgnn9g8NsEPYXiL3xUOtG5TGCqAS/b0s0Fj/ebyRppvxg
         6WIjjFu8UT64MsRGyNmvOf5E3gyKaKrNQleY4higyATweVN1hmn7VWbOskDTu7xJkD/F
         kB0XD1/L2EhYp8gwE3PlP77hKn6zmnxksUSHMhWH9/Tr972aHY5PEaPTT4ZJRXUbM1Rc
         fag9DfEyn0Pbg3gVrvigum81OmM9LvhxpjiSZdYonDux2A8LF6DIHI8CcQrFZwak/Faf
         H/KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921431; x=1797526231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uLtWGrJbzkgqrh4gYGjA0fjo5h5UDoYSUnGTNlL7CrQ=;
        b=lKz8TLwd7M6jNDVazs6xg+zOoeD5nxnwR9T3yAQtzVQu/txZe2Ck0lNcpPDrRKrcvl
         HE3B/QPiis3XpVLDHdKMbne6URTprYVFId5o2dEKGH/clc3fGeQMBdSIHL1jgyYMaCbB
         u9GmB37KKHuChYIp/1Dt9f/1vGGzeC6E9ChqT79dgZ7i2/b0h2SA4TVrVuKAKD0Izx0E
         P6VIqv3N51gXW+H+hbJ9LPcM8qpDBdNg8w9oyjMeJEvjGp7ajR/tFkytXCvXacP4mu/Y
         IDzBpfL4lyuo6yMhbbKlG1pDnnWElxhYYQ0XsFOcUu6GJUMaarA9PDSbkSbSnVgULt4D
         /wDg==
X-Gm-Message-State: AB4q+uHcub9JeAnEI3+dnHe6qie5kXvz26+Ac57CwlynO56SEgfc6bIj
	gKU+BlkDCZ1Ww1RcCtTF4/hxI2be3NRItYkBeRWdwiRWlsAKB5So2utyv73RSVJ8
X-Gm-Gg: AZFdTZeW1Ys5aaauFjUmeRGSLGNLCyezjnvhDDU0dJey98k/uaqitZ82tt7Vgtdb2Rv
	n0QMM/XFGhqgABCE+SHsLvlXoEopMZOK1jc92Lbht9K3wQ1UWgS8uP0bHZJc5jkocOGnVdwoaNi
	SuIvJBygTSKlkOtpIfrAti/zh7vwx8yS8TpfzL2MsNcBlAprFx5gFqH9HBGNkEDChvyrBa1Y3IU
	ntomCi00bFC+CVGSBZt16vzKM323mZH0b3V6g7vMj2BcrIukFNjXZhKy1e6bMGcCwwNGRGou9ni
	KO+P4xgvyH0EfdwcIOuptrjimFAOyhsRZwUKGodCj0Xsc6xK1/iYMrBm/ZX2EGTRuEzcB11di4P
	OIrhpfWtToNmAezohFV08sVPSwD44UrgCU6tq2RzrL9vuZn79d5o2q4XH5t59lSq630H+02B1hq
	6YnGQbCTX1ayMCSH3e2La1paJJB5F9rep3oTK8MoBFoEE1JUGBFpq7zIoLffvhpksQ8aKnmFYzo
	QSU7DGZEsOBMcDWveQlA3MVjCXFxhJDk0stxf2ZY6DKLeu9KcETUvPf1pYMYJ6M4xIts0ZqoHQi
	QXvSY7Dk6nCGKb1fCXQ8fA+QorrvSzKgfxdZQiOyZ9vJXWe4nlE7p1PGHrrySifbTQe2SJAaydE
	tIj4aeoKH2lYsfkwNhUdmLSLzW3mVNSuhsi4rNOo9RvEAmvVFPHTr6z0=
X-Received: by 2002:a05:6102:e08:b0:7db:1584:4987 with SMTP id ada2fe7eead31-7db48e68577mr3905431137.8.1796921430812;
        Thu, 10 Dec 2026 08:50:30 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.30
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:30 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 18/39] doc/functional-bap: Document SMONO and broadcast AC 13/14 test cases
Date: Thu, 10 Dec 2026 11:49:42 -0500
Message-ID: <20261210165003.3579200-19-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Describe the SMONO streams of audio configurations 8(i) and 8(ii) at
16 and 32 kHz, and broadcasts of audio configurations 13 and 14 with
the 48_4_2 preset.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 185 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 171 insertions(+), 14 deletions(-)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index ca00b41ea290..7d3bef9532a1 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -475,25 +475,35 @@ Two hosts, with no connection between them:
 ``client/scripts/broadcast-source.bt`` on host0
 	Registers a Broadcast Source endpoint
 	(``00001852-0000-1000-8000-00805f9b34fb``) with LC3, configures it
-	with the 16_2_1 preset and acquires the transport, which starts
-	the broadcast. The stream is encrypted with the broadcast code
-	`bluetoothctl` uses by default.
+	with the 16_2_1 preset on a single BIS carrying Front Left and
+	Front Right, i.e. audio configuration 14, and acquires the
+	transport, which starts the broadcast. The stream is encrypted
+	with the broadcast code `bluetoothctl` uses by default.
 
 ``client/scripts/broadcast-source-pbp.bt`` on host0
 	As above, but adds the Public Broadcast Announcement service
 	(``0x1856``) to the extended advertising first, so the broadcast
 	is a Public Broadcast Profile one.
 
+``client/scripts/broadcast-source-ac14.bt`` on host0
+	As ``broadcast-source.bt``, with the 48_4_2 preset.
+
+``client/scripts/broadcast-source-ac13.bt`` on host0
+	Configures the 48_4_2 preset on two BIS of the same BIG, Front
+	Left on the first and Front Right on the second, i.e. audio
+	configuration 13, and acquires both transports.
+
 ``client/scripts/broadcast-sink.bt`` on host1
 	Registers a Broadcast Sink endpoint
-	(``00001851-0000-1000-8000-00805f9b34fb``) with LC3 and scans.
+	(``00001851-0000-1000-8000-00805f9b34fb``) with LC3 for Front Left
+	and Front Right, and scans.
 
-Both test cases run for each source, i.e. with the ``lc3`` parameter
-for a plain broadcast and with ``pbp`` for a Public Broadcast Profile
-one.
+The first two test cases run for each AC 14 source, i.e. with the
+``lc3`` parameter for a plain broadcast, with ``pbp`` for a Public
+Broadcast Profile one, and with ``ac14-48_4_2`` for the 48_4_2 preset.
 
-test_bap_broadcast_transport_created[lc3|pbp]
----------------------------------------------
+test_bap_broadcast_transport_created[lc3|pbp|ac14-48_4_2]
+---------------------------------------------------------
 
 :Setup: As above.
 
@@ -515,8 +525,8 @@ test_bap_broadcast_transport_created[lc3|pbp]
 :Notes: The sink does not need a Broadcast Assistant here: it scans,
 	finds the Broadcast Source and syncs by itself.
 
-test_bap_broadcast_transport_acquire[lc3|pbp]
----------------------------------------------
+test_bap_broadcast_transport_acquire[lc3|pbp|ac14-48_4_2]
+---------------------------------------------------------
 
 :Setup: As above, with the transport already created.
 
@@ -537,6 +547,47 @@ test_bap_broadcast_transport_acquire[lc3|pbp]
 	match the one the source encrypted the BIG with, otherwise the
 	sink cannot decrypt the stream.
 
+test_bap_broadcast_ac13_transport_acquire
+-----------------------------------------
+
+:Setup: As above, with ``client/scripts/broadcast-source-ac13.bt`` on
+	host0, e.g. a headband taking both channels of the broadcast.
+
+:Steps:
+	1. Source: ``transport.show <transport>`` for each BIS.
+	2. Sink: wait for a transport for each BIS, then
+	   ``transport.show <transport>`` for each of them.
+	3. Sink: ``transport.select <left> <right>``, then answer
+	   ``Enter bcode[value/no]:`` with the broadcast code.
+	4. Sink: ``transport.show <transport>`` for each of them.
+
+:Expected:
+	1. The QoS of the 48_4_2 broadcast preset: ``QoS.Interval`` 10000,
+	   ``QoS.SDU`` 120, ``QoS.Framing`` 0, ``QoS.PHY`` 0x02 (LE 2M),
+	   ``QoS.Latency`` 65, ``QoS.Retransmissions`` 4,
+	   ``QoS.PresentationDelay`` 40000 and ``QoS.Encryption`` 1.
+	2. A transport under ``bis1`` and one under ``bis2``, with
+	   ``Configuration.Location`` Front Left and Front Right, 48 kHz and
+	   a frame length of 120, and the same ``QoS.Interval``,
+	   ``QoS.SDU``, ``QoS.Framing``, ``QoS.PHY``,
+	   ``QoS.PresentationDelay`` and ``QoS.Encryption`` as the source.
+	3. ``Acquire successful: fd <fd> MTU 120:0`` for each transport,
+	   as the sink only receives SDUs of the size the source sends, and
+	   both move to ``State: active``.
+	4. The QoS is unchanged.
+
+:Notes: The maximum transport latency and the number of retransmissions
+	the source asked for are not advertised, so the sink cannot report
+	them and they are not checked on its side.
+
+	Fails with kernels which report the QoS the sink was set up with,
+	rather than the one of the BIGInfo and of the BIS once synchronized
+	to the BIG, or with a `bluetoothd` setting the QoS of the BIG sync
+	as transmit QoS.
+
+	Unlike the true wireless pair below, where each sink syncs to the
+	BIS of its own channel, a single sink syncs to both BIS of the BIG.
+
 TRUE WIRELESS BROADCAST
 =======================
 
@@ -685,9 +736,10 @@ colocated on host0, sharing its own broadcast with the Scan Delegator:
 ``client/scripts/broadcast-source.bt`` on host0
 	Registers a Broadcast Source endpoint
 	(``00001852-0000-1000-8000-00805f9b34fb``) with LC3, configures it
-	with the 16_2_1 preset and acquires the transport, which starts
-	the broadcast. The stream is encrypted with the broadcast code
-	`bluetoothctl` uses by default.
+	with the 16_2_1 preset on a single BIS carrying Front Left and
+	Front Right, i.e. audio configuration 14, and acquires the
+	transport, which starts the broadcast. The stream is encrypted
+	with the broadcast code `bluetoothctl` uses by default.
 
 ``client/scripts/broadcast-delegator.bt`` on host1
 	Registers a Broadcast Sink endpoint
@@ -883,6 +935,111 @@ test_bap_unicast_set_disconnect
 	without the rest of the set being affected, as when one earbud is
 	put back in its case.
 
+SMONO
+=====
+
+Stereo music from the initiator and mono voice from the acceptor at the
+same time, e.g. a call with music playing, over audio configuration
+8(i), a single acceptor, or 8(ii), the two members of a coordinated set:
+
+.. code-block::
+
+	AC 8(i):
+
+	+------------------------+                 +------------------------+
+	| host0                  |      LE ACL     | host1                  |
+	| initiator              | --------------> | acceptor               |
+	| bap-smono-initiator.bt |  CIS 0, F.Left  | bap-smono-8i.bt        |
+	| PAC Source, F.L + F.R  | ==============> | PAC Sink, F.L + F.R    |
+	| PAC Sink, F.Left       | <============== | PAC Source, F.Left     |
+	|                        |  CIS 1, F.Right |                        |
+	|                        | ==============> |                        |
+	+------------------------+                 +------------------------+
+
+	AC 8(ii):
+
+	+------------------------+                 +------------------------+
+	| host0                  |      LE ACL     | host1, left member     |
+	| initiator              | --------------> | bap-smono-8ii-left.bt  |
+	| bap-smono-initiator.bt |  CIS 0, F.Left  | PAC Sink, F.Left       |
+	|                        | ==============> | PAC Source, F.Left     |
+	|                        | <============== |                        |
+	|                        |                 +------------------------+
+	|                        |      LE ACL     +------------------------+
+	|                        | --------------> | host2, right member    |
+	|                        |  CIS 1, F.Right | bap-smono-8ii-right.bt |
+	|                        | ==============> | PAC Sink, F.Right      |
+	+------------------------+                 +------------------------+
+
+	--> connection is initiated by      ==> audio flows towards
+
+``client/scripts/bap-smono-initiator.bt`` on host0
+	Registers a PAC Source endpoint for Front Left and Front Right
+	(``/local/endpoint/ep0``) and a PAC Sink endpoint for Front Left
+	(``/local/endpoint/ep1``), both with LC3.
+
+``client/scripts/bap-smono-8i.bt`` on host1
+	Registers a PAC Sink endpoint for Front Left and Front Right and a
+	PAC Source endpoint for Front Left, then advertises.
+
+``client/scripts/bap-smono-8ii-left.bt`` and ``bap-smono-8ii-right.bt``
+	Register a PAC Sink and a PAC Source endpoint for Front Left, or a
+	PAC Sink endpoint for Front Right, then advertise with the RSI of
+	the set, the members running `bluetoothd` as in `COORDINATED SET`_.
+
+Before pairing, the initiator selects the QoS preset of both its
+endpoints, which `bluetoothd` uses to configure the streams once the
+services are resolved:
+
+.. code-block::
+
+	[bluetoothctl]> endpoint.presets /local/endpoint/ep0 16_2_1
+	[bluetoothctl]> endpoint.presets /local/endpoint/ep1 16_2_1
+
+Each test case runs with the ``16khz`` parameter, using the 16_2_1
+preset, and with ``32khz``, using 32_2_1.
+
+test_bap_unicast_smono_8i[16khz|32khz]
+--------------------------------------
+
+:Setup: AC 8(i), as above.
+
+:Steps:
+	1. Initiator: select the preset of both endpoints.
+	2. Pair over LE: ``scan on``, then ``pair <acceptor bdaddr>``.
+	3. Acceptor: ``transport.show <transport>`` for each transport.
+	4. Initiator: ``transport.acquire`` for all its transports.
+
+:Expected:
+	1. Three transports are created on each host: two of the PAC Sink
+	   of the acceptor and one of its PAC Source.
+	2. On the acceptor, the PAC Sink transports are for Front Left and
+	   Front Right on different CIS, and the PAC Source one for Front
+	   Left on the CIS of the Front Left PAC Sink transport.
+	   ``QoS.SDU`` is 40 with 16_2_1, and 80 with 32_2_1.
+	3. ``Acquire successful: fd <fd> MTU <read>:<write>`` for each CIS,
+	   and all the transports move to ``State: active``.
+
+:Notes: The transports sharing a CIS are linked, so acquiring one of
+	them acquires the other: `bluetoothctl` reports ``acquire already
+	in progress`` for it, and a single acquisition is reported for
+	that CIS.
+
+test_bap_unicast_smono_8ii[16khz|32khz]
+---------------------------------------
+
+:Setup: AC 8(ii), as above.
+
+:Steps:
+	1. Initiator: select the preset of both endpoints.
+	2. Pair the set as in `COORDINATED SET`_.
+	3. Each member: ``transport.show <transport>`` for each transport.
+	4. Initiator: ``transport.acquire`` for all its transports.
+
+:Expected: As for test_bap_unicast_smono_8i, except the left member has
+	the Front Left PAC Sink and PAC Source transports, on the same CIS,
+	and the right member the Front Right PAC Sink transport.
+
 TRUE WIRELESS BROADCAST ASSISTANT
 =================================
 
-- 
2.56.1

