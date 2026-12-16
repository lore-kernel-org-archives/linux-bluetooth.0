Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436471;
	b=t/oHj1P9Jwnagth0M/ATOmlvpoymqU9ZhcZKLWhCla/5H+DpZQBwEvuEvwM1OkPBO1D1
	 fguFegPvJamc8DlCgLUDFIBv6Iq1stdjpXrfUIdWhL6fJ6EBHAHLAaK1PrpvFQl5wmmVk
	 Q/dNVs3l5dmuonlIwFmPj92tBFXy7w7w0zr/AM5svhIBzklYUd0jsFzVtSVhEQR9UksvY
	 Jo7DK2BHx3CmPJRaW250YhET8TCci7ylrEngL9s0Y2Re8ClhLzFByK9UdoD793uPTXFi/
	 q7KNSSRT3+Mo60nPaEVg59v5y3DRunbe1edoz+116n2mK9orSp3emMuKzANid6fggOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tWclA9xkMh+dVrYuD4MWqATNVjVLgFfneRsA9oPR8O4=;
	b=jj+mtfCdIAabgAJTF+VcHLqvURf/D3eCkZx40n0/x6SjIK7AdDRwOPr32xsCObPfq4z0
	 l4C/Nfx1ZXJIPPnbOE48gr0YE+eE+5rAoKDgsvpskpPEQvjrw8ot9ujAR5T4ByjZAXRSC
	 vCr61Hn/gHJYb5MIZPAMuyM4VmDt3wNVvDLAH+2hE1zI6m/X6mYr51Z6mJHW2rceujouu
	 JFL6OYpAckcbYG3AxHmjfjbcaVTLLsxjKjgqsIlGdVUyCMZH71aAw7tgFuZPSvZ4vmXZ5
	 k6pMz3NHJENGeogwDHOxn+xUi1rGo0pWeHmJEmsPXiBS5pY9VU4yFCizGyxJUnVtOIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kz3MzPI4;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E98606A336
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E98606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kz3MzPI4
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7db1113ab5eso1159051137.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436470; x=1798041270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tWclA9xkMh+dVrYuD4MWqATNVjVLgFfneRsA9oPR8O4=;
        b=Kz3MzPI4pa+01jEu2eEt9CUgLVj9nd5owF/oihehaQzueAeKmmXTkXUV+nTyyAd4cu
         HUGCe0kAqKqVC86V6wId0anrSsvk3N5b1s4+8KS/0ZfGe6tUoqK8BQvLRIekXc74kGRn
         jEDw5+tNg6RSyzucN63r1kR+IYSKPBs8+GNeDp0COLm/2yVBvaNqFndytcd4cMvo7NQb
         HvEpAHI+TnNUD4xbzAtwmGDfEcQ0ZlqrGWCCwOg3LwqnNyj1sxhZgRSHPjo5DZD+2CR/
         lWWDmp7ciT+AtGNmO1DfAMNw0qiyOjD4dt7pfxSyjTKw3qhRMiY4LEfeM2btkbLe4Am4
         /Rcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436470; x=1798041270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tWclA9xkMh+dVrYuD4MWqATNVjVLgFfneRsA9oPR8O4=;
        b=ofsSuJR6KZ5UJndljwwWjyuyuHd0tKGDNLtTlWuVHUVwnBEVkHD1YG4+Ewka3mARlj
         qYYtBuh7BM2DwxBG9odwCXQx0xr8/xFwR+/89aiNtnE4IXxS6OM+hEtlOgJSOEdKJ0ue
         asMqlfQ4ee30tBUjYF7gclyq1nOSgAw4GwC4RbWcb5kcAZn23/1S6fDsknJUUWk44sJg
         BnifXFfG7o36Ukv4frhi5h1itVh0vQKk0X4I/NYqCe82MWEtp7pnDtLwmNhrbo3isuFd
         1pvPl5DEHrVS1Cbi1u7FZRMPrxihLIioJJZHnBqc55QM+UfDWaCaK4g0VVVhqCy3FEd4
         KsKg==
X-Gm-Message-State: AB4q+uGby36BQ9ihH40tpu2fGE05pbjKz9NKB2z3L4H8JArNjzWPWauL
	F2/HI+3Tin7bHA/sVfbyD7bfiSX9z2a00qr7ZQG5bnAFMqByDfZ/t7f/NEnEPehb
