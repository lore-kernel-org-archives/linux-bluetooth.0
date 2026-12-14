Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269614;
	b=Pr8DUF0nirt5lfqoPgMdWmwoVVAKbFWmkXvopxYzxF6pKdtFLMxn8GjFdA0ubYax9KQ9
	 UV07fTriwmAEeD25qc9HutuOjc7c1L6jZQAZIfClT9PqKJg8nO0PJUXxJAC1czLSiEYrt
	 uSuQyF9VKcovuU28hcYndI7QsQdMExLjmybBsY9DnshsMWUDtvkpw27nLmPeh2BG72qYO
	 6Q8ijOQs+ZipJcxLSECB+N7lr15cBlY4/KaQb8y5EWRXXEzdMnbKwTdrAM/mamWZkaMpu
	 TX5JHYSXUY6NfB7TlHDoMUNQnL8RGrUINncowlKrTV4ibonByGZDx1V8LeGtCGj1/Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4BRG7Af2epDQ7MSWidGfQuD21kpgAuO9vTo4uR5WOKo=;
	b=WQPD5TRc6BK5tOCbT14Kg+Y2pDnHluCFOc+0fF3D4oEwB1YYxY/5RQeUY4j7jynzsoo0
	 zzKilPk7jH9pjY2GN3Qda20WY+ymBza56iHVeqZmKP0icgizc3LVmRpSXWDs+BxAAgZPg
	 WTgsMqv76RTPM3abUfICWs0v2TsSEtCwD8Vn5v4V1cvTJLLmFc+k+6eiCi27wYms+h2fc
	 hM6VXRkJsXtp4gNiwBmdUCtmUJ3rTCYoVane0+xiEZGcgBOB8qSBwejIDjeHXV83K4QrC
	 67GgqGeobCygn9oc7Racu+8/2QLDA2kONcVuU6yX9zDhpr0BJlJZq0vMeD0bpyYnKOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nB4R55ZR;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE59F606A686
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE59F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nB4R55ZR
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7db1ef651e3so2144399137.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269612; x=1797874412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4BRG7Af2epDQ7MSWidGfQuD21kpgAuO9vTo4uR5WOKo=;
        b=nB4R55ZRZ9/yJyTemZrUoIIY0qHaHaTL2l+XR6iV13m9m/aOi4B+pxqLCZ+SB+KQMo
         M6zFj7BIqdRzIEDnnXhbUrUduMPk2U76vc66L6uKy06NBD/C4AyRJGAsrpHssXyTO0Zq
         lI9dVJtqmLxQgwV0qsRapIZDbVydhL1NoPPRssdiXQr98MUrOZdkWD4f3QckEozK+i30
         IMuD9z4ajfSrEbJKJupea4o4LNfusbkbeHO8jB7/j3xY7K4EuCGU14ZPS+TZq39hhQqr
         ZyIglw0cdjmMoxO5bY/dzFlJt4rhH5k6221bHJXug27fSoVeLyecnaiuZnDPWWsz0IVJ
         oQig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269612; x=1797874412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4BRG7Af2epDQ7MSWidGfQuD21kpgAuO9vTo4uR5WOKo=;
        b=SrXud6akSg/2uhOyw0cTlhVAyl1ZuL9TzT7c/ShsG1x3X1Mjmqm1IG1TI+gPfsCKS7
         C61wygPL4h1+zcON2aimUaXYcpv1jFXB1MWna7ziHcqX8b7aUTmRrTSaKKQFx/Urhkq5
         8dqHxf4cNQZgxgQEJLfHrBGKX/8v3aZ1EB+1vpt0M4X5eVKbpadLoF49u/+prkFQlTSD
         5qwDOYYQfz5bbKnYZ+4oYRP5lpEuWpD0+ADT1C1stmHqnnVIsypBtGJnLJFSxdrvtUvO
         zjAwM65ztnreGopwlIbC02j1nWIjTdn0SjaC9LC59yFWXt5OyJjK77OGSn1BSrKSfpF2
         uiQQ==
X-Gm-Message-State: AB4q+uHYzFy5/2lFUWTM3ahKmU3N5BMkfD/wN3cLPLbgtX0oDwf8MYdP
	hTskp+AglMNdhqq83qqFJ3fGRO9LPCF7RnaRTc3UAwUyIBEdKHOrjWqbmvkhM22F
X-Gm-Gg: AZFdTZdlItVw6pb4erRCKapxREmSjlGbD+wg1CKdptpiN4dqhNRdbKGXEKJdxiRE4Wm
	UyTGCb6sEomAYgHpsaLbPti9kLpEXT8SbJ1ctRhpmb5m5QD2d2BmP+XQ9Fwo4zOhHzKFJEMCREY
	0k5Uaz780SXPSZZ7UKK5m2lACkM7RwS5cHTIuUvtN7KaMRDaOLOSW2cL+9tAMOncFl9+hK88ndq
	M3cf8qjkgv2EWHPr+i0Hojm+mNhVqE1BwQ8eWx4VCHWQpr8rmEawWSIVzGbbQga8ga4eaZZPt39
	4UnPK+MW/iR3u8j5ukFoLOhMOAmDsiZSF3/vI1Qi3Eh2m5sFb1FJnZJ6KznRbTUjW54zMMP9q8b
	TPFZk3Gdw8RLSfGb5/yuL1+7DdQma12qsIXIxYv/e55ef4Fxiczc3JS9eR49qQeKbwwQj6Smkg7
	3Vj+DNNCMoOwhPFvWXxQGKveTtD6yqPajoXxwCcrhA6jXihqPWMsBR1C6DkcdWAE2HDX+/INkpC
	3nLN0OBaRMWQU8tx3N2G2PxYfwWZxLcJG3JQqN9b27q2DyCjlhNqgZkmRTXMvU1R+RvdV/xEj6l
	vxT/2jzEnZbQ/YAgR5dP1FQ021tIrrB5p91BfzQCPtI5H+rCgmavh5mya3LnbVdY4C1i4ztq4wi
	l5oJ/7Zh5mZKF/YueDbEok2Uc6GbF1enUWFM9kbToRX5qBM9e4yCbHOUo
