Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937128;
	b=ZSwfeyjMfba0qH0/djlY0e7uzke3XP9QoifwWRo56No47QSLFdCFRx+LV/9xHUP1oRaO
	 w6dQ9G+DxIEPILNhzROtjMKsnG3NBl+ZIHgTsBcLZvaL68T8WqJPIvFXTkWzn/WqnTVAe
	 oubW2EPvu7B8e5n4RsVQADILcSqYbYWr83BbjoNgH1rQkOcJpWUZAd2kb4Gfd4HBwxX2o
	 OnfPN5plbSLcUdX5UVFPFFTkLlG46CcT5bAlzwo6BZSHaYNkOoABCvVSmPUN1VX6NtE2E
	 EGEdYgrEj0UeToFwZXuXYFp3T9W8YgEHddrL1Q9rANZgN4cBL7xGudfPlRWzo1X0ZVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
	b=aPgUB31v0IGOwQQMfdbeLWKymgKAW32MMKLNZ9DHMOaayludAYxi15Frp9DFPQq6h/ec
	 OzRP1HNUh92xvvUNWC8hVb7K1NCAUyRu/3/aAkCst6CG1JLzU5VWBgNYSGVv3qIBT2YPo
	 K6peyHKvOTzcmSi47IqwDiH1XiQx8xy2iyenz8rVkNPneLIKaj/p7CwhKKs+xzq9G0BTY
	 YnwpITwSW+l1K7N0C/3il5gDxNYezior5dX0SCduhil27/00n9lAaE2hoV/obt7iw/XCG
	 r/2A1sQyVDpZLqnb/2uPiRBusVcr/2JMdX+dA/gYY++nBeH/OV+sprQLTTtYWb7Gsfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDRWbyI0;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D271606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D271606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDRWbyI0
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f037541aefso90521e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937127; x=1797541927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
        b=vDRWbyI06guhCbVcrw/6jdE6Rn+RjhnpbGQ9B9gKT2uve40NSOmjickiNkjcE31Psr
         ckbmJWzkitSgpPmhD8Ij0UtVxA+jDpK2owPowtMR5qjcTMpGlkzcrAsELcBlCDhkhD9S
         RDKgiqT8FHXVq2+dS0cPjzEHOJXfDeILvhXBhtSm39eB9Fqu6O4EUMuwzhLsIKR4km6p
         zP3brEvwHfK6mzGrH170FHZmPRDd2WBetN/RL8utRf9/kvC7E6l/QtCYUCnmJQzx8XrZ
         UkiIUOtpLlD4jaNNzThEt3EiyLY7JO9MsKoT51nfbUp8Dmikzi/v6Rk33UXQgwOS8xZw
         F77Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937127; x=1797541927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
        b=anZTARqNJnhrxZ3mGk1e9OQu6EFOxw06xHjM0fB+ngpU+B3Emn0NRJ5PkP+32NHsJ0
         Nwnsyhkv7fNxLfD5X7fbGdeo02oudlsDXJXx/2UwZuPvT4kraXUZDG4AY/i+BW8CBMfK
         y/Jb9aysRVBEoQMd0qFWh3tru5yumWkP5QkNQn3t9wdxwDfxct+EUcsB+QDW2LA7iz5b
         mP33PPvihiyQcKlmtfUGUw/4it2DeiLJBmMHjTvIoURt9MfpY7jLDnQiDN+c/WXUho8u
         HdhqmTfvpg9KUK6gGkKE1slbW/nodPUwm0eSiY5u8XxLG2++6WFEV69VXSCW9nhK0a9R
         rB9Q==
X-Gm-Message-State: AB4q+uHV1j47UOtO4nd9rNIl+eAFgQzWdlC2OB9Mh4yADFjwtmsekWIf
	K+ZwwB401/G2ACQ48SWOwzPTBFeDoRyiA03GCVTfk92AX/L7rjNyiFedxKBjcdJ/
X-Gm-Gg: AZFdTZcQAqkK5nKKMWn41+sQIxlXs33pR1ig+wcVE+kTg3GT8QIJpgKb+JhvnU4PVf9
	pXIfyIPXqhaJzd51z0Oo1A3HnlXfFxyOLX/odcmAENxTlc687kGUVYr3n7DFn/lltzz6sAujrn5
	vkgQVEmpRIbRz5kOSp/jJJBlwcBZGBV3f+3U3lO1jKA7/KXN8cNMx5CKnmlPtG5ZBNxsxSTeYe4
	Z7OuB3Zrv3lNOND3UD7aot7fPAai3f2vfiR2qShD0iHMOiMGbWwwsvhX1YNo8tjDWxZGtCtOeCO
	pDeS96qa4peQeIsMDJidLRpa64NhXBv4OQ479j1EEmssBrUEAm5WQdbetsXxm1mdg9Q2pyPRUkM
	MIgVZfBkZN62Wdl7dn2FS3ZZhC9TH3rt+pcqzc+9MWzP9scF7cHxMrMdgw9Xn8RfnApFTGlLhqW
	OWFnXczEaLYXEWrjKg/6iSF4cf+KEBlimfx2GVvAbTT/XmmRVWgmieRxLNJJw7NEyzGt8IvOAdu
	qcU7Q1TtZhoYRuE1Le42aN011ouYseNhwRFvwgC7LUCnRGgfPWCoEolg1nkvCnwg5V219QLIr59
	zPks0qx31x8XDTF56mASXNWW7/ZsBIfQl3gJ2WwzzHwXMkgFWrcdi3t9kDFYxDd/gKn0KwckIhy
	IPS6x5VlyIdZcBPIlSk9L5Ghqbv+OS7xfaINy9DinyOREONq14sprwSc=
