Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005895;
	b=FoEm5BUEQtVSMPWX+pSI4TM6V2XymsGUNlXBVVfxhmdPLJUyMkZ2lbBtUf0hk+7tQwZQ
	 GnYKqVMrmQZ4ClZ7gOUOcJftaYZnoFnLG911Q4EAG5a0OPQ2nd+Ta+ye81vFut9Xmgc6I
	 r6GdRDll4vgPJ5eaL7yP/p4aGot+v7d9vuhPk7zx8AOV1tY3ppsyY57na1m/yE51pgnm8
	 01a5sBPs0PfBwYEvN1qUhBGxMZdVxcTDZRfBdPPYPGE6Sx+4jS3J3pmEQUMKoIO/5gKWC
	 xoXvk1xEZBFX0r0GBDWNMViapM+TFvWQIB4N33xAF0mA01y7EcY8JWY17LUrSVR2Evg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dMbHXBLhlpJJrDEIOL5cQG/qjFZwaUtOQiWeZKfXM08=;
	b=UTVIRtMldbmEde8UqIXrKD1pX6sxhuOJxKr7bhCXFAwc+olSTp9QOtO+gJI8S/SvsCLS
	 pfAZ3NFSW3Zqg7XqxywAY2S1z+6w1Mf39RsiP3dhzF9LpWUlag1KFwqoQmx01MaKV48yE
	 LttpmKXYyr2bp10YJCFcV2NUBbPB96RDqClzg/4epiFyVMsLkbYqRokffhhhGJ1O0GBm8
	 22wjgQQHBy2z0owzeXI93SGFP+iWZz+Aka4MSQWNtAz/jWa+9B4qTJO5dpYACaoiJFEfF
	 HAs8uzRiEPITvdk15lIbr0onywFpxPw2JUtDD8hm6ijSPimz8gWFr/vu39gLveVAyvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfKJmjuQ;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FA5606A69F
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25FA5606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfKJmjuQ
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7cc0ccc2fddso370105137.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005894; x=1797610694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dMbHXBLhlpJJrDEIOL5cQG/qjFZwaUtOQiWeZKfXM08=;
        b=qfKJmjuQV/BdJO+gzaUX78XW70T7JRnbYbc8EsMfjsnM4u3NVCvdcp+hN9c/dSmXfh
         +0eX0NtaxBAgqEPBg4YaH7OPr3ajkpGF/OHCmbcUnpFpa4bjUadPGqOiUY4sRRHwkLrZ
         LprS1SMhMSlD2hBHKr0zcoKFwI7+AUIB14ImPv3xIRT9Ci9iI2VjA+FnzQzaVWjDS41S
         nOiIApZYllry/s7F06pzfS8WVgbqijmuRhEIH2p+d9b5lk2lYkh+zE+VmGjOlzd8QU4g
         2Y/4ONpHy2Sv11IKYZYz00ENlOZ+BPmlXcJIxpsOC1YskNKER9zUgHZe0PBIKuJ8kHUL
         IJXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005894; x=1797610694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dMbHXBLhlpJJrDEIOL5cQG/qjFZwaUtOQiWeZKfXM08=;
        b=L9zrFjLN1+iCaDcwwYT3tfnofV15H6j/6WSWW5gciw24rs5N4YB05V6vxRRRRPjW2N
         9p9nThxYm5gWpX0oxkwaYHgGEH5FpTp1nTUXXsaUcDD260zQMqJ4cYDD8xx9lItM3VYo
         WarlcybRF9jvyJof+sjeFMtWwIqEcrtyTyNKAVaG0uWa+5ey42MHHK0AWLdjn1dz4Eqg
         z1rn1vX37kqLnTpYKYcWMPqz1bmwfAl8XefmR7k081TCkk1RPViumlW/zTaAUCOrd6QJ
         wFGlpi5tk+wjhZOO9VX6EcnX2VO2g26ARaQLrva2Oadyd5Pa7v+fFowYn+7oXQr6FQZf
         BdGQ==
X-Gm-Message-State: AB4q+uF2Xh2xhw+PIkzX5bjGXYUIkoQLV0/Osnsa+qr7jfcQVGz5akX7
	Y5EUrDqrm/J9dvQWvgYktn2G26+En/HuP3pkXjiBi+5n5maIdeHmn+qmu2BB3Ajf
X-Gm-Gg: AZFdTZcRn1GXkNV5MpSuYAf2be+hozb2HKgXyjuqxeRtPx/CfDmoX7X2d2FmUPxbZ0p
	+Emnd6t6paQYbtGq2dU4oWt/bCMjC64DBQzvg1FSAFrHLLlu6Zvov6JNqTqkDym0Y5ET+pA9GNN
	FvgkOlgMBkJBXUIEhdQtuvXkb2SGWZ0HZajIbBdj1ZLHYYMA430ddlmMkqcEq1gC88JewXG6Li9
	68edtYwFdKCXcuVLaNG5y6dmpeR4tS+PGDD4kpSHyARv4IPHTyTnsawSBVSN+0mJcI8m/ScTeMy
	vH0e/EkIfH+YR6W+mdyA4Dv5gW8aDGNlxXN4g1hwd2LfHHfW0I7s1cY0GU43JQIo+7ajs31td6T
	HjT9bRE+4lLbPaanUPLgfPiem/Vv1+EVvTPY9j5404aLsqpMnJqXGfXXqw0BSPcsJVJVxA0SXMN
	II/sayWRvaX7qDoYDLcOf1GycSsUbcBPTJbDI/Ad3hPmZa6eX8cKZIRr8k8NxD0zYKMqD+P48Vp
	ZGt9Ct54Yx9Qo9uQL0yZhHWapSKRtFtz2AdrWylPFfIaaYL7uA9yddATc73MAZvUJtyZaHzJ28D
	lNXeXNzym5x1IFV7hllB8Ii8+L9bxrf7jyaDvK5owfeZM2FaSk3JyhbH44xtMnHO5f0anu0uzDU
	90axUWNKE++qJQCjmGD6hPdk28zF2txhQlmX4qrn+YIcXBIi1RCyrTQc=
X-Received: by 2002:a05:6102:3f93:b0:7db:1584:4987 with SMTP id ada2fe7eead31-7db731f35famr2427727137.8.1797005894056;
        Fri, 11 Dec 2026 08:18:14 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.13
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:13 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 27/39] test: functional: add voice, mouse and power cycle unicast tests
Date: Fri, 11 Dec 2026 11:17:31 -0500
Message-ID: <20261211161743.4125097-28-luiz.dentz@gmail.com>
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

