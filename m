Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921443;
	b=N8EQy6JY7P1+na5dIOMGmxVB7ho5QSdaQt1cnvuxjTcujPvJet2LHKYPTBKjLL4Uv2XT
	 Z2auGlEzQiIqq7kw8czTCFaHd4xbFhTd0QqNBB3ly2wl5bvbUuaP/Kgrx+MREZKWiCDxr
	 fwj45vfm2H3LlzhBm2R0U+GMBAXZ/pj+ETo1v4PxN2HKHNndojaYtzbFqi4fgnDUQs76q
	 Xpg9mOw8x1RyRVcysiomwWxdlg5dbeQCOcnI2KhO/jj+u4+2aO8q51PUA9zKKvT+TTjtB
	 AiD2yQTO7XN8tB1VeMAuiZsmSVgmUAb8wK0TOuh0a7UQcNnftScTwyAEvlArIIhZSSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4BRG7Af2epDQ7MSWidGfQuD21kpgAuO9vTo4uR5WOKo=;
	b=R/obzdD+gLummP5px9U9qwYhMbpcTBdO8SeK4XRbbiwWqm257QfaZdegS6tGLf5Soj6f
	 PcwGsjrhfIZYCzAkM78G1YovoCSbj0zjOL8koJaZNHfb3l309r0EdVzQUxuIF8oJbHnxC
	 py8zvm+NCtkA5/PirnqeZBRJkq/d12ClW5CAbyfRDD7fnzNSQzSg3Qp2qG6Z0R/AeU2Rv
	 DMdGvdhxmms2zmYNJVuJVfDOvAxJd+3pqLqk7vqIAeuYwQwsEsdDYi+F+fSonJPoMJkpv
	 +93KckYx2Ng4t177sMxhQ4lW/6MHfLNQ+QDdGQvgIwiZLTCKRTGRk9P7CCa27xeLEYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p884h8VC;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D393606A32E
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D393606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p884h8VC
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso534223e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921442; x=1797526242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4BRG7Af2epDQ7MSWidGfQuD21kpgAuO9vTo4uR5WOKo=;
        b=p884h8VCO6s72yODG3EgVQTDhqfi3PMbGKBOt9BaxbnWFeTogaYJ5x1I6evap5mt0m
         8MeWHSxuKVtB5iq/kmmMHrEpjnZzu7t4lINXMQ/Q+bT/4luFkfv8OcBYWvnAXDtwlQzp
         s0wwQUQdQnBAI492lVw4hi8mCeOuIf9Df8N1DTuMo03nGJ3SJ9knj62ojxMIXFS7P1wI
         ODBaQWrvqEM6srTYYTbNc77YG3e9D7woEooAYAEqw4GU5jXFd1ZQclxQP4ihr8uEIc+Q
         Ny4HsB/IW+9xENu8rrB62oZCRfpf0gah/z+qJOKowVrThLJySY7vBLuu+thIFEpVZ8Tv
         4M5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921442; x=1797526242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4BRG7Af2epDQ7MSWidGfQuD21kpgAuO9vTo4uR5WOKo=;
        b=koeyrhTKdy5ndl4rfjy+EA/72HR8TLZU3kFJ2jXWi2IxxPWfClwrPipCmY5DkNIH9i
         ig1m7mahJtSdz8XLPlKd0D1J0eyihcC1Cu+kITTd70sTghTU6saVtdloKeJHZUIwk+Wr
         8x0Drv19hA3qUfS1Rdzs+WX6j6gDnvBw0+B2Py3aIINOF4KFA75FW4ZgHSG9Zhat2RUR
         reqkzMMAGGip5UW3DQCOivVCgsPBkyebiRKRq6p5cS/MBVY5T/p2LL5WDsDBMNDu06DP
         MmV6BozQPytDk3DRD8ZG/iVE3DAa2w0lClTRfNAXfJ40ZjYuMVQZ9k4HiUhuBjNWRt4U
         TT5g==
X-Gm-Message-State: AB4q+uF2ahqTPxbCYcPqOvq/fb3yxOtvQHK6+1hqXFRgo6Pu3EMQMwHo
	4/9QdYAZT0n2QFNBskUrpZf+AM6rhVdN3WgQg3SOPheb5vdk5uNo562oTzdZxFYH
X-Gm-Gg: AZFdTZcutHvMBXd0gNwMNK4svKoopF1P9jsBVbmcZzvzMfc9sZSyg4OXLHzpbnibxXe
	ubgRQtvIdAkzvnTBap9QybZtYEqNnQ9uEjGM1YgCqcbYuzTK3yGAUMw6kUChN8fit4hYBGT0XBl
	EzBUUCvmU4OAepCnVIbujNUBrAbgadSCo/c/850g2qarfFO+SYtjCiAL6tXZWI/fmNg1d7wMVkQ
	mfrH0BdCPjDkICUAzik6zlPW5ete3LOGzqEL4oLOCUhleTT3ILXSzysxGmqELxxmH13NBMaAoO/
	cIbWzmT8iyqg8ORg7cRXMy+QUmxVTRt/dTsuS3nLG00LJSwjYXvW5wHArZEVoPAGxBRLoHCKCR8
	/DCiAK5ZkGnhHspmJVGB1zXqp626L31AxwiGlzMvD0g+Ju+aII+xRXJZfDqPDNLyBnROlRDuu2N
	JJypWEjx3c1PhObQTcFhJ+2sWxC9bZh7/HSiPCGgDFp3RIHmoDgcAFzoOz3MdI1EJVFCtlxITJZ
	/uNAfpmVUqsNzX5VcK6gevHTEKxwh54sEqo5jqO+uH81ggq5LxeSn25Zb/nak5h3G349xtepn48
	K4FmY3tO+a36ATUiBh3INZFQKVgRxfbfqcVIWy8bh5LSOOy9VpX9/FMVYJblD/Fr22ZqT/rJWEe
	S1v9YST1TZbrUaStuh9pCuDyvrgzUzJsIV+fz6ngnbcc40u0lhWdq74w=
X-Received: by 2002:a05:6122:21a4:b0:5f0:31ba:8f39 with SMTP id 71dfb90a1353d-5f05336702dmr4175265e0c.17.1796921442408;
        Thu, 10 Dec 2026 08:50:42 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.41
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:41 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 32/39] test: functional: add A2DP and HoG restart test
Date: Thu, 10 Dec 2026 11:49:56 -0500
Message-ID: <20261210165003.3579200-33-luiz.dentz@gmail.com>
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