X-Received: by 2002:a05:6102:3713:b0:7db:23a7:cc10 with SMTP id ada2fe7eead31-7db8e160246mr3865809137.20.1797269611769;
        Mon, 14 Dec 2026 09:33:31 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.31
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:31 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 32/39] test: functional: add A2DP and HoG restart test
Date: Mon, 14 Dec 2026 12:32:47 -0500
Message-ID: <20261214173255.1070867-33-luiz.dentz@gmail.com>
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

This adds test_a2dp_hog_restart, restarting bluetoothd of the source
while streaming to a sink and connected to a HoG keyboard, and checking
both are connected again and the stream and reports resume.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_a2dp.py | 94 ++++++++++++++++++++++++++++--------
 1 file changed, 75 insertions(+), 19 deletions(-)

diff --git a/test/functional/test_a2dp.py b/test/functional/test_a2dp.py
index 296428fdf3bb..a99348c965ac 100644
--- a/test/functional/test_a2dp.py
+++ b/test/functional/test_a2dp.py
@@ -495,7 +495,7 @@ def test_a2dp_inquiry(hosts):
     expect_active(source, transport)
 
 
-@host_config(
+hog_host_config = host_config(
     [
         Bluetoothd(conf="[GATT]\nExportClaimedServices = read-write\n"),
         Pexpect(),
@@ -503,14 +503,23 @@ def test_a2dp_inquiry(hosts):
     [Bluetoothd(), Pexpect()],
     [Bluetoothd(conf="[General]\nControllerMode = le\n"), Pexpect()],
 )
-def test_a2dp_hog(hosts):
-    from .test_hog import (
-        LOCAL_REPORT,
-        REPORTS,
-        enable_notifications,
-        expect_notification,
-        notify,
-    )
+
+
+def default_agent(ctl):
+    """Make the agent of bluetoothctl one pairing Just Works."""
+    ctl.send("agent off\n")
+    ctl.expect("Agent unregistered")
+    ctl.send("agent NoInputNoOutput\n")
+    ctl.expect("Agent registered")
+    ctl.send("default-agent\n")
+    ctl.expect("Default agent request successful")
+
+
+def a2dp_hog(hosts):
+    """
+    Stream from host0 to host1, then, while streaming, pair host0 with a
+    HID device, host2, over LE and receive its reports.
+    """
     from .test_hog import pair_le as hog_pair_le
     from .test_hog import spawn_bluetoothctl as hog_bluetoothctl
 
@@ -524,24 +533,71 @@ def test_a2dp_hog(hosts):
     source.expect("Connection successful")
     transport = acquire(source)
 
-    # While streaming, pair with a HID device over LE and receive its
-    # reports. The source has no auto agent, so it is given one to pair
-    # Just Works.
-    source.send("agent off\n")
-    source.expect("Agent unregistered")
-    source.send("agent NoInputNoOutput\n")
-    source.expect("Agent registered")
-    source.send("default-agent\n")
-    source.expect("Default agent request successful")
+    # The source has no auto agent, so it is given one to pair Just Works
+    default_agent(source)
 
     device = hog_bluetoothctl(host2, "hog-device.bt")
     device.expect("Application registered")
     hog_pair_le(host0, source, host2, device)
 
-    enable_notifications(source, device, "2a4d", LOCAL_REPORT)
+    return source, sink, device, transport
+
+
+def expect_reports(source, device):
+    from .test_hog import LOCAL_REPORT, REPORTS, expect_notification, notify
 
     for report in REPORTS:
         notify(device, LOCAL_REPORT, report)
         assert expect_notification(source) == report
 
+
+@hog_host_config
+def test_a2dp_hog(hosts):
+    from .test_hog import LOCAL_REPORT, enable_notifications
+
+    source, sink, device, transport = a2dp_hog(hosts)
+
+    enable_notifications(source, device, "2a4d", LOCAL_REPORT)
+    expect_reports(source, device)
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
+def test_a2dp_hog_restart(hosts, restart_bluetoothd):
+    from .test_hog import LOCAL_REPORT, enable_notifications
+
+    host0, host1, host2 = hosts
+
+    source, sink, device, transport = a2dp_hog(hosts)
+    enable_notifications(source, device, "2a4d", LOCAL_REPORT)
+    expect_reports(source, device)
+
+    # Restart the stack of the source: both links are dropped, and the
+    # HID device, bonded and still advertising, is connected again
+    restart_bluetoothd(host0)
+    source.expect(f"Device {host1.bdaddr.upper()} Connected: no")
+    source.expect(f"Device {host2.bdaddr.upper()} ServicesResolved: yes")
+
+    # The endpoints of bluetoothctl are gone with the daemon, so it is
+    # started again to register them, and the source connects again
+    source.close()
+    source = start_bluetoothctl(host0, "a2dp-source-sbc.bt")
+    source.send(f"connect {host1.bdaddr}\n")
+    source.expect("Connection successful")
+    transport = acquire(source)
+
+    # The HID device keeps the notifications enabled for its bonded host
+    source.send("gatt.select-attribute 2a4d\n")
+    source.send("gatt.notify on\n")
+    source.expect("Notify started")
+    expect_reports(source, device)
+
     expect_active(source, transport)
-- 
2.56.1

