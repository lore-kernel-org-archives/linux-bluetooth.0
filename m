Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921436;
	b=B8nQ1/BPXVDYZGLBwTdzMsYUwROUqC5kFUVqB/Zsv1H2X/E3yfUrA8JcZI2sBADc2rnW
	 vIXKVxg7OPZ2wh97kjvhgkJZ5JTQDmEPLNVAknocVwnUCeGnboIp97kssiZe4O8vPowW8
	 M0uws7qfSnCqSpuDlHgVicnCg5DY/LiZ8Azatn2/pc8PYqQv9pafekMcuQr2rSbjQaG59
	 QEeT9erhJHEwGCU0NR5MfWPQtMHs15QsPP/zVHI686REELN7IeMmK/vj9WJkN0kxhZYQ1
	 HdA5BgfZ3Vi1D8Lyk+l1rMFMt1ZbT8H52KvsEja6VUSpk9SvtC5LnOg4UvuMusNI1pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NU7uL69VbcnL7RY+DDamXi7foTvM9hCXrp6tQj+TRoo=;
	b=sr7CU2FrDi0T8OSVDWCbGUDXVNYuySTpvbf9hmWCZeqqwZYYLnYCFwnscovh62KOLYpX
	 3JMRhyuONs6a2eBFKX0czSdjXHE7whpdZ4vUdn+zgrreTwe+kn6pPF80K0vJste69nC1m
	 txumeKdbkmgmK6OXPplgiTflQKNGfdNKxeUD5S6PtEBHcdAXllWoW1rrAJiaTT8RxDEQW
	 qQssbnXdsHFjv2/J9VWwoRwRSQOgipDDbfXV/2/jAbGCOWdapfbU8/FJ6WfVfpPHQgN4I
	 2leOie8hZT5pFqVcldfqQIWf89hBMa/BKuBY8TED8g0z1fhHGqGFrm6E3K3SJ8frPxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMCLFZ65;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63993606A68B
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63993606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMCLFZ65
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f0339ec561so817760e0c.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921435; x=1797526235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NU7uL69VbcnL7RY+DDamXi7foTvM9hCXrp6tQj+TRoo=;
        b=wMCLFZ65R5LHGMzbTQBdTETEqrBCOc8DZC1lAd4+sQ/ddEfPCfqdbRtd0a2UBtnm/d
         OyL7eBGqOSIZDM4WR1wK5RifjAPPBiAc4toEBTcEnbOs7SqqAJBOhP/oWirIR/ULfEys
         w8wkAAY7FGc/MiJjnSWr0deJ0J8fnlO4gRy84rRw2kRhSy2Wr1w5zNMtTltmJgYdiWqm
         6cBGDXZp5eA2rn2KO5wQzjOoKcvlSKcURuCVQnkWxfvutu3Lwa6vfsuqjgX3RJeH1lP6
         xpzBqMc0QeBloZ0GMdyZLsppRLTWcwR61o0QQg4kRSmfZ19EA91/GIAFLV5+WznXDvWZ
         Zcpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921435; x=1797526235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NU7uL69VbcnL7RY+DDamXi7foTvM9hCXrp6tQj+TRoo=;
        b=j2hmnBlERQtEl4v5b89kc6/S8g9Lo+jELx6NXqhQ7QYLWFOKGRZsSW3zBbFphEVNaq
         jwZl0byobPLabMyP8GtfceXbN5gLfW2Bl58gutiELe/6vgFbrzNj18Nbf4TAtZYLGFh3
         8z66Fo//e+8Sg0+sEpDI82KIubvHIVBg636JIt1V0ZXv8W4KZAItki1keQJSluyAbUWF
         4VYINLn3BeJn1mPsEWLcZ+BoktXDowy2Zwk6oMtBW6mt+uLNgxYThNUljvxPIxzP72po
         3UfTfDpHvCILWVYMVzauZcIrvH5gPUdMgBQBPyclNv0AZPMeZOGNDjqVSk+cZFS3LG7f
         wC2Q==
X-Gm-Message-State: AB4q+uF0Agrio44uHdX8aN/aLkh9BvnmmvypB1WFlQPLfZZAXp8of/vC
	JokTs5GywvHv7nqSBnXJYQ4AlTD30TWuIRt1+5iEkRYG7Y+2az4OZMihOUeAh8b6
X-Gm-Gg: AZFdTZd8qyhnZkcMgQ4cdoxcf5zn3kZp4P5XJlWopaU4oWxuLXAem8Kkhwr/nu/b/Sp
	bS5aLgJfuRNXIEi4e9iLrjM9msvAAAszkLqOialVDczz9XCzDUbBwmomnguiN0W641cJpC8mKVa
	5DXhUtE6/y2/lLpLZbLWnfZsxmZI+Zq8j9Y6U8W6vNUEPJpq1NKEiet2X/DHyhYRXJt3Pad70mQ
	IWNzCKoTbZ4xqHBfHrg09WrLgodRPSsbhPdBoO1k4Vq4EO/J7lFO2S5POHTbbhM9QOFnEDFJGKb
	Oh7RqycYgzYhvwDgNkghlUl3JiaoEdRvSkjcuUxxe3FIDZzqogw/ckkeU/tryYUp/M2NDk6g1ej
	5yAGvVQPHkEL/RME13C7RqZZQevZR2LCf7AdzqlNnhpr8sTnc9uVsf3vaSPK8Q2gUBwelTT8LX/
	GtCBCW6qY0RpB5tsXi99mYALKVyjktC+WV88CsLnZy7RIFIzpN3LoQGBnnqSQ5k0gW7nTKQ1nwt
	YWZyG4XksTKB2yNvjnNGPrjBtnnE+HrqE3ThGCjUPcnnJtCJVOZ++nU3rAeFMwzyJnkO3XTX0FP
	UMP0M4ZDZXqplgTi4xMsxpVU2domHfEOzgkjOocveB6xEbFUZ+PDc9wF2IVaWVDOdpapb1zVV4g
	TjqpcqJTzy6j0Rid2Yv/qHzp+WPNRxYWKkV1Y0tw2J+NQOo7hNh+JnB4=
X-Received: by 2002:a05:6122:1b8d:b0:5ea:bfba:f540 with SMTP id 71dfb90a1353d-5f05312d453mr3634611e0c.1.1796921435231;
        Thu, 10 Dec 2026 08:50:35 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.34
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:34 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 23/39] test: functional: add A2DP with inquiry and HoG tests
Date: Thu, 10 Dec 2026 11:49:47 -0500
Message-ID: <20261210165003.3579200-24-luiz.dentz@gmail.com>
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

