Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531644;
	b=OywVLJZPY+9U7mpLCIr1pQreVPQDGfYo2xqnZOeXtyBhedMbFnLMVVVIqSECErmffSt9
	 ZtZ+n2Jbk3Mnl37yAyxOifvCAvf3t0WHlrAPY0pQal0agSU0uwLeFoaOPMRcsz/M/3fvJ
	 aHIiz3M3Mozu0/5SfO+OPF4llrBFGjvvby/ZadeyvfcG2bgKdrZTJxv2co67nTt0lkKpA
	 PsXtiW5RgeoRVLnuSH/VuoSaeU1VCfl5HehyYSnYCeLGEReIw09m1eO7iIdGlwZvlb4Lb
	 6FixEX+9hgRz/WHof+9xyloWaj8KO2hlMhMc6nZpzBAtiLKqez47Fmunvqx5tr0ZsgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+e+R5HO84WMgxFSCOh2mslbYFjx8fdsHv3k83YJJgCU=;
	b=VJjlX2+sxLscPqYunKB731CJWpHJ0vYJnbVIADDbBlr7x7nYdyLZDJjbzr0gPJFBxj18
	 eJ55Q5eVQk2ThjLOVkJB2b012pEHvCYTMhmiKdkJvgWUpwvHFyBShMtN4lWpn/Rpisai4
	 Iww0YZ3fft36VbdBfiPEMYKpK6/tnU9mcJ78pCf8NIoH+uwnPxWmkmK1v8N5J4XI7L/sW
	 ZUMt7AoNsJISsDX+swXpi98e/wVteWvMS2lDi9bi+nHOlYCnZaFi0fZfMn/eQEzA28hZh
	 v5DDTABkrb6UzchctUecHmwEi6NW/pTuaCLGeTcuN/0QkSeres+HH7xJBu7IGKknjeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoTd8mUn;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE189606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE189606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoTd8mUn
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-990fbae94f5so565900241.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531643; x=1798136443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+e+R5HO84WMgxFSCOh2mslbYFjx8fdsHv3k83YJJgCU=;
        b=MoTd8mUnIQo93n+kZjqjgvecfOYvUQfpg5gExLLyLy3Pe8FDIFdmOtZg6/AMVXNtSB
         hiwOlBWNy3vxwqWR7Pr9thDcf/UZ/ORF9XHXrvg/QzSo6g9eTgxDMKysytV58DIkyl4c
         Y2y1vX2tOxxL29mP60e9PlP6ZeEqMYgm4nsz3KQ7UeVl9atXEAv2ImE42+Ew0HFgeRg/
         RV0tMHQwvAgvKXi9jokbawvvbfVZrCqQ7fAYd0zTHbSWeVnLV1XSKr/njgvwvF6bCCTd
         BNTm21cDQsdLeRCPbuVSZOsWcol2F/NmYi1GtiL9YRQlJTO44oepM7Y78MdTkIUvwWT9
         Ow/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531643; x=1798136443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+e+R5HO84WMgxFSCOh2mslbYFjx8fdsHv3k83YJJgCU=;
        b=Vne8ujurbbLn/FXLQ5GJc1RFNbAtBFaPpLrN3+eXGo1XCAOeTiq3xSIRgCe6OycX4I
         Zlhvux4ACI8PkQAOOtSXEJUyGOoa0l8lago0IrqX2jMUtMr6envB6UGDJfhZyqdffWDi
         aYhwNbHFlAWhsa4jBK/Ub4nUYsPt9UUrU3Efm9Dgd9QJk1jXwQeTiqrgCZLpbYobD2Zp
         mEp6LMOZb6gUld4PAYeKY8Jb7ARjkE/PbBc5sE1oQRRYsYX2gLnSKtnJekLX3fJ6T1oy
         o7OQf2Yai+H2tO0PqaLjwCJpnl5skygtiu9NT1c1E/JMo0Tqe2dDJKC90Y8nHA50b7n6
         1MhA==
