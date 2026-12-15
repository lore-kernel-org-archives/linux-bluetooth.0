Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358543;
	b=MQAwHK6vljn8unPQIWfR81l4sw6X4UjtX4lJUKXgIhjXmiqRzYA8U9j79ykO6JxNLYan
	 QyHt7dsGLKO7J9Rw3RMONs9s5OoYcO0ghGcXpBiOkD1TxAK6ounDokSZdryK41BTThd0M
	 iIri4MNbWgXusuYQrqPfR99eyryxSQaLH0xJiao//Fvsaxqv6KDhUkcp1X1fbmU6HlTys
	 QPNG8GfD3tZoC+ukklIF/BwaTJAHaa74v+tmUKpiSdQnwUhZ7JBGq/7XX2GvRmlkNthCK
	 fQbhQwOnpYPLxCiW8BIB3yOgn1ubC4ORhiEDOkaMeabsgU7M8wMWjupCRLdeMXHUE8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+5ccyjGAzX8F/F/y+eN6ihcJl+4lt+dG5bgG5fN8TWw=;
	b=sj8UIHG86xh8mTHyLSRnW1aiayIv2T0Rq+8Gm9wR6opXb3aqYn3IhO/Bl5lyWPyKS+Hu
	 iM686OB8mDJVAdSp2Sjp43MY34e57E9w7Pc7zfILBoIiD1KgpwsdBdJdgP5vLuhqrjtEX
	 OQi4tZQXyc959ycx4WBxcmhY/EtZ6v/mf72Tmq4fgo0HuzoZsWgrskEkp0SiL7Z9DrnjL
	 b4LYa5PosJC0cCEaivENlkXJ28QJHc8ZE9GyNEnivUcs2KEyTzlTXXDnBhemISCff6Rrw
	 6flU0XYvG27kIWL0TlXaM475K+WDBgb0dk5XMg6t6W2fDQIOxoj1rfsbWcRkBCErnog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6q4Jwn6;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95ECB606A324
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95ECB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6q4Jwn6
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99e0db26c4bso297896241.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358541; x=1797963341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+5ccyjGAzX8F/F/y+eN6ihcJl+4lt+dG5bgG5fN8TWw=;
        b=s6q4Jwn6iEcGpuFMInt+pqhCDHMHrE0nyp6Zi5Gf0t8oX6412p1CcyT0KEpjSsDDBG
         3tRD4ZD/j4ukpLvrlrjFRngWfNNYjVfmGv2X7iaZ03s2vUEWddiU6H1pMITFdX8S6GbK
         ndOZrt1wNma+JETDQqhG+G0TVbHAYA7UkqfKgT2DAiPpUxg1JYF+Xu9fQltiHkEyAcTK
         i8kgBPt8SRVsO2QO5u9aCxEAfeOpaUsvMkn5aNKRSs7sKGIAJGox5pDlT5/H2Un6zg37
         GwFVmzI4v7pP0V+jufhVcBJgqgPKo2+F14mSxqCqPJpxdaacI0geD3blamErb8RS7DFJ
         rHRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358541; x=1797963341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+5ccyjGAzX8F/F/y+eN6ihcJl+4lt+dG5bgG5fN8TWw=;
        b=w6ab5L7CSnlNJo2wWiG4z9yw3GSkVDvbt9MqmglBXFOjhWiwp0/OZISaFwIoUV84+C
         8T545z54/j7YgZOBqe8z7E26Gqf4T8ApdJMy+Y6eBq2BJdyohfNcVFTM8GOj62WYEzdB
         8JlZseLZYSiT4Org/h0S0iRLyy7FiSG3trTxNE4+vjd8j3768SgRDV1ADv3ajhRab0Qb
         iE7Ngl1o4ncqCz6ZaHylash9cpf93KaITc38sh5IRCngC2h60obzy+61B7etuUT623yg
         5LrRMs5FglTSCqzCWbfgGEUIbkRkFAdGvLZ/kYTD6tObllCHJXXlmT9dLOvADjf+/d92
         MBIg==
