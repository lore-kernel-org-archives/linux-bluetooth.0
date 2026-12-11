Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005882;
	b=kCYOyOGUh2+k7olMQEtxlOrkLGuPrtRTTv9Oe6SVRhARDeMVju1xmXscyC8+tDwDPWr9
	 zbKHLXl6UPKYBHh5KOjFbng6An6cv8nxqTshwnvAOqohr/+RQqOSPLTzAdbVLh5INgqIG
	 6GxpiHZ2ysaeiIKqLiko++fP8CYlzE+2hgnhRjpIXKuyTJBclNibXfuyiF+llAaMEA5ms
	 VyoTkkM+myWSfd0OxLGdbJ5fXzxxZHexMIzM9kTF4lwBQymgFdF2vrwhxneUd4xvzf1F1
	 J8Z9R1w76saUyrirP5t6mnWDzJ5I/cqI6GZAfyG+rknXptht7DRxz1tAd1gsLrXCSUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
	b=XJqWlwueKnrsUSZfGRhUBJ9FV5m1x9g17rVS40B9iznYtlTRKMCw0cMuNe+3biIT42Yj
	 /hAnGdw+q3YYdZLNIYv7FIWYOrhCuBHCQeXzKU3Uk2DBb1uMSYyJMZDoakgrjqwBfny5Z
	 wMR4goqLovkU0Dl/SQgLlNRA9HtUWX7qaZdIftWPXRcHo2JeGR48akQMOhzu+bYGbmFd3
	 EauJmzY0CYJHgU7ai32Hn+etI9tr9DRMSJx05uWcW6qG5K9LPJJPwWY5haDAaYjbyieL6
	 iCPKijpgjPUhAYDtsR/fRXkR6QqMbR16UuCujkojUAGWYujz1f7SzvoZEelXKUmT0FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcBfpcEy;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4D3606A68A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F4D3606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcBfpcEy
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so551513241.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005881; x=1797610681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
        b=GcBfpcEyvSybWLYUy+RjT6/hJQGF/LnhCVp4Q2XS+0OPR6fZdyyW/eoJS0O2SqQBns
         9VyJyw/6wUCBXEE7PFb6+HhcmkUAwxJrysk8WEFinqog0aIId6cg/tgVr3vxQwY1o7+K
         bQBbD0UpHz6KAVSzw/lNBNFoKcR62nszHDaxSs8nk2ndpbsJjpWdI6aij2+ZLAEy6sXv
         DUFC9HQMxCmTuMVOHQE7b39gOx/Q12wmGt+tiN78bBxg3VCqzlimNflEiPhKMpRYMeI4
         NS1CPmLQeViWLaKMpxtpqjg14cQ8GKiKsHnPP+hhZ0nABGiNEuVBO56JXy+uUbjSJcNC
         19Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005881; x=1797610681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
        b=KpiirYfgYpB8rBfSD6VJOXnYOLT4kb3+8+GeIOJxm+lVESvysKuKtxhhvHBWHKWfMR
         xnkA5dVvx4f4+w0PRrI9RLAg0Z6frqCUUyg6YhwVn/CWykzsVk178jRZ4XBevkDwYtx9
         R43lamBdVAvNWZLmENB12OgZOG5poOpvIT4zQ7EyPwtqh7xzhEEjwrXoloKIIjpebjn0
         JkDKUSmyNig3XgyMg7Y0UdkM0ksUGynfPQAskkcw5nxp7s2ZgGR7DSb9kHUVmVEDMEXP
         p7s4wdlAFqIGmdlj6Av8t8kk6dIq+1+JFFGvLaCP1QT7UaRZ1/E5e0r0jLM7cGW/PkNX
         GY8A==
X-Gm-Message-State: AB4q+uEc9wIV2xQ0zO5yhRwiimBzVLRfqRHkEMPHfOFXwZJvBxGJuJ5+
	lFBrKrdW20vonOZNZADDl7h7inYTWfftuWugYQMk2Q5eOgi5cSodOLOU8FDsn54O
