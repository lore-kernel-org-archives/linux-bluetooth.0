Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269619;
	b=JVwdV6w/lZ3R6cpvH4eMMor7R64VvvfSCukeKE93ciwTCB7PqPRd86DB20PBqTM0j5ww
	 jAI0EaSbycetOWfVpjAYeAFRrDSzTIjyRf123i11BntLUmRWHy75nWtkinVsSUnd8tmVt
	 kXW+nWnalT04EXOEJWpXwIqt3jpmlnCjzVVHwxizozjHZNh8Vb41j1lHneYY6DJrSV3uA
	 I1TWM47Bl04mObVl0TqrunkE3QFa7QJvDZOo/1XZrbIA5Dam0OJwts2n1NNM8MKp2CCVq
	 ucIZfIbgCW83Zq6a4siwzhRpIItlZrbcY28gw/li6feWyN9NdVDO1MbywJ6+xdeOqSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O7phqLSwEtJcP0qJNoXLbVvCFuLUR2gzy782D9dUA/k=;
	b=EyejCfNKHwsw5PCd4cyWv5RscPuzYZUTiMN9DNwfyDw9Kv09qvp6ByXUVNN56+qKa4fF
	 nCbC6YUa3f2QEhoqaLfduCndwkrMd70xJia8X+qNiZqL1lXk177ubUKlc4DtfRfXBYSOi
	 f7gVWSZclAQYs6Qz5oF/YRuYhHrjn0nk27w4E+Si8QHT+99ClmS9mI5lcR0rN6CHRdN/5
	 h4f604Y5Tr1SoeRCXLgqBBucRooEPBSgo7S8UCXVHGsND3546vuQPrxTqrDOrmPAeIwUy
	 xcU/B/Qvs3oOYg1zdDX3ql0UQNb44k98OCBRfD/YY6bPbNmVOcrecR3VsZmvjDtguTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vsAVt0OP;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE312606A336
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE312606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vsAVt0OP
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7d2bf046ceaso2049110137.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269618; x=1797874418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=O7phqLSwEtJcP0qJNoXLbVvCFuLUR2gzy782D9dUA/k=;
        b=vsAVt0OP1YQtZqupgS+/kZ5bDTmKDNNHtHmf6Do4e74bBpSvnUbDPJfLD5LITZ2Mar
         zSlU8tZxoDe08nx2NUOZWgPZHPhTDuKNYtRaCh6bUVHAQ3zd3WZF+cgUCrT/GD5BVqPg
         A5F2CGCdLB2E4HJzABD9kgHJV0WIZe5d9sF80PgHy0HIsKalfPj5ReZSGXHYFoutuTQ0
         wBjsQWHBdeDun/+mUjEEWxk1jtaA2/0y+9ODvyFlxaSuJPCSkw9Id4AVG70BZ+K1bPf5
         /wJ4ipHM7QJem3KdILQ8JAEBaLxQKLPjOYWMWExOfcshkIJlqDE2mdWO6Sd2UzQkoDIt
         qVMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269618; x=1797874418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=O7phqLSwEtJcP0qJNoXLbVvCFuLUR2gzy782D9dUA/k=;
        b=qHvQN8t5adHNqjGEx0+FjVqCryAEaStz8wWa+jU0CEhTGLL/oqdM+CJgK+/ZgPtwdZ
         RPhqFNXwhfO1Ii/TNGSRF0QxOIsRvkj7VaKhwLzjchBksYX2VXYuRFOC8Ic/yb2l6Iei
         QtRsUqRFXCNkoJ0+WAgailNACJ8ZJI9Qwtd0rq4KjfUI/DfCxw6P9PvnH5NWsqIa+5lf
         aCn6mXwvrVPtEtelqVk5+Mj23VV+rT57jMibPBZmc7zIgl5fpeTYxCFRKajIACi4ZzAy
         Z8Kuru1Byst58c2T1cDoqJvfhdRpTNSKbt/G4fjRBOop24ae/l38TxEkmA7L+vdwuoRy
         Wj7g==
X-Gm-Message-State: AB4q+uEpD8HXO1bqhXv6rRhyagNyDawA1rvLq9LWrmCPdSh9JF/DgYAz
	Fu8rTb4qx5BtlG4Qc4uqLgARonwtEonrGXrWSD/+OjQW2pVtSC+6naOFX1y4bslf
X-Gm-Gg: AZFdTZca21SOUu/VC59UagVuk2jjhQ6vBZ5HLNZI5BfB4P6Phoe/kjvsRWRJvWhjIYB
	KiAnvhf8sYf01hYm4r2ejtpH/dor6gtzIFVmoMF3u7jdQ/LMJSesHBqhdssYwuNgh9NXHbDodi9
	MpGSVT8Fpws7k3bo4MDmNM2HYwEtZONEgDgyUHhSvMwbg6E4yD529X7whtXVLju2M3bDIP/ZXgM
	GJ8Vul4QT5ftoks27w9K/MNS20hYpUDWrJO18EiUWJqqrA8/L5PiVnLxCRSBXJlqhcDpVVizBKQ
	fuTH6xoD1/Z0065ei6uhG+viFh3ItYKm+7pSTDb3mF/S86Wdh1w4OFeBkQImzKkuo51fPxjzWRl
	hdkdUXDMuEMzUPJtnuTvo0f1FrB1f+rbAjl9gcktTtFCPwPrywkV6L++Lgh1JF9esBgI5HsuQJb
	VrsKdo4Wexn7OhknCgBa3XoedXQeeBYZwAYcaGywsgse97vP8lGjQMECLNlOb2hefpQezkqTPi2
	V8pN0q8EjlQ4bTx1sPsvNKxppIwX+EfSk9NX09smFCoYd4CqErjhP4QPCVVBazh1py3km0HI3zj
	2N4rkAM4PJx9mn+c5ebhb6Us4EwEOH0s92shzgdZJdgomiYOTQXHiTSdCujRtfbLRkVqa+y8FIk
	9jvDeJwAm+QZN1ZxWzQl9UUKVqrzUO3QRw0rXNrHgxWx7MpFzfaET7wXOXDp/sR70xxlMkO3UXH
	Be
X-Received: by 2002:a05:6102:148c:b0:7db:320c:8f2e with SMTP id ada2fe7eead31-7db88d23e24mr4645317137.23.1797269617643;
        Mon, 14 Dec 2026 09:33:37 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.36
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:37 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 39/39] doc/test-functional: List the test cases
Date: Mon, 14 Dec 2026 12:32:54 -0500
Message-ID: <20261214173255.1070867-40-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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
 doc/test-functional.rst | 227 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 227 insertions(+)

diff --git a/doc/test-functional.rst b/doc/test-functional.rst
index a50cd441189c..8a39c0e9716e 100644
--- a/doc/test-functional.rst
+++ b/doc/test-functional.rst
@@ -583,6 +583,233 @@ To do it manually, when starting the tester will log a line like::
 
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
+test_bap_broadcast_restart_two_sinks         Two sinks of the same BIS synchronizing again after the source restarts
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

