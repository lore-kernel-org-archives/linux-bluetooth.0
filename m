Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358552;
	b=cbPShynRkQD/ieR8bHnlOrzpSZsXzokxpI2m5qJIHA8bBF5jar6AuZOC6extsXgcEVr+
	 nM8rpef7PGrKEolyW6peaH7rYo0mp8nDRrEZewp1V1tZjMdZoldces4lmBUdYDofH8tYd
	 zx47M197KYtXj+IlICAxh0aP3/FhW2S/9/aPiSQCqtAhG8QHZY9aLwDYjiEpNS7rh3vex
	 qY2xd2F3GzPfkxMl7nD4SIa4nKzrcb3chSWzJY1Md4Svn10ZU3iJCuyyZj3s84O4nqo4y
	 fQ8WWG/SdAHSIKejquv3m0y6Cgh6TLloc2w5vR+1+6zJlH6iN1C5jqfz3acWeGwJS8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u3aDravJvbCpUe2fBf/J1/njkK5thNuWlgeiMR/MPLw=;
	b=zwRoACGPGZVlqIennsjltaks5/5+kEBQlMaib/9mT++MLIPwH7Qb3vGYWRHWYNncxteT
	 8BNMTdhqxPdLO4VaQQV3zog/42b77wpRkkgkcjZri1eP8A/B9bVl+5uU5GhJ97Dutvplb
	 InN4M42aX0eOuKBovkboLResm9gLxDC3AXzwWA0K8AIeKO9BgOxvf/UcnRVhVZ5b7HBPk
	 KkfVCDDT1/Fyyf/vc23gm4nCGFONWOUxCfLfaz8Tp4P7VNt+sNQ7d89bFYqazc80I2wSq
	 /pW0NIf5Z6VEWMBN14VkQ2TsGvn7Hf/g3GECEt5BszrtXlUZLhzGuAEfNyttIwNzeJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJTpt2TA;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D65606A322
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5D65606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJTpt2TA
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f17c7bea8bso468595e0c.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358551; x=1797963351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u3aDravJvbCpUe2fBf/J1/njkK5thNuWlgeiMR/MPLw=;
        b=QJTpt2TAcQ8NkOKJ2TlcntPc7DzaKTMnRjE4X6tdb+uFPnCoTB91ITYfzTcJ49B0nG
         sD+Je6+ZRuAqtpvP659Mx1usPC7UhSUlZqVGo5qdWEzvjDPEksSh0PJokd4vIv1QAqP3
         AlKe3QzLzBA/xqsrroI4+MwfAdiZlkHnngsnLs62ih4ghD61YwT+EW2cFgr0i7pb6bZ7
         IxX9Y4TnJbgSMOPjm+jXMHUr6B4NJeczi03u0Td/NSsWjGZ1s8jfEgciXZDRxH8rVQkh
         GsqBSqX1kfXsS9iux5mQDucvIbrigIqcoYjfnR4w8q2OblJmO7XZWArKgqTIgxIswIel
         9NvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358551; x=1797963351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u3aDravJvbCpUe2fBf/J1/njkK5thNuWlgeiMR/MPLw=;
        b=lUWfvRv9fADeqHKK7ExB6lmwRj8oGXzIvEcHrKDEbo5+ckrJY1ZXgJFXgLkoEvGncY
         OZ5dedoouglpRlkU0EQ30VfJR7DxiEy/3qP+rJ83rjkvOS85ort8fIc+F9yDFnt9riYG
         Vtsg0Vvp4G/v8MMuudtbtE4XzlZMxwOIfQP3mQqCp5DZDF4AovsDl+qGiuP5zGEADuPC
         RJQrj57XnkFbwutW1fG45yRlyN5tVD9qAUiR8qhE5/EZoGJUvZEnzEwtEuQDVYGopwtK
         apfqf9VqlIp9Xygj0m3kW+6D1Fji/LQQ48kmILwGtw8EXo3m8XpvkSMpt9aiL0js6PLB
         X62w==
X-Gm-Message-State: AB4q+uE+bDK8CdUES/IJnbD4jE41zBSLy1Tv2bXFJzVGCOl/dTsMnQQg
	6AfbHl9htcggAt7/khWQSteDo0yDAPq5y0f3WoFQNQIkW+i2ixlvNZgNZj3ZdyqTFco=
X-Gm-Gg: AZFdTZejz/TvNjBVvj9vmPH1kLtdfLwqq8Vc2LIZrQkGavn5/PvyYJegpxmcgBwDkz2
	ck9yDwc9cPh2MLbkOr+ObzAAI0zOo49yRQOiuImMEP0m6Dz69G0PlAHnYZVVxkUMJU5u3u5LRyj
	5SNyfgYMQwgblX4j5fFLjGIoKoxP4MkajzXmkI0Lf93w5K2EWVL/YY5jaqQ7aoIRHXOUIHTIrCi
	XyJXUzkY2DLppsULe/0hL/n8HfGylkBJIkzpCXp/ODPaA173mvQ+bCPn8Od8TPGG2v9nEZrH4f9
	GpAiLGs6E38t7qHfr2ycDGId5NxAxP85Zto6sHtfyDqPlF55pAkZ/WO2s8Z0gEJKfAtL5NzIS/W
	DZymMoPu9RtGQxyfMzbOlr7avOd3y/AkWe88T/GZJCWBcdJ+sq5uuUDdMt8K4ySFiULWSe7idcT
	N/aYJ4xGCq8aNAqbD1DB+oaqQBU9DIRKnS2C2YCD5hJ37PHNYHInz+jE1L8CHZPaUUmCj/ltk53
	y2E/NwoKu6sM4e+DOvgx/kKVF/sj/5mt0qAhh3aad/XNpVj8FEq8Q/XDzNPZPHTpC8VUFMoPyBy
	rlH8ofWUyrHXJne0Zp88s365JMPk4VOipylU8UPLmwrEtg5IVzL/eC28W3JbNc1UU3oo8j0e0Bx
	93y92U83s6Y5tJySebvpVyOIHHbpyQpnYpj5YFSMU0sjhAG3Nt3GSv6A=
