Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849462;
	b=pFc8M94RlnjOzk25Fqr/XqQU12LUjrTBUgFaVb2Gzu8gvNK6q4LVvdzrbcxfDSU4l0Y+
	 9VzGYuvrYKN41VnA0DcLsCGd5qUwInx9lCsahhLP1S3Y1K/kTqbwDHnoazIKHdPw7wVh0
	 awWA0lQOnHOhZ0WzHZLIXOIOgFcGeHc8ip7D6q6IThFttQcBt2YattsoQhsIRbl5PFzBj
	 f7Ec2O+r8SkTAnDqrh8CvvHY7ynDup2zvttcd1qiQfiXFG8/oYDWCIjP2GA4OmMBBp/XG
	 cmf1vtmwTjKkM6mbdoi9CD6i3VJuI7fPMk9tZ14A+DhezxHkRpPwhxTyK6h7bYsUURQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uLtWGrJbzkgqrh4gYGjA0fjo5h5UDoYSUnGTNlL7CrQ=;
	b=wO9Bm4HDZLb3+Qev0PzsStzAL6d8bVZAvS6yk3PvlDtuXJ1Rdh9SECGG9bukJ2yV5DwF
	 6JpSLIM9AhyV+b+8Bt0S5d1rVvuYjZeN7e8teHm7zh9TKc71tRwlj8mZbvA0Vthbic0vs
	 BiK6yKwJhyuFBfLeHi65yZIMVgpOZD/vj3IT9jit4Lc2WGvDKQZg1p4piLGG1NsfoeE5r
	 S0fGfz/FxxTzOrBC+d+JyIrUBbFZcwDypkgf/kU4ZwokT+0qKJRhuxJdtBWtmZj7ACO0D
	 vukDMKDuRu3jh1V/9nqakTP4EL/0/gE8Z6kWkcJ+QU0PEisgPuewD2yjaagtJVB/+Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wv0Qrz9A;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B11606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38B11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wv0Qrz9A
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso472043137.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:51:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849461; x=1797454261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uLtWGrJbzkgqrh4gYGjA0fjo5h5UDoYSUnGTNlL7CrQ=;
        b=wv0Qrz9AclcGiaMFF5ZlI4UMgOChskizQGRZeBali/8XWr8sWfaMPy0J3D4mvRd8zN
         jblyerOc76V+ctTdKt9XkRbH+1U0DNIQDXCTS0k/SL2X/HHfbspFuIRZBPGclA0tGsHm
         lUkjskcCRmIz4vubrsmGjdlZ/X3Xg0vJZ97XDeoSvrQ94Skz3dM8iSk+uSP9KcyStF5M
         3haXb8xh21N5VjyxipQhFPG80rS0ndW6XeY2wTY5Mq/6D5YwL2JkJz42A3QbGgSgDTpj
         zNVEIrE2bcOB4CcOcLRvEfQz7gLcljowCqT4uzApsxqSiq4Rm3H7IHfUYIiZx7fsT5KI
         tlhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849461; x=1797454261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uLtWGrJbzkgqrh4gYGjA0fjo5h5UDoYSUnGTNlL7CrQ=;
        b=OAsaCl7ZpPONAz5rsK/PAQCjC9BwPvszVAA4Tgey3i0j/B5VyoLEiD6+oMdG+NQrXN
         6+sapOcko6fiLim4L7tDlFcqqDxQAsRHhBZ6ISIYhyFrRe85Py6kDRrNoYFOp8UWISBs
         PYOY9sdcHfL5Hkekvrj01RccOfmzcUfnoEEyN6hwU2mS+qdXDeisb69j0F2swCdIWNph
         7ItE8tjWWsynociI2dx3oHsQwKn2K4bBWS7a4SepIcekqIo5XxQddYZL8HFrI3DyX2Kc
         3VmIolM9zJ/YOovbsRnMBnuXaSMqAtyttaYzzF+CSWuv49DksbrkfKk5T2mnJIlPKx/G
         Y5gw==
X-Gm-Message-State: AB4q+uGGIwU5Bn9DITZH+Es7uxSb5G10uFu3VMdWSeITUg9aEJ/ctXLT
	zZ7RD2LVw2MTgO0Il27XgFpos9JQKv6TrxvRbU6MX5BFNLG7c3uiMy746Hy1rQ==
X-Gm-Gg: AZFdTZeIgscz38Q9jkOkUclGJq8TR52GEdy+AQRtdHY/DSfXI1cJMux4OkS4tEnHfX4
	5ZB3gjrZ5z208equNEwqDSzUBheWzZf4NBJUku1RiFtixjsADAfxLPPWY8lmsMaHhdceRUrinWZ
	0K2mS7tq/fi+9a3FeVBH4OPsMO1GIY/Czx96P2Xxjx6L6ELX7OFxC75LMipvGYJTUWKfWiDfbSB
	qTANmoY616sBFD7U/JAmnJX0Tb73Vs1VS21kOsMSmIW9Nope55TDzDk0N/ZQhgCruS7UOEPvz7K
	U309sS+UOABVu4l6AQBE2Ono7kReW7Xym2Lhtzy9zBXzuzotpAfICUVKxQuQrf/Mp7ibzu4HwS9
	UU7J4EZ6Wdv74CnWfyh9oH2lZiI3dn5jrl3tu2qZg6Q9EnFFnrWuiXDYo1vX9u7LQh62EuLU7pR
	yMbvviFq7Lj1TbSVHPQF2bdcYAnZBmX6LD6c5LbdC/TB+x4nEX++VMNblaK9nX2Z98TKzqqwE6F
	xVUPMxt13sOL1sQP0gEG/1TZgXh5siRKYXbiDiWUSxqsYp530i3v2BDoUc04mIqeRbhXjYF3qih
	VC7OWKVyDgXgwlgnfrcRQ5Q4vXPDBU6eb1KjOXgg+G1Ab6nVjGx1H2rOPoXEF5t+r9P5svePBrq
	/to0uGEphHj9AZqoJtPyCUm4Mc2+bisrmvvR4cliqIMpWhbB0vbygtYM=
X-Received: by 2002:a05:6102:6449:b0:7c3:9464:efaa with SMTP id ada2fe7eead31-7db48adb13fmr1943688137.2.1796849460963;
        Wed, 09 Dec 2026 12:51:00 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.50.59
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:51:00 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 13/17] doc/functional-bap: Document SMONO and broadcast AC 13/14 test cases
Date: Wed,  9 Dec 2026 15:50:33 -0500
Message-ID: <20261209205037.3312681-14-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205037.3312681-1-luiz.dentz@gmail.com>
References: <20261209205037.3312681-1-luiz.dentz@gmail.com>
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

