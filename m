Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937137;
	b=auMJEGs9x8d1l4DIhGqEPCJfCm/MDGDaJz3V3hc5OuPBje0zSD/SO8L+KXk4X0OEyR1x
	 yM8cvVQbwCPo7PPe2fuGVy8bYTowfWBMy/S1KdYJlcOMFMjFQXtlLDdpaZBG9dn01+fgd
	 AjP7e3TBnysoUxmoeuWQ2bATY5Lm5XrG8HloRHxfsmm3qHJxT8AkI7qUfSB7hzt6IwXfB
	 J7jIxj6hAQJymx8ORGuDv3XLks81l6AXQotcN52VYF7EGy1LBn1mEmnMvN7uZ/kmjYsGg
	 J5VAzSEVtoAx1XgATPss7ryZkyaPYBJO6zDJSjfsvHZa6R1FIFEB+I3fthIOPkNREcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n4GSQnEXMYTeBsF5JH2j+2bUq1OOmU8OYTwxeOv63xA=;
	b=0+jNW8+6WjcIvOW4rUsBMweM8PGyY8W0ajxvZ5MPS/VXiD4BNDghyAddv8EOLlCfObE0
	 Ztov1ocbYatxq/2rdXDOnmgHpltJR8fJbwWjuGesBBxsNpWiLtB0JmdXwpUZ41CeokLGP
	 NHIRh6yav4wMzy/1SpM0o37fPwrVGBcDNBpoy1syeS2e97zXQRLw4KtVc8O9AZhCiFWJ4
	 W7UzYDl8h4eTKDNsIRk4u1+4pF6VC6L2ooyVrrK9C89x9wtDZ+/z2LTC2QlsSx60C02jj
	 WFRwjedDQJnzFFd62J9M6uuorlwoz5BBCg46r/9Lg/iqha7RylP2+RlZ9IlnRUKubNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqYPkir6;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1853606A330
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1853606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqYPkir6
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f02e836727so128997e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937136; x=1797541936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n4GSQnEXMYTeBsF5JH2j+2bUq1OOmU8OYTwxeOv63xA=;
        b=GqYPkir62HYBO4WqIiKhdwEjH2jFBXDJHV0YTDoCdPqlyhIHIai1FlDHf6WBLymiZV
         vo93L1WOCJgGRjlUrAjCB9BOLTnkRrTJcCSVQio/f+Huyqvnp/jnmUH2exEOd/MfkQ0s
         SluL57WYYZKjeKz/xzL6JeWMJsoiOw2DEpJ9tF8QUr7bYVviq89luKZrunh9RC5VfZVD
         UaJeKwegyQNyVej0/etiYClNJmRPJEYh5ylwpRrk5zEEJjXAHzZKdz65OS7SJkCF/cBd
         mxHHy0NuWAtbDQfaMPBYv1/vCjSnYF3/444YeILO0fwP0yLBROhqpLiQTDSHAZtU82gV
         I5/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937136; x=1797541936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=n4GSQnEXMYTeBsF5JH2j+2bUq1OOmU8OYTwxeOv63xA=;
        b=EsZVx3GiUwqKwtGnXB7MgxkHxjaFAQuQwvMegjdzKLAre4wlHT2aOVQQmcer195Dtq
         sIjaYUnSqjnU9Oqx5lVZkzf6jNX/vjDeYi/221C6ijXZ4eQjqwqq79IRSjbjjKM9qbYb
         iJ+K45Pyd7X5T0AxtvIn2ZYQ8CORa7e6JQG6CiqQ4pHCOqH95m2s7abFGVWZGA+vFqM5
         uyULyuy4sv2Z85Diypo25uDBjn0bowBD1KXvuNjRDOug81SZrhyCWR4qIaL/LrxMxCRE
         LxM6NdRiFrAYEWBnykr1gocVqVX/iBJS7dAUe0P/K6pC75Ji64l5qdbd04479S9rW9NL
         MnvA==
X-Gm-Message-State: AB4q+uG6/sCLA08hkOnP6HO4P8k7a0dhtm1qXGI7I45pjcumXZpla+so
	RTebnDazp7Mbc/ywOo9qs/+h43nX4a1ePvOOg+5AfLKx9t8reRjL5p59AS/0si+b
