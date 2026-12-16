Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436472;
	b=pY+Q2U9REidIyIBHBQfVhndFA0+Ctp0wvTUSWQczWOao8XwQQd9Pa5g9ICqEZqalAwPT
	 Iqi3zlWCl/9IOzhfM1G+N2fdZDdollERO9kOmwn3aIzRtRNOUv+jui4ZlViqG3BiCXPFV
	 04tL0l8Tb3XQEIwrX76Q3Eg6CTycxwSegDgBVXkfk5KwarJFzqLL3p7o9R+7+KY/0jYRa
	 BsJeb3Qxts6nJjbeAEFKsAZpW457yKtKnXmW8AfVyR387aoAzA73vL23/BKF0Yhxr507R
	 +0XZI5ctlVsCrUqk+y0Z9MXiS6Clh+lAqR5tOGhFe83TttlY2K6GJOmHHAmpcAkOX7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kGwRPcJ2THSlTIjmup0LCzUYL/aoSrDuAlvwkkFhM6U=;
	b=3X/9VskGEujqNiHfgxi7bLTPXs4weR+gDdGCk34oODuwXGm0+VIhb8qN6rLU48P4l7QS
	 HrOMBHYnEk4UPfuLvWzgmtABO5Z5j3bsJRh7KxD7fBHnq7H+4MEUt7PSEfZldR8ydmEV5
	 w4UDMC6yhmFgGz41K2kVD9ZG9hBQ3q6G3a+iBM4cZIxeBoRjnbYJ1Vmj3BvGzeYqSqBiZ
	 RKOUWYkrr57eo24KRqVWpGLa92zArhs3pKvvguHBfZl6WtWehw9denuEtHFa0FDPpHC8+
	 k/zDK3QQCTu17cr9twcVka6jhz2zcgsZmV8faEnGNzHLVBmfEtE2wnUQQldy29Cgb1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQ+7NiNj;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12E6606A329
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E12E6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQ+7NiNj
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-9a18039df77so404323241.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436471; x=1798041271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kGwRPcJ2THSlTIjmup0LCzUYL/aoSrDuAlvwkkFhM6U=;
        b=oQ+7NiNjbVtmYIYoDshG7cBm/VHMqpawoP+ca/2ExUN9SzOx0lWBVImUNLha4OfWID
         azW3botdBY90uqyk2CW8v+TPPvVbLsd5jfHRp5/zyDPSANGkrN3oWU5KeS+m+HmPsdJI
         NUSqrgAwlQgIY9Ed7KweA6/iT5FXv/VY/G/TV/Dtu8TotAi3YRFBEnS1beQjsrvxEEqp
         zu5UIbxCTlE/7SsYqBbz14jeVJc2m5VeCBhrpyhMAAr495GsxnMTF/6dWxi0OJGqgmVT
         I9ZLXwgjlAYSkuOn0P0qNHXDp9jHroMAO3/brNzwXyRVJ61ClVBJBs8uNxyjxbW/URTI
         I6Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436471; x=1798041271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kGwRPcJ2THSlTIjmup0LCzUYL/aoSrDuAlvwkkFhM6U=;
        b=uvsiOQLVN6rIjjCKo36F3HsaL+KhiwxVXTgOBWMO199E9bJ7vtukhzFg7dg+ZWFdeb
         vdDsWMtMLBs2d+d7apovDBS9kF6nPIJxtIv/LMnsVNcS9tQggS5eW9fwcab7z18BRIcr
         KD6AJLqLn9Fm3uYKqvhI63Vn2h4jQEmM277T4HXG12SWDE27z1RgpWZl7JVC+RSAmaEK
         5yXycHDwsm2lR2n65XZX07ffolfBRdPmj6JN/8yrfqKEfpb99kAV2W6+AH5rpR8GxwzH
         v8B19kWjC7QQmDlZCnqu5GY2v/TnAKFpmLYL1J7UMctRqM1ZohraGL956dcZFUAkv8S2
         ecJQ==
X-Gm-Message-State: AB4q+uEYOdfNFQU5/UO3GO9N1fzgZx5dQnNTNv844dJvLwRHvspg+FSM
	yXkNFExnUh66o3lZnXvf71pDHt4nFiszxAxD/W8PalN0HW2HJq0c07sOpJ0Yy5Ob
X-Gm-Gg: AZFdTZcEKBFXux7wxwmJrZVuv4v+vS6dAf9NW0npGnW6wQQEtYjtM5SURkiCd7IbGix
	x7zd2dxa5Z4wQOsZauysBC1FZFKCw2rqeeemFHl14GO3nySrH7SDSqnwGFfefB1hXGkWVgo2F5H
	bmm1cqo6hNvVWKI8JJPVVnZXXx2x/95wJLQliNrGERQua58xRschuuPEzqexf69BtelV1y/ZsKe
	pjqf7930ULYBumv7zM4yj+DZD5jkJIfIdn7cxh1ST3nfaVf3IqpWGIHQyxOGyLmuIQvq6Bsbqz5
	brdiacfHEG8bG95AWQUEjoraXHixHB9I69QkgSeP+uYz2XMHIOzikSbw6j1QQ1RQBwYbYCXtTMf
	thZK36WpVqCY1QmJeGwY9mS0lauadyvAU3IqgpF7oeMmnc3SAQZsUhzASFET7oYFItZuFyhChts
	jonHm4IBpQeqBDDYwAx99yunjXgnsmCDBQbPRWqfQWDSC70OFWi/vjDqfK3K9FXBLfh5gbTzlw7
	/5+vZLDG3BUsz8R64C8c+cMB/ac1HMViuZIAeru8rqt4sOs3sqL3vl40n3w8DJ9aXOJEipq8uzQ
	QlJONRasELP22Ffn4B5/fAjjzNqLtkCGAw36kQAE3xpksD5zNziwkyTTsv2Y+6aX1lbvJ3a/YkX
	kOBnsAP2OIFM6VsI8mBxuGEZLQqlXmAyFHm6YbTtgJpEAX6E1iAd4qKg71GBGNXEXHjTMx62sDZ
	lJ
X-Received: by 2002:a05:6102:15a1:b0:7d0:6cf3:d8f3 with SMTP id ada2fe7eead31-7dbd030b967mr1701530137.18.1797436470902;
        Wed, 16 Dec 2026 07:54:30 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.30
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:30 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 09/15] test: functional: add mouse variants to A2DP and HoG tests
Date: Wed, 16 Dec 2026 10:54:07 -0500
Message-ID: <20261216155413.91596-10-luiz.dentz@gmail.com>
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