X-Gm-Gg: AZFdTZcWz7QGPZFkDvcvQMT6GKBBvtxJu+6HKs9T+sc2epoYAGao2UW5x32LHlhLt/S
	NDXUyh6fCGM46PbriJnv3h8ya+22N29La3/Rwmj4pgtEUHcYXaOZH30Df9Hr+R2525f2UHaeAqr
	ndMAmkiIUST3Kc5xR+6QDY2ekjhxS3atqu/zjI83dcW2XoqRerWozGAzHBc/jLV0ajd7qfpW3Q5
	9XV5glQlIL3zbYdujJyp3Qrrg5qnK9QgLrw2cKzVPi3yrkwxnimojrc+QeyJhpVb3NEOPymDQBT
	xkvW3+j/W6qgZB3PBzjRxArX19ukklpK+CMecl45XGu+fShpnZCswBccwv65XAlO9Ixy7C9TSxt
	UgzI4Eh50tnIkKwCak23RS7ZMhGMX0tBiHHTRpwHneKpKn9ww2joJtr6T67PYRl57Y+yUuzPekz
	PVYKK/YZlzyPxCLtUMWSRkn37drnFDnfonqrEJC9Lvsji8BDodnAiv3w2JiBnEGk1Th8PUFRb+Z
	L430QG3M/I3586M0kSgddmUnVUpQO7B8LTjqDrvPauqi+KpTaTOu0hPavddJsHVt8SAZmBukHsl
	i+vvK0C2bSnq58fn1Ggn+TlZoInqvSFKUAJ+K+JplZlT13fsQ7FwO7dYuMgdr6Qr1iVFZAwtMdS
	Cwwji+R29VacvII5fWfteLAYvlC8KcDaqb1To+yfYBQGIk6KOxmsHlnnc2fcZ15eZ1HTDT/aJx9
	wuwg==
X-Received: by 2002:a05:6102:808a:b0:7db:c941:ce15 with SMTP id ada2fe7eead31-7dbd2078cb1mr1197277137.3.1797436470105;
        Wed, 16 Dec 2026 07:54:30 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.29
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:29 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 08/15] test: functional: add HoG mouse test during BR/EDR inquiry
Date: Wed, 16 Dec 2026 10:54:06 -0500
Message-ID: <20261216155413.91596-9-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216155413.91596-1-luiz.dentz@gmail.com>
References: <20261216155413.91596-1-luiz.dentz@gmail.com>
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

Receive and compare mouse reports during inquiry and check that the
LE link is still up after inquiry stops.

Assisted-by: OpenCode:gpt-6.3-astra
---
 test/functional/test_hog.py | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/test/functional/test_hog.py b/test/functional/test_hog.py
index cb18abdf374f..2817d891a1d2 100644
--- a/test/functional/test_hog.py
+++ b/test/functional/test_hog.py
@@ -357,6 +357,38 @@ def test_hog_discovery(hosts):
     expect(ctl, r"\tConnected: yes", timeout=REPLY_TIMEOUT)
 
 
+@host_config(
+    [Bluetoothd(conf=HOG_CONF.replace("ControllerMode = le\n", "")), Pexpect()],
+    [Bluetoothd(conf=HOG_CONF), Pexpect()],
+    [Bluetoothd(conf="[General]\nControllerMode = bredr\n"), Pexpect()],
+)
+def test_hog_mouse_inquiry(hosts):
+    from .test_gap import discoverable, new_device, scan_off
+
+    host0, host1, host2 = hosts
+    ctl, mouse = hog_connect(host0, host1, "hog-mouse.bt")
+    discoverable(host2)
+
+    ctl.send("scan bredr\n")
+    expect_all(
+        ctl,
+        [
+            f"Controller {host0.bdaddr.upper()} Discovering: yes",
+            new_device(host2),
+        ],
+    )
+
+    for report in MOUSE_REPORTS:
+        notify(mouse, LOCAL_REPORT, report)
+        assert expect_notification(ctl) == report
+
+    ctl.send("show\n")
+    expect(ctl, r"\tDiscovering: yes", timeout=REPLY_TIMEOUT)
+    scan_off(host0, ctl)
+    ctl.send(f"info {host1.bdaddr.upper()}\n")
+    expect(ctl, r"\tConnected: yes", timeout=REPLY_TIMEOUT)
+
+
 # How long the HID device stays idle, with the link up and nothing to
 # report, e.g. a keyboard nobody types on
 IDLE_TIME = 10
-- 
2.56.1