X-Received: by 2002:a05:6122:7d0:b0:5f0:5058:ec8a with SMTP id 71dfb90a1353d-5f1ab6b868emr433099e0c.15.1797358550762;
        Tue, 15 Dec 2026 10:15:50 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm738982e0c.17.2026.12.15.10.15.49
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:15:50 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 13/13] doc/test-functional: List the new functional test cases
Date: Tue, 15 Dec 2026 13:15:25 -0500
Message-ID: <20261215181525.1730655-14-luiz.dentz@gmail.com>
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

Index the discovery, input and LE Audio cases and identify the HoG
devices used with A2DP.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/test-functional.rst | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/doc/test-functional.rst b/doc/test-functional.rst
index 7d166695ff33..5405cc7e72f4 100644
--- a/doc/test-functional.rst
+++ b/doc/test-functional.rst
@@ -604,8 +604,8 @@ test_a2dp_disconnect_during_setconf          Disconnecting while SetConfiguratio
 test_a2dp_reconnect_pending_disconnect       Reconnecting while the peer has not processed the disconnection
 test_a2dp_open_collision                     Both sides send AVDTP_OPEN for the same stream
 test_a2dp_inquiry                            A2DP stream unaffected by BR/EDR inquiry
-test_a2dp_hog                                A2DP stream unaffected by pairing and using a HoG device
-test_a2dp_hog_restart                        A2DP and HoG reconnected after a bluetoothd restart
+test_a2dp_hog                                SBC with HoG keyboard or mouse
+test_a2dp_hog_restart                        SBC and HoG after a daemon restart
 ============================================ =====================================================================
 
 test_adv_monitor.py
@@ -661,6 +661,7 @@ test_bap_unicast_power_cycle                 Unicast stream re-established after
 test_bap_unicast_inquiry                     Unicast stream unaffected by BR/EDR inquiry or inquiry scan
 test_bap_unicast_desync                      Duplex transports desynchronized by the initiator
 test_bap_unicast_clear_cached                Cached duplex configuration cleared
+test_bap_unicast_duplex_preset               Voice QoS on a bidirectional CIS
 test_bap_unicast_duplex_enable_one           Only one direction of a duplex stream enabled
 test_bap_unicast_duplex_switch               Duplex stream switched between directions
 test_bap_unicast_duplex_disable_one          One direction of a duplex stream disabled
@@ -676,8 +677,13 @@ test_bass_past_transport_acquire             Broadcast Assistant transfers the b
 test_bap_unicast_set_transport_created       Unicast streams to the members of a coordinated set
 test_bap_unicast_set_transport_acquire       The transports of a coordinated set can be acquired
 test_bap_unicast_set_disconnect              One set member disconnects and is reconnected
+test_bap_unicast_set_disconnect_both         Both members disconnect in turn
+test_bap_unicast_set_discovery_bredr         LE set followed by BR/EDR inquiry
+test_bap_unicast_set_inquiry                 Inquiry with two active members
+test_bap_unicast_set_power_cycle             Set reconnects with the same QoS
 test_bap_unicast_smono_8i                    SMONO, audio configuration 8(i), at 16 and 32 kHz
 test_bap_unicast_smono_8ii                   SMONO, audio configuration 8(ii), at 16 and 32 kHz
+test_bap_unicast_smono_power_cycle           SMONO set after a power cycle
 test_bass_past_earbuds_transport_acquire     Broadcast Assistant transfers the broadcast to two earbuds
 ============================================ =====================================================================
 
@@ -737,6 +743,7 @@ Test                                         Description
 test_gap_adapter_identity                    Controller address, name and alias
 test_gap_adapter_power                       Controller powered off and on
 test_gap_discovery                           BR/EDR discovery of a discoverable host
+test_gap_timed_scan                          Discovery ends on scanner timeout
 test_gap_discoverable_power_cycle            Host not found while powered off, found again once on
 test_gap_pair_remove                         BR/EDR pairing, then removing the device
 test_gap_rfcomm_transfer                     RFCOMM data transfer with rctest
@@ -755,6 +762,7 @@ Test                                         Description
 test_hog                                     HoG keyboard reports, with or without SCI support
 test_hog_mouse                               HoG mouse reports
 test_hog_discovery                           HoG keyboard reports received while scanning
+test_hog_mouse_inquiry                       Mouse reports during BR/EDR inquiry
 test_hog_idle                                HoG reports still received after the device is idle
 test_hog_restart                             HoG keyboard or mouse reconnected after a bluetoothd restart
 ============================================ =====================================================================
-- 
2.56.1

