Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937151;
	b=YoTPmlJ0eN7o5X/VX9oYXTrj4cSuDh0Ai/QSf2UBQmD+dpBj6kzfP/HaXPxABjdkOKYH
	 v4QuE6aKeii2f8OPyXfvd6jwx+8PIEkBeq5XgeUVT1eAPEcoPbhwkquFq/hf/50o1Eznd
	 w5mtSFw0kxni+cX1Ulo/wR5NR8uZ+k5/qfvw7xkn0lWHYXKaBkHX9zH40FV9Dku2lgjf+
	 O7ZJ4R9PJdk34NsLITcgLJtJBNeXUYqonzTV3Bo+IMz80CCOZg43G9kU/GMMB97vzeuts
	 D3pQXDGZ0A41CWsvr+niCHTM1CxYJ4rfBprLWM+Kfkutc2dpwVKoWZ5kf8ifBCOvVEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VzVbT4yH9x4VHTyhHfBrldQ8rLqkUJqMf54/ReyLA8w=;
	b=QIBLzhoDmHNlSD0dD4AM9eb01zKClmWG83juIQcJBzlc6wqV6msk7iCEQcS5STqfVeuR
	 oPvT31vMXWYAVas+ZgTquLzGPDwHnBPyBTXT1U2zg3SZuIIIwi/iUxDDB6TK2sgXsbiTR
	 dWPNs7S+IHD3s9LNV5ivr4ifoCRmK9aW42BzFpkeCBvmWQumOAfnPQW5tf82AEbEB6xnc
	 AJgiGIx388VDd+C9/1/1+or5itwkOBdfv28CLFJzH4ovIV1NJvtmXvomdCYtqvZvO1Mqn
	 IOyPsZPjTmVOUduBiOZkW081lQAesqXLpttO8bYZf1e0Z7d26UDuoHwqBN5HiDrOwPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMAmUOmV;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4078C606A334
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4078C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMAmUOmV
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so106207e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937150; x=1797541950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VzVbT4yH9x4VHTyhHfBrldQ8rLqkUJqMf54/ReyLA8w=;
        b=JMAmUOmV8LQDUsDh7iJ+j2WFY0xHbfSV/ycGXD/gvxdg67tuht8Ul5nu5lLQcIkIEB
         dXRgRzaRs8udHalCkUKqhuvT7uwPLoWWDiNh3veAY2qIx/ph6Bfg3nurKzgI4Qia1co0
         3A0f4fbU3K/NCBEUR8cFlNRCCSc9lQ5QSAes281HA6oQ1gY54M5eKr3rJcDaBX8Yfqsf
         yR+ICyoC3L/I79TgkxF5kuFZEweP2cfLQ5Vfs6f/xxkoTKjV8VSRt9gZVhRarj6HkdmQ
         zZQv433w4+PLWP4JHRZ9AkZ6hfrPHS+tE6nR2wZXVHsfnllK8O5Ze0kK+FhFsrZNaMWW
         FrnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937150; x=1797541950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VzVbT4yH9x4VHTyhHfBrldQ8rLqkUJqMf54/ReyLA8w=;
        b=ox+AwoKtVvxYd37gztlC5fTOaB/uPoxa0BQK4hBz0OpRp7z4nx6bMpeO+82TVFGf1t
         8xDaz4dLpDp7jvtRrM9x6Tv8+XTzyw25N3RzDXjFnILK7Hc9u7evTie+jF23FRDsMcLu
         /e7UBZrvl8mZrL/ZB3JA8EPCVmC3QF7CvlaEEkqGmSVLre5ZRh+nAcfaSrnIVjqvzMJE
         jPG7qj0aLLEA/zlF/ltaA5IHWnWBI0w7S/+7ENQlKezotIVYS9Np7ls01svAnwEdQqXI
         XAyfoSI52Fjia2wmQ6Q+tHAFb0viod1qoXbIXrzFutE7GLxYG0bVl6tQdigw4t4Jw72Q
         eJsQ==
X-Gm-Message-State: AB4q+uF4oXY5TzSFlBJo/M6yPT2wqDNKa7vtpbgDz6V0RWW3NzZOd3YW
	bFI003DS6+eGLM+EMptNN4XDQI7+ma28E2KVwgHK0w74NWQ9zFoSGwQeOW5d2eFD
