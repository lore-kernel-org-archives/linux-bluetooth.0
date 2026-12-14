Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269608;
	b=1ItHWtLUEdizfdfDTMnSik/BEuou73ZjueC2AiEK3+5zjWN8+Mh+dv7eAX9QOQpuaJQE
	 RfEKqYiB2jQNLd6MpvaSQgU/MLIs6pe+XH+08PTY9ntDu4J+z2CJXq5xJQiGQP3UmRd6/
	 yA711540T5mkn1+4xq0bK+JA+8v8BmYYlZD5hgtz6wE9Ok3AZveR5C4X8J6YSa8vKCT23
	 yRNno6q3uLleR/Lt28AepFawc1mKR0r8evD7jOzCWIyH4ImQsrlnk/T9ZtHptQJDuE1MJ
	 xQoc5wshSiIQBBcX3e9o2SOHzQkPWQ5XZWtaBPiznod8irJ/58/0OJFdxN/7p7zQdLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z3tG/CQGEGEkGdrdf5sKf8XjD/06WL3HYQw5mTvBjEo=;
	b=Jsg3GQj4f01eQGvSTDk6zINcMfl6T1Tf1P0l7xA2/hmOKStNnw2m10nshG1CgTflb0yp
	 ukTp5evJR2asTM7T945HlZk2CslDcM7Q1p+dIxf1QK9WvRv7GI2L0jS+42HLUZq+OfpUH
	 4HoQWeRpsRz/4CrrpcpT64F9yyt1mqU6VL9JNGOfMiUpSCxVCt7HmHWpPQarZs6rE9O57
	 sGz/g1iNrgWr5zvvEN09segkf1pF6mHzKcPTaP62GddOkw9ORtKi7eK0xD5lu6m6Di5VV
	 yyXMJvhCM2SL/r68UK1tq2r1dCDyfW8CtHGi4fm5O1GZ6fD8CNlf1PaSfPrDUYLREkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfAKLQhN;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184A5606A681
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 184A5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfAKLQhN
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7a6e560f580so2338703137.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269606; x=1797874406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z3tG/CQGEGEkGdrdf5sKf8XjD/06WL3HYQw5mTvBjEo=;
        b=HfAKLQhNgIhj69cCh/rWcZ0SrXomx5Mq7TXtbdcRoeMQOjAJh5dcTEBWaXNw9pk/1V
         8A+P6+HV1e+2kusTPkLWH/ypoDjcxD/mI8UVtgLPZE566+8sPgb/xTL1VTizxeuP7jWz
         b5tx52dIP2mP1IFzUCYdSYy745Z1PLauaSyA3ufgIaUxuCG5FQysNwJKTR8Ylt1pqzZy
         OpldnXGmLZZ5SsvqXu8l6sNjSnpnGpEGmOyTasIJ2DXI1zH6r2y8DcW6BWq6v6z+YLDP
         YyZq3y5Q+j5iiR2h+wgzViyUG51Uid5aBfAGwqrQ7oMj9UKU2eYHrItc2k4qd1QJf/dH
         BUjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269606; x=1797874406;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Z3tG/CQGEGEkGdrdf5sKf8XjD/06WL3HYQw5mTvBjEo=;
        b=Z//RZ0KL8c53wSJWmsa8R6Db2NA5JCvu4B+CuM1NCt3vrshr/eyokQ6G0uhYgFNi5i
         YXyc3JgIJ1nlwLy8Dob/tVty+FufnSlJBuNKx0IL1CA8umynBmM/6Op7JX94MWAZ7XvE
         1Hl5Z9/aettN0eA1ZALxOVdBJECVF6GWfq5q2XFLxes0P5cb/yWoJmLliRnROQu4wOs7
         J09oCCaWEh2K+vnHSLeqJeCzehKV+uFGKA+m0AKRr0MhWvuI5XooUQ3o9m1o4AXJp9EQ
         DVkNBdzD7AZM+5X9cGvUbBVd1VIR/2bRc0TXTS0kczTS9olbXlEib1I7pCNmpnjaY8Uf
         HNFg==
X-Gm-Message-State: AB4q+uFtQOtjuE3NNsXUb/+KQFMDE6He0gDwLhjZ5U1CrEILJ2F0Y/y+
	uq1Xr+xyxz/KRAUAidqnYV4RvwFSXg2K5AsrJ/qq5AArFf2wXMbETOt5LZcBM+Xq
X-Gm-Gg: AZFdTZcKmR4nnWZTU1Q1zJejeRdB7M1pOnQ/qPv2TmEvXHDjvQAMv6v/l9CtqSQuR5R
	YQ2/9PifDrFZmxsxbgTeL7GaLl62W8zxREXlEZFkUthm1RMM6h96ZgT20vPhnriVcwdzBXxSXRI
	pBTvesltC5RIVm89W05hwSLBPWS+DaiKfPJT5H2j/8QgoYhO1To/DlDqKlYy+MWIhImpzYvPVQc
	37GcUIAi3WatDTota8Q5wDlJZGM4LFSKMhtHECcYoUQk9WE88ARq711nedaXRE6EHpiFeSoIQsU
	0TdbJOtuG1BwsilEddHuBNlG3qta5mnSxTaIYINWA6e1oDhYU4wjoT7Si/qEK65RHYqHilP3cuj
	2yLdC13ZfZqqOpK1cdGmV4dO/4/S/Sr2u2wAJnK1UyNCvCOSKZ0wDbNGCsjotc2lp0eYw/tAEZM
	oMvOB3Xql00Qq/GjUqCBnxs0onhdukZqf4L9EDrj02RKdXbLeVKxkiLFz9I9KtqQ0Sad2ywysSQ
	wTJNYqUs6cSH3c/w+c2ToHS1GMl94r/nwRgPwoFZbXbBXOH/nBLwGoAM3UaO4K9sFZVUNi++5KG
	nLDwmnl6iZusS9ryg1j5283DBDPvr4bTSUqY71wkrDRFOL+6kFQ1ABRFhnNou7uKL+4BL+N8YLX
	YIQkA8RfHXdSvvY10LUPj4BXzRM0U6cdHlPD501r5c8593bZE6P7F9uY=
X-Received: by 2002:a05:6102:358d:b0:7db:19e5:c9fb with SMTP id ada2fe7eead31-7db8e14ac76mr4065439137.17.1797269605958;
        Mon, 14 Dec 2026 09:33:25 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.25
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:25 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 25/39] test: functional: add HoG idle test
Date: Mon, 14 Dec 2026 12:32:40 -0500
Message-ID: <20261214173255.1070867-26-luiz.dentz@gmail.com>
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

