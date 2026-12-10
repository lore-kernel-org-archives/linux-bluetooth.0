Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921450;
	b=YjLxBC+1N+w9cfq8hpq+u4UXi7Ty9pHZOv45xr6397i6Q0YwZsGT5l4wVO2q5qAO+9Mg
	 tDMEpSoM1VgLQTAGsQC/9mthhfbeZ/vtiZ4/gg6bE0tQ1NkXdsMK9XCyD7PwFeBnKWKSt
	 XKCs0pm5VJm3voPOuVLvlSg5C4YEGkkv+/sdFDC66FTfDtsV6ogADeCxTblfboDIPuByV
	 Oc7ZEBnD0ky98uqEpACyig5jE/WeqeWdbhZIP/G8hXqXb8cCjZmh58t144Rmiiqvtwv5z
	 cUPJm+8D8tUtqqSZR2Re8FjhjemKD+LylQ9xnG3kV/VKxhUEqECwCAu/+cBcbET4H2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VzVbT4yH9x4VHTyhHfBrldQ8rLqkUJqMf54/ReyLA8w=;
	b=LTQLUDuv7VgtQQJNOrszBTV2FwHHtnkwb1I6dyyyW6lYqDENBxt4oN9PN8PeeksnZz30
	 4F2niZ9xsCAT0ypp4klVDv7aDkUevVcqwjkdUFWIYKee2KecS9Iz6wz6LwpHkiMSBUF/C
	 zfQ0C6sOdgWHVBVJkh6l6rJDLpn8mMelNtWSJn8+mSyR9AyAZWgdapHV4C0hGMoGWvI7p
	 2xA1CfQKhzK6bUXkH+L/1kQ0rk7sch7aIUwLp16hMbXlt0rb+jSzQ55XneClkv62SSuJ6
	 5VMDeTrJw70WWiu9KrPcyNJKrtA2vFqYBlnluouuEEtRqJVtHfRu0N7kZFNprcQ0rDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmDW+a3Q;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D267C606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D267C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmDW+a3Q
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9a0f2916d29so272544241.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921449; x=1797526249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VzVbT4yH9x4VHTyhHfBrldQ8rLqkUJqMf54/ReyLA8w=;
        b=lmDW+a3QCqifboJXQoUislLZcAGQ9wQrdc0OO0va0+SNP8Ip647zlS3vjcEtko0TK5
         x+HYblsu3vCN1M4cg+1Eaog/DDnOPeHijzt3HpHt5pR68DQ4NBlGp6MKfRjCxip5yOSM
         K/HvcMrFKjbaTAwj7xYiJe2FfEaf+4z5lrfZML27/7S5wBvk14PGkYp8rtDPJGytj3uE
         0m1PMkq7TLhn5OOGlhqTmNqOdgbjy3tIEFHxFW9ORS2aRwk85cGi9Q1I9Do7C2UZOP/E
         xRmYUNXRHenDspTFdM8ehonNgBeGXiag3Sk2aXWqzUVAGP0KvDVeGt7Sa6pKsdnDfE34
         Z3CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921449; x=1797526249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VzVbT4yH9x4VHTyhHfBrldQ8rLqkUJqMf54/ReyLA8w=;
        b=wvDILi9WCv1UCtEM4lZjMfGPY1EMMmhbjRuHJyMRDSU7z3lc28e4AGw6brm76XKqT9
         UXIWgINxNnCct3bE2ALiKHQ251j81QIarFJ46WiGYdJ8/6pm/Ln+0W5/fvvsuaevFQku
         M6E5mCjRWFxhb7ddxs3Z/NlAtFhpcbea97t0v+Pt97lYG/7Tw8/JZscvpUj7MwzCEm/X
         kDYjsr36Tp6iTn+54VUIGGtN6uIkhEbWCRef77m/M+q/g4XRoL8K1X9uUGHlZkGH/J4Q
         v8eg0NTZrbRizT+N6FRyuKFofbb8ni8RCfk02jR7MR7gb8Vnqf85i7WsJhpOiTMUY9uf
         hSGQ==
X-Gm-Message-State: AB4q+uFMzrb2M6yuronxmdPUU/hkfSzT4A0lqB1veR8gUjlujzSDwsJ/
	n0KrqaXjaUuPJD08BwEmYnt0gztYxnLS/GVl8Lz0FVHhRzULvLlCCIlC4+K50IT2
X-Gm-Gg: AZFdTZd8uFaOTOdz0zfgACQtDVE5XDitj7Oo+s/xfcPWIMEQN3lsCyP9hEo3eZ+FHEu
	wXSDlV3dVd/FpqiYUoRbMplLpZdQ1ynJYOcBZhwIqSdjrloXoiq1I05X1bqadircoPTkh897Lb7
	nrTAe3lLyINJHswvrxm9lnEcsPoAOhX7VgP2k17RSquehrVtgpxEAvqWE422+fqHntIYAnySoZA
	73bXEMi6G0oftsgFajFnV78D96qkA4832zzj8PtURWn1HgV37X4kgMxHjCinSVhV3CqPnSQvfnc
	X74CDBjspSuRXHQNBtT68jkn7OZ6d6ddA0ee8BIOrXICe1wy7n58vy9pDUFO5OHRqdBfBzrFiBZ
	Nx7hRLLsdvm0m+oCPjD/6zL0ly64ahu6vn3P6GoGziDTFIvmAYqV9kEDAIs4nQGmXFoxW12b1Al
	UAcbgXZySuKUb/GRTOaPnOOriaUbookDweVfkUZfdwjS3CQJ7Dq2EmeE0bBmq/bVo2y1qs7pY6f
	JnAlWeItB+/UwXDPv2elWM/GNJfOzDQD76YqqVXdWn4LQKLVKdUiI1AkiGPA93obH0TF/GJzLaP
	4N7HP1bNI5DU2Dz1lTkUAWlmoa+ypqIjg+07AxahHFyfCnaYptb3M3zuW+f3O32jGOp/7U75vTs
	pbrqKEMQolauJvegCL+ZFFBEvxgaJ1wEvRHHmqu9MtbbcUVkpXsh2YsE=
X-Received: by 2002:a05:6102:548d:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7db48e1e598mr3578954137.7.1796921448304;
        Thu, 10 Dec 2026 08:50:48 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.47
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:47 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 39/39] doc/test-functional: List the test cases
Date: Thu, 10 Dec 2026 11:50:03 -0500
Message-ID: <20261210165003.3579200-40-luiz.dentz@gmail.com>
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

