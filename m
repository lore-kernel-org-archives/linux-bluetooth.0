Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005894;
	b=EzV6g6WbWeAHimQCVHdPT3TJ0QjQLs5Iua0E1F2Xi4dyGIZ8M64W5yPp4z2WY0fdfivK
	 mxczPSfdTOLpzwQAVKg6cw2quYgsNfAbxHChbJa/IXiX8Kl9utBv+94I3THANJM4rJ4uY
	 tSXX9LXZqc7nq+JWSEwGBKjdaVQGv1XYN/LHss8JsBYG5bw8ia1/QLq1eVrzIbO11bfKX
	 V07/w8X3wuX1HLFEvxnIZVpEsluwwtSD5vOlCDkOcS3lgcMIVaGe4gKNV7sj2bBMfD8bp
	 keEfP52+uf4B1Syg04lnY7HKzQvt2VYRkV7ViK4IaZo5r4/lDOIZQf0LgY0BOfvMJeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z3tG/CQGEGEkGdrdf5sKf8XjD/06WL3HYQw5mTvBjEo=;
	b=Zq58labA9pg8OC70TMvBtqeITRbj0tpSQmY4CyS0gYGMpGywb0toeZ/Cf7iA0tqr49Sh
	 uVKRxwCXUGpdMFzemjuP24+CXeTW0TxnOlXaVHnAgvUDdp9HgtoPwgP0ynv709hfUoWDW
	 hUJSC8q86VP2BMlWg5JowZBb5qOItleEcwlQxmtjB3XoL96JrukItiHUgXpzc9IQqromS
	 XuOykRSVqgWel1z2FwuMiUmG7zJraGoWwwe71NTrVzYZpIFCBMrvjfFYpxNsDYt0/xIcq
	 T0fJYTrECq5AwLY+vRuWOGeCWoWun6YFRM+AYUX0W3K3HmzX2RYWQWImB3gep5bZG/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkeTRUjv;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1FE606A697
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1FE606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkeTRUjv
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7db1bb9523aso570566137.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005893; x=1797610693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z3tG/CQGEGEkGdrdf5sKf8XjD/06WL3HYQw5mTvBjEo=;
        b=EkeTRUjvpIRVaeC5/JYAUcic9HE+g5KN6FlDEgi/pu9u/xCinUhc2U4E0GVMQVs26Y
         xq7hO94SZN8GzftqdMz9Lnuz6GePVLLMgT0cZZsVirLRxajCe0fQfZqfaz/2arypHXIM
         7d1DUKxTupJouGSfVvip7UGy/k+MXX1MuoSsOTi8naF4YW2BsHHWsCT1uURLz6FVrf+M
         oMDi3Qqpri+qdcMksk9zfBrH4t75f4GJ7o1/beV3aaclu1M7uOkFuGV+cKdQizUg70r/
         BKNyRHCFOdxhvyv6A3c0xvl3Eko3kXekvhTcsJ1WAfY0AoIydFUAFmDoIo/kabdEzbDb
         au8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005893; x=1797610693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Z3tG/CQGEGEkGdrdf5sKf8XjD/06WL3HYQw5mTvBjEo=;
        b=zVdRo7/t6WWKGwLweLjxCPATHbOVdWVpktUBvP7RLf9eQqj8rK7rHzkKPRB1jwuq/a
         /8pseHPUjcmH7kFxDfr4HFTZHDnPk68KcRcTwSvmpkPgYes/MtruCtYSDjQvqWuNAxY7
         BsmxSHU1b4dQmb8fsrfVVymy0HTLMdUUzwntEHALNo7vSQGzes02yRUJMJwSlRHhOQkA
         byy1aUW5yLgvArfUNW5KhDc3lJNHfSlbD3rm2AtxhHh4+NzCRCTd9oz6u85jz4D6CSLg
         kb9YErm46RNjSiUw4UK6gj9rTEVma1GcZ9fNPcm6yhzpENo88p5Zv19mNgt3Z77QTu1+
         px6A==
X-Gm-Message-State: AB4q+uFDNbu0zDGS4hbCpsIzoFYC4tsWwhZWnH6hJmZFC+hfRxdMhybd
	ACvs2QLm76CiUvEwKrYw7RchCCjkZ4h7LACPKVJXGgYC+3eYFdb7Bvo6pG0npLCx
