Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921440;
	b=awCez4Pu5u8teVDZWKdXbjInwLzj9ON6O0tg0zf8la2OM2jA/ndMjjArW/DC/xsQsIY8
	 sx0oWxFSBxZd1YiUYtyz8WCsGKSlC6WfQimvBpjvLKz0eIGtxTXgwkINlvRUSgjBxh4/k
	 iTMX5qO044mMEVUQnohG/jC5zO1ABa3YPxXkBXb4ElF0ZxlbkLX3GV+UrRLzQmSSsWfNr
	 li1mnoiaM2uLCJQEEeXfaDI/ukbaUCWyB4H5HOVj66Is/B7KOZQb4F3dWRzNP2xBFrKbS
	 zvSbqZ5OZYEX96te2VJTYYI4a63qPa+j24jLO7qJwjY8AMzaqtmfxPtJ6DfzVMtp9cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dMbHXBLhlpJJrDEIOL5cQG/qjFZwaUtOQiWeZKfXM08=;
	b=hIyuatB/EupqiUb/FHwF55sFfZJ8u3QjiHgwZP56M53gedNuik3GWrZpomzq8S5izpnd
	 7WXK2C9NBQL2tCI8bxhfa/cLUIAYt8npKC0xBV/wuZzxqay/9yqbpor/cOXoOXwUc06A0
	 zYPPem2IVqtMvbnDI0r3AfkaC0qefsxtVh77x6EqFttJg+EhwrNOAsf21+oK5GcdMQVzp
	 qw0dooIWoYEtweRf+5+qj0+5e21RdsG0NGyvyS+0iUPnjVcowwhGGkewJoBecfhvEKE2/
	 saacTDlCVezy+ma1J0G+5HR1C5uZokKHUKMRAZnIf9FUF0JdxbCMcqUwt/JNMMbDZeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2vtEFpJ;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9559A606A687
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9559A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2vtEFpJ
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7db39aa0479so40043137.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921438; x=1797526238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dMbHXBLhlpJJrDEIOL5cQG/qjFZwaUtOQiWeZKfXM08=;
        b=D2vtEFpJ4+UHOShHNrNdK4rdHbe8qwjriJx/HuW5CV0V6JWGE6nXIOSUp7fpjbEXpu
         bScUsQ1eJqWUM9uviiVaDkl57wtD5DxGpjOn9X7IQDoAOJJ8Z1R8/2h8uQM6laLdqVf1
         VBqV1YrrJuccSGH/z84URIv1Dcdc9wfJyWd1eoa8O7OgAVGXZ1rK1bnvm37TVojD6Ncf
         E4iHtlQlqysoJa6AbSGwFt5qtUL4I8p5GUi3pUrLhUKgGM1VTOBcH0LoyJVwscoe/I3c
         ZX0WGMQovMO2Xb7zKe2kE5WlMwncH+NipQyvpJEdJMBc2pk9+ILk8UbKXcwQeJMckYP9
         jBKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921438; x=1797526238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dMbHXBLhlpJJrDEIOL5cQG/qjFZwaUtOQiWeZKfXM08=;
        b=rOQytv5L1pwT9jLCfmNohYDwVonUuaNzNHxBct19tEQUDoTaJJWGLGZQ/vh1L4gtDF
         6dBM5jfb9ywHXk7zBdsPHgmHLCcyafFe8DDQFJM5OdlN27W3IYt5sSR7DTvBg8fayKyl
         0waQo2NN4ZBgl+JUYOXeI7h3sJtJT6Ck4u3OLtKnWj7eBcLhNtaea2rqNCeIkYP63WIH
         NtoVzeZMzcxCrfJjR6owYIxMXzMcdCWHBACDw8qDy0y6swLhiaYtBdlWTvS9Fjqbp+yO
         t7RcKl7JripXuTPSUYZn4icsFQT/4PvnuwNXLnULluwAhyAQZpUFLyq0e6BkXK9YTOxX
         RcfQ==
X-Gm-Message-State: AB4q+uHrwNPJ0+B2wMCpDa0mAAnLsCcHThMJVmgtwVTn+CDRZt9NwEHD
	6wpWrsLfoCU2gcp79kbk+54KVCV/V00uWzRxASXpapxCdClxbPiQ4wxOSZP+dqx6
X-Gm-Gg: AZFdTZft0flBSan+1aRl4MOTM8C9thhV6gJDPpHmj3sGTknXVE5kX6Zdq7E4uDLBxV0
	RR3Ces8Hxq+x2dEARIRHAO2S1XSBSY+QKqdcCTbiz0b8TyfB4eSihOuz+zd2wBly06KoK5avE3o
	UxaPPtsIJoJlQU44t16Yw8DZuZlfKylItDIzuHqfVpW7E2Holjj1j32KzDACTzXzxE9CjHN2m/G
	yJM+zKnvxRYCLa/x9E7ETYJ7i/qkYaWkQPAJi3wkjJmyOY4wPdLjKX+E/KOoqCqahcThbzX4Hoa
	0j//WqNjjXPGUHgNHiyoioq8DQ3XgxKpKb97qoSyg31OJoc7dvuKw124v1Ms+ELA9PS3tQ82ueq
	BENIPdMZBWDwSnxdh2q3e6Hh+bjRIqYT3xM6S4vLUzfaP4zhAbdkOTwz7ELyzn3Pnd+cKNnoeHi
	Ja5JNBVnMxF6foHLW1g0GCRmKaHtC7mxeJR4eI52ZeJxJouQLsZ6jmbYaHcanZsv7sh9c4xGJx7
	+IODoKCNzYZRs67sTi9kAgHegpqZct5qJbtnn8GhZ9tQiWiPCGXigJv6+pkuJD6C1u9xRvrsgCi
	ZvGOBfzj6jejhbsISvaeGN3sy3T4b7QjjZorlWR1B4moMtwjuUHw9051JKJdby7fkI73HV6vejf
	K0IOCWUuPaQUJ2Nk86t9K8r3oglC/VHsWdX2ul5/8jWm2EKz4E7rdCCBQ