X-Gm-Message-State: AB4q+uGC7T4T4NasmodyjWkvitO4jigb6ScYweg5enQ7My4wwyTTfyqx
	431t09BwTlpQf36Rqz9dwE4FIXFUaX+XukKGgB2xqGYJykKYqLyThvdN6/Lw7Q4jozA=
X-Gm-Gg: AZFdTZf5PnhvwmZ+7DUSvigUqXEgCzOPT7u28mAIFIS1K1qQxfI1VbTZabAJ4p8lS2K
	4+vck3r2rp1o/bq5V+tFPeYnOwjbto9r2HZcuWmw3ru365/3dcweqH4nru21OjjvQs9ua2IM0mD
	xHCVeWjw67WqlLK3lbx1JR1nzAnwbaU1mhzT+oOZFfE7JVSv4rrCRi2Nx/xzoexMXd1vhoYxHf9
	7ri56bB/X2QdNHtRjpR9Yrcf9V2Mc497pVz+sEdbvjImtywLSo7PH8TT81mf+V7VtUdHQ7zX+ao
	w4kvdd9B91V/2c31MaHiPzd4iqBXkIuKZ0tiJw3W2T1aP3P8LPHrJWbyB4X4w+P1fn5zv9YGp5j
	lY6x7GjnxzX3rTWhmsZ+XP7OCq7lv0Sgi3z/9bUoYZMnSjj8ToFrj1aDE9v4K8JtrYH+5EXaFUd
	ukqaRcBAh/POzs+o7mDwZglIpnTYHfli22/30Tehi0LwXYEObLC00gKYUAjbEfRzx1LLHHdacqK
	jKolJFvMDNZK2uKn0Di9hpyx7PSusu5zk4ShW2vIxXNyYWHNk5v22/dMlZlr7+IikqI3hIdbSfg
	NFvHFJuKdA808xzAtwB1SXylwUOo7uvlSD1ixAMSoqegmij3jqW32vYqvE7CRrtG9/njBFZ/Ka+
	pWkapeLjHRthNpJBL4zeEhpuN6kUu1pv4ONSARJtlg0gmOUuA1j/4Xja1NTO8dmnReMF19stxBw
	TsYQ==
X-Received: by 2002:ac5:c989:0:b0:5f0:4f22:b3d3 with SMTP id 71dfb90a1353d-5f1ab6b6a55mr238260e0c.18.1797358541423;
        Tue, 15 Dec 2026 10:15:41 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm738982e0c.17.2026.12.15.10.15.40
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:15:40 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 04/13] doc/functional-bap: Document voice presets and set tests
Date: Tue, 15 Dec 2026 13:15:16 -0500
Message-ID: <20261215181525.1730655-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181525.1730655-1-luiz.dentz@gmail.com>
References: <20261215181525.1730655-1-luiz.dentz@gmail.com>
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

Specify the expected QoS and channel assignments for duplex and SMONO
streams and for coordinated sets across discovery and power changes.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/functional-bap.rst | 135 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 125 insertions(+), 10 deletions(-)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 778aa79ec59d..248041e1aaec 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -238,8 +238,8 @@ while it also scans for and pairs with a HoG keyboard, as in
 host0 runs `bluetoothd` with ``ExportClaimedServices = read-write`` in
 the ``[GATT]`` section, as for the HID host of **functional-hog(7)**.
 
-test_bap_unicast_hog[keyboard|mouse-music|voice]
--------------------------------------------------
+test_bap_unicast_hog[keyboard|mouse-music|voice|voice-32]
+---------------------------------------------------------
 
 :Setup: As above, with either stream:
 
@@ -250,6 +250,9 @@ test_bap_unicast_hog[keyboard|mouse-music|voice]
 	``voice``
 		``client/scripts/bap-duplex-lc3.bt`` on both: a voice call on
 		a single bidirectional CIS, see `DUPLEX UNICAST`_.
+	``voice-32``
+		As for ``voice``, selecting 32_1_1 on both initiator
+		endpoints before pairing as in test_bap_unicast_duplex_preset.
 
 	and either HID device on host2: ``client/scripts/hog-device.bt``,
 	a keyboard, or ``hog-mouse.bt``, a mouse, see **functional-hog(7)**.
