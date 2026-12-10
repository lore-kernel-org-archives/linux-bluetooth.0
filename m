Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921426;
	b=obiKnwu7KOlABjpwNBywhvPdH6mp+F0TgmAlbT3+m8dFEwHq9HcPrB7zbPwZuLScJfnd
	 D2uVsQhZks5O/ad/BRqSKv/JaSstNs+XBNbjL/qukmK1xNlPG8lph4UfG1FxL8MZyMZ+P
	 O1pPh7LQ3lLmAS5VPhU+Q++vdgtgCurei858FLXXAwI4q7V0erFouoePexqO23IA0QOQh
	 W5ZsFzsAKe+9tDfN9ajWpjmWp+eTXEH/3sotqcbhLjG0U9QfliDi9i/YiK1tPO3yF+yTQ
	 btT5/IE4anIzQWe+nFxIh+s3W26hJdqfAAgeD73MPtAIcxc1k7qc5IrYobRB6g8WZ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
	b=qUBbCgzSj+QrSdNMNWGRmtidsKLKYemkzNI9NfVV2M/tX5RGlfQBqU104HlOyT8M2eL4
	 w8fB3irYup8Ql/Gvj8/RyP7UIw6A5JwzrgAGoH8urUKb7mFzI9XVEZJK+SweSnoF4rn6n
	 u4cBV7gN/uqdGpzAk+DuAUx3h1Nr90vnDKa30vEUotSVTJTecy7eRIwGBzFNzLh5gC+/E
	 i/618UoEH+/knRv3/kQunan0V/nEVZfau7zaddifEwRKzRsjLYoDEL3QjTCN8E2iRl/7Z
	 4FExb6RaigiQVhkvED38xOzDs8Z4s1Qzp0/1n3xq7bVcXIxRMrLEPXkL3gXevKMlUAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bS6Xgxpw;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B35606A331
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B35606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bS6Xgxpw
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f039516555so717646e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921425; x=1797526225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
        b=bS6Xgxpw1QFd4AmCi3IOE8OnrOVfEY+C3Cu5opqnrPIydvaqssgxod1Aa6zSl+8cIm
         XUBDKjy+uKqhyaVx7MSeZq+xR+SlXzVZcE2oLPlKiH/h/N0kR3Xhax/ynln9evJaAAWQ
         Ke9BADmzaVHdVV6p0HZ9RNrrCjk77Eg+rMZdHzX+8TSdh/tcuBCcCC46lcwjsaymy3k5
         AE68NypBqUNsfkBS3ENMTMw+UpuhgYXWuHhfQxMbLZpgy6DSrFlExsZaUK8k+8erxDJ5
         mfFRVCT+/4lYC/6wgtM7evyIqeD5UPev6/CIiX75W+KdO87AKNJmloP6tAn4NsLOUejk
         qs6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921425; x=1797526225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
        b=pQc5Pis31hwrpOV0Th0VrN70xDO4Yqo0/pfqiN8nA8G+YRXP0V971FPUKHhG4tOF6A
         Lx6HzzTmgCQRPzdOFJ8DBwewA+IXHwTu8HXheqbaUgQHKw8UwY1xbT6Avre7J0lix/wR
         DaTJz5TnGJlNBkb7nRMF/1NSOPtUsTaLr9vYOwsKQIOIIvtVJz7CFHxeDmTn6alzt2be
         VCSjZ63Px7OlyjEBQsoQndWGKYeW6tT0aL6ZrpuIvahN9qQjwWpDUsFWUQocXgqi4bfk
         PWMoJ/OK3oKiGy9cWY9CIt4QsnI1l8znS/mP5z91qXJCBlRc3nwcOVKN8qBSoW3xlFaU
         HDGg==
X-Gm-Message-State: AB4q+uE9TahLMVOTcIkVDaZDiAggabgwqJ50ryvkEAEbr8J7nwnorHGQ
	/L4wtjdVbARJUiJcY2UTXoEctoQnpxxYOrRujDItbnwVnwWGuwJ7z1b75kpSNJU2
X-Gm-Gg: AZFdTZfOBS/CIwtHgtf6ou5wQm3pAbZkd2k3dIDoB4lJryel5I/a9KXMNHvP7gmB3YN
	hwWUWRyrfmbc1b55Cdu1VZBNbpDf7Woo23Qv0qmZH+jiTYAUW9QHYvhzwfVjZg5TiYtPNyL0dtV
	3L61Wnqs8Rbi+O+l0UhxqAOlmjGVC5W+lr4ocoE6rTdzgWvx8rVf/+H1L6qj5Nv/Q5JKms7+YNz
	9ZSHrt9Xks/5dIcj3uzLNhrmh2jE4WSzmsxFpylJ4opc5/4rscrA+iMJYRdmT9qCxpWpR+cUUFr
	Shtxkixonb2G0POrp8ZYs0L3V0cGFEJzT2XN9N6OLMQlCM7JW8n0V9qBHUD7zsrOFG0g7uSF/jI
	abCmckwqWE+RHriwmPS12qG2V5gCvUD7pKBuG3Ssf9xCw0jx0VP2XgfQ4+hYaLLAF1/5vd0B2Ea
	CeztjdxNzOKs/5m/LX5yE99jul6vh9q6NaXnXsCSNU6P517/YVL3qVDHredaYvmgqEjgolIOHiB
	WZMFHjy8P3vTbLAElCfxjIpofIMx8vCR2ipaSLmVil9V7GjNAwyASXB83HpU+Q8y8teLavR6SaG
	IsR0iHKqjWwug0UQ/3VUNvc8OZpWVuTlVIKnKCdeY6v7QBCHZ5MpHJl/EbaQkFOWLHVTMyvFwdo
	kiyB2vApMa6cPuR+3vgLLZ34cX3l08exnX/sjICkXp7s33DmlJ4fLsfc=
X-Received: by 2002:a05:6122:9005:b0:5eb:2a6e:d3a7 with SMTP id 71dfb90a1353d-5f05333788amr3827759e0c.12.1796921424930;
        Thu, 10 Dec 2026 08:50:24 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.23
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:23 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 11/39] test: functional: add BAP discovery and disconnection tests
Date: Thu, 10 Dec 2026 11:49:35 -0500
Message-ID: <20261210165003.3579200-12-luiz.dentz@gmail.com>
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

