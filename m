Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269614;
	b=KE1gkrCc77WXB+wEpr3xvB/mUE4ztgfcJzES6rVNBFsiGHwcTceqQgHZSczdLPPb+LKk
	 xXjKHpxz6pkJ99qCAFjwbOMjQKgC7Vwi0m+G3/5xIorM5t66BzoDnuqfL7KzygNeRoM+T
	 FTkX5nzdN4+aNTHi7qZuhRxRwcRfGyedogiC7+REmWmwB3So/c06GTB9aW+5roeejwTpj
	 Q8kdnwbfMgGUpBlxfKftlnOdDUvZB3lBJYKhapklv2cxBxqBWttzvdMWR+I3Y7nAcrZI4
	 x437cHHJFcBf92OgJaYUhv2ezriKnbjZLaQCsGnXL8jwVw/34zt0mlL6S0NZyp+XDgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qA/rWxY7eS5JyRG6gGs2q1cIaJ2YRK9EGxZEmPxqZZ0=;
	b=Lo4XEDSaxnkS+5RAFOYYpZNIZ+iNqf4GwLsgJwsiNlorcIXld5t3tnTSa6M2oqS77lHg
	 ldimeTGSyTnLQ1QDvUxuqwSjdeIiZ2oDF0ENfLw5P7gyiJIIRq/LTxOGgHRLa8Q4GiI6K
	 tneOqxoPJlezh7jsKSqOo/A8/yXi7aI/bGAUDfsTyzP2ECA5ALAEdQejs4thbg1uveTYR
	 uhyXn/NqmYA+7xyfhFUb35xjvcb75Fjz11EUi75+jknBi0LsTSfuG65FIbf88soEOkvE3
	 m/30sWO4cf685V49rmpyXgicaO0vVPFdXDmWSTUl3njL8UGuGKYC0Cso5kn5Vxpt5dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BrJf/WLj";
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC79606A334
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC79606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrJf/WLj
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so2150722241.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269607; x=1797874407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qA/rWxY7eS5JyRG6gGs2q1cIaJ2YRK9EGxZEmPxqZZ0=;
        b=BrJf/WLjkhG8HWNWHzIFmIzvtjdlDp8ykaA9ez9LWAOSJceq6E6BkGnc9Ef1NV75h5
         R12P054x+kNu9/YSDiQrPZ/LkYubg9rcQHUxDzqhmhuAw/mCiL+VLdmV0/KPm0EE0F73
         fuuOhIi5mSpfkRZsPFPS91r6iZdxDc3vrfYaIMYR7I93xQKpUq8htHP0U5SS1qLazDy/
         7QSE3B43kqWC1HhXrdy2/Ya4Z+ju4b7n65fu1spfzIs6LAWx2CCRdS8iedzP5Q86d9ed
         j5Hc1tOMHXFkc6mO53R8uereLWx8jFcaCPYpikBJULArbVal5HQc7S3x+2t9OEzV2T7x
         KIMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269607; x=1797874407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qA/rWxY7eS5JyRG6gGs2q1cIaJ2YRK9EGxZEmPxqZZ0=;
        b=XCEo1C+aWqCvSe7NTPFPjryd+pmQ0XSSqrz0djDP7XStpDNgotohqDsPZryt22bT4t
         tqUu+J4eseme6Fm20xuxJo7wzVVbBuGxQdjQM6fofqYTTGyxaNnHYLWjN7/F9bf890J2
         fn8YueWxceVfQ6zSq63E4b3rEL1OOh5th2u10xrc/iKzTQBFIVJClotCnkzDz2VVBPm0
         VoIQNL1hSMJ5MNxaQGqx72iFeAJkXuVzuvlfz1rM1gn5G5/59SDiSDIPzd6PXuTMtUV7
         wqlscLJRHm8YQX7OeMJZElgkStIMLymd+NZrFH2pS3+XfYDDdppR8TSPkB1iKRsvhQFM
         rVCg==
X-Gm-Message-State: AB4q+uHr9zz8iZt04xErK9UokGhpofSWFLHVj2fnuoo8y+g4nHgjySmv
	jh03I4ua9d3CA3bQY/1u370NMOuPnkS8L4DfWf4Z0d0IkOKFaCB9yTafWq3IKLe4
X-Gm-Gg: AZFdTZfsw5gFInnMR2Hf71abCoTUjiT4GFZQunwlzwXDETx4pQ60yVTRG2OUgxEJlRy
	UyK37Jy5qgu/2xq3zzkUj+TOdBhtflXcwpVqHSkDNEaIYwouleBGP7B0JUOOmJm2gslklY5irpU
	usSG5g+pC+pVP8ou4OwhUVd/OF/jSjfifHrLPQ9VRS2+c5MLYtQa87Tb7ooYgX2G2HflDdXEBYx
	Vd+Fo57E9DuZ086/Ol8Ps4/5KpMVXp6uOrOIfqc3poaE4fIN9NYaNL8h/x0cxtwsPd/fDUnc9Px
	U5GWPFhyS67BI3RT3abG8MGFCryhSF800hwDk4jxOP6biEfSZWFgPfwIoIPoMRr9/zdWn5a89Rh
	Ti0VPffMjAIERicXoe1s6LjjkeauuVfUHK4ZaqwzgjvHJcF/Qc3T7mI4oPe9haaCrRvYnvSTDip
	Kb+UMKYvuEvopLJMxKJ/67qHFaGwu92NZEJGYI/QOKFL/36DzwZlAQPJb5RsxkDBwrx8CCm1CHs
	QY4MKpHr0ihKCrXcs9ouvolalk9K+9bQORzWlyjqmw/2Ca0DYDox0JryYEuTSWMY5/lo29udVWM
	Uyw3r8R3Brhhvq6vr75DUTJuC6SudBtKdeJ9nLEiYDtEHlt5pWy5AfRa4sfXEnELG+jZbRRToKT
	lam52SeWdKpkhXb0AHuzPSxE7j+v+d0Fc0KKRX13VvFZ3ADydqReHrZo=
X-Received: by 2002:a67:e7cc:0:b0:7db:2856:2dcc with SMTP id ada2fe7eead31-7db8e19650dmr3839894137.27.1797269607510;
        Mon, 14 Dec 2026 09:33:27 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.26
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:27 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 27/39] test: functional: add voice, mouse and power cycle unicast tests
Date: Mon, 14 Dec 2026 12:32:42 -0500
Message-ID: <20261214173255.1070867-28-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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
index f771c75e51d6..f16e4dacfc6e 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1797,10 +1797,25 @@ concurrent_host_config = host_config(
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
@@ -1811,25 +1826,65 @@ def test_bap_unicast_hog(hosts):
 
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

