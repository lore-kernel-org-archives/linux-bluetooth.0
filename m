Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005899;
	b=DkwAxAa2hJ/pjC+VOCcbE1ZGyhwiIjdoJ5nsTD1VCCk7ga4pdihYXTSJ95GGCb6+izZW
	 SedlsizEPcFDL82Cv5R/RZR8DWW4vDpf1QKS9uwW2uE1e3eHlFU3Upax8xppJwEzznT5u
	 Xz0stDc5z2VUz0603UT/CtMSMADLMz1Ne+X9zcLOydzP3PUtZ/wkb4pPfMnsPsZwuzhgo
	 MCpnL+kP5oen6FvJu2kuWPRUT8zfDFtYYZoQSUyRorZrEbmA2Ow3oOc5m1TptBdVR5ueS
	 sR8m+oVEqRynIckMv8V2+RqYWLbssoVx6TvOrh+f+CpCkyvaxewstjZ6q9vRN2XtCmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4BRG7Af2epDQ7MSWidGfQuD21kpgAuO9vTo4uR5WOKo=;
	b=dXo/RjuJA8zkku2vXt1n0qtMK0sI1FdWOywAastd4axdzsDnBEKufBBkOtt9Pl0koqTl
	 +q5stK5uuf/tswFNiqXLDAmLUX27cPqX0aBKCcaROUBNS5mz8+40VGIJBB8frxx2Lii7s
	 nNRBZxh7NSb1YxCujtaad+ygBPeebvlWMuYcmpffTNYjieH7wdH5q6cImdwaWnu8v5l7T
	 bkkLxJsHc5MSYRJDfCXyYzRRmWI3AChAioe5ydBEejm88oHepdHEKPXqME7AtP88cky2R
	 5cB98M0+N1Sr7prb9+Zf5XMAiPezar8V5SvpCTO7EmGJ5vk0gYJ7dh+xi3BuCmhTP1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpBzgFaF;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C337606A681
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C337606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpBzgFaF
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7dad1e3e649so430533137.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005898; x=1797610698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4BRG7Af2epDQ7MSWidGfQuD21kpgAuO9vTo4uR5WOKo=;
        b=DpBzgFaFDpmhdeZUoPi6r0TNkU7cl9n3T4q996y56e17XpO8hN/oNHb/CU2GsPliCo
         UbEUapM8OUWi27xdASH0yhYO6fvRSrtiAHoAw3pPSChRAubvJMtjko7PAQbBZswxY4RO
         2vmlE3dWpFndT/KtwmqhQksqbAeGkXs0dILZsohpmX2IBWBpoWnB1+FTd1u8IED4+ujC
         cLvkVmFb5mVwI8mov4rFIlntulIuxXGlcrl6rqPDbaA75y+X03qpk4kn1LfAg1qIhOfZ
         bruuGqm7+HMJIMzIWZsVFbYFQaHOmLkDpZJTpAp4ubc12iYV+2jFykZ6hheaZbwbSekA
         bFTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005898; x=1797610698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4BRG7Af2epDQ7MSWidGfQuD21kpgAuO9vTo4uR5WOKo=;
        b=bunQsW/9cxmXJvCYWRZhdSqIcmimsjz+2RozTh+CUTBAueB0lb/oot1Z0MCGZZzAKa
         XoneGcdrISr847Tu6pt4w3V07XqUp+f+o1wzdHjTp+tyTl7EF8lF5Q2mrApLAJeByOmV
         I92fj84khd/JUkRBMDJKqP4WEOUWCuxAsTWq5uMwt1x0ToHCCF27eF+W/gl/p75JSyoV
         8aw7SuA+LfSmGle4oxDOdPvrdUeMqsBkSKY95Un3nNu8jPghAkjjol2xHllrGEwgf7MO
         Xvd+GGf2wvDFxM+ygwI3IVJ+WeucKuun+SiHkEevRQLlqouhWLQScAWlxkUI2ZcBaIY+
         9AVg==
X-Gm-Message-State: AB4q+uFqX/1YaL+5AWstVPRmeePEtQdaRIfuJSLbrO2KmTywODNhNu0h
	fBG8Zg1MYei1mgVfuDxpTG2edjVR+v2zDioePO2v/8zLx4wOcIZi0VjtyfHvyM4h
X-Gm-Gg: AZFdTZflIznxAg0Gc/uQ2bPlV0kfKV4KKmBGG6UW2dRFS6Aexj3jAdkd+TVrCLfOHUA
	TLZ1IF1On+2sC4IOYHtti1TlnGeAWW+xSnpdMJkRGlv3GQgxi1AJgjpEO77R+caeDodAnkg4ONi
	/QsfK9RBNUY3KRilMZHUJLNGVvOG91fiJxht8cNODi9PHBZvx9XeIXbUukYaH5KDLLgPbuNkXj8
	KlCPej47+kkXL71Oro5nPD/SV86BCJRVu2yB3pXJwBO51IAIGcMaXq0e3eVRsQUHTYmMYy3yV69
	qw9O2Lwsnqurf/dm1MKMxKcY2GiQuopM8VCjAChMzdjNjMTKQHYXquLJAv9AzoKwYKdAljx6M1U
	4sYhVHrwFvEvKhBDiaqonrwSgPdiM+A9Ido5SrlozZkbQPkIHkGR1VhlDDOdkAU3zp7gg+w5mrR
	NWTLau+4yWWKkj0ubmE9Nd33R56PS2186lpgTjZCblfLPkkpL7bf5KUEqb9jICE9qyTDUCABQLp
	mvLNwKJznbbL2w7XAEeDuZ5eJN2lCc7ax8Cx1UktLiaoQy0wUvsz/PYDQ7PIf1Y98aFkuXGbalQ
	sqBduLYWsBRFiIChrEMG1RrcE3FY+vv+gQYZZHxutCnMvWTJYohVqyNmoGoFQ25yJ19FWAR5ER/
	dXnz2rdr7vk046xM/9NB/iPNx1XZlLfWz5JpbyuIALfo7rAvo8w0eW28=
X-Received: by 2002:a05:6102:f88:b0:7db:320c:8f1a with SMTP id ada2fe7eead31-7db73262037mr2258738137.34.1797005898523;
        Fri, 11 Dec 2026 08:18:18 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.17
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:18 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 32/39] test: functional: add A2DP and HoG restart test
Date: Fri, 11 Dec 2026 11:17:36 -0500
Message-ID: <20261211161743.4125097-33-luiz.dentz@gmail.com>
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

