Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849466;
	b=fe4jFXU63ZMlyrQcaRZsJ86IbG7ZicusMKuhyOJR2wMzBj5xCTmxWvHYGayRiNsM9hYJ
	 lgg1TTK00j7IG7eSBmqVQMgHncWtcR6T1CkJqWV1d7vijcsjzCu2oYBMeo8mqU4JPFELh
	 wO+iKX209/NgYZwZprlDCxNvTMML9eJ1nxyLAurpEVEaFIJ0TbPQ/EI6y5qSBWHW+XT1y
	 I/rClmQPKZ0/dorap45xygeFfgXN751lGRC6FQsYwYYAQuDYY+hhtL+a3/LYJmqx4M3sr
	 D6Noc8NZ1ngy4FyL6+NmaNbjMxwqlkKfgZeNfFfcp4K1mavzITPaoH9pGy0lBZZbDyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n/TziIjmg6V6pCWNL6qK0Qp7aSKMsw+ZUJIaWBG86TA=;
	b=wuohXyrXeVCzlkE141VfeJuWYRB8Icir9u1f5DOVX68fjEWGYzsetWs4RJqtPmDUYiOY
	 oUGREAM1ghN0onjXTEIsVtL0pUCRA6SkuTA6HD4iDuupXwiYw6dd6cB+pk2m/QoEUqKox
	 CuB6AQ7K/oANunGwg7LF7/c4cGAbveJYu6310FHgsbnH7bSqg8pH50qhEJ15eeDqRspFg
	 +l61hFeVkVhTk7gmVnl6n7kXanMNsDKPCtQ1ltiNm6o6Fvi48VeGvWIhP8jRTEs62oCSB
	 hxEBypbvlhP2ukpjfjwpw0gRoZ3aNxZH6bixG9YnrQroHHShpxgQ8ajNHJPoqmVWXOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQ915xxj;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724FD606A331
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 724FD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQ915xxj
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-99071945aa7so617761241.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849465; x=1797454265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n/TziIjmg6V6pCWNL6qK0Qp7aSKMsw+ZUJIaWBG86TA=;
        b=ZQ915xxjtmdlrKhpcT//hjJpJLPRYedwNqEzcWnp2p3kTz/wi3ZRaaS3KQlp3kHPEQ
         vQml7nI2oW1k8PpDpu8wpb4YY3S16x1ChG4CxpOteFRZxcH69wj+hAMQjqviR9QupLl3
         Z6iscyM4euyfg2HOqBj32rOKfF1dte3+QTAwwgubUKZNznAvPl3ShWimntBmLHn2B1Yu
         iNrA38uo8hP7b4O9uWlifaWMJzBbaB4d7iNMxWSNpAwf48zKdcwsC8QIWObzKr2XCTar
         8jdnEAl2SN03+ly5TJpCrLNav1fcs7LHskSeShweW1G2KLsoGx/+I0hA2YbEXRz3jX2n
         9/Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849465; x=1797454265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=n/TziIjmg6V6pCWNL6qK0Qp7aSKMsw+ZUJIaWBG86TA=;
        b=bUMX717Ux52F0nsYuxa7txXAesnJgAWBppjvHiZ34IYMm6aUD8IZG48zzET117WBjm
         /rGnulrrSanu1b/PiiOnC7Ex+PlEXTDlFgbqxpsW7yMtFGRbYxn3+/K0vXPYdnVkpA55
         gdqwXakTwWCWXXiK7hCqtlgbV1c9KKXYmnP4fqC7E4QOZBKra2ZpuZw4nelnFODu3q78
         L91FlTnhN86SgmkMf2ypbzl4e3m6bns0WM9wm9oxd2eoDQa5PqFL80ocfXV1UqQUrFkZ
         D9iBtABfr01DgIqwchaS9kB9nZg1yl2NOSJ7P7Ug39ufhJEjAocPRnllud35AFeiGZ8n
         fIMg==
