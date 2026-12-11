Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005892;
	b=BkhmRSPQDDdtRrYEKIcRys8pmYbP1SY6ARp3KsZUpmT0nW7TvqAObSI9AA89nz5yvOGh
	 7NGAAIJA+Z/m8Yv/NKrdjSWo506UkC3kZvpjfzecab7f4hk1V8dUhxYIsjSmV9QdgPeDA
	 Hud3EO7ZnajDKAMdcXwgCdX+RHGjhA3Fh6DYflj67q3mC29+ZRBKR0v35ZdX4DX1DNXnV
	 sjt+tJApPR8zBmglX2cF3z3bQXyfFmRRU8F7iN1DIQUWZvOS9i60drR63ab1cRo+cyHSC
	 y4iSLVFC0RGF16QskvLd+Y8RRfUIXLUYtkHXh8Yf19c0JyBF/w/C+FwAG4RN+w2YuPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NU7uL69VbcnL7RY+DDamXi7foTvM9hCXrp6tQj+TRoo=;
	b=yTe8G2tQB7TY9kcqNxpy8yqeggXR7Eyfb9GSSsLKe4WyywzqwsjPQXTrbAcOGC4WrK64
	 igYXeLbBaejANvx/f2oEWbgG4/MiHEc+BscTkbKKo1jKsy2yNODg6KRac2etpGZUmQgiP
	 rbcWxW6D9MsuMZ1aMA6MeiDGOdYu7T72LsJd3Wip3zKVs9HyZHjJn3yYg2XXq805IFfC7
	 53T01bKH3rvCcuEDXGozpwzwKZZMpau+URih0DU2uQkyM9FwppD7bCdmglNTZkUfizhrA
	 VNYuT2bku0Zo2nYGSjKSjfvauNUOJuLwB896aieQ61d2RcDghcrNFRuMCnx401kGzRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=biFqt5JZ;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4310606A33F
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4310606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=biFqt5JZ
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9906034086cso301453241.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005891; x=1797610691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NU7uL69VbcnL7RY+DDamXi7foTvM9hCXrp6tQj+TRoo=;
        b=biFqt5JZwSLKrSwVvTufjPlODOKsxTU2NTthwoV/PTQkv6CbAEhGiCQfE6GBcNyD3i
         eyKtb4X9kUb3yu6/ouugK8FawF42Y4/gf6TCbqjSDstPlaeMaaG61yRJExeDuoWR6oKz
         OwB7LKyv3pzf19TrED0o+qaL/KmiefnGYkKzddpbV02b3PJzGOEuq6kwNLWGw4C63Ftx
         6stJTf9VJ3KWcxXfT4UBdCuKxX2u5LosTk+iUhDa7EryKf9xjXcbuEI9pgvBU4KmQfA3
         M8pXfKo2ts6dSx70C/rAX5dcE4/z7i9LNzg3tu1R+sKsiWMV2pkSxwOZYg04PwGrzwaQ
         shXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005891; x=1797610691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NU7uL69VbcnL7RY+DDamXi7foTvM9hCXrp6tQj+TRoo=;
        b=Mrr5l9bT7ulkYPfq3PRsbr6CSqxy2v0bLNZ9OGlrNm4zFyW4wLhsl0ru6KeI+fja/g
         TWgABHonAPFnSHmZB+oG0GbRtnJW5g2pCsOarf2RSPV5eaT/EBC0UbVokbvvqgQDk5GY
         VYI7HZrjexnceu1g3gCBAYuoFcifiNBdZ59twVgr1hDF4ACjsFyVr9WNVFjT6pPd2gmT
         65vmPB4D8Vi5FEU8k9FWdNeT0QA5pot/HfFmVx+v86pXF4LT3eGqVSpQpD3TeWbiXjYz
         BE9gFTuxGr9COl77XKBO/9Ph9yBSlE6TuOjkA7ZTb77TVCr4oSdq7MxvNKgMdsNS4zI1
         zIeA==
X-Gm-Message-State: AB4q+uHlbm3D13I2oiVAR2aQB/GuaBDcjOGwThYpeBDSCuVCQ32YmQgu
	8RmzCk82e5hp4cvxhIoyJLaZdy/rhU0xvWluTduttGRGJjYBVHp5Ru7J39irDvyD
X-Gm-Gg: AZFdTZcFL5WV/8/zI7G6Ai/X0g3U2Ovp7QQrkCoFo6+tUL4GJw9cqCiWisKtl0GsXt+
	K3sgkWsUz+Enf1Oal48IjppbgRh7L1DKD713IxkP9JsrtmLScAofpFrRkdGdJAqfWOooA5w6n0A
	/D95g3uR5LeDflMYpiqG1xHGh7ps6ut8OTmZ4uHXrsTWLvIxNhd5aYzkvn9xpx5Q2115mrFKBMc
	3gQqo5GgjLafyh8WiZajwyj6fNbw49yhyKaVlL3nRzMQ5C4+huASTM3OJH53Unl7WlIUHhi1qfV
	zQQMhbEUCn5sABV0fANOjyCx+J2gPd9e0DIVuSVmXjqgiLz0o5CBOHKF6gEDdtoOSoq+LXIk2wV
	fdQthIZB8oZ79R/n9Ph/XetxnexOqzpZkd9RbnodB27AZcmDGd1Dm5XV2ns36ClmShZBUIrtXDF
	VOpQ21xJUnZxnvrQdOccrFRMWjyFi5HWBk3r3nCWF78aAiWnq939z1ks/lRvdI2jS8pdc9do0Xc
	DVTXTuKydPYOSUIPf7SC4BUbIsTBrimblVf6dvZeKV9hPiHW9f5cXNJGGT/pFbin9lVKE0iPiV9
	t3e4UpDIoHkyRy3zI1sVHnkRkq63itfOSswXboJSmATPTsIe0I2BSS+m0ms6NfFUMORGFSSdhJp
	HMSw3j3VTAg4HjSPIXhZeFMP7Buh2bdrE6p2FBmSfRG90QT6IsLGIqpM=
