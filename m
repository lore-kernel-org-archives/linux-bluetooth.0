Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849460;
	b=NxrZG6m2h5z2rIfLWxLVAoD5Qprnaf/S44xNDgJUeoJ0O0Dpoe7oOBq+Ht6niCCKUL7M
	 V/cOrWlyB9Y7K3dzR9w1dsVeKw7ToLakRRV8jBVpJtq1DI7KPDRuxoi/n7ty4XbKJ/umR
	 aD5AE7VhtqQmCiWXvlP3IJZWnz8gePiBxcN3f2/6JTn6huRPx8LEh+bvmIRqX88ZvwH8B
	 EYi2hVZAqxACDh1PeRMgCMwzlQoDACtam7g3Br4fZPi1wOmy+OwcWnehgl/xA0lN49xw2
	 CCDQzqt7a+ZWVUtFop6EqE6OCi7bT/JgBTmZ9bgtjVjStrojlR+VccKM8WMCd65YmLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
	b=3YOefXTe/hYaMciGVEJu6AT0sRgwSN7w7NNPRkDnaFew/0XWjd4h+Rd6+r3iilAcixKG
	 +qbLTcf3eyymIudESx/+Gfcgl3NRiCHK6HAcfwsM5riDa6TnUPvNLAptE1eRcf8fYL7Jx
	 z65i989XRCcaJXrzVQCVz9Qpg+LZ5MJieLB0YEcYwjkb8j8YOCc6HPjWy1PdxTvrqG+Ky
	 kMgRhEtLoIgotO3jLt06UKTKPZffvy9Xz5WZJrtOFjf96RNif8FwBvFgaQHbX0ueeF0nA
	 ut22GhZT2h0FCD7GIxWz4HLiTlJ2iL5GxBrsLmcy4SVlKaG8KE3RNxcaReaJsA0kUDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzEmmYuk;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CE2606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzEmmYuk
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7d2bf046d7fso669785137.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849459; x=1797454259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
        b=mzEmmYukUDZ9v0Lv/Vtdaf+eEi26O0zFPkq9grTS+EfKAAMgSwhpN0611HDaPuWjrI
         m/6j1GUcqs8u/5Ln0RYEI3zpcpA81trgOlh6csmfwTZN5E5uyY33pRx9w0t21QEw50ZG
         fOsIK3sCX+2YN6eTmTLxASP8VMpwKkifL8ndkqPIFdlb99zqiFz85eejR0M/qnJimgkE
         1muBmrK40at9t0eIsC5HtqYX07O9BpLD2O3zZ24PCmjwXFOXQC0Tabsj1lyuE9R+Ulof
         jNvwjpgOl/j/lZxQhEuPtKdanIHu47Opfk4S1kyu5SbV8DdMCRGWKTY16gzK2iEPgytv
         A7Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849459; x=1797454259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
        b=ALgSaqBKydrFGbd352fA2WQxQ4VdjUmMn8+RB7j19GIev/QnymzGBbyRSLVLd9ftFI
         AcA+e0q052Q0mLEYe2XgR1FmtCFQc6+dfIRKo4owh55ZO+ejnL6QI2cWGXBoQIM8t7Jm
         JwuMs5ndl7iycSrkp1BSsN4D5FyKHJnQBw1EJhvnSgLiMipjUQi5TFiNDHE97Tx9XMCO
         oE333lzmxGDZYjTo5R/47P5t0bVGPWwSiAtSG8G++hrew6bxMUN5dXNJExppLY1PhkxL
         uV/sMFTa2cIYkItD7FcMgQc+81auARKvNC2i+IOyBFeOJbLPUTv02+vEnAMqljM0zUiq
         OVbg==
X-Gm-Message-State: AB4q+uHqgC8bM2QVyeGyFqzbQClh66JJbeZljr/gEfCI6kU+kd4D49gU
	3X9m/qlhF/zOevMyIiq/8/5QMCg5wFzlGYPJpUzt3yl8eyOaH858Ts1o6SMhMQ==
X-Gm-Gg: AZFdTZfY8v5H1VeZLeE0sAY4UmTyWqddKSCbRWrrWApVNoycW5ys9NLDcnHOrmlWmc6
	lJTLTwPrNGgC6HJsNgF126NCpMOB/OFSQn2Ws3PlQGenOn8J2wojJnzA7pSTVUqEtDz6ZSE7x6x
	13llw45u1e78nlEsvPCgYjQTF0pYqNtjA7l+7ep6QeKCYAubENN4KRMfPMwrVzlVpSSd+ggN3pl
	LzDeBR5P9KyNbsyh1tccLYTxu9APciV0UuvUc7DBVjDLaECgqc3lnPDzNApcb3IaukJm010VHgQ
	AQLnwyNuBwwGNI5zWljvHygfxFfTqy5I/Gi9ol5EwljW68lJ7dJ6z+WoVNrWmvdZtbIlBC1+7gz
	8kLXCwJfSnAxisnauHPmWWCaOzfqXcowDhCXpYJNeODgNqNTtvM2wa/cKS7v68kq8n1ZhY7Obg/
	J0Iu6D74yysEk1vxxVsim5RdH3MH/SD/ahb2r9MZgaHO4wHvvohF9ESZhD7Pgv6IFNHl07KbIPY
	7cKmA0FK1Xbw0T2sXJcA/hR5WTwTssemCfl7G56tC0nIBt0fUDJ304xXP8I0yR9yB9QXuc72ROI
	PoqHvXDtKKgFCBX9SjHMvk5iqlZQZYMow6tSBcZ8oExODWEm2TMci5d4QO68mZaYWmaBm9M6aYB
	eWOkS0h5ROg7cTyvVYML8zsag5WH5MhkZGbTjyysnJpcFXiVdXu6/asNSR/qgHOi9v4xOp97sXy
	Ut
X-Received: by 2002:a05:6102:4423:b0:7da:fdc1:9af6 with SMTP id ada2fe7eead31-7db4900125fmr1862465137.25.1796849458946;
        Wed, 09 Dec 2026 12:50:58 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.50.58
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:50:58 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 11/17] test: functional: add BAP discovery and disconnection tests
Date: Wed,  9 Dec 2026 15:50:31 -0500
Message-ID: <20261209205037.3312681-12-luiz.dentz@gmail.com>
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