X-Gm-Gg: AZFdTZf/9JIjs1Bng/cewf+VlBAs/1IXAJxbCgP9ocibS3os8iVsU294wOe70T6xkx8
	nRxscr6X4Afbl/oceMjfB0bD/l1TjgwMK519XGeEGyeZPh6fMiHXPOzXIn42xswJl28Of6ofU8D
	W4346QrSZx4BY1bm5wQHbOw9wKJ3OYR3N584vHhSkReT06c/kEVuE3cZ3uzzGPNludGvBvpyB5H
	cXtgddL4mAr+2dAGBQXmnSFPvL1D/Z0hdhDUCDwk+DJFsqv6GnyTxyBmLEKP6niSW8K9XUHZQpD
	AZjJj6vN6UAA7z2OSzeRXfApTbhY5WbS4ZnfJB6mZsPXgmz0c8Iq4+M6TKopET4AhQ6iO5X2Tb4
	KuqbJd3SbDl4/1OnBRX2cXgcr7udvgSLrm4F4Hmx4o6737smIpDtxuVPjUJIIBGc/0jOAcuBnm5
	Cr13pOF1XnLXvIlN0ZmE2AjMiY9poi4x5gunIJqCHCI9VLI32ABZwXubZgBUPkjDVbUx6SpcqMl
	FoL5bYTfPGHO6jVCJKVhJA5OW1YwBjgJmAZgKr/Su7SVgM7VmXWaJo/mSlmi183FgucsvNQwpmz
	X4CIqNlabYj8o7g3ATPAz41tJkZcXdRYAmGbGDiGZ6PoatlJo9d4CSKDKKj6HzzzSHgxhL3zkd6
	eWIg3xxHtGcYH46y9atKcqRmSpV45ub4/4OLbcbClCLP6bXUxpYe1sJs=
X-Received: by 2002:a05:6102:4485:b0:7a1:f2b4:dadf with SMTP id ada2fe7eead31-7db78540943mr1286727137.12.1797005892355;
        Fri, 11 Dec 2026 08:18:12 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.11
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:12 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 25/39] test: functional: add HoG idle test
Date: Fri, 11 Dec 2026 11:17:29 -0500
Message-ID: <20261211161743.4125097-26-luiz.dentz@gmail.com>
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

This adds test_hog_idle, checking a HoG keyboard stays connected while
idle and its reports are received once it is used again.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_hog.py | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/test/functional/test_hog.py b/test/functional/test_hog.py
index 05734d2f7e43..a8559f1b59b8 100644
--- a/test/functional/test_hog.py
+++ b/test/functional/test_hog.py
@@ -8,6 +8,7 @@ using client/scripts/hog-device.bt or client/scripts/hog-device-sci.bt,
 and the HID host (host0) pairs with it and checks the service over GATT.
 """
 
+import time
 import warnings
 
 import pytest
@@ -354,3 +355,31 @@ def test_hog_discovery(hosts):
 
     ctl.send(f"info {host1.bdaddr.upper()}\n")
     expect(ctl, r"\tConnected: yes", timeout=REPLY_TIMEOUT)
+
+
+# How long the HID device stays idle, with the link up and nothing to
+# report, e.g. a keyboard nobody types on
+IDLE_TIME = 10
+
+
+@host_config(
+    [Bluetoothd(conf=HOG_CONF), Pexpect()],
+    [Bluetoothd(conf=HOG_CONF), Pexpect()],
+)
+def test_hog_idle(hosts):
+    host0, host1 = hosts
+
+    ctl, device = hog_connect(host0, host1, "hog-device.bt")
+
+    for report in REPORTS:
+        notify(device, LOCAL_REPORT, report)
+        assert expect_notification(ctl) == report
+
+    time.sleep(IDLE_TIME)
+
+    ctl.send(f"info {host1.bdaddr.upper()}\n")
+    expect(ctl, r"\tConnected: yes", timeout=REPLY_TIMEOUT)
+
+    for report in REPORTS:
+        notify(device, LOCAL_REPORT, report)
+        assert expect_notification(ctl) == report
-- 
2.56.1