X-Gm-Gg: AZFdTZe5bsH7pjKqcvx5SoqKcDMk9vBMRdYIANzNTnpMXppCvsuXHSKU3d81TqINRAp
	TPDJmUWxhMmRidcm4YWvsgkEr2JIm+CpVP5XtMjtwy+DLOueEy2evHqd++2Xs5IQWilXLGPkmCp
	FV/UTgSstLLo5LMkd3+3x1u3LAMzdliO0L6aAtdqq/xZJ8SV3/vj6L+aTjqBGSFULUFrDI8UNnr
	88a++x79GJF6YUBTuxc5sg3GJvqoZh0xqhoR8WzpfjE/9Wdgd1izz1+3MEO7xtfP+cJ25+ebtD9
	95LFoz+vcPnYFk7GN7A8omC4jCMiMa6keMUHuCpS+70H3HSa/WoqDEjG0xa/K26+evvUsTuKrSc
	ATUwoWskyHimxlmcPuYw1wZ3x+I6mCbZj8Sht6cGrhB7+rJro8nPbBqcrJzmztSp+Mut9a+v1Oq
	TjkjHdDWJSm/VoR3gnSGDhvYJ6ZNRu+6Voz5gnDdu1QhxYiInsoTEB0FHRrP8IqrbnqxlOKI/Q8
	JW+0II50huPJieaedQO3ZCSwI5dEkDASo+P9+ephoL9FNH5popj+9W9i3VxpFjjYair+gGWt4cp
	dztl4n9nMIEU2NKq/fOxeyY7tIMQVxKOSx4MENUNLWqFxsbDnFp1kTJg8AJC+2ANxQJpcnERiEu
	n3pK7lKqQ5jkBFK7Ief8dfPM3IAG3j2sre0iWkcKqfSsNS/FfXv/O69Y=
X-Received: by 2002:a05:6122:1d4f:b0:5c7:fbb5:6ea0 with SMTP id 71dfb90a1353d-5f067584784mr688357e0c.4.1796937135848;
        Thu, 10 Dec 2026 13:12:15 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.15
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:15 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 21/39] test: functional: add unicast with HID test
Date: Thu, 10 Dec 2026 16:11:29 -0500
Message-ID: <20261210211148.3821870-22-luiz.dentz@gmail.com>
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

This adds test_bap_unicast_hog, checking an established CIS stream
stays active while the initiator scans for, pairs with and receives
reports from a HoG keyboard.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 53 +++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 5d0cacff67f4..66930689c1de 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1778,3 +1778,56 @@ def test_bap_unicast_smono_8ii(hosts, smono_preset):
     )
 
     acquire_all(initiator, transports, cis=2)
+
+
+#
+# Unicast stream while the initiator scans for and receives reports from
+# a HID device over LE
+#
+
+concurrent_host_config = host_config(
+    [
+        Bluetoothd(conf=BAP_CONF + "\n[GATT]\nExportClaimedServices = read-write\n"),
+        Pexpect(),
+    ],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+)
+
+
+@concurrent_host_config
+def test_bap_unicast_hog(hosts):
+    from .test_hog import (
+        LOCAL_REPORT,
+        REPORTS,
+        enable_notifications,
+        expect_notification,
+        notify,
+    )
+    from .test_hog import pair_le as hog_pair_le
+    from .test_hog import spawn_bluetoothctl as hog_bluetoothctl
+
+    host0, host1, host2 = hosts
+
+    initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
+    acceptor = start_bluetoothctl(host1, "bap-sink-lc3.bt")
+    pair_le(host0, initiator, host1, acceptor)
+
+    left, right = expect_transports(initiator, configured=True)
+    acquire_all(initiator, [left, right], cis=2)
+
+    # While streaming, discover and pair the HID device, then receive
+    # its reports
+    device = hog_bluetoothctl(host2, "hog-device.bt")
+    device.expect("Application registered", timeout=REPLY_TIMEOUT)
+    hog_pair_le(host0, initiator, host2, device)
+
+    enable_notifications(initiator, device, "2a4d", LOCAL_REPORT)
+
+    for report in REPORTS:
+        notify(device, LOCAL_REPORT, report)
+        assert expect_notification(initiator) == report
+
+    # The stream is not disturbed
+    for path in (left, right):
+        assert show_state(initiator, path) == "active"
-- 
2.56.1