X-Received: by 2002:a05:6122:548:b0:5f0:5058:ec76 with SMTP id 71dfb90a1353d-5f0675f19fcmr576995e0c.13.1796937127210;
        Thu, 10 Dec 2026 13:12:07 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.06
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:06 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 11/39] test: functional: add BAP discovery and disconnection tests
Date: Thu, 10 Dec 2026 16:11:19 -0500
Message-ID: <20261210211148.3821870-12-luiz.dentz@gmail.com>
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

This adds test_bap_unicast_discover, checking the audio services of the
acceptor once paired, test_bap_unicast_disconnect_acceptor and
test_bap_unicast_disconnect_initiator, reconnecting after either side
disconnects, and test_bap_unicast_set_disconnect, with one member of a
coordinated set leaving and coming back.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 116 ++++++++++++++++++++++++++++++++++++
 1 file changed, 116 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index c22e5c134964..447c616ce114 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -583,6 +583,96 @@ def test_bap_unicast_reconfigure_metadata(unicast_hosts, metadata):
     )
 
 
+PACS_UUID = "00001850-0000-1000-8000-00805f9b34fb"
+ASCS_UUID = "0000184e-0000-1000-8000-00805f9b34fb"
+
+
+def info(ctl, host, patterns):
+    """
+    Expect each of the given patterns in the info of host, listing it
+    again for each of them as an expect discards what it skips
+    """
+    for pattern in patterns:
+        ctl.send(f"info {host.bdaddr.upper()}\n")
+        expect_all(ctl, [rf"Device {host.bdaddr.upper()} \("])
+        expect_all(ctl, [pattern])
+
+
+@unicast_host_config
+def test_bap_unicast_discover(hosts):
+    host0, host1 = hosts
+
+    initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
+    acceptor = start_bluetoothctl(host1, "bap-sink-lc3.bt")
+
+    acceptor.send("advertise on\n")
+    acceptor.expect("Advertising object registered", timeout=REPLY_TIMEOUT)
+
+    initiator.send("scan on\n")
+    initiator.expect(f"Device {host1.bdaddr.upper()}")
+    info(initiator, host1, [r"\tPaired: no", r"\tConnected: no"])
+
+    initiator.send(f"pair {host1.bdaddr.upper()}\n")
+    pair_wait(
+        initiator,
+        acceptor,
+        [PAIRED, f"Device {host1.bdaddr.upper()} ServicesResolved: yes"],
+    )
+    initiator.send("scan off\n")
+
+    info(
+        initiator,
+        host1,
+        [
+            r"\tBonded: yes",
+            rf"UUID: .*\({PACS_UUID}\)",
+            rf"UUID: .*\({ASCS_UUID}\)",
+        ],
+    )
+
+
+def disconnect_reconnect(host0, host1, initiator, acceptor, by_acceptor):
+    """
+    Disconnect from either side, then have the initiator connect again
+    and check the transports are created again without pairing.
+    """
+    expect_transports(initiator, configured=True)
+    expect_transports(acceptor)
+
+    if by_acceptor:
+        acceptor.send(f"disconnect {host0.bdaddr.upper()}\n")
+    else:
+        initiator.send(f"disconnect {host1.bdaddr.upper()}\n")
+
+    expect_all(
+        initiator,
+        [
+            f"Device {host1.bdaddr.upper()} Connected: no",
+            r"DEL[^\r\n]*\] Transport /org/bluez/\S+/fd0",
+            r"DEL[^\r\n]*\] Transport /org/bluez/\S+/fd1",
+        ],
+    )
+    expect_all(acceptor, [f"Device {host0.bdaddr.upper()} Connected: no"])
+
+    initiator.send(f"connect {host1.bdaddr.upper()}\n")
+    expect_all(initiator, ["Connection successful"])
+
+    expect_transports(initiator, configured=True)
+    expect_transports(acceptor)
+
+    info(initiator, host1, [r"\tBonded: yes"])
+
+
+@unicast_host_config
+def test_bap_unicast_disconnect_acceptor(unicast_hosts):
+    disconnect_reconnect(*unicast_hosts, by_acceptor=True)
+
+
+@unicast_host_config
+def test_bap_unicast_disconnect_initiator(unicast_hosts):
+    disconnect_reconnect(*unicast_hosts, by_acceptor=False)
+
+
 # The initiator runs in testing mode, so its transports can be
 # desynchronized and each direction enabled on its own
 duplex_host_config = host_config(
@@ -1311,6 +1401,32 @@ def test_bap_unicast_set_transport_acquire(set_hosts):
     )
 
 
+@set_host_config
+def test_bap_unicast_set_disconnect(set_hosts):
+    host0, host1, host2, initiator, left, right, transports = set_hosts
+
+    right.send(f"disconnect {host0.bdaddr.upper()}\n")
+    expect_all(
+        initiator,
+        [
+            f"Device {host2.bdaddr.upper()} Connected: no",
+            r"DEL[^\r\n]*\] " + TRANSPORT.format(dev_addr(host2)),
+        ],
+    )
+
+    # The other member keeps its transport
+    assert list_transports(initiator, (host1, host2)) == [transports[0], None]
+
+    initiator.send(f"connect {host2.bdaddr.upper()}\n")
+    expect_all(
+        initiator,
+        ["Connection successful", CONFIGURED + TRANSPORT.format(dev_addr(host2))],
+    )
+
+    # The member that came back is still part of the set
+    info(initiator, host2, [rf"\tSets.Key: /org/bluez/hci0/{SET_PATH}"])
+
+
 def discover_set(source_host, source, left_host, right_host):
     """
     Scan until both members of the set have been found.
-- 
2.56.1

