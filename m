Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269602;
	b=TLUpVQsQhpsGYYfh0a1DMqCEkTzjH7/P/uoZ90TfYvETfwAue32Dco1eQnh0aFycgaD8
	 zmQ7WU8HrmThGOmWMAPHPd+ybpcBI5Y+d4iUxT1v0xqmPuntARh17llV/g9NN07zfitKN
	 Cq7cb0lINN3WEA8yq3+5cy+l7+7Vg35JzA1BRz4covLOTo9sy5oKj60FK6enYQrWFHKli
	 AQpLByKsUu+6nirlslFfIB6aVJhpRP3AT76s97mwElj5/YeRZA4BxlSsJrXtfh8HBYlyv
	 Tr8UEquue0jv5xLD473KK96M2UdgFxbxS9jfjteYZkpdHHbqOKbAgeKANCOdp5sjMAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
	b=DzSK40FGcC8KMMfDouNPUYz17+t7kqqimfzG5D33cW/EztryVVV7F69EIRGDkv42jnnQ
	 W2gnhLpm9R3cI9qSWx31oo5MJgOrvRhdE5JdDRt43YApvbYZQYLufSQ+UDVlATC0ZIxGC
	 3gNaqBXaSW7PGlCy5jKT00vmsaDfnhYbzl4Ur00HSybonKUSh9ESdQATtcUZw0PQLkORd
	 EYpf7e3DxciIxAaOPL4ekEbYXdf0ysVLSABGI6srCVu9Jr5BBZNyxHkiDHSAKg8d2pCwp
	 qEQp5T/Tne3Ul3g6lYK3CGWqFBsKljl0pQNUQv1qKm/fmLI6Od521vMkMWM5etipB2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bbM43Rop;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992C9606A339
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 992C9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bbM43Rop
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7cc81984fceso1159799137.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269593; x=1797874393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
        b=bbM43RopwUBMijjRiiMDR1yw8B++NzZWde/irdYczVIF+GiStkgHe8ORI+08kXd9yS
         waJOEHxh40Wyfh5os7cBuiApvVgD0/mi5dGtyojETG9jYUGkj8o9iAdDKCCl1UeEXjPd
         pIUoF0rb0bXLDlZT8ONKjDFEP6FhfBvVHBTwtboZ2AB3cuEK37hzon/7ivJWL37TlpOV
         /f3CxTZRc+mgdXGaLU2wkz/kA2iJR6WiVhR+mdaXUmqJBUP70YLaKOUupjroAyrTwFzK
         cIIVSN4zQ7abmtGfQb1dFcaxtQ1XGPDJe0fTjMMsehttfIOdQSd/e5hboWoCdsPdjl4y
         q8TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269593; x=1797874393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
        b=jmV5AYpcBEJlp+j8WW5I7j6rR6giRxEqaei5twwSPBM6h/SMNJKYODYY4fByk65xuj
         Y7I3SU68AL8xZ5yI1F0FeB25ucSwRC0hfYShqt2ELJIdX8BXfEhmFm+hp2XaJ8rzuUwk
         +kZDe6SYzjE8l2ybhcF1w28edpr1C/JfYQ9TnIfIVtxeWJp6Lr1NvKwvEPl8nIwG55P9
         93osEspOTlcwzO6Ntmk7IIBDeAI9qzpSNbKKew34Kl8UTtnvmOyqPc1RMxl93o8ORMao
         jPY1aU333wqcgAHiCt+Sl88RPPIKMHmz0Tgh3+AhmQbwiy8BR9lXxcmJqPde8IShuzyW
         drxA==
X-Gm-Message-State: AB4q+uHhzvXiWm5RYWQBMXQsGqJ4sBeJXNWnLNONs0t1s2FQ4WXPGtH0
	XTZo3GtA4R8axcurcF2xn97TpP5HZAcgrTfkWWt2rROGNdaojT73uSQUq5BGVFfv
X-Gm-Gg: AZFdTZciCrMSVkQc49mYTosdRaTscQ5vomBRJFNSHvA1ucCIogLrbF5LlNI0tYoL0O4
	deMdsvM6Xc+cUoeuGBgmq4EwxjsneSaOGrMf0md64yWy8pZJgYp6V3TuBgrw29+RsQPwZDiq3rv
	N9A162RywlzIEtfzZuqkuvChmdsUe+qRygB3AxXuvIOyNMlAguti+5/BKEF5i//MnuBbSRM5RNK
	utKgT0rJgQ2OwhW0Pk1mxVVqvmY7EF6TuvPIMXDrL8bsBLjOzXL9M5nCiJWQ7DgrRZQ+rVBrYrr
	gpBilvaSXVaS6Ae2EK2YBy/3kgPuxSffrBmX4FINxsCkP784slCWTjmNhCwIFU7HzXMAlZag2Ew
	vRgcmU76y0D2vU4VEsopNG+hNYPNwbX81M4/NdfYA/DiSeRREKTpMvjh40TPy2WLY63QxfqiMqp
	N+LubatKFEZJ/fzSQf84MDhpFRAxoO1xrj3G9ha424wkpWYMQfDh5i8akTsUCARup77mPZ275L6
	ju584o1azIJqPLmJWj5t6Jsy8gFOBxAHKHIvlySvOLDnyb7W5PwBBsrmFhbXlQWSoAfsjk+Qw8Y
	jsGoDCNRRT7b5iSon/hyNd1t5O1JSaGfm0T3ggjLXUxbUA+ATyVMACYGvwtze67xye1kFydBxWw
	hvCd02VMxdSBBtXbXisWAYByx2+YBLN+NBcVsYwr/0We0NHa8giFreTxFYXFfUFX7pMvX42i8i0
	Bn
X-Received: by 2002:a05:6102:424f:b0:7db:251b:2605 with SMTP id ada2fe7eead31-7db8e15e3f8mr3000303137.26.1797269593476;
        Mon, 14 Dec 2026 09:33:13 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.12
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:13 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 10/39] test: functional: add HoG mouse and discovery tests
Date: Mon, 14 Dec 2026 12:32:25 -0500
Message-ID: <20261214173255.1070867-11-luiz.dentz@gmail.com>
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