X-Gm-Gg: AZFdTZcdLhvGuVsgbHFEvOfsWloNrslc6xK0z/ZPN0/TTJi3Bhcg7XFiVlIQLFWYu9B
	NCwDbrccwkpvd1BYoQCtKlZ8eUop5zD9gPa1F7yl2ako2xRgtL15yn5+vW6ZxWQkWjCKFkCkOzv
	LwADRGZK+3pyw6N5BwatfS8VorU2yD1febd5lD3HhbVJw+yfaoEmAhCO2pI3NwiV5D4QrMFQJIv
	03kYPh+2+bjKUTguLRwFiejdVTpyZunBwcU+rQPvbm/YsgLOuJViSZJzve8bYZtB70qk9E6FAdg
	rd6XctnQHO5J8sPk+kxHN0BnsatpbFP6IB/h04Izaq18nedsUNxdlsSNzwPSLj0FtPc9NwH7Rvn
	akFO28zkHmDFQZlecV86lGvQxk2D6yFB4/PhpJCkrSiwTTgjGFOhqLFOuAsrBHCATzvVZX7SEX0
	JubsRxbLsprbULqNDB9wR05agDIlzOaJw+qxyatP2g9LhDHZ0mqo3OOyCK4cX+yTGB4TnCKpmZM
	dYDoRhuIjU21bu4oXgbnD2L6+aE36EnMn7OnaUg/31FQ2SgrzQA1ndVOWVD9XWvtk+/X9nsHRoP
	++Hu+5SXG+cnPO54Gij4daUNdd803VX9AAgK26gXHMHWxCeYMxJ+GVGduInz8BeatPuf2Hy2xz1
	lqqjHTwLnm7O6LGn6EewLeWw9l4bXy6EJK8ZeCoGe1TGohYjM+8kaA90=
X-Received: by 2002:a05:6102:94f:b0:7db:1828:d61d with SMTP id ada2fe7eead31-7db7313db97mr2442474137.8.1797005880823;
        Fri, 11 Dec 2026 08:18:00 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.00
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:00 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 10/39] test: functional: add HoG mouse and discovery tests
Date: Fri, 11 Dec 2026 11:17:14 -0500
Message-ID: <20261211161743.4125097-11-luiz.dentz@gmail.com>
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

This adds test_hog_mouse, with the HID device registered by the new
hog-mouse.bt script notifying mouse reports, and test_hog_discovery,
checking keyboard reports are still received while the HID host scans
for a third host.

Assisted-by: OpenCode:claude-opus-5.5
---
 client/scripts/hog-mouse.bt | 39 ++++++++++++++++++++
 test/functional/test_hog.py | 71 +++++++++++++++++++++++++++++++++++++
 2 files changed, 110 insertions(+)
 create mode 100644 client/scripts/hog-mouse.bt

diff --git a/client/scripts/hog-mouse.bt b/client/scripts/hog-mouse.bt
new file mode 100644
index 000000000000..4b8ed563434a
--- /dev/null
+++ b/client/scripts/hog-mouse.bt
@@ -0,0 +1,39 @@
+#
+# Register a HID Service (HIDS) acting as a HID over GATT (HoG) mouse
+# without Shorter Connection Interval (SCI) support.
+#
+gatt.register-service 0x1812
+# Primary
+yes
+#
+# HID Information: bcdHID 1.11, bCountryCode 0x00,
+# Flags: NormallyConnectable
+gatt.register-characteristic 0x2a4a read
+0x11 0x01 0x00 0x02
+#
+# Report Map: mouse with Report ID 1, 3 buttons and relative
+# X, Y and wheel, 8 bits each
+gatt.register-characteristic 0x2a4b read
+0x05 0x01 0x09 0x02 0xa1 0x01 0x85 0x01 0x09 0x01 0xa1 0x00 0x05 0x09 0x19 0x01 0x29 0x03 0x15 0x00 0x25 0x01 0x95 0x03 0x75 0x01 0x81 0x02 0x95 0x01 0x75 0x05 0x81 0x01 0x05 0x01 0x09 0x30 0x09 0x31 0x09 0x38 0x15 0x81 0x25 0x7f 0x75 0x08 0x95 0x03 0x81 0x06 0xc0 0xc0
+#
+# Report: Input Report ID 1
+gatt.register-characteristic 0x2a4d read,notify
+0x00 0x00 0x00 0x00
+# Report Reference: Report ID 1, Input
+gatt.register-descriptor 0x2908 read
+0x01 0x01
+#
+# Protocol Mode: Report Protocol Mode
+gatt.register-characteristic 0x2a4e read,write-without-response
+0x01
+#
+# HID Control Point
+gatt.register-characteristic 0x2a4c write-without-response
+0x00
+#
+gatt.register-application
+#
+# Advertise as a mouse with HIDS
+advertise.uuids 0x1812
+advertise.appearance 0x03c2
+power on
diff --git a/test/functional/test_hog.py b/test/functional/test_hog.py
index 0fb5208c6281..05734d2f7e43 100644
--- a/test/functional/test_hog.py
+++ b/test/functional/test_hog.py
@@ -283,3 +283,74 @@ def test_hog(hosts, init_script, flags, sci):
     ctl.send("gatt.select-attribute 2c39\n")
     notify(device, LOCAL_SCI_MODE, SCI_FAST_MODE)
     assert expect_notification(ctl) == SCI_FAST_MODE
