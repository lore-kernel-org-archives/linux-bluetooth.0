Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436468;
	b=BYszUgUohDS8Khn5QhkBirlvmuyfndFZr66fw/DYQa9qrhQbg3+dMRKME+lOQ0ljU6kY
	 2jOiiSEXVbEH0BFfDE1NcC2KnKLmSBlgWi6XqFwgYjXmu//jOl00nUTqvOV5vpydN2Wei
	 os7/GjmdI0mT70S1xG4U/7meuHGsjr7/wUZgkoICcGZMC7gWxuLy+3cgAQirYGIkkpbNH
	 NEKRcUsNDuVOLxffyOOEVL5ZyKiLsYl995swIvpP+s9VbttGwSbWClIOeQWbtTGv/XyyQ
	 w+F5kpg+6b2g/iaXG3LIUcJc3gbkZBkbuqODn0anRZcyf8mZ9loZUoBejQOUYxW2oFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fTK4/rkS3dy0WK9N1vCi9+1IpuP8oYxHi2FeSN4lx/0=;
	b=KLYd5aC7UReA9ZQYzAg2Ys4rTByNvGoYIoaKPuErq2bKr8iUB64I9hnTi+23/n14HdJj
	 J7O2bxaJM+dtPe++NPevQdK4F7yVzATGVgZ5OXp/npf9k4TJdDZYvMxdSEGYjukD53LvL
	 Wk5TDnwkYEhJ51JUV45DhCf20jxrsM87x1Q/xZBKec2VsitwDQv7NVN3C6M6ElwJrBb47
	 ztPdtwfOILW1+cCw1V7qEVtMquNfiWT6dBM0nrxfcM3FN/ULYrcOOjbpJcp6OVeDIaM/t
	 mUMzznN681tR8SI+e4pOSE4UVIBAHtQv1kmeBduwwEPVs/JUAyS2KUNdGRr7K1AOsdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYQCu4Lc;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C335606A322
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C335606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYQCu4Lc
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso1165803241.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436467; x=1798041267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fTK4/rkS3dy0WK9N1vCi9+1IpuP8oYxHi2FeSN4lx/0=;
        b=PYQCu4Lca3RfcGP+m7W+tXbo8O0ZHC0oDfqxReUvqOrOnYmwIXvnccW9DqZw7vCvY1
         SMnlaMyh/JSuBRY6F+Q71RmR6dCMLwZ9R075ollMfMdtxmW97iuzqV2rA3OHl+vn3fyu
         iDEqCk+xiLPuVpYhV+8/mRXj/QgwBvVtDV0/Lf6gM+rBZEuR6TWBBDfIdz0AiQ/tRlY3
         TnEGxM5jjisiRWGEB8K8DDEwqS1L2MYcdtKF2GAyih9z92v8YddjObXg/x+SzBT4XV5m
         pjXzhAVbWadghkYu3UR9SMesYMPBSCfSoZ0FdZ6+0kU+J6sty2vDnVLx+8Ip6Wun/+rA
         1NKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436467; x=1798041267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fTK4/rkS3dy0WK9N1vCi9+1IpuP8oYxHi2FeSN4lx/0=;
        b=mQck/Kj4e1HGE41iyWsvfdcU8wuRLw53cZqAW9m0Pz0g9UOZ7ppH5e60fXq9InFJKY
         OQN+SNl4YbK84p9c1i6IID33HruKz9ikWKbFz26gw+2u/vZsWhqtT970OTItuqU8Q1/J
         fkzWxIdP4vgjMOW4Gv8lxZdnmMFp5hM+/7ciBimOeonjV0eBHkkZjj/Llak7AmYT43MJ
         cMh5kcSBT35EbMjgFE9azCA708k+Jd4RmCw/zVvoEL12tXdJ/DMdCRwEUW7eA8SQL37q
         KyG5Y/e3jzq0KqHBZpk4Av+bapZyf4e3E317M7CR8CXDe+KdkSuK0eIl/TYTFWgpq7ZK
         IAUA==
