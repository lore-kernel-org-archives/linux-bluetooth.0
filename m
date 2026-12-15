Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358546;
	b=TrKArHzrO7h00ScWiGGusVAO8X0M/MbcLRkeky/+cTIVZsvEvwjuetwKMqAPat9kEsMW
	 QECF9RmeRorwH+vt9DrZv5OI8Pbc22i83aUCq29/d9RFqgwcijDGQMe48PdloWVTFhyZf
	 1kakWESp/bAhHEWl2bSHO24a+0RH+Ek8yP+zhmvCUUXfYc5R/nVYm1D+Fca/Q2xEhpVfQ
	 jrBvNOb8W5ctuCKsQ/JcuxuCCCTL9Nt1EiRI97nGMgBXzl7Lv6F4yb0NNBJQAHxtgheUM
	 WvdOXISiiAOCepRQU6UL1wB0GYQxw7OFHZwYAMOG6fE9N7f4YiHkINMHs+JG5dtl/iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kGwRPcJ2THSlTIjmup0LCzUYL/aoSrDuAlvwkkFhM6U=;
	b=Sp3SKv647H0ndlwJbR1hMPVgGnym2esTLrZyHN/XIxhyFW2KkD+HVVanwzNU9jNk9hp8
	 sYKeVsw8MIkTfxsMBW6JiQ48Qx3IQWf1bbC+za4ysgOlcB4XzW4TW59Iqx6X2Qcjv7fBM
	 9dLDscNU0BzUKMToNvvarRA2B2lWycn4IPkjZTahMkqtKP0uyHxbIk1S0T6dHGA0NOgPX
	 NmOFkVT30bnjC39vtACjkmZPYKIt+8kVY3N8owYb/wu/6c1yRIsrP/G+0k+ZS+YOV9PiI
	 dKA3vvCUO/CondFZfsHXr6cuWlOdxGSr3uU/SQvUS/G8sJ7fSMaiookwWLfQwRlfnrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDFROOg1;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5563606A326
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5563606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDFROOg1
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f19b5ddf98so652499e0c.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358545; x=1797963345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kGwRPcJ2THSlTIjmup0LCzUYL/aoSrDuAlvwkkFhM6U=;
        b=tDFROOg1gGBSl5lz0c9CkC3vYr9NC9g4GWoU+R7pST1zBKCKoHEVzoY+JvHtCnQ8dw
         c7i9VXk2T6G0dkrMhXybuDTvX7rZuiFPpEGuQAbugRnmQfgAdQZIsd+lQ/9vQV8TczNJ
         rgkupDZmDzEC8mKTwn1jj3KNmg4ZbEpiYyLx6EawrWHdHqI2XFHCPaUW48XK5ym8fF7r
         hkWU21omtiLrLNHFS59OdL7PhRVJ4m9Xv+bAb8pNh6bar2qn5ZK6VKcP+igJ27595ORT
         BkAeyQJBfXfBakncHPzDatenDTcDKtw+kDJ+SQh4xYo4LrzU/Df5godgEZA2wHquESpy
         wtsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358545; x=1797963345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kGwRPcJ2THSlTIjmup0LCzUYL/aoSrDuAlvwkkFhM6U=;
        b=mQSJl7iFTsVyrAIRafUDQFTm+4Clk4GXnP0+cwCWSMZQF63QIqz7xoN1+hSZB8/AJK
         BCFKyZNFRTc/rCYYAAeYAD5/g98cDeg4Xw7FQU52D53IfxCMgFxR2IBbOLvjmSnKpVf5
         4A3nWc4mpfoIp+hPI/Dr8/Py1RHJT0p59o+IRs/EnPMgpwgAg6VoEC+aez9p+ntMVPJq
         86tFwerUoU7SiOuI46HZU8ULvePQLJsDcKBFF1gKerqJmO58rJsXCUb5gKC9rmIZVpup
         0MPV1NRhpWfnZBHrH+cDoDilvLPbxs6OTIs4t2SetooJbCQ2m7D+IBmKPgjEXy+WRWYB
         BgrA==
X-Gm-Message-State: AB4q+uH5n/+9U4MMOCr0bTnPrZqwcTU8+aXJ+eH/vjlH8WVQxs84q3hI
	mYfczC90BY2C3YtnC3nGMy8hO7QbEmKeug8h9ujAFUZhEkV9ZVnpZBsmELN4g0ARZuc=
X-Gm-Gg: AZFdTZfxel29XLm9Ubz9zNtRGtwuWPbfY+Ble0r6mo2a78Wj/RUN+XoVucwsM+URFoe
	dygtj6VLsDDAtcSQZEH+ZF05BIXsZ+mCXBTRZ8Knnf4CZn2V39yG0emcNj9qia5XupE2YuBJDSJ
	8SUR9YNlRgQbmgibM8Ikvx/1HaQ3GHGLjexOsd2Iss8Zz8BWvCnRqWn24As7B0aqvmAfi1TuRz4
	un3OqrAeFoTISE69DD1YMo5qLnTivB1E/0IbHcjXvZFUd6OpC4MCh/r1Cz9hgau9l2tK2YNxyCL
	LvqpXLcTDMwX2ntaRSW83a1/9As2IEhmfXizReYkLWxltPN05kvDgkE/nWSfI35GB+8X7c4kZ23
	ZqbohlDKFjpSIuWo7h0I334j+rTwSfa3ETfl9HtSrc2kgFaPxwty/NjBdm1Tih9rRnEHFS87HrE
	yLV3COm7EJmkBtyTOoUsMuUS0DuV7wD1/tfYFh4GucJZa/aXpv3CVvFR4gWLxqYgS1nisq1LLIj
	OukrizBiCLLOzVtddyPRuGcVTtwxb4C3BRezgiwNkiOGyTgqZMF+9H1/JuuP20GWETlvttWRvds
	Jh/U9/40uB9csVB6Kis5D5LoQfYuR8eN6nYIR0sproSsDX+svj7G1CrEApl3RCuehQ9IQ3Qhr/k
	DWTowXFH2InlOl2TtlpFFfKzovs8EJMz7p0GJ6MFwitPLJw8znD4iBYo=