+
+
+# Mouse Input Reports: Buttons, then relative X, Y and Wheel
+MOUSE_REPORTS = [
+    "00 10 00 00",  # move right
+    "00 00 10 00",  # move down
+    "01 00 00 00",  # left button pressed
+    "00 00 00 00",  # released
+    "00 00 00 01",  # wheel up
+]
+
+
+def hog_connect(host0, host1, init_script):
+    """
+    host1 registers the HID Service with the given script, and host0 pairs
+    with it and enables the notifications of its Input Report
+    """
+    device = spawn_bluetoothctl(host1, init_script)
+    expect(device, "Application registered")
+
+    ctl = spawn_bluetoothctl(host0)
+    pair_le(host0, ctl, host1, device)
+
+    enable_notifications(ctl, device, "2a4d", LOCAL_REPORT)
+
+    return ctl, device
+
+
+@host_config(
+    [Bluetoothd(conf=HOG_CONF), Pexpect()],
+    [Bluetoothd(conf=HOG_CONF), Pexpect()],
+)
+def test_hog_mouse(hosts):
+    host0, host1 = hosts
+
+    ctl, device = hog_connect(host0, host1, "hog-mouse.bt")
+
+    ctl.send(f"info {host1.bdaddr.upper()}\n")
+    expect(ctl, r"\tAppearance: 0x03c2", timeout=REPLY_TIMEOUT)
+
+    for report in MOUSE_REPORTS:
+        notify(device, LOCAL_REPORT, report)
+        assert expect_notification(ctl) == report
+
+
+@host_config(
+    [Bluetoothd(conf=HOG_CONF), Pexpect()],
+    [Bluetoothd(conf=HOG_CONF), Pexpect()],
+    [Bluetoothd(conf=HOG_CONF), Pexpect()],
+)
+def test_hog_discovery(hosts):
+    host0, host1, host2 = hosts
+
+    ctl, device = hog_connect(host0, host1, "hog-device.bt")
+
+    other = spawn_bluetoothctl(host2, "advertise-peripheral.bt")
+    expect(other, "Advertising object registered")
+
+    ctl.send("scan on\n")
+    expect(ctl, f"Controller {host0.bdaddr.upper()} Discovering: yes")
+    expect(ctl, f"Device {host2.bdaddr.upper()}")
+
+    for report in REPORTS:
+        notify(device, LOCAL_REPORT, report)
+        assert expect_notification(ctl) == report
+
+    ctl.send("scan off\n")
+    expect(ctl, f"Controller {host0.bdaddr.upper()} Discovering: no")
+
+    ctl.send(f"info {host1.bdaddr.upper()}\n")
+    expect(ctl, r"\tConnected: yes", timeout=REPLY_TIMEOUT)
-- 
2.56.1

