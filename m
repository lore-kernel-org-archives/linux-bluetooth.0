Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436476;
	b=q91+5kJJCwE5G4J+pOzc/yLb/Kz7+zEE4J/o7ycDFQcj+mwoaJ31oRHJZml1wzqbjGIq
	 TEhiGLBH8wgZnW5G8hvaWZxzlGqr7f+dYKxy4nOvE7MGnvEtSR3HAXkalUzLassuGKOVx
	 2Gw4503h6EDMEgMnM2Qsmo2sxGD8Sv4h66Dm/eF9dj0ZUs9MBRnpr16uHKqutK5G/Cyyw
	 q1vHecfY/H+cZjFE7lWglA0+bB6zeE49GIzvCX0EQYJnYoVLVhzfNETYLAjspN16qsZ/k
	 KHojz982dx67agdCiOW7fzyiBGrDJcC1RHrgvz3HNV6yxZX7xrPOYIS8IKGNGqIPDBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u3aDravJvbCpUe2fBf/J1/njkK5thNuWlgeiMR/MPLw=;
	b=Kt89RvNV340Oij+HaadytvTrnFaQDZxNwODHZdwnVfX+LTGEIhUv9EAAb5lf+77FJwnF
	 rRoBU+hk7ZTy+9uYmgfkrHvmZclFPL9r35lrszETk7JVZErM5Q93txuAaViyTziG6KdcU
	 bvi9PVkrmhHjrNJsNuyefY5zl7lMICjlWNEbRgiKstRbRD++SiZT0tHNBkVhvgHmYx4gA
	 h1ritg30rl3XUCwu0cf0dZK1xbEkvDZoCpXjPMQYn0Fa0fPQ3RZbLkZXq7QXZQZeBLSRE
	 SLu8Z7+C5jjKgXm7zHxmIFWOSHLoKyK3E82alk2EdT2eQc8zwzIHBwv/EBfiMNsmpGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK4Mn7G+;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9190F606A691
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9190F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK4Mn7G+
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-99e0db26c4bso615628241.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436475; x=1798041275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u3aDravJvbCpUe2fBf/J1/njkK5thNuWlgeiMR/MPLw=;
        b=zK4Mn7G+uWn4fBy3GpzRqCDXuuA8FwqVB9SpUafm2RtZx5rq+4Zb0Q/ZD61xgdypJf
         x07TUbWJyxo+LYkTZOdvvfL5hy++ldbVgUQDHAJ9mBDBye94m513hx5BUGCTIYjvA/+Z
         trm8FfwJ8u0FGHdb3r9DbF7m8cxDAWRtHRHGVFsiqrffUi3Tbbs7RcnIvygaGR+7HWQw
         gPsyt83d7ttkdgq0dj6OtljYdQ2XBKyRPh0QrnrMic8nziZ736xxsmjj/OB07ws8chV5
         OkIbdN37k5lik8LoSEwMaef+kmoginnr+LU7+aOv4/wjmbwNdrkyX67TtA7w0WH2/FoE
         3PNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436475; x=1798041275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u3aDravJvbCpUe2fBf/J1/njkK5thNuWlgeiMR/MPLw=;
        b=gfAmlr5bOkKju1nBh6srgW7ev+R61zwgw2LNeWsnmG5rG6d3fcIhWdazOx7T8dErc9
         uOHDIQY0JUQZT7LSdWrY5CaDUjkReABFPbdnRuL/AtU6cjBAqSAVTkGYvIUaaRAViloa
         J+qbm0qwVToXuVkBDj04LgtRTHzT+wxMCB/H9VE9PF82FOI0Cp2upbobaEvt6TDQ49vV
         2ZTcDjt+NcFKiv1FTzjnB9kr2xgk0UYPbOYTKFkYoyTvtRilh+v26NjI2kgIfHiSXLcQ
         97bREKiALN4gBOamR24KDpPJZlFtYFwZEP+3s4nKt7GBmq0/efo5nngjJEoZpqkzA6LU
         2FWA==
X-Gm-Message-State: AB4q+uENnt8YPNPLzQPPmIiXNdsZURzgb7y50GO2vTN6m6otOpdnnJLs
	oGnbZS2nPErfL9N7z7D0onETs5fvpU4DzI9R9e4R2re/fTPkus6CiyxUNHCE6roa
X-Gm-Gg: AZFdTZcwAxHxRJTky50qEHVi0OmAb7nl26LaYSFaJDOS6GA4W/FLIdFDLBSzicSb04f
	stXkaGhHwd4eIWneULebDo36rDngtS6ghgOVo+Z3ETDFgfhB1Iri90S5zGbo/HZus+0EtpLjaaF
	opiim63YosWy80spESN8zezmtYWte/V1uQNDApZOgL6ExZYhbMKsdZhn36FHaSpKZSRhqVMr1Ba
	qdmCav6fpKYcphbDow3KEXRro9ASsdnGPPW+f3e1dv7JUNv2SIcefC9KXhj05CHHHMhmV/skeNo
	Bpj2vo8WpR7nkdcA7irur0CPBnVpRWC6VObCfpzDz57ZO2BwL2Hkqklbi+hJ84IgiZ8QyUi97ht
	q5Tn2DBwQAy47s3+Bl7xNSNv1rV2VbyImMgY0thygOhyfZEefW9nAX7TouuXyT4FwZdT9gRoTDi
	6ujudmIP27biFkWaKyEGFhZtcCNUvkEvFEB8HgU+vDr8dH52ryLs9DAY/6/PJh1QyTxyYEqGKNs
	eLJ2K5s/FHkViQB3cCycEmoX7GOgmGZ/8YYevLH/g92eqJbORGlB8nJmuTcss5mJD+KvXQVctQE
	kjeHoW2fDdQjNMJc4wKyVI7NAwiUjKhVRJvUtrUobsPjdp34STpdECd5UBPMo3x5O9z3NXCZKvJ
	ZxVto4n4b3w6Jh/RlUX80cjZMRoPAwjD+WYvQDebJfWRLEpGoNYvMfP08QCCoXBn6m3jX4AxHeH
	HS
X-Received: by 2002:a05:6102:9d0:b0:7db:113c:a211 with SMTP id ada2fe7eead31-7dbd2496a04mr795817137.13.1797436475217;
        Wed, 16 Dec 2026 07:54:35 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.34
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:34 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 15/15] doc/test-functional: List the new functional test cases
Date: Wed, 16 Dec 2026 10:54:13 -0500
Message-ID: <20261216155413.91596-16-luiz.dentz@gmail.com>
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

