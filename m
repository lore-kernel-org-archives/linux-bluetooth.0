Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937140;
	b=WLdNIoiQLPMkbG4TYxekIWp4EuxjGk2jFhtBLSZjIiT2Wi8wP0pUYXjzt0dwaxXLSbW1
	 QDe6JpMJEE344Rv8WApeFS7PGSIleswyzzhDcKfWaKtk05J/7Nmd9Qltz+tt9NRKJkRSz
	 hgxPhjMSKcVixLMr0KG/ACWDHKxwphVovYXTvepTgkav/dyCgroCycXvpy2nQBtGQLSZ3
	 LipAteyKiIIvMU6RMpWllM8yJaOmTjXkYTOjdrP33ox1nJLouUq/J6r9KmoNwY+CfAMj3
	 gABih52dwvu+NZdcw09CMHsjcQNxQf1lk7xFyl8Ueb8BhlQ5tmH8sSfnQy25m1BbaWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z3tG/CQGEGEkGdrdf5sKf8XjD/06WL3HYQw5mTvBjEo=;
	b=GRtzx6BN4KZhZodqunRS+hMGrCutUZeG/gqJlybNsIwmwCBkkJ4JBbrdiB2RPRiIbgty
	 yufL11FF/dtbDHCicfsLaOMpfLjsdra74NOKTCciqZQ/BMf3YOgWHCPjsM69U5oLDY2LR
	 EO5XiYo+8BqFCPW/DPCf2C8wtwXNHQ+Yd1cxItWzLdSEqQBlwVxMyh25Ef9eC12a9zI5A
	 XBLMoe3mfzuLW5VKKb1Q4zdXlWEKjemjkSz739iantF4+al1aOU/XPs9yUJS+Okiehfr/
	 ivbE3z3dMqI+TbND/S9qH01ufho5V8mlLgvn5HjxPpjHLbPggt7YyPORk9BZ7yM5FdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwqsUuoh;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26D2606A330
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A26D2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwqsUuoh
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f03ccb1e11so91308e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937139; x=1797541939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z3tG/CQGEGEkGdrdf5sKf8XjD/06WL3HYQw5mTvBjEo=;
        b=hwqsUuohwGn88DXU+kJqRj8RcohTktvjusyVGoHCHZq9iX/4KcYvzzKyeiQRFCDqCr
         OPZFbEsQgnBnMfeYy0L1IUbKJnB7hc9UUPIDHT8uJpREgeuO6uKvqRXMNlyROJqpLoyl
         OCErOi9CxAX5pIHfoQVXksMY1kUB5VJlIaItOUGz8t53yShK846qAiITrbwh30YbroLf
         HqXixazmgMgtfxItB78kMyO2yaFfWWiGH1oYVqbNtOEdhqj4FYRaLGISdfId/expDXW2
         JDufb1ryVHceikEIlc2gwXfqYc0jtfzqrkUjAFroKzwXwPbTYRp1BUFMOjvAZSZeYcLJ
         zKlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937139; x=1797541939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Z3tG/CQGEGEkGdrdf5sKf8XjD/06WL3HYQw5mTvBjEo=;
        b=OSYYmhvRiN0JvgITBHciHFT18uZG9xYiWYRtzgsKeyziD3GkQdWnr9WPE1c4yejD7u
         rMMlC8b79JxiOIRKgiSO4mEkWTKygUwyYrCq+ylNwjZRzikMRPT/0cJWOlrMxE/E3lRu
         upNdGRqItkd4QDKkHx2CF96qsFDuXpJn4CU+PUHZDcKTcd7l0jVkBO9RvCNriEadUotT
         oqmrsIsm0XwoCH0cy1iCKMOZ27uoG7GrhFUE4Nj8lp6c/26TyNI6hb37NbPFH8KbSh74
         zitvnYKC9GZiHjCYTGvL4rf2JksswSmja3Po/IyXQGuLDxfx5O2YuXc1q2a1d6vrDkUN
         r0FA==
X-Gm-Message-State: AB4q+uGkv1Iyo9vV/IWTzFIlgu1qlbyszvqwgznuZ76snyZ85WzU7HF/
	MPGQMVlyXOxvGtSUmAs0f6dVORWniWoCoZ197pQdbexfN+5Nyl+kY9EWHe6i3lfD
X-Gm-Gg: AZFdTZdeD1a5YL2ThMPHDkIWCAzQEIQJ3lyKDQir8EthDK9J3aHdmp+KnWZekUJlSMA
	7F0VNn1T+NmFaKMZ4+ZIRiViXD4uxmVubjr2wxi17fPpuCPaN6YY5aA+4Xumh3we9Jqiay0ajrc
	rniv/xfaG2GqOkJglIzn/5SXEEEh8vlXpi8E1hSE49gNEvrBZmigEFKvOP4A2ZoCsQ4GluEdOC5
	mUI+ebjpxBKCC2WBlXYwbN8z2fgjDJQjZJwDL98UnM5vsEH9d46/6gMgbtkStxRZmcJMQLqPdXN
	xaeJz35U1rZ/KsIGh50+YbtGcgyH3X5fYw7MGouNA/KHxKxzAimVnKkivJcjb51eHqaqcCkD8QM
	0FC/mgZOvE4Us7FKzWtfyxyeFAWVKb6OJf1TBfkF0IPlFA9PjksHxTPVquivvqRetET75bgYC9W
	EuhdFqYTh4HB8VrHiaJDNGzHiY1egYHKy1C4PeBbKR9zXo7syYrjAgIk2vkT9aAgsT6Z4pdswpg
	O9Rz01M3iiCWYY6gG6UKIxYGN+6gys8IRO1LI6FswQsb14bi3HnUs8QYS/LeObSQs3fw+UYYRTv
	UJSjOceh1kMXxaWUx/+zhLaYXJ/rw1EY02yc8hjkF86G6khm8KdlOAdP/ou1/yzKxkW2cDmjJil
	E7Qrkd0hGZcnwKJ2hLs97+nWqNYQmkyyC9+Dg+ntGjMXy+ViHLDZh2H4=
X-Received: by 2002:a05:6122:3301:b0:5f0:489f:3028 with SMTP id 71dfb90a1353d-5f06747c722mr958948e0c.2.1796937138701;
        Thu, 10 Dec 2026 13:12:18 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.18
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:18 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 25/39] test: functional: add HoG idle test
Date: Thu, 10 Dec 2026 16:11:33 -0500
Message-ID: <20261210211148.3821870-26-luiz.dentz@gmail.com>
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