X-Gm-Message-State: AB4q+uErrO7TCRCfEm4r9Ps9lxYnHG2bJf08NCsPymPK8bNlM2r9QGl7
	bihRniGuDTdUc2efdKNsDO5M3Wy00t/zcRra1nmECaXtkwwtN31suFh6fXmExPTs
X-Gm-Gg: AZFdTZfBxkSmW7boaSoYBv7iLvDeOo3csXXkpvhr+QWAH4PNlBGGGCO8CBaKKlNHujK
	l4nX4iNf2+wvEG+GDSxFtgx8adyyrlNE5B6qpxT93Z4f1ry0QcoglflVI/CArKogBGD6UFR/D4F
	wasYYzCE1IqFrKxa8JrY7+JVlyMMffUc+bSr4yUvGycZyDYmdYsNfGR6Bw0o1G78/NHlvVSmxy0
	hlVYL0nQ2q5uwrCjapHliL9EMO2M8l21aQkZsdKM7r+t0NGtfzsHZlN7wNeD292+unavsvqTYoh
	H+A96/ItkG/GbgX3Nny2O7K1FYoIwJcomfTDJxorhl3kGGyKdq8VAh58qF2/Ks2Es5ETe8p4OGg
	S/Ip5vr3n/KViUgGgdfRTmfjhdnGssydjEqFJIJ9dyi1Hdg0tbwZhqWyZ5kyV+W9t0Ff8j41LKZ
	hg9+Nt/B+tLyOvnxwkCFWuvPhc+EnFH0HG+QKaxvLqymGErPZxdI8oSnizBqspEBNk6XaF6ttSL
	/cwkwSgPu1swwx1xtRCv7ry24Ec7/knBmS2TLhapB5TdeZngLe+wug1u/Ptpx9JRF+qJfvLBYVt
	2QR/PXjeyjDMOi3EcVZFC29TZ/NqwBLaclxLg35SfVzmKuAoeLIs0FnDatj4f2Rfj2wcLLUD7s5
	HyvVN82V4OIZckDExwKjHFN2kyadxnLSOHZ2rhbUQhXDEa1lBRA/mdeahXs5947lNgHvKN8Xf22
	R3
X-Received: by 2002:a05:6102:c01:b0:7db:19e5:ca0c with SMTP id ada2fe7eead31-7dbd26336f8mr1193294137.28.1797436466599;
        Wed, 16 Dec 2026 07:54:26 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.25
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:26 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 04/15] doc/functional-bap: Document voice presets and set tests
Date: Wed, 16 Dec 2026 10:54:02 -0500
Message-ID: <20261216155413.91596-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216155413.91596-1-luiz.dentz@gmail.com>
References: <20261216155413.91596-1-luiz.dentz@gmail.com>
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
 doc/functional-bap.rst | 150 ++++++++++++++++++++++++++++++++++++-----
 1 file changed, 132 insertions(+), 18 deletions(-)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 778aa79ec59d..c2f57ed53258 100644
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
 
@@ -250,13 +250,17 @@ test_bap_unicast_hog[keyboard|mouse-music|voice]
 	``voice``
 		``client/scripts/bap-duplex-lc3.bt`` on both: a voice call on
 		a single bidirectional CIS, see `DUPLEX UNICAST`_.
+	``voice-32``
+		As for ``voice``, selecting 32_1_1 on both initiator
+		endpoints before pairing as in test_bap_unicast_duplex_preset.
 
 	and either HID device on host2: ``client/scripts/hog-device.bt``,
 	a keyboard, or ``hog-mouse.bt``, a mouse, see **functional-hog(7)**.
 
 :Steps:
-	1. Pair the initiator with the acceptor, and acquire all the
-	   transports of the initiator.
+	1. Pair the initiator with the acceptor. Use ``transport.acquire``
+	   for both sink transports for music, or just the sink for voice.
+	   The linked source is acquired with the sink.
 	2. host2: start `bluetoothctl` with the HID device script.
 	3. Initiator: ``scan on``, then ``pair <host2 bdaddr>`` once found,
 	   while streaming.
@@ -272,7 +276,8 @@ test_bap_unicast_hog[keyboard|mouse-music|voice]
 	3. ``Pairing successful`` and ``ServicesResolved: yes``.
 	4. ``Notify started``.
 	5. Each report is notified to the initiator, in order.
-	6. All the transports are still ``State: active``.
+	6. All the transports are still ``State: active``. For ``voice-32``
+	   both directions report ``QoS.Interval`` 7500 and ``QoS.SDU`` 60.
 
 :Notes: Checks scanning, connecting a second device and HID traffic
 	run alongside an established CIS stream without disturbing it.
@@ -379,6 +384,25 @@ UUID of the local PAC of the ASE of each transport.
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
 
@@ -1099,6 +1123,82 @@ test_bap_unicast_set_disconnect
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
 
@@ -1204,11 +1304,11 @@ services are resolved:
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
 
@@ -1216,7 +1316,7 @@ test_bap_unicast_smono_8i[16khz|32khz]
 	1. Initiator: select the preset of both endpoints.
 	2. Pair over LE: ``scan on``, then ``pair <acceptor bdaddr>``.
 	3. Acceptor: ``transport.show <transport>`` for each transport.
-	4. Initiator: ``transport.acquire`` for all its transports.
+	4. Initiator: ``transport.acquire`` for both sink transports.
 
 :Expected:
 	1. Three transports are created on each host: two of the PAC Sink
@@ -1224,17 +1324,17 @@ test_bap_unicast_smono_8i[16khz|32khz]
 	2. On the acceptor, the PAC Sink transports are for Front Left and
 	   Front Right on different CIS, and the PAC Source one for Front
 	   Left on the CIS of the Front Left PAC Sink transport.
-	   ``QoS.SDU`` is 40 with 16_2_1, and 80 with 32_2_1.
+	   ``QoS.Interval`` (us) and ``QoS.SDU`` (octets) are 10000 and
+	   40 for 16_2_1, 10000 and 80 for 32_2_1, and 7500 and 60 for
+	   32_1_1, on all three transports.
 	3. ``Acquire successful: fd <fd> MTU <read>:<write>`` for each CIS,
 	   and all the transports move to ``State: active``.
 
-:Notes: The transports sharing a CIS are linked, so acquiring one of
-	them acquires the other: `bluetoothctl` reports ``acquire already
-	in progress`` for it, and a single acquisition is reported for
-	that CIS.
+:Notes: Acquiring the Front Left sink also acquires the linked source
+	on the same CIS.
 
-test_bap_unicast_smono_8ii[16khz|32khz]
----------------------------------------
+test_bap_unicast_smono_8ii[16khz|32khz|32khz-7.5ms]
+---------------------------------------------------
 
 :Setup: AC 8(ii), as above.
 
@@ -1242,12 +1342,26 @@ test_bap_unicast_smono_8ii[16khz|32khz]
 	1. Initiator: select the preset of both endpoints.
 	2. Pair the set as in `COORDINATED SET`_.
 	3. Each member: ``transport.show <transport>`` for each transport.
-	4. Initiator: ``transport.acquire`` for all its transports.
+	4. Initiator: ``transport.acquire`` for both sink transports.
 
 :Expected: As for test_bap_unicast_smono_8i, except the left member has
 	the Front Left PAC Sink and PAC Source transports, on the same CIS,
 	and the right member the Front Right PAC Sink transport.
 
+test_bap_unicast_smono_power_cycle
+----------------------------------
+
+:Setup: As for test_bap_unicast_smono_8ii with the 32_1_1 preset.
+
+:Steps: Acquire both sink transports. Power the initiator off and on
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