X-Received: by 2002:ac5:c0c5:0:b0:5ea:ca0a:374d with SMTP id 71dfb90a1353d-5f1a1454f4fmr719487e0c.17.1797358544849;
        Tue, 15 Dec 2026 10:15:44 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm738982e0c.17.2026.12.15.10.15.44
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:15:44 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 07/13] test: functional: add mouse variants to A2DP and HoG tests
Date: Tue, 15 Dec 2026 13:15:19 -0500
Message-ID: <20261215181525.1730655-8-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181525.1730655-1-luiz.dentz@gmail.com>
References: <20261215181525.1730655-1-luiz.dentz@gmail.com>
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

Exercise relative movement, button and wheel reports while the SBC
transport is active and after restarting bluetoothd on the source.

Assisted-by: OpenCode:gpt-6.3-astra
---
 test/functional/test_a2dp.py | 36 ++++++++++++++++++++++++------------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/test/functional/test_a2dp.py b/test/functional/test_a2dp.py
index a99348c965ac..16e11453359b 100644
--- a/test/functional/test_a2dp.py
+++ b/test/functional/test_a2dp.py
@@ -515,7 +515,17 @@ def default_agent(ctl):
     ctl.expect("Default agent request successful")
 
 
-def a2dp_hog(hosts):
+@pytest.fixture(params=["keyboard", "mouse"])
+def hid(request):
+    from .test_hog import MOUSE_REPORTS, REPORTS
+
+    if request.param == "mouse":
+        return "hog-mouse.bt", MOUSE_REPORTS
+
+    return "hog-device.bt", REPORTS
+
+
+def a2dp_hog(hosts, device_script):
     """
     Stream from host0 to host1, then, while streaming, pair host0 with a
     HID device, host2, over LE and receive its reports.
@@ -536,29 +546,30 @@ def a2dp_hog(hosts):
     # The source has no auto agent, so it is given one to pair Just Works
     default_agent(source)
 
-    device = hog_bluetoothctl(host2, "hog-device.bt")
+    device = hog_bluetoothctl(host2, device_script)
     device.expect("Application registered")
     hog_pair_le(host0, source, host2, device)
 
     return source, sink, device, transport
 
 
-def expect_reports(source, device):
-    from .test_hog import LOCAL_REPORT, REPORTS, expect_notification, notify
+def expect_reports(source, device, reports):
+    from .test_hog import LOCAL_REPORT, expect_notification, notify
 
-    for report in REPORTS:
+    for report in reports:
         notify(device, LOCAL_REPORT, report)
         assert expect_notification(source) == report
 
 
 @hog_host_config
-def test_a2dp_hog(hosts):
+def test_a2dp_hog(hosts, hid):
     from .test_hog import LOCAL_REPORT, enable_notifications
 
-    source, sink, device, transport = a2dp_hog(hosts)
+    device_script, reports = hid
+    source, sink, device, transport = a2dp_hog(hosts, device_script)
 
     enable_notifications(source, device, "2a4d", LOCAL_REPORT)
-    expect_reports(source, device)
+    expect_reports(source, device, reports)
 
     expect_active(source, transport)
 
@@ -571,14 +582,15 @@ def test_a2dp_hog(hosts):
     [Bluetoothd(), Pexpect()],
     [Bluetoothd(conf="[General]\nControllerMode = le\n"), Pexpect()],
 )
-def test_a2dp_hog_restart(hosts, restart_bluetoothd):
+def test_a2dp_hog_restart(hosts, hid, restart_bluetoothd):
     from .test_hog import LOCAL_REPORT, enable_notifications
 
     host0, host1, host2 = hosts
 
-    source, sink, device, transport = a2dp_hog(hosts)
+    device_script, reports = hid
+    source, sink, device, transport = a2dp_hog(hosts, device_script)
     enable_notifications(source, device, "2a4d", LOCAL_REPORT)
-    expect_reports(source, device)
+    expect_reports(source, device, reports)
 
     # Restart the stack of the source: both links are dropped, and the
     # HID device, bonded and still advertising, is connected again
@@ -598,6 +610,6 @@ def test_a2dp_hog_restart(hosts, restart_bluetoothd):
     source.send("gatt.select-attribute 2a4d\n")
     source.send("gatt.notify on\n")
     source.expect("Notify started")
-    expect_reports(source, device)
+    expect_reports(source, device, reports)
 
     expect_active(source, transport)
-- 
2.56.1