@@ -272,7 +275,8 @@ test_bap_unicast_hog[keyboard|mouse-music|voice]
 	3. ``Pairing successful`` and ``ServicesResolved: yes``.
 	4. ``Notify started``.
 	5. Each report is notified to the initiator, in order.
-	6. All the transports are still ``State: active``.
+	6. All the transports are still ``State: active``. For ``voice-32``
+	   both directions report ``QoS.Interval`` 7500 and ``QoS.SDU`` 60.
 
 :Notes: Checks scanning, connecting a second device and HID traffic
 	run alongside an established CIS stream without disturbing it.
@@ -379,6 +383,25 @@ UUID of the local PAC of the ASE of each transport.
 	Front Left as their only location, so a single CIS carries both
 	directions. The host that pairs is the initiator.
 
+test_bap_unicast_duplex_preset[16_2_1|32_1_1]
+---------------------------------------------
+
+:Setup: As above, with the endpoints registered but before pairing.
+
+:Steps:
+	1. On the initiator select the same preset for both endpoints,
+	   e.g. ``endpoint.presets /local/endpoint/ep0 32_1_1`` and
+	   ``endpoint.presets /local/endpoint/ep1 32_1_1``.
+	2. Pair over LE and run ``transport.show <transport>`` on both
+	   hosts for each direction.
+	3. Initiator: ``transport.acquire <remote sink transport>``.
+
+:Expected: The two directions share a CIG and CIS. On both hosts
+	``QoS.Interval``, ``QoS.SDU``, ``QoS.Latency`` and
+	``QoS.Retransmissions`` are 10000, 40, 10 and 2 for 16_2_1 or
+	7500, 60, 8 and 2 for 32_1_1. Each host reports an acquisition
+	and both linked transports become active.
+
 test_bap_unicast_desync
 -----------------------
 
@@ -1099,6 +1122,82 @@ test_bap_unicast_set_disconnect
 	without the rest of the set being affected, as when one earbud is
 	put back in its case.
 
+test_bap_unicast_set_disconnect_both
+------------------------------------
+
+:Setup: As for test_bap_unicast_set_transport_created.
+
+:Steps:
+	1. Left member: ``advertise off``, then
+	   ``disconnect <initiator bdaddr>``.
+	2. Repeat on the right member.
+	3. Initiator: ``transport.list``, then ``info <member bdaddr>``
+	   for each member.
+
+:Expected: The initiator reports each disconnection and removes the
+	corresponding transport. Neither transport is listed. Both members
+	report ``Connected: no`` and ``Bonded: yes``.
+
+:Notes: A member still advertising can reconnect automatically while the
+	other member disconnects.
+
+test_bap_unicast_set_power_cycle[48_3_2|24_2_2]
+-----------------------------------------------
+
+:Setup: AC 6(ii), as for test_bap_unicast_set_transport_acquire. Before
+	pairing, select the preset on the initiator with
+	``endpoint.presets /local/endpoint/ep0 48_3_2`` or
+	``endpoint.presets /local/endpoint/ep0 24_2_2``.
+
+:Steps:
+	1. Pair the set. Run ``transport.show <transport>`` for each member
+	   on the initiator, then ``transport.acquire <left> <right>``.
+	2. Initiator: ``power off``, wait for both links to drop, then
+	   ``power on``. Leave both members advertising.
+	3. Once both members reconnect, repeat the transport commands with
+	   the new paths, without pairing or connecting manually.
+
+:Expected: Both transports disappear on power off. Before and after
+	the power cycle the left and right channels use distinct CIS in
+	one CIG and both transports become active. Each reports these QoS
+	values for the selected preset:
+
+	======  ========  ===  =======  ===============
+	Preset  Interval  SDU  Latency  Retransmissions
+	======  ========  ===  =======  ===============
+	48_3_2      7500   90       75               13
+	24_2_2     10000   60       95               13
+	======  ========  ===  =======  ===============
+
+test_bap_unicast_set_discovery_bredr
+------------------------------------
+
+:Setup: As for test_bap_unicast_set_transport_created with a dual-mode
+	initiator and a fourth host running `bluetoothd` in BR/EDR mode.
+
+:Steps:
+	1. Initiator: ``scan le`` until both members are found, then
+	   ``scan off``.
+	2. Fourth host: run ``client/scripts/gap-discoverable.bt``.
+	3. Initiator: ``scan bredr`` until the fourth host is found, then
+	   ``scan off`` and ``info <bdaddr>`` for each peer.
+
+:Expected: The initiator discovers both members over LE and the fourth
+	host over BR/EDR. All three are listed with ``Paired: no``.
+
+test_bap_unicast_set_inquiry[inquiry|inquiry-scan]
+--------------------------------------------------
+
+:Setup: As for test_bap_unicast_set_discovery_bredr. Select ``48_3_2``
+	and acquire both streams as in test_bap_unicast_set_power_cycle.
+
+:Steps: Follow test_bap_unicast_inquiry using the fourth host as the
+	BR/EDR peer. Stop the scan and run ``transport.show <transport>``
+	on the initiator for both members.
+
+:Expected: The inquiring host finds its peer. Both transports remain
+	active in either role.
+
 test_bap_unicast_set_pair_no_agent
 ----------------------------------
 