X-Gm-Gg: AZFdTZfeb6kFW8AjzObYfc0/fBrExeGDVLtUjqK5vYDohfck1+nNHvRfaO4QMevRBA+
	k4XKK7cMGXujAMt3RzlQryo9M/G8cUCj96UCCCIFTggGkYbwW6af4r4pQfph7KLDVgxiQvSp9Lq
	gXTwuKDRGDSZwKTfPlnC9HiU30dwz8g14kFZQF4yJgHsZCsDv4Vqv3VYshm2D2WxM34p0d/aGI6
	ioWnHspSTSl44VZohbUXqia4kvM+m4bs7i8cjpgoMQRkMQv4Acp6Ta98FO6Q59hWVL3XPorcXM0
	A4OGY88tFTiHiMGYfUESEjQ+EBahdCoGrQhnrWL7s2EuSkh4dAnn3V8SsBRJVerTfMXRcsk2DYX
	8BX3F0tbcgsE1iA+RVymnqBgbU7tz4riatpJzvLxfM744GBrJWWtDFmlbsyX8ARumPO0brYXVq7
	m4rgE4gCDzREuAc5SgA2w4z9UBvB2sYbWKPCpub8mpHH9uKhLJ6oNn1dbNInIJiLrWClFeuTLwf
	5vkLYf6FEpYROM1l+46Pd6or+9jypme05SHolgqWrFroSfpt4SVvoHBsHIzFRUY+fqm8gd52BQ3
	BZeMwkBzNXl5IRvdKEqWHiyNXITflFBAVHk/pv2CjgVD5UBg4n7Vf1qpjgdQvhw8RDt9a8m7E11
	CoeJ56pUo6OwCogGnBWtgXCCp7LimwzJXTl8cEr/SXdOGWG+FpSXUTF0=
X-Received: by 2002:a05:6123:2e9:b0:5f0:b99:af83 with SMTP id 71dfb90a1353d-5f0675a9a61mr649042e0c.6.1796937149923;
        Thu, 10 Dec 2026 13:12:29 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.29
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:29 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 39/39] doc/test-functional: List the test cases
Date: Thu, 10 Dec 2026 16:11:47 -0500
Message-ID: <20261210211148.3821870-40-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

Add a table of the test cases of each test module with a short
description, referring to the manual page documenting them.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/test-functional.rst | 226 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 226 insertions(+)

diff --git a/doc/test-functional.rst b/doc/test-functional.rst
index a50cd441189c..c2443438c150 100644
--- a/doc/test-functional.rst
+++ b/doc/test-functional.rst
@@ -583,6 +583,232 @@ To do it manually, when starting the tester will log a line like::
 
 with the location of the socket where the serial is connected to.
 
