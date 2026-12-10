Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937138;
	b=PKxWhA0PLfkEg7NKzzxEULuEm1Qi6g7yn+X3xTwtXTf35Jbp+BW5NbYOxz/XB70mGucz
	 PduisdByeHgPPxFNVQc1hn0LDcaCSuPrHS6LSvHLW4+h7U5xFpyj6S2eMrFBmCm2Yr64l
	 cOSUrHWcrpj9AtQsghAfPz+AESGWm2ku0MWYEbzLgNrNILkNp5kbO9qyzibWjAwjqrHal
	 4yZTLNjm5EB0O+xW1RT/5Ff9IxYyvjZ4Txqor7WXSp1qRLNbk111gnEn2RDLWFU8/VbpT
	 CKloJDQ7DnGPSrJBgWGkY+Xu9gwebH4iGiJmnAxCBKMwNOJ3Qch/z/8Luua285xYyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NU7uL69VbcnL7RY+DDamXi7foTvM9hCXrp6tQj+TRoo=;
	b=DH6e9oEM/VcEZO1BkLB+ZcUPp693IC4/g3nANLmoZBNUA4Rt8l5yuqPH+dnH0S/YT+jj
	 CrzX3KfZWoZur5+jGaa2K3HNuH29yxAh9hhJhmQipTzwgDYNEh51chQ2zwCFW+ls37Ke6
	 QK7KhT0FjsCIGwnd2GmxBp6PQDlsK5rFiAhNjXcb3t5d0Xwwa6idUFPaNHwEE+5Cb0aRo
	 jJQ1GgBb98SgnLCYm+DJjzKH0ivfTE8Ebtcjxx6E/jUV7GH7fRIhuWZdFcUGpGQ+MziVp
	 mnsnNBZqrqRSQNgCFnvHAYkF3j7ddiCkn+WWtgYGFsOq0gUcXTkpDc9RV9347HceeVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxJ4JPSX;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D794606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D794606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxJ4JPSX
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f03b2e8479so69305e0c.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937137; x=1797541937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NU7uL69VbcnL7RY+DDamXi7foTvM9hCXrp6tQj+TRoo=;
        b=bxJ4JPSXSypOCY4ve5HIF7I94OHvvavzf7+cLy/BH9tcBaUNytbN1ZSHt96YUXq3AX
         N4YERLkkhUIwusrgw4Z0gku/nfw544grMwQwgr20y3B3KhfrmPctnyZt/VCQV48FL45z
         Aw4n3doZFUL1Haljj2VtuN0X+YB1uJv8SbSuIyF/1NTsm/vJ+pvpPW2hjQGhr1pdDqNX
         fvifU7nhit9WvaLvPN4GLA7S3yGQybEBfeMHli682JtjZWm6Gd1IWzEPvz+lLp7etEri
         Yd5yE3qwHG2ZgZXylDunQJSiJ2YCi1FuocmlGNG+4nkUzpaO1fYjjk/dNKWw/NHg+OMb
         Xr5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937137; x=1797541937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NU7uL69VbcnL7RY+DDamXi7foTvM9hCXrp6tQj+TRoo=;
        b=jxnDgkrtfwmeVhGliRHyGk7wRoWNXFNM8pWyK0oydusUDs5FWLm6DV/6eZ8vjMZRpb
         1KCNg4WD0jeuBN5YNpTng5UY62qgUTn21OmYi4uJyQS8I9srQ/vx0KQgb65ILNyAW/dE
         HKmV+CGZRCP+PEWEHhB2HTRgdoGT7+9bfGBb+ytsHvtxI3WvTwIkF1GUtfAG5njGJTMS
         /MDmjfxz1yV0IV58/KSiXCOVlDklxlTB4k9aQEluV2zjkbm5TBHHLEqSNI0uWWCHhquZ
         KyD54VYV5y0+dzxjI3topCiQrZQvshkzPxDWHsktkybj9EJuFwKRuG+AHEM/AD7ALX7J
         GXDA==
X-Gm-Message-State: AB4q+uFLgAt31NaNiGORFDVRuNlrvBTpGq987ugrNHQh+oikqyChDa2m
	AZMCveozCdDwmjjozdUCqmhxAeBcz0ETZ6/pwL3jN9CKlu0oeoS0nCStYfxzcG2Q
X-Gm-Gg: AZFdTZcT39pvIUDrbuplP6mjpMWyNQbMb6Th9FqLpo57bDpMehcx+8U1qwQpApN8X5i
	QjsQgsmaBQd9dEFJDmsj234JlE2QOEsXK9d3F3aR8o9E9ZZAxSH4ce6weJ2taUbRaOJQx3+MCY5
	uPcgun1X/P1HEfRVfyYEnwvH0w9rsTCMZI76dyk3+/RnTElRwTDVItIPFMM+rDVH8xo9559KaW4
	v1mD+koa8Fugap/cZHqVuQVDbS7SDIEuDhXH7+mIHXFkvSB0S16wad/7ismlFDFlXuNCcqcDVFI
	cZcAbTRtCNc3cQ6Uuq0JgkomVHA9rB0qmokrO1/tGkiaGb6jXBycNHElpOf0irYYjnlQ+/gINH4
	7JBfeI1tV+koEljWLvAeJnaiKMy4ZjMVcwnFIX3b5tqAq3mLkemrQL0HgULvHU5jFrzr3DA5fTj
	m0inrDsCksRILnP5gzv4Bm0QwSBqyXoVLOnrNzejQZ4WNPq3tpSM2aBPHHh+WR8LRaqzV4WoAff
	F44iWp699sgkBM5i1jBLbS/BFnE5ChdgkK63TX6cOPT9DLrjtQnNUaM9KydMWhq5BfCTHJMdYdY
	+UVf7ljUTEpv/NBSb0CR4pceLZi8JluBnESHezp08NONFkrL97RWB/7bzuOyNpv2/D3djIWLXEK
	yUsahb6sLU97NEtc9y1RYevXUl3H+yhlq72RqkHxMt55hgoFysaftom4Yam34g8rbu/xlSFuWXO
	ZJUg==
X-Received: by 2002:a05:6122:8b0f:b0:5f0:428e:585f with SMTP id 71dfb90a1353d-5f067344c6amr710727e0c.0.1796937137438;
        Thu, 10 Dec 2026 13:12:17 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.16
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:16 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 23/39] test: functional: add A2DP with inquiry and HoG tests
Date: Thu, 10 Dec 2026 16:11:31 -0500
Message-ID: <20261210211148.3821870-24-luiz.dentz@gmail.com>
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

