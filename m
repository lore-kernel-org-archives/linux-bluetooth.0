Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937127;
	b=X3dCgguokak8adImikB2Xo8nlpbNFn2RidVwDzRD7ik0fIuf6NKiLsZGVl0CDhvB5rXg
	 vJqeldQBq1MEXGkxYlEDR5atDiET3u9VOCzT9YKYffuIdM436D8IAtDQJRcCcM1XxOT+7
	 0gq3Tu8g1yEegjR/9/sG4vJpmxmoHWbEfB+sEC3pq2KUXByvHUb4OdaVXPfNB0BWrDPMQ
	 pviHZoaEajpGRHRPRUqDgmnHTqWV7CYCVmjs6f60NUgJz98aYEZWwGityccBywNoIx05y
	 /YI37nO7Yl04zDfV7BhHm4iHhHC1RXuxRxDFVSKQOCQ8gX0VfBpuWsBC5CAVQypxMYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
	b=KpM92Zpy7aDqY/zL13QIzVWx2Xdfta81QierUI3x7RBgydlnWJwaNrDlgo3XcDRIZjEW
	 dGL0vopEfKOrO4X+9i0niie9ZAtbKamXb7uoMZDDc7bs4wZvhGyLYi6H54V87FUta6rLv
	 +g13m7CxTifMDASeoijbASLxE9alg5Pdp/Kw0+YWVn0j1SEQE8dY+AZZHX0MCkEKK7YxB
	 Aqm5EeUl/VOcgHes2NYRjIo6T4cZ4hbXpcYyUjkWv3krM0Q1ID1UcB1F0cLr+kqs4U4ti
	 mDM3RtC1ixfNKvH2PM7zAG0Xp1mjvt5DzhqPuHC+ggL/qLtIb8ArhKAwtaasx0XsaJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jq0TX6bF;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92081606A338
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92081606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jq0TX6bF
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9a0f2916d29so51967241.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937126; x=1797541926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
        b=jq0TX6bFkGBodDmlNKzuoIBYGSkdaNV/AY4kSpwt8FIbli56TLrVSx8pkPeYeIa5Sa
         Df5PjdYxKVN3eNzPQkvW6Sx5We3292aLD1hgIqtevxaZAw4ASTndijSu9zOcuMFjdmi5
         lEimoyadCJpF2Lr0JgHfhkrZ03i+lUfeFSkYCoDwaSo1Jwj9RdaijeRBVEJnWRd627Lc
         fEDr5bgt5cLqi5YEGiTw+EKaO4z50bfOpFpUqAVTsaV4NXUa6MyHfqmPIQz0JIJCWGWP
         7Zhg12kT5qX90wwy96/oA+ugy1hf/XVi+wRa2HH+SyaElnHequYW5CqB6OJgbHDBig46
         3jJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937126; x=1797541926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
        b=CjQTNyH3jbydRpcUcrE+0lK9N4UUpoYmXhb7ZwSHd8yXVsoEN2hfkn0/bYxpUZU2Hu
         kiweM1iQl3z3I+RftpS0eYyXkC199HMewMYrkiA8hSVxua5zO/HZ2j1pVFLtmVQpEdiW
         d5GC5MwF1eX6Qz8TArzejpW6f9Xxc2FMAZmnZzvsgk2CnEHFqtB3wTfgKr8DWmCOGwJk
         CgbK2bcU7yzDJruRt1ZGscwIfpVGBWfcHonANMOa5iTnmJ/F/ostfZ3+J7OyqBkkmNGa
         7m+HcLGkWYsP6seKAEKeR3eh3R2MJ3YsOohhzJwG0f4eYL8cfxu23JIi7jRz3iRfcIyx
         9G5g==
X-Gm-Message-State: AB4q+uE69ojKUt8/5gzFa44I0LQewxsm58muH3tf+xo0aDCcjCvOpxmu
	Lgnmx9FYTi1iEjvygsG2PcMltLcj78/qh1VaoXwzDc2cHpwvwVgDrmJU17s+FvMg
X-Gm-Gg: AZFdTZfR9INl470ueas41+4GcmZx8eF5qkc3o+YjxfFlknFcOFDMp9eDK/cCnXfnlGk
	yz/cxWxjQMTK0KW6Q58DKIe6r5ah15Gmeq7SW2gUUk/qK3JzQkza4jIiNPDytMPx751O7f8QOLK
	AJvg13F2n16aqJxbnlcK1QLegz+BAyeMlxj39YzmFHoeNl5QWOUjUpazBEV4xEVnhOJKR5hbxt7
	5yVfHxlOevdRI9h/GZaVkTejUaTo7Zama8hgJaACWeOi/CF8SWjwTN8M2y0i1cwyYpRRqm1UnSM
	xkOnsEV25xeT2SdXiOfr8ppT+dew3dUWmzYkmMFEpBhgxtDzaFX6PBAl3s9wF31O+XKCKKenj7R
	wxbkDau+14iMPby0n19a9QoV6S7k0zgWwDUZFCyJX/tYv96JDpc6bLx5pshL3Ky4iTDcHIoJiM7
	XZ6zIHJVBtttOeJr872k0/m7f4VPpmyfMT9wF2bCap5MsRV688lP5b6Hzm+9jsQzf84R2jYT4r7
	aiyV2JfDT0yLOD/sP43o9A22a0g2i2Dluu7uwFIvTI7ErZYppkpI2NAvfVwM6HTKQvgL9GrkF3M
	KuNT5L3kQ4RXevLuTpDjc9hCt5he7b/9+FStE3ItswjwNxHxqD5XSaj6RZ1oITp8cB97vrock69
	rfiZyCVbgrBepra6Z4lIwtheL5Min3IXkne6/3l6jYMe+QFgbhqVJmSM=
X-Received: by 2002:a05:6122:3407:b0:5f0:3f0a:7876 with SMTP id 71dfb90a1353d-5f0675a9e5cmr629220e0c.7.1796937126445;
        Thu, 10 Dec 2026 13:12:06 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.05
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:05 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 10/39] test: functional: add HoG mouse and discovery tests
Date: Thu, 10 Dec 2026 16:11:18 -0500
Message-ID: <20261210211148.3821870-11-luiz.dentz@gmail.com>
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