X-Received: by 2002:a05:6102:f83:b0:7db:383a:a9b5 with SMTP id ada2fe7eead31-7db5b666489mr1886639137.11.1796921438371;
        Thu, 10 Dec 2026 08:50:38 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.37
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:37 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 27/39] test: functional: add voice, mouse and power cycle unicast tests
Date: Thu, 10 Dec 2026 11:49:51 -0500
Message-ID: <20261210165003.3579200-28-luiz.dentz@gmail.com>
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

This parametrizes test_bap_unicast_hog with a voice stream on a single
bidirectional CIS and a HoG mouse, and adds test_bap_unicast_power_cycle,
checking the initiator reconnects to the acceptor and the streams are
configured again once its adapter is powered off and on.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 71 ++++++++++++++++++++++++++++++++-----
 1 file changed, 63 insertions(+), 8 deletions(-)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 66930689c1de..e0034d9155f0 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1795,10 +1795,25 @@ concurrent_host_config = host_config(
 )
 
 
+# Streams run alongside the HID device: stereo music to an acceptor on
+# two CIS, or a voice call to a headset with a microphone on a single
+# bidirectional CIS
+UNICAST_STREAMS = {
+    "music": ("bap-source-lc3.bt", "bap-sink-lc3.bt", 2),
+    "voice": ("bap-duplex-lc3.bt", "bap-duplex-lc3.bt", 1),
+}
+
+# HID devices, with the reports each of them notifies
+HID_DEVICES = ["keyboard", "mouse"]
+
+
 @concurrent_host_config
-def test_bap_unicast_hog(hosts):
+@pytest.mark.parametrize("stream", list(UNICAST_STREAMS))
+@pytest.mark.parametrize("hid", HID_DEVICES)
+def test_bap_unicast_hog(hosts, stream, hid):
     from .test_hog import (
         LOCAL_REPORT,
+        MOUSE_REPORTS,
         REPORTS,
         enable_notifications,
         expect_notification,
@@ -1809,25 +1824,65 @@ def test_bap_unicast_hog(hosts):
 
     host0, host1, host2 = hosts
 
-    initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
-    acceptor = start_bluetoothctl(host1, "bap-sink-lc3.bt")
+    initiator_script, acceptor_script, cis = UNICAST_STREAMS[stream]
+    initiator = start_bluetoothctl(host0, initiator_script)
+    acceptor = start_bluetoothctl(host1, acceptor_script)
     pair_le(host0, initiator, host1, acceptor)
 
-    left, right = expect_transports(initiator, configured=True)
-    acquire_all(initiator, [left, right], cis=2)
+    transports = list(expect_transports(initiator, configured=True))
+    acquire_all(initiator, transports, cis=cis)
 
     # While streaming, discover and pair the HID device, then receive
     # its reports
-    device = hog_bluetoothctl(host2, "hog-device.bt")
+    if hid == "mouse":
+        device_script, reports = "hog-mouse.bt", MOUSE_REPORTS
+    else:
+        device_script, reports = "hog-device.bt", REPORTS
+
+    device = hog_bluetoothctl(host2, device_script)
     device.expect("Application registered", timeout=REPLY_TIMEOUT)
     hog_pair_le(host0, initiator, host2, device)
 
     enable_notifications(initiator, device, "2a4d", LOCAL_REPORT)
 
-    for report in REPORTS:
+    for report in reports:
         notify(device, LOCAL_REPORT, report)
         assert expect_notification(initiator) == report
 
     # The stream is not disturbed
-    for path in (left, right):
+    for path in transports:
         assert show_state(initiator, path) == "active"
+
+
+@unicast_host_config
+def test_bap_unicast_power_cycle(unicast_hosts):
+    host0, host1, initiator, acceptor = unicast_hosts
+
+    transports = list(expect_transports(initiator, configured=True))
+    acquire_all(initiator, transports, cis=2)
+
+    # Turning the initiator off drops the link and removes the streams
+    initiator.send("power off\n")
+    expect_all(
+        initiator,
+        [
+            f"Controller {host0.bdaddr.upper()} Powered: no",
+            r"DEL[^\r\n]*\] Transport /org/bluez/\S+/fd0",
+            r"DEL[^\r\n]*\] Transport /org/bluez/\S+/fd1",
+        ],
+    )
+    expect_all(acceptor, [f"Device {host0.bdaddr.upper()} Connected: no"])
+
+    # Once on again, the initiator reconnects to the acceptor it is bonded
+    # with as it advertises, and the streams are configured again
+    initiator.send("power on\n")
+    expect_all(
+        initiator,
+        [
+            f"Controller {host0.bdaddr.upper()} Powered: yes",
+            f"Device {host1.bdaddr.upper()} Connected: yes",
+        ],
+    )
+
+    transports = list(expect_transports(initiator, configured=True))
+    acquire_all(initiator, transports, cis=2)
-- 
2.56.1

