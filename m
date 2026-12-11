Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005905;
	b=ggUS90QyOfIIeSibMPV9mmEBdFb854adXBN9BJ2YxygS7QxLpNhfL0A/V2PyX01vvSh5
	 OtHq3fnq9nf1KgMC7w7JcBlcU9v9noEFvaSH8PCytKfEjpeDRHd5wp+MvMVP6Bc1eC8jO
	 1Bnlvs76AdWoDiRyQKDjphQnYhXWpOqN/j6i3icDpiU4Z7xoD6nCx+ZrmHdcZYUYfRh/u
	 ZbzZVNrB12k02JfMYVh7lPSDgxjmBwmgRPZ+iXwuEiv3tmsIVECOF009GLZbmkntbo7qt
	 SBLocJrF5Is32sAMUbNlJYHTMK61tJW6Z3RCMFtmxjB3vnWsVsxPAdAbnVJv5jkLavw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VzVbT4yH9x4VHTyhHfBrldQ8rLqkUJqMf54/ReyLA8w=;
	b=VmL3sehg4jXyrZHmEi7jYr2Q4Jm4vlRRixzqHdUnQj9L0rPuxVJtNXpFaKUSSvK8FpXL
	 Aps7QT/P1TPVfg0vu5E7NE99fbYR8PerITiGuX1976zsVjmFk7C2BS3EzTfjuCcpwzNIg
	 F8I9K/84bE++/z9b+EsaPqvJD2d/46GwQW9nZaVCNts5K58QJugsONaiKcEH2EfiQYsL1
	 fsGd1x6t42UPqJqiqn0sWvKGimtRKCPqyvH/A3grfQePiRi+1A7F3XtBNe/T4QBXIKfIX
	 iB/Rp3Nis1VexNtNEAqbS696N/BpZ3QNVg2z3R6a2rT5pAgg+1i3FHBFEVLsFfaAORA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8A06mw0;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C555606A33A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C555606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8A06mw0
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-99f22e15866so637231241.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005904; x=1797610704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VzVbT4yH9x4VHTyhHfBrldQ8rLqkUJqMf54/ReyLA8w=;
        b=Y8A06mw0XR7810sEnmet4fxxlK3K2DLyXwj1e7x10Ci84xckQJvf0MJSmXRcvXLwxu
         XNmYyXTzAM7yETk2cjR0yqZyMiE+Y6N0wNyOF+Taeeik1W4DixvtsbCwoHdF+Kg60PkB
         aGFCPjaysoPHNOh8V66MsJTeowWoDss/IofV8pVBvtxIHitSemqyqKamKSmxkUPC5KAD
         js4dwuR+Xpzh7a7gKkeWuUbW/BBoaU1RmALBPZG2PqtOxyHbYW5XJb+4/hOx8vPRcZRd
         oqVL4b7gZ6X3hg/iAq5QALX1HXI12vAZNg37PTawG4DPc0/Qr+YGJ5sc/TJeR1eKST6F
         /Iiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005904; x=1797610704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VzVbT4yH9x4VHTyhHfBrldQ8rLqkUJqMf54/ReyLA8w=;
        b=NfNieCJtRidMN/PRl6DYKc/O7Ipy8JRHPZ95E+kAdvUhZf9l1jQL+i17x6S7GvqayT
         4loPPm9t0Dj45mcA+GcskKdcm93DaAAcvPVJ0sQISRoBlBZZPjKWx50lJG6Mm4UYZWyW
         sQ7Rgtw3oEdCnH+QKfPw2fNG9HyG02mrKSMR9FafL3QPYsITJJpY6HvnJs4CMzxe/VPG
         6fXqRrUORZd0I6HXHHSZaT8y9CAjipDWOtdgeNle3MYACHQFKh38fApQ0GJEoAtUEYlb
         4PaUU09Zix5irZK866m5ryg33D5Hwhhhrs+wYTHk2nJQwsZSMcbira8cyNQHatETIs6T
         zG1A==
X-Gm-Message-State: AB4q+uH7VcpUcxnABXDcsVLO6CVcv7LMaqjuGE/b6icQMjCPc3MX/acb
	huAltmHhiWLI0I11L2TFOo4NvfMJeyerMG9+0cF3rDZ8S8Tu72eJkaxdXIgJ3hU5
X-Gm-Gg: AZFdTZfm2yCk67ogIJ1/yLEp4MXLPR3/elz5ATWBfDfMFFY4UIE2S89sGkerl6KDoUc
	QsdLaX1tCym6rvVZErktrI9ndwrPpnk8TLDogZzQgutMxWV8PK6hGOxjP4Q8Mk7PfQGbPyVus1c
	LvWteWfzXBpjBgHCQkfXdE31pXAEfwAlDv3Lj+RKKggklJ8gvof/9bTS6ryShtqXKEA7t0LNcdm
	LDsjFCFkTBUp8koxOZ6Q0kSQkQZ1jYyp7DG87LVIcxdw3HDPAEjDK7nBQ5mIScOmubcwyQhBvsb
	jV6sPaQiPbuwPA6gX+EmttfCQ2337sMGlrXl7Ge0BVZncDzYRAUgRt6Y9jbNzvkKAqBgR47G133
	ixMr0Y5JmZWmG9x8/p1rBTI1xqmt6DnWscvqmtpU7+9Jg0IA8mASalmpNcAGtL5ENteBqFcxZ+2
	UItJQl/OqEAU4lt/Xwjme4+EtVFSUzUkbtPEmX+0xfxYrf7IRAuI9I34dQFH2TwZry88BQhDFrk
	q2gVyvIHxmgnmCmua4PnU1M/4DiWYc/NYxmnaITGY9eeK6hLdWce98d49rvJwJpxe6jJCn45QHF
	wgtnmVPYHK8z0kldLODNwIgflkZTIpdDhD15XvlzzEVTHHVPPfgDpZvecLHKT9WFMNdZjLqaL2E
	uDJrTY49rY371FWKOqPkssxK5uOOrBJ+cdLhbuaN6yhEXK1h14qXQ85Cd
X-Received: by 2002:a05:6102:41a4:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7db73295638mr2581835137.25.1797005903791;
        Fri, 11 Dec 2026 08:18:23 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.23
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:23 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 39/39] doc/test-functional: List the test cases
Date: Fri, 11 Dec 2026 11:17:43 -0500
Message-ID: <20261211161743.4125097-40-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

