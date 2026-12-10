Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937146;
	b=PRmAExC/RkEI+LqIYgvK3b9HA6HeUQ5YTi0r68DLeQ9YD46XNK7PYfVCyOQNabJOkQRH
	 0L8jHu6WYfq26Z4VQse7l6PflBCOda5stQuhIbKN48LqXKlDNjx+3lebMrzq/rYJ6aPsl
	 3BEjM1rtftWDtApsNGOPiAD3kvvwEWK+irCM8IYxJd8RfhE27fW8eJYbIyX+Nc/qyCPDX
	 54WiyZ+WrlG62ALowTyYntdLmPY1L7WS842YsLm+8TdXrcbWUh6H26ysoG1XRb2nAY++X
	 rKMQ2C5BfoZk4TZ1k+/4cagmAXttYjEFvogrQsYfhqVco7+41x5O8I19OgE0Tm03aSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4BRG7Af2epDQ7MSWidGfQuD21kpgAuO9vTo4uR5WOKo=;
	b=F2CACb8AmqQEanX3bYyFfUnT8mn7KGN/t08AfpXj2mDZJxPo1HDPhWszyRzaWo+TRQ7n
	 JrFJMNM8bdfpZrnNXhaAmN4hSbenvz9hYOIEm5yxKDna+MhZUu/1EJOH8HHEK+4IaH613
	 wPkzZf9py/upga9577KvciqOc2CE+OebPiWYr+2y13jBCqacf2vpw0EO4LC6YauugOMLJ
	 UGA8Xsw+RV/V9O2VRBkOFqeGONaWzC3uwH4N5/yHZLj6clTCLxijrjArn43xuxQFqT45C
	 yAs18XjRx8HGHBlyUCCTQWvk7fPqfCcXr2YL3PT7/EC9NQDrDIzT0NVxCn9f285rm1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L0arp4p/";
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC367606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC367606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0arp4p/
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5ea969fafeeso114547e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937145; x=1797541945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4BRG7Af2epDQ7MSWidGfQuD21kpgAuO9vTo4uR5WOKo=;
        b=L0arp4p/5IvJrJ1J5bNFSNF/HZhMpSs0xO6etR19vwFd9L7DjAwl4BOIB1h3Ysn7Ow
         whEszc8SgDBGkCo8amHtU9J1th/RdWXgOFImba4DHet+R2K5KG8TZG39564yOStSgDGV
         bnprpXt/JvFAQKU51sKaFP4XH8bfXN/Xfc32mTMhSOfpynd1nfEhB3HlEzRyDRNSHYEm
         5LZIRukIvzOjPTqNzEn8Wl3h/oSibW1ccajgV9VKTYYn+IZHYxWg6QH6b5H7SbxNSXl6
         w4hjzrfuSut1cPWd478mK42+ZoEDgXqkRn8klhg2wMwGh7Nutr4p6SAhSi1pCsd1aivZ
         saRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937145; x=1797541945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4BRG7Af2epDQ7MSWidGfQuD21kpgAuO9vTo4uR5WOKo=;
        b=coUB+Tgpvi0ioLveHKc9NBO4Ylh5Yzm2zc65iqHLoUY84A0tQSEIj1w/A2BmKFSOrv
         136vAhyTOqEBy1p6XzbX3WTT6flf7Hx15FdoA4Wk/6fQgUL99f0+3toaKOZkUr9gGNSv
         ddOtRzJGXTd7qx61BatEtDwT2O9OGnxOn3R4cVd5WvYI64aHeBl0JPo5NP0aZTOulMRb
         xXNlzGsmf770WmDwHBh1pUpQfpRcQWQFRrtCatLY2q2ylbomorBs9jYq5LJLjv5YTBtm
         m9Ilpvu+VJ++cn9YLWUanTDR+alsUm8VIM9YZnOgc8QF9p8xJVqy+1AjPL8suFopyNZJ
         6Egw==
X-Gm-Message-State: AB4q+uE6dItI0c7OMY1MM1ZfqcQ7YJ6XC3GUr3KEKlcTueLK3D4N2PAl
	LF4QJm/ECpXi+M96Iw9is60vnDeX4b8ePt8yD+878iUr67MOnkbkE0klNPRtI7Gl
X-Gm-Gg: AZFdTZeIEhAtvwrk4KTBLYUI+spAq5lJRU77CswJQQ32SiTkDm9s5TLKIdkC4t9h2rt
	+tcqaDHXvMmNoO5XKkNxMmXAviNH/MRaFq7yLjC91Z7TY2xc25TTCQZtiTkiBoJJNwDQeO++O9a
	gYR3zYLpMIvzt3D11WBJlCBf2PjRlXkF7MqlTDQjAamcIQQvCEwtJK6NmbTndsswikeF3jBTPiy
	k2qNPTwYpEGvxrWSjY8bREX800aWnHC3q49SbVRlNY5k0SlfBr8QktaAHlNtKHX5IKgw9/Ua2h+
	RJWkoZfnPUNSchR9w5Gg62n9I6KnMS+8A1W2kAOINtN8aDjIyvJ7WvrRjDnnX8OMrD+ndm3gFnd
	jxqTb89hZagE4a40TofZy3Y0sfCs3mypT/DjAb0Vbx61smUe2VtALW2ltMGEmWLMZCRl1+KRc9H
	7OLcY0eXMavW5sdrifxXle9XK4bTEIe/jRGXbSvElOiePQK5k6U0TtYKPqmS7ScMSQHox1QJ4lG
	S7EErbiV6Dr43Wbn/MhFktcL5Q/h53ZN/96k7aPiY/OEkyUUvnaPIqylYwFwKi+96QNGJC0KczG
	8uvTQHO2m9DcNVhDRaDGkB+xu4fMxqb3979YzbTaQh3EePUxhqVydofMTZAVxVQB7S1IzdKJyNE
	DMh+YrBU7O9MqlnBgZz5sNUe7gZYR9QOjnrgVTPea3Zmd0yRVBKLxmGxWbzPHeGz5wvbVr6z4t/
	2n
X-Received: by 2002:a05:6122:1827:b0:5f0:1e92:5cb4 with SMTP id 71dfb90a1353d-5f0676b99a0mr557382e0c.18.1796937144530;
        Thu, 10 Dec 2026 13:12:24 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.23
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:24 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 32/39] test: functional: add A2DP and HoG restart test
Date: Thu, 10 Dec 2026 16:11:40 -0500
Message-ID: <20261210211148.3821870-33-luiz.dentz@gmail.com>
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

