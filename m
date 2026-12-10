Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921438;
	b=qKR74xTrxqbg/OIEmSjLRhw0g+Hdkrp2E9jhktxBADpPl8pGju9/HMR4eEEer+4lX5Ma
	 KBBepR9eKxmDFgLaNlw6cCllhmUb8I9+OgSEfLtuDoyHXcGQCj2IsshAUU70ajrYHob6e
	 HXSoJdLggFOeGHJULlkiaXjpsAoyR6aTwcFJdVwZeB67zOYOQkpyZVyX2sLdX1oTxhODX
	 Lu3OE59qslAcgND9vdxRxhJhZgLNJD81sEaHx5ki+0JtPNQKU/kmHSeOxnkBeW6vEuDO+
	 XCzPycTUC0m8T7Uu/sdRG3ATxHsr8JtKxnmyE9Cx0kL4b8KI2GPeoyGt0NQJOUNkMOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z3tG/CQGEGEkGdrdf5sKf8XjD/06WL3HYQw5mTvBjEo=;
	b=1SDsBkoAM2i4w91Wqp156zenBH2cxEfu7q4797+mQwhz4Uz7P9NaxJUozWuoEhm4lgNS
	 CN6cas8WKjDrwokefSy0nGVt/Kkg9MMWNarRbl8APO97PVr8e/jP9+70A/FFejVN5p3rR
	 5DdWuTkMQiVfnZTQOEeMHCEnttrFR2s+Wm4dlw4Q4KkAsdL88F7OMLBRrPVSD5tqnas4L
	 t0lZP7dKwu30NOr+sI13za0SK6jtLAli4MnyoXQuJlSvMCh+1VfoilYPwC88lTEcIvioo
	 yk2UoYQW1VyGgno/NqfvtEWT3CwuD7s2KwqofNGDpHEAc7332eVSMzzR2ykjCnvneOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSo2ZLSJ;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF79606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFF79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSo2ZLSJ
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so389816241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921437; x=1797526237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z3tG/CQGEGEkGdrdf5sKf8XjD/06WL3HYQw5mTvBjEo=;
        b=PSo2ZLSJbj4aEGJ55Sb1TI2owJuQYGEOWq1Jzpgbi1NEKRwMpbDicO08ZLdmjADqZj
         iCgeVi6DvKTYr73Ov1gDKhMs+oqx4MmqxEOD9LQcNUHjDrn8du4qYNAwb33esM9tGwpL
         FnyRA7iKHI9QFrAHogL+a9dFe5X3JAXSIrL4XxF/RscXdgPXSDjcsSNB2bCRs7iPPRys
         o2tnftQCzRRVla4X18zs2+cOxta4OcXT0m6YNGUn4qkKjsv2RaWPFP5qb7Hu17ZqBldA
         R7YpihDKWEYFIirohpPxKxIwNaeSWx6EwG4Scywmk8py7OTfhctSI2+fT9MkY0aaDFGJ
         uerg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921437; x=1797526237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Z3tG/CQGEGEkGdrdf5sKf8XjD/06WL3HYQw5mTvBjEo=;
        b=0Tzz8JEfMBRIPN4WGzLOD4HvodJGwfvIbEsDkBaIlFt3B08EyLagX6ElHicWxjL/a3
         oHbyLenlFDwJw+qZaeI2S0xUF9+Sq+aFjE7+vyoml72qOlzbArULrOnL+r4qHMlTSqAw
         US+jclMast+xLUeyHJoQOLWwd3G8AgOIKtjyjHj2ktl+/bAU1Xpce4s/haLFk+Qn3rBu
         DYTWDZTJT+9kcPMUBkEd00tWXqV6mGi32juLOCrdPkD3+5cumHn1h4UaGL6PjlWamDJ8
         V6kaJFHVIow0NtEmxcAPG1BvC+PZqjzQk/Pa5Xr9uxq2Xit7CIGHLPPx8/FfmbcD4Gle
         MRvA==
X-Gm-Message-State: AB4q+uFUs5Dr2H4bbUjodyJ9c2175zqDHKX8X5JG/I4kOxqMh+LkdEe1
	Kl78Y8WH74aCDRKw8VKVaEvsZsW3ndsiy87MWy0zDYr6mdqknl/J5plPq9ja8mcA
X-Gm-Gg: AZFdTZeK0Nd8zNoVl/Th11orjEm9dqK0W0QaWN/qjWlmzRfZo7+C14D5tWyxG+YyUjM
	BD6JJnarAjwehOCB1KTpadS4ixAOUr9BIRneIiaT2sJQnQKgh0UKELk5Y6E0xDFDnYIkwx6kCpj
	D0945X49wJokD3STuj/+dIPL3pvon55/TXwTEGfh+OyS2zwKwi64vi1JW/Q48HhY9OKdpLvmJxe
	jop5yB96enNMHYigW8C0wJ35fNOEm93kWWtZ/AfFCD3AClxdALCJEUEZ/dryLwPZhWAjsiPkNYq
	wuCpPfd20rfNlK2/fW75Ck25o2yRV7MtDp8mOhYPhRKXVZVI/jOtTGI2HttLLqETzX1rKCmKM/t
	zgoASzuAl5Gt4ElYKsYEa58bdBWp4y2Hjp4MSZqx90ZiJvf1OnQ2GSlD9M61SfttTaYobPSY9Aw
	gL8f/7PFFg+8ZHAVXUDC353zJrDaK8du3NHjdKcDpogCoHOeXWslCR0DsVAOUPXSjn4imcXhpc+
	5Mk3KjXfyI1Mju5ciJin6Eg6wtJB+IcEOnfEwPhNTdBb+WomkPn4v4wqgls1S/TZuAwujQTHt8h
	4t9+j4XOXWGu1DhbAePrxEJGjj8N3JNwXTqsl2Rinom7EC+wgnvi8AyllJmunli6+p8d3sb7E0H
	6zId6HNHpj0Joc7WeZqZcJnByBkRBbkwsPmNG+trdTiPOf5/U+29nvrG5Uw3oH/u9ukynLiLSPr
	f5
X-Received: by 2002:a05:6102:688c:b0:7cc:21cd:9b68 with SMTP id ada2fe7eead31-7db48fa0db1mr4378903137.15.1796921436668;
        Thu, 10 Dec 2026 08:50:36 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.36
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:36 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 25/39] test: functional: add HoG idle test
Date: Thu, 10 Dec 2026 11:49:49 -0500
Message-ID: <20261210165003.3579200-26-luiz.dentz@gmail.com>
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