X-Gm-Message-State: AB4q+uHt6NXDTy4qndIdwH/aSqPvKUpwuaLmJFBiNl/o4MZxpEESyzWH
	EC74Ijj0UVEFVao74dCj3IgFY9oSxx5JdkQ+7QvEO1J117Or2f/58nGi2h0big==
X-Gm-Gg: AZFdTZc8bJGnnUGGAYIA0wEaoskv73uvYVq82V68S+5/IIU6ve+KNGaCLUD8uFQHJ3y
	44EaKgV3YUb9ma/6v8lZ5IQvEybdqVJQDowmuii0bIi6bS6XFBl0Ip8Lh23uMkrizXP84t/kXmd
	8cbWUyI/Hp4kaYfOl2CfEO34B5MeOZy8K71Kkzc9LF+DXLHLLjHbkohUDmO8zXkbZmASEtiIkZp
	u08VEIbV6F56XkNQmIajce5hBBsgBnH5Cfy/g8bFtWOgR7NUp7u+iHzczHqC2JFR3AmSXfHgQW1
	X4e8iAFO0lLG3s+6IOUwdYg/ngC487wrxFCwTehIYKi4sqg6oUTD2sylPEXncbMm3nabNuV5TM4
	kZRhEOwK7WI9YvrZk/Rwj+fUZfL3Ju8WmRGOBpvRLTM4zYJfSVbs7X7zfa0heTiIq383jw8ms25
	HeJ7ycn6Anp33UQ9SyVCv+cGmHqViVrGhgByshcCff18Jg1TjM5CHmkn5b3pMI7zwkflrYvODUJ
	5TSfazyEaXxT9wG8DtZdRC/SG5T5v6f49o8KYGGnIuLCYGYm7/ACHYFtQQlmAW1Ym5A0hcllyE7
	2zroUMvv49TcrR99IGsuYpFkd/aQhb3RhzqenEmpcJLQ5N/S4wwoKgq2m7D/kxnjzrFZYQkWrpY
	j4HNFDZukO6NKWoBUmd6DEM4X6yh6GYmsxhKD6jMy/0NxK5QNayY8/JG6q6iTjS+lHcCwk16Ewe
	cX
X-Received: by 2002:a05:6102:5088:b0:7c0:c6e3:3b88 with SMTP id ada2fe7eead31-7db48fc002dmr1745516137.28.1796849464854;
        Wed, 09 Dec 2026 12:51:04 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.51.04
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:51:04 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 17/17] doc/test-functional: List the test cases
Date: Wed,  9 Dec 2026 15:50:37 -0500
Message-ID: <20261209205037.3312681-18-luiz.dentz@gmail.com>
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

Add a table of the test cases of each test module with a short
description, referring to the manual page documenting them.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/test-functional.rst | 217 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 217 insertions(+)

diff --git a/doc/test-functional.rst b/doc/test-functional.rst
index a50cd441189c..5f429483a37a 100644
--- a/doc/test-functional.rst
+++ b/doc/test-functional.rst
@@ -583,6 +583,223 @@ To do it manually, when starting the tester will log a line like::
 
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
+test_bap_unicast_hog                         Unicast stream unaffected by scanning and HoG reports
+test_bap_unicast_desync                      Duplex transports desynchronized by the initiator
+test_bap_unicast_clear_cached                Cached duplex configuration cleared
+test_bap_unicast_duplex_enable_one           Only one direction of a duplex stream enabled
+test_bap_unicast_duplex_switch               Duplex stream switched between directions
+test_bap_unicast_duplex_disable_one          One direction of a duplex stream disabled
+test_bap_unicast_duplex_release_shared       Duplex transports sharing an owner released
+test_bap_broadcast_transport_created         Broadcast sink synchronizes and creates the transports
+test_bap_broadcast_transport_acquire         The broadcast transports can be acquired
+test_bap_broadcast_ac13_transport_acquire    Single sink syncing to both BIS of an AC 13 broadcast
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

