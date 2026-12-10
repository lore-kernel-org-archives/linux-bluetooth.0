Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921424;
	b=Fb/ohXpVcim6rLe/YfWhTuw7+rsEFlJ3xp+mjAUNko7upOYlCxJSQeSJYNh9tBBKNDqp
	 H1iEMyaL0NZOxkJU0UeQEvZJcsObFZcXE2XDWFRc4epxaynGjksUxhmPGjgpqBHiCYT2K
	 /74QQZ6Is3iU/k7mDk/4aiw9Lm/7FdskS4H8lRBZ0mgaVDv5HDliS7Ex7q8mMp5HwTZJk
	 4RfVgtmmGl9FQ021/9zNw4nfkEhPhjGdFP+2m/6eiciCdTLYGUdr7xxqE3nO3/Gig4/MT
	 FXoNl+TNhHUYh/WyBkX/F/9ekSV4ujdgSEbO5didmck0nk0Lu9VNt/2nBQ5c+LjFgYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
	b=uUGyH770wnENAH5ibh2kIuVU+QDYEMhPvHoLHFafxhKfgc7rTCZUccsQPh78VnNTNC3y
	 4zCX1j08wcWIX4RyeyqSSUNRi4Z8DunuAGXcteEjSagJf54V4Uv3tEgbKHe/yrURK1i0L
	 UgPMr6uu7857tRzSHmmSfoa9nzT8rdQXm83s62NpWudm3RZyBb/GSe7QUdb23T5nnWaEM
	 oxHzKEYmE2FzEP8aRxJbANcLCyFjzz4pUTtwPiac/fLbnv5OEC8kDp68FOS7AZnZbBzY7
	 Ig94Xn6Lp7xgcB/PtcUHSWAFU0Dlk8n/pW8I7H+lEFa8ITSiqJ10YJ7Ytx9Wj9E1nDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IRr2F52z;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F377606A33A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F377606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IRr2F52z
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7db1b2b94b7so18785137.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921423; x=1797526223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
        b=IRr2F52zrIpbgxSWWjvNqprxogne1/hsTe7++kZztxA12hmnWmYPth2Cu3GfbRpklr
         OcHqzV4T0AxGjsPoK2Wbr/pc2+hCTSuA57/l/5iD6c6mTM2e0chAkXXSePdi9+QRZlyo
         S8FowqxZ1+2T//6S2B9wf/5VecSb2XHoSPU8TfxyGa54omshR6T4WKxVtVrV0CRlvvK9
         V/jkVAPb/AUNqYJHf39XE+cjE1hl1o2tul+veSlQyHWVpyt0NmOvYFCBb8qe/wjzVaWn
         Bs4sAAE+54SnWAHRls0v5JkRSMnT27B385Dalw4gegQwIwPJKCzK7r6ROod6mguma46Y
         hbNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921423; x=1797526223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=080CjSC/gNem+YCx/OnPO0ismgi/PbDcw0SOTQhtSdQ=;
        b=fbiiS2FeDZyt2NxyyuWvNO3dRQ39W6dZxWm9oe3VWVA/zdCvKR9NUJyz91SU5nyqbY
         oPer8dBSOUVGAulYpT7ZD+Xp5nbkDStbX9exWbHo1RrrHBykn20WiqlmHIB+e7K+D6e4
         u6UeDvjJ6kP76vbscm4qliNVjWoSA+6lmXSmaK0oafayQ6IRdMDzqhVdrTePT5/MY1DP
         5f4v/Nf5djRhvMoOVaGG6wcAsxq7u5xCKVibxm+gcT/R5Ti3CyiSQ4sk1ibuJkpXh320
         2g4YyWhOWmND8RX67o8sx5HH2D5EpMvpuD0Hshg7orNxOIFPcAJlq1cDh+w12hV0M5ix
         +eAw==
X-Gm-Message-State: AB4q+uE1IUBgBY08KTxz7vQJVP4qAdqYa21Ec0ka99TxQJAYTCzaYOIL
	17nZjeD7d5r9rRQEXcAhBx0xqD/Xpt2mXZfc4kgPUpTncw41TOHDGH7wBa+OnLM7
X-Gm-Gg: AZFdTZeqrjBxACQ7pvzDJGkvlXUmMPS6hwIRSBSArQBae0NlawVHng2WGKFND6gg2J4
	1uKu2GsbzthhuipIrDu26KGU2kYexTTqEh6f9zdv5Aqr/r/eU7wMV8c/R0IgXymSEypsJWhyKjO
	6rkSHAKsLah/4AcCzdyjDpTEjc7ZE9HgLpZYrMo/xGx7t7P3e6zB6fTE4qAPZ9tIiwIILAQI7zH
	Mh1qOyNadSsMBlAQrHar5QQGiTn/esIA+iqxK6jPhDLcX9+4wDK9SXew204/kzXlnfycVgRyO2c
	fSfkpbqkbLyhCNUH0MwU+jXdaUb7TGbkdy2lma94b+/FiyLJopf6+5kahvKdhCdZ3BHEpJ8vRqp
	NDOwgTgQ2Uv4khHXjh4iHJuGgCRKXmFVUi4eKQ1LFRywrM51M8aLDAadZX4jlP01nY1Y+V2R9Q6
	Mvg5QktLa+ezDaj2C//4+WPk5ya9j19Qmgof+pMdYjnzL7i2oPxaDiJirYemCHRhr3/bHp3seTd
	QOOmgMzfzeVva8uwb5EiF6ue2aJ1j1XbIQM9J39EB4p74WYrJtO2iuYbPH8YRuT4EVV4qmyt+GE
	DnBc9HSe9OPDxpaw7J23V5KuqMhKPYCY98VQOJ/N7GIRcCwDUdKpIneOvzkP9s7Eyy96wI9G7/X
	sBW369R5B3rjn/89/Jv3P/G3en3765yT3f4o3wpgzYGZWSWUvVsyL7c8=
X-Received: by 2002:a05:6102:418d:b0:7b3:7653:5487 with SMTP id ada2fe7eead31-7db48fad2a9mr3201943137.32.1796921423089;
        Thu, 10 Dec 2026 08:50:23 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.21
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:21 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 10/39] test: functional: add HoG mouse and discovery tests
Date: Thu, 10 Dec 2026 11:49:34 -0500
Message-ID: <20261210165003.3579200-11-luiz.dentz@gmail.com>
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