+TEST CASES
+==========
+
+The test cases in `test/functional`, grouped by test module. Each
+module is documented in the manual page given, see
+**functional-testing(7)**.
+
+test_a2dp.py
+------------
+
+See **functional-a2dp(7)**.
+
+============================================ =====================================================================
+Test                                         Description
+============================================ =====================================================================
+test_a2dp_transport_created                  A2DP stream configured over BR/EDR creates a transport on both hosts
+test_a2dp_transport_acquire                  The A2DP transport can be acquired by the source
+test_a2dp_disconnect_during_setconf          Disconnecting while SetConfiguration is pending, accepted or rejected
+test_a2dp_reconnect_pending_disconnect       Reconnecting while the peer has not processed the disconnection
+test_a2dp_open_collision                     Both sides send AVDTP_OPEN for the same stream
+test_a2dp_inquiry                            A2DP stream unaffected by BR/EDR inquiry
+test_a2dp_hog                                A2DP stream unaffected by pairing and using a HoG device
+test_a2dp_hog_restart                        A2DP and HoG reconnected after a bluetoothd restart
+============================================ =====================================================================
+
+test_adv_monitor.py
+-------------------
+
+See **functional-testing(7)**.
+
+============================================ =====================================================================
+Test                                         Description
+============================================ =====================================================================
+test_adv_monitor_GHSA_hhgc_hfgf_8m4x         Advertisement monitor with patterns exceeding 255 bytes
+============================================ =====================================================================
+
+test_agent.py
+-------------
+
+See **functional-testing(7)**.
+
+============================================ =====================================================================
+Test                                         Description
+============================================ =====================================================================
+test_agent_pair_bredr                        BR/EDR pairing over D-Bus, accepted or rejected by the agent
+============================================ =====================================================================
+
+test_avrcp.py
+-------------
+
+See **functional-avrcp(7)**.
+
+============================================ =====================================================================
+Test                                         Description
+============================================ =====================================================================
+test_avrcp_GHSA_m2vx_pw5f_rc8v               Malformed responses from a malicious AVRCP Target
+============================================ =====================================================================
+
+test_bap.py
+-----------
+
+See **functional-bap(7)**.
+
+============================================ =====================================================================
+Test                                         Description
+============================================ =====================================================================
+test_bap_unicast_transport_created           Unicast stream configured after pairing creates the transports
+test_bap_unicast_transport_acquire           The unicast transports can be acquired
+test_bap_unicast_transport_resume            Unicast transports released and acquired again
+test_bap_unicast_reconfigure_metadata        Unicast streams reconfigured with new metadata
+test_bap_unicast_discover                    Acceptor discovered and its audio services resolved
+test_bap_unicast_disconnect_acceptor         Acceptor disconnects, then is reconnected without pairing
+test_bap_unicast_disconnect_initiator        Initiator disconnects, then reconnects without pairing
+test_bap_unicast_hog                         Music or voice stream unaffected by a HoG keyboard or mouse
+test_bap_unicast_power_cycle                 Unicast stream re-established after an adapter power cycle
+test_bap_unicast_inquiry                     Unicast stream unaffected by BR/EDR inquiry or inquiry scan
+test_bap_unicast_desync                      Duplex transports desynchronized by the initiator
+test_bap_unicast_clear_cached                Cached duplex configuration cleared
+test_bap_unicast_duplex_enable_one           Only one direction of a duplex stream enabled
+test_bap_unicast_duplex_switch               Duplex stream switched between directions
+test_bap_unicast_duplex_disable_one          One direction of a duplex stream disabled
+test_bap_unicast_duplex_release_shared       Duplex transports sharing an owner released
+test_bap_broadcast_transport_created         Broadcast sink synchronizes and creates the transports
+test_bap_broadcast_transport_acquire         The broadcast transports can be acquired
+test_bap_broadcast_ac13_transport_acquire    Single sink syncing to both BIS of an AC 13 broadcast
+test_bap_broadcast_restart                   Sink synchronizing again after the source restarts
+test_bap_broadcast_earbuds_transport_created Two earbuds synchronize to one broadcast
+test_bap_broadcast_earbuds_transport_acquire The broadcast transports of two earbuds can be acquired
+test_bass_past_transport_acquire             Broadcast Assistant transfers the broadcast with PAST
+test_bap_unicast_set_transport_created       Unicast streams to the members of a coordinated set
+test_bap_unicast_set_transport_acquire       The transports of a coordinated set can be acquired
+test_bap_unicast_set_disconnect              One set member disconnects and is reconnected
+test_bap_unicast_smono_8i                    SMONO, audio configuration 8(i), at 16 and 32 kHz
+test_bap_unicast_smono_8ii                   SMONO, audio configuration 8(ii), at 16 and 32 kHz
+test_bass_past_earbuds_transport_acquire     Broadcast Assistant transfers the broadcast to two earbuds
+============================================ =====================================================================
+
+test_bearer.py
+--------------
+
+See **functional-bearer(7)**.
+
+============================================ =====================================================================
+Test                                         Description
+============================================ =====================================================================
+test_bearer_le_connect                       LE bearer Connect and Disconnect
+test_bearer_le_conn_params                   Connection parameters reported on the LE bearer
+test_bearer_le_read_rssi                     RSSI read on the LE bearer
+test_bearer_le_conn_update                   Connection update requested by the peripheral
+test_bearer_le_not_connectable               Connecting to a non-connectable advertiser fails
+test_bearer_le_connectable                   Connectable property of the LE bearer
+test_bearer_le_pair                          LE bearer properties once paired
+test_bearer_bredr_pair                       BR/EDR bearer properties once paired
+============================================ =====================================================================
+
+test_bluetoothctl.py
+--------------------
+
+See **functional-testing(7)**.
+
+============================================ =====================================================================
+Test                                         Description
+============================================ =====================================================================
+test_bluetoothctl_pair_bredr                 BR/EDR pairing with bluetoothctl
+test_bluetoothctl_pair_le                    LE pairing with bluetoothctl
+test_bluetoothctl_show                       ``bluetoothctl show``
+test_bluetoothctl_list                       ``bluetoothctl list``
+test_bluetoothctl_script_show                ``show`` run from an init script
+test_bluetoothctl_script_list                ``list`` run from an init script
+============================================ =====================================================================
+
+test_btmgmt.py
+--------------
+
+See **functional-testing(7)**.
+
+============================================ =====================================================================
+Test                                         Description
+============================================ =====================================================================
+test_btmgmt_info                             ``btmgmt info`` without bluetoothd
+============================================ =====================================================================
+
+test_gap.py
+-----------
+
+See **functional-gap(7)**.
+
+============================================ =====================================================================
+Test                                         Description
+============================================ =====================================================================
+test_gap_adapter_identity                    Controller address, name and alias
+test_gap_adapter_power                       Controller powered off and on
+test_gap_discovery                           BR/EDR discovery of a discoverable host
+test_gap_discoverable_timeout                Host no longer found once its discoverable timeout expires
+test_gap_discoverable_power_cycle            Host not found while powered off, found again once on
+test_gap_pair_remove                         BR/EDR pairing, then removing the device
+test_gap_rfcomm_transfer                     RFCOMM data transfer with rctest
+test_gap_rfcomm_power_cycle                  RFCOMM link dropped by a power cycle, then reconnected
+test_gap_controller_mode                     Controller configured in the BR/EDR, LE or dual mode set
+============================================ =====================================================================
+
+test_hog.py
+-----------
+
+See **functional-hog(7)**.
+
+============================================ =====================================================================
+Test                                         Description
+============================================ =====================================================================
+test_hog                                     HoG keyboard reports, with or without SCI support
+test_hog_mouse                               HoG mouse reports
+test_hog_discovery                           HoG keyboard reports received while scanning
+test_hog_idle                                HoG reports still received after the device is idle
+test_hog_restart                             HoG keyboard or mouse reconnected after a bluetoothd restart
+============================================ =====================================================================
+
+test_kernel_testers.py
+----------------------
+
+See **functional-testing(7)**.
+
+============================================ =====================================================================
+Test                                         Description
+============================================ =====================================================================
+test_kernel_tester                           Kernel testers (mgmt-tester, l2cap-tester, ...)
+test_kernel_selftest                         Kernel Bluetooth selftests
+============================================ =====================================================================
+
+test_mpris_proxy.py
+-------------------
+
+See **functional-mpris-proxy(7)**.
+
+============================================ =====================================================================
+Test                                         Description
+============================================ =====================================================================
+test_mpris_proxy_playback_control            Play, Pause and Stop forwarded by mpris-proxy
+test_mpris_proxy_track_control               Track changes forwarded by mpris-proxy
+============================================ =====================================================================
+
+test_obex.py
+------------
+
+See **functional-obex(7)**.
+
+============================================ =====================================================================
+Test                                         Description
+============================================ =====================================================================
+test_obex_ftp_list                           FTP folder listing over the D-Bus API
+test_obex_ftp_get                            FTP file retrieval over the D-Bus API
+test_obexctl_list                            FTP folder listing with obexctl
+test_obexctl_opp_send                        Object Push of a file with obexctl
+test_obexctl_opp_receive                     Object Push in the opposite direction
+============================================ =====================================================================
+
+test_tests.py
+-------------
+
+See **functional-testing(7)**.
+
+============================================ =====================================================================
+Test                                         Description
+============================================ =====================================================================
+test_formatting                              Test sources formatted with Black
+============================================ =====================================================================
+
 WRITING TESTS
 =============
 
-- 
2.56.1