X-Gm-Message-State: AB4q+uG0rdK6TYwff6RXyA+eQkuD/qn2yvuDcjtARY4dGeKsL4hsGkCG
	9bkBpxmbRW1Z13ZvZNZSV70FxPAFvXlEq2XHxKVpBcSVDN447gYrodMMoK/27kRxC7Q=
X-Gm-Gg: AZFdTZd+Zat5xBOUeF7z/rmDnfX+W4AuJvCSqtF/Z8KjTNMdNO9cxxZqfH17LJUDdex
	loyfF92VYMCSRICDGENFqTUCVzuTBQUcWSXVHVVHbN/PZaSh7XyESh4/81lrQ/yb5i1d4AoUTv3
	2yjxahwPNA+E3vLxGGxmkadCA7DsQxpU0ND1cV/wnkouLOV5sep3ACzTth4PldlHafiFo5ASI2j
	hCwf+5BZnNjlQTKKsvqTabIr+vcGcjN4w6hdpUp8VndNNZFvLF3MeVgmuAY+NO9mW5+59Ldkp7U
	f9FjbkKCOZhksZK+c9iDlJlB2wEU3mq+O/N3pLX9yU5FcFMaE3i0gWk69LDKxJQTQQmfI/DtYmt
	MfrZhmULeUHlza9tf42g69qgHYxgzVe1tagtQpo2eDTjBv/bRwmO00LOe1LXXoGRYndS9ehlmXa
	N4yUfdu9B7YJgD9c3ckofMEgmB9FrQSPpqfj/kelY05brTnpXDURS7q2HnVNPQoTyNlaWX275VH
	ZQBsxkWUI4kaFQ+Id2nmR1jaBurb9Xz00BbastTjyrxI6VQ3OOIToOQO5MBDYFgCqdMcdYcDmsm
	nB1aq8a3SJl1mnuadSaow9Vv8BAjZkODDVGP+YcF91wRM/PVGnbYX8sTk0thnFtf+lRHvlO/ybK
	KGDxlCPQjVg9F+JUrzAefOpMaeepnvkk+pfORwZzi+FqzaxxOYo5xE3l1i0ECvF08NOYKa/Q3f8
	O3+MwMC5E3i9ttTo83S1mq1Yg=
X-Received: by 2002:a05:6122:1d16:b0:5f0:4bd9:7f20 with SMTP id 71dfb90a1353d-5f1bf8ee3a0mr1651038e0c.0.1797531642335;
        Thu, 17 Dec 2026 10:20:42 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a16918b6sm2878295e0c.0.2026.12.17.10.20.41
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:41 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 02/10] doc/functional-bap: Document stereo and broadcast receiver tests
Date: Thu, 17 Dec 2026 13:20:25 -0500
Message-ID: <20261217182033.965384-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182033.965384-1-luiz.dentz@gmail.com>
References: <20261217182033.965384-1-luiz.dentz@gmail.com>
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

Describe single-CIS stereo with and without HoG input and how to
check channel selection and recovery with two sets of receivers.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/functional-bap.rst | 63 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 58 insertions(+), 5 deletions(-)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index c2f57ed53258..da2172a64ab0 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -105,6 +105,24 @@ test_bap_unicast_transport_acquire
 	be established, as `bluetoothd` sets up the ISO listener on its own
 	when the stream is enabled.
 
+test_bap_unicast_ac4
+--------------------
+
+:Setup: Use ``client/scripts/bap-stereo-source.bt`` on host0 and
+	``client/scripts/bap-stereo-sink.bt`` on host1. Both endpoints
+	advertise two channels per stream. The source selects 48_3_2.
+
+:Steps:
+	1. Pair as in test_bap_unicast_transport_created.
+	2. On host0 run ``transport.acquire <transport>`` for the remote
+	   sink, then ``transport.list`` and ``transport.show <transport>``.
+
+:Expected: One active transport carries Front Left and Front Right
+	(location mask 0x03) on one CIS. LC3 uses 48 kHz, 7.5 ms frames
+	and 90 octets per channel. The SDU is 180 octets, the interval
+	is 7500 us, the maximum latency is 75 ms and the retransmission
+	count is 13.
+
 test_bap_unicast_transport_resume[0|0.1|1.0]
 ------------------------------------------
 
