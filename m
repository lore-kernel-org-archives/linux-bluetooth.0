Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849459;
	b=EX0SxXJFuGOQZo9UMQ9+PE5jZpGDEmr/z9Wn0GdKtTPgpg/f0KOJOmJ3Mln//QSIS1le
	 cG92ojbKFY02yutbEE5oFE+D5+/93ADga68d1oEhttXiFsLlwl7ARQWnCIrdJKKhDwOIc
	 WnNHyhNG3C6pxqDWrNsTs4ojtB29+xqIWPM7doebuPhQTUs7qP+m3thwe8mRsvFbfoquj
	 gonmGxH87Omrn6jndhH9JcCugzfNH9lZSuDFbMSQ58g5Rtzc0JJkbAB7E/wbljoFr6vGg
	 M1tytNkAbS55O8RW+OgBdCbC31huzciEa+DverQJvjVR+rFWqL3tjTXef8hYm/4W8Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
	b=N48fwwo10LU9nfeKJvfwE9toe6B0SLtt43qFG0TjsrKsOGluA6FKqr4Ndx70Sio95I3+
	 i/XLo9K5VGq4UQdJhtW/cpk/85BWlC11if5ImpE6Cv5GeDdA4uEhZw4G/dWU9G9Zk02Yo
	 7s0IbrlLScwf0bp1Y1E0BxIl8sih5JNhi39BlPVpfgvk9c9X0+zz75a4bpIBsCaI7dhHN
	 mTIDXgzxYmmU+o7XuVgxFlNuNI5XpaCfOr6zdcpDcKPPkmkobm1EyopOblaQlg6fUZT8l
	 42bss3t2JL6doNTIBPNxrQ8JhsK0EQJqQxzCIJxP2vnsRPbJGqbzJrf0VAbqv7nCBRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TATX5gR6;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E504E606A325
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E504E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TATX5gR6
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7cc2bb73cd9so431788137.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849458; x=1797454258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
        b=TATX5gR6LzEUe+4vQbdk/V8ZEYcG5IDoUxSsdBxA3CGQxpzJZXE2++VZvuSb6tEbnz
         ij05Hqxfwp5OMwPsReWGvvIMpLNxo7JYKV4cymVOQ5ZE0tys+qQlTnMfkjEB6VLAQ/eT
         NRE0RJKQ0JGYy5dYUiCVF5fQy0SXP0RmTFDXJEmc0T67ohq/9S7ZCHnMy16AAwPEu3Xx
         MHENPlK/uYrg+wUTUWX/1faKRi/2u7gVxbKh6jR3h+ZNUW4Ou9ttrzm6mH73V7BjtWc8
         r790+prPh4SZmB/7gyqyb0pLnBivyKYjKqELOgfofP7F8RiRf6+VEe8IJLbe12ta0swY
         TybQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849458; x=1797454258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
        b=E+JYlHBBZH1svyEkjtEXmiXIiqoAKO5HG5+KfXBJ+r7Qm+pZRHetiU1WqPZxJcSZ5i
         +JVQZdiiT5SdYuUvCWVYXxoWb+WkyO42MlH/YYfSSsRrzo9bh4fmsoPj8ygS79abqsgD
         SwkLmrxtg+TMIYgN0DFCZ4CT5Cgr3T6dHtYhgrDmwSYVbGN49MAmuTwltkdUIqfipFEw
         NQ3olmu8TDaMA8TqG3RavRec2p/7+s8pIih43yh7LOrYMeJ66MPYXpHZAZBGJdUdRwWP
         G83N7DTIj9dtXxnFwUCW3Ur9yMVA+xu4Tbcnl1VPHoztfvbbChPWaAdmae5WeoDFEe/T
         G2oA==
X-Gm-Message-State: AB4q+uHfG3smjNoBIOouER3967xDebhP7o1qMcoGDlVD6tbVyY3DML7l
	bjo+F7DNXiVUcnbljJB1Hje2EpFrW8h8I8wf8NFF4lQXOhR72K6p7UT1RVV/Gw==
X-Gm-Gg: AZFdTZfRfJdA0T9lY7ks8QDFxrmhJ/wuhI4ZNrRY+cz6r/RVZ9BtxRQEgP/uw4FlfSO
	Fr+nSfF92TPU966dh9zbQhJr8lOznAQ9jzytC3k1GvO2gPDOTVklGpK2EC4giDE6p3Y7fNjcz9i
	zFSqdYKNiHdJBg+2DDmfAgoHnTYBfnQnjIlLOTb09S9BNXcUQPT4ujVTXvKWNr6xUs0GA03ZUuD
	NXUVhxbnFQ0eXZVh95v3cBtxD/V++g0XuMzcw9DZZeIIQ4dAgamf5pFj0lQY0D173TFXLIT0Z1H
	kh04nvklpkxzsjx42PzlhJt8CD7LHGsk8igbs/FpOo9xYiJ7YLJA6rlDkZk+GIcn3+hq+dCwKKW
	S6RPMMzvi3SRrM8uYMq409J8nUc0uZAfih02BhGMEQTOp2ckC0xoy6m0Ow2vv56BPjsq6YPNkm4
	FhefW9BMrKEEvbV3XvEI47huxpsXP9twh8Ru7y9mGClpwNI2xOOUagq/zyFD/x3zhAf/VRrjIYP
	52ZsQ3fFgpIz8EgRVmDbgeKgFa+ZSk+ImIMkWyZDboR9cO43tmLii+mgNVQ7ixdQKdQrkPYw91F
	0ptlir7refxrDc17tPvHYag6qXz2Z/eI38jzD2TTvc82BnPipHH3inxphNh63phLXktaZOqEViY
	EYt1C5WRruGGkXAHSLWwOUece9IuWuyRwmSkOAEeWxNWGYikxo/IlLBU=
X-Received: by 2002:a05:6102:512c:b0:7d0:6db8:dc33 with SMTP id ada2fe7eead31-7db48adececmr1852769137.2.1796849457789;
        Wed, 09 Dec 2026 12:50:57 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.50.57
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:50:57 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 10/17] test: functional: add HoG mouse and discovery tests
Date: Wed,  9 Dec 2026 15:50:30 -0500
Message-ID: <20261209205037.3312681-11-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205037.3312681-1-luiz.dentz@gmail.com>
References: <20261209205037.3312681-1-luiz.dentz@gmail.com>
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