X-Received: by 2002:a05:6102:160f:b0:7db:305c:90d8 with SMTP id ada2fe7eead31-7db73072ccemr2363199137.12.1797005890853;
        Fri, 11 Dec 2026 08:18:10 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.10
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:10 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 23/39] test: functional: add A2DP with inquiry and HoG tests
Date: Fri, 11 Dec 2026 11:17:27 -0500
Message-ID: <20261211161743.4125097-24-luiz.dentz@gmail.com>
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

This adds test_a2dp_inquiry and test_a2dp_hog, checking an A2DP stream
stays active while the source inquires for a third host, and while it
pairs with and receives reports from a HoG keyboard over LE.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_a2dp.py | 112 +++++++++++++++++++++++++++++++++++
 1 file changed, 112 insertions(+)

diff --git a/test/functional/test_a2dp.py b/test/functional/test_a2dp.py
index ed51f79b8994..296428fdf3bb 100644
--- a/test/functional/test_a2dp.py
+++ b/test/functional/test_a2dp.py
@@ -433,3 +433,115 @@ def test_a2dp_open_collision(hosts):
     # transport channel, so the stream is aborted. The policy plugin then
     # connects again, without collision this time.
     wait_until(host1.avdtp_sink.opened)
+
+
+#
+# A2DP stream alongside discovery or a HoG device
+#
+
+
+def acquire(source):
+    """Acquire the transport of the source, returning it once active."""
+    _, m = source.expect(TRANSPORT_RE)
+    transport = m[0].decode("utf-8")
+
+    source.send(f"transport.acquire {transport}\n")
+    source.expect(r"Acquire successful: fd \d+ MTU \d+:\d+")
+    source.expect(f"Transport {transport} State: active")
+
+    return transport
+
+
+def expect_active(source, transport):
+    """The transport is still active."""
+    source.send(f"transport.show {transport}\n")
+    source.expect(f"Transport {transport}")
+    _, m = source.expect(r"\tState: (\w+)")
+    assert m[0] == b"active"
+
+
+@host_config(
+    [Bluetoothd(), Pexpect()],
+    [Bluetoothd(), Pexpect()],
+    [Bluetoothd(), Pexpect()],
+)
+def test_a2dp_inquiry(hosts):
+    host0, host1, host2 = hosts
+
+    source = start_bluetoothctl(host0, "a2dp-source-sbc.bt")
+    sink = start_bluetoothctl(host1, "a2dp-sink-sbc.bt")
+    pair(host0, source, host1, sink)
+
+    source.send(f"connect {host1.bdaddr}\n")
+    source.expect("Connection successful")
+    transport = acquire(source)
+
+    # While streaming, inquire for a third, discoverable host
+    other = host2.pexpect.spawn(
+        [
+            find_exe("client", "bluetoothctl"),
+            "--init-script",
+            script("gap-discoverable.bt"),
+        ]
+    )
+    other.expect(f"Controller {host2.bdaddr.upper()} Discoverable: yes")
+
+    source.send("scan bredr\n")
+    source.expect(f"Controller {host0.bdaddr.upper()} Discovering: yes")
+    source.expect(rf"NEW[^\r\n]*\] Device {host2.bdaddr.upper()}")
+    source.send("scan off\n")
+    source.expect(f"Controller {host0.bdaddr.upper()} Discovering: no")
+
+    expect_active(source, transport)
+
+
+@host_config(
+    [
+        Bluetoothd(conf="[GATT]\nExportClaimedServices = read-write\n"),
+        Pexpect(),
+    ],
+    [Bluetoothd(), Pexpect()],
+    [Bluetoothd(conf="[General]\nControllerMode = le\n"), Pexpect()],
+)
+def test_a2dp_hog(hosts):
+    from .test_hog import (
+        LOCAL_REPORT,
+        REPORTS,
+        enable_notifications,
+        expect_notification,
+        notify,
+    )
+    from .test_hog import pair_le as hog_pair_le
+    from .test_hog import spawn_bluetoothctl as hog_bluetoothctl
+
+    host0, host1, host2 = hosts
+
+    source = start_bluetoothctl(host0, "a2dp-source-sbc.bt")
+    sink = start_bluetoothctl(host1, "a2dp-sink-sbc.bt")
+    pair(host0, source, host1, sink)
+
+    source.send(f"connect {host1.bdaddr}\n")
+    source.expect("Connection successful")
+    transport = acquire(source)
+
+    # While streaming, pair with a HID device over LE and receive its
+    # reports. The source has no auto agent, so it is given one to pair
+    # Just Works.
+    source.send("agent off\n")
+    source.expect("Agent unregistered")
+    source.send("agent NoInputNoOutput\n")
+    source.expect("Agent registered")
+    source.send("default-agent\n")
+    source.expect("Default agent request successful")
+
+    device = hog_bluetoothctl(host2, "hog-device.bt")
+    device.expect("Application registered")
+    hog_pair_le(host0, source, host2, device)
+
+    enable_notifications(source, device, "2a4d", LOCAL_REPORT)
+
+    for report in REPORTS:
+        notify(device, LOCAL_REPORT, report)
+        assert expect_notification(source) == report
+
+    expect_active(source, transport)
-- 
2.56.1