@@ -238,14 +256,16 @@ while it also scans for and pairs with a HoG keyboard, as in
 host0 runs `bluetoothd` with ``ExportClaimedServices = read-write`` in
 the ``[GATT]`` section, as for the HID host of **functional-hog(7)**.
 
-test_bap_unicast_hog[keyboard|mouse-music|voice|voice-32]
----------------------------------------------------------
+test_bap_unicast_hog[keyboard|mouse-music|stereo|voice|voice-32]
+----------------------------------------------------------------
 
-:Setup: As above, with either stream:
+:Setup: As above, with one of the following streams:
 
 	``music``
 		``client/scripts/bap-source-lc3.bt`` on the initiator and
 		``bap-sink-lc3.bt`` on the acceptor: stereo music on two CIS.
+	``stereo``
+		As in test_bap_unicast_ac4, both channels on one CIS.
 
 	``voice``
 		``client/scripts/bap-duplex-lc3.bt`` on both: a voice call on
@@ -259,8 +279,8 @@ test_bap_unicast_hog[keyboard|mouse-music|voice|voice-32]
 
 :Steps:
 	1. Pair the initiator with the acceptor. Use ``transport.acquire``
-	   for both sink transports for music, or just the sink for voice.
-	   The linked source is acquired with the sink.
+	   for both sinks for ``music`` or the only sink otherwise.
+	   For voice the linked source is acquired with the sink.
 	2. host2: start `bluetoothctl` with the HID device script.
 	3. Initiator: ``scan on``, then ``pair <host2 bdaddr>`` once found,
 	   while streaming.
@@ -278,6 +298,7 @@ test_bap_unicast_hog[keyboard|mouse-music|voice|voice-32]
 	5. Each report is notified to the initiator, in order.
 	6. All the transports are still ``State: active``. For ``voice-32``
 	   both directions report ``QoS.Interval`` 7500 and ``QoS.SDU`` 60.
+	   For ``stereo`` repeat the AC 4 checks after the last report.
 
 :Notes: Checks scanning, connecting a second device and HID traffic
 	run alongside an established CIS stream without disturbing it.
@@ -776,6 +797,38 @@ test_bap_broadcast_restart_two_sinks
 	BIG, although they are synchronized to the same BIS, and both
 	synchronize to the broadcast again.
 
+Concurrent broadcast receivers
+------------------------------
+
+:Setup: Start ``client/scripts/broadcast-source-ac13.bt`` on host0.
+	Use a separate host for each sink. A headband runs
+	``broadcast-sink.bt`` and takes both BIS. An earbud pair runs
+	``broadcast-sink-left.bt`` for BIS 1 and ``broadcast-sink-right.bt``
+	for BIS 2. Start the following receivers in order:
+
+	``test_bap_broadcast_two_headbands``
+		Two headbands.
+	``test_bap_broadcast_headband_earbuds``
+		One headband and one earbud pair.
+	``test_bap_broadcast_two_earbud_pairs``
+		Two earbud pairs.
+
+:Steps:
+	1. On each sink run ``transport.select`` with its transport paths
+	   and supply the broadcast code as in the AC 13 test. Once all
+	   sinks have joined, run ``transport.list`` and ``transport.show``
+	   for each path.
+	2. Restart `bluetoothd` on host0, run the source script again and
+	   repeat step 1 without restarting the sinks.
+	3. Run ``power off`` on every host of the first receiver set.
+	   Check the transports of the second set again.
+
+:Expected: Each sink has only its assigned channels active, with the
+	48_4_2 QoS of test_bap_broadcast_ac13_transport_acquire and a read
+	MTU of 120 per BIS. All transports disappear when the source stops
+	and can be reacquired after restart. Powering down the first set
+	removes its transports while the second set stays active.
+
 TRUE WIRELESS BROADCAST
 =======================
 
-- 
2.56.1