@@ -1204,11 +1303,11 @@ services are resolved:
 	[bluetoothctl]> endpoint.presets /local/endpoint/ep0 16_2_1
 	[bluetoothctl]> endpoint.presets /local/endpoint/ep1 16_2_1
 
-Each test case runs with the ``16khz`` parameter, using the 16_2_1
-preset, and with ``32khz``, using 32_2_1.
+Each test case runs with ``16khz`` (16_2_1), ``32khz`` (32_2_1) and
+``32khz-7.5ms`` (32_1_1). Select the same preset on both endpoints.
 
-test_bap_unicast_smono_8i[16khz|32khz]
---------------------------------------
+test_bap_unicast_smono_8i[16khz|32khz|32khz-7.5ms]
+--------------------------------------------------
 
 :Setup: AC 8(i), as above.
 
@@ -1224,7 +1323,9 @@ test_bap_unicast_smono_8i[16khz|32khz]
 	2. On the acceptor, the PAC Sink transports are for Front Left and
 	   Front Right on different CIS, and the PAC Source one for Front
 	   Left on the CIS of the Front Left PAC Sink transport.
-	   ``QoS.SDU`` is 40 with 16_2_1, and 80 with 32_2_1.
+	   ``QoS.Interval`` (us) and ``QoS.SDU`` (octets) are 10000 and
+	   40 for 16_2_1, 10000 and 80 for 32_2_1, and 7500 and 60 for
+	   32_1_1, on all three transports.
 	3. ``Acquire successful: fd <fd> MTU <read>:<write>`` for each CIS,
 	   and all the transports move to ``State: active``.
 
@@ -1233,8 +1334,8 @@ test_bap_unicast_smono_8i[16khz|32khz]
 	in progress`` for it, and a single acquisition is reported for
 	that CIS.
 
-test_bap_unicast_smono_8ii[16khz|32khz]
----------------------------------------
+test_bap_unicast_smono_8ii[16khz|32khz|32khz-7.5ms]
+---------------------------------------------------
 
 :Setup: AC 8(ii), as above.
 
@@ -1248,6 +1349,20 @@ test_bap_unicast_smono_8ii[16khz|32khz]
 	the Front Left PAC Sink and PAC Source transports, on the same CIS,
 	and the right member the Front Right PAC Sink transport.
 
+test_bap_unicast_smono_power_cycle
+----------------------------------
+
+:Setup: As for test_bap_unicast_smono_8ii with the 32_1_1 preset.
+
+:Steps: Acquire the three transports. Power the initiator off and on
+	as in test_bap_unicast_set_power_cycle. Repeat the transport checks
+	and acquisition after the members reconnect.
+
+:Expected: Both links drop and all three transports disappear. Both
+	members reconnect automatically. The channel assignments, CIS
+	sharing and QoS match the original call, and the three transports
+	become active again.
+
 TRUE WIRELESS BROADCAST ASSISTANT
 =================================
 
-- 
2.56.1

