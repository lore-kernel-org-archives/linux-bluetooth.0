Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269604;
	b=D4k934UctOpXT1Lt9JNUJamyaaiqV514sLc/P1lyaICH9FvjfOLDdkv/dCwjAAPJV7qA
	 SI8nBOZ6TCkpGV0jw9qDizf0iwGs76sZuZzNn2JBTOLu6sqGSGtb/BGJJONqooYtA2aX0
	 mR4eTZT5kSVj2L5Qt48LHW9OmLqJ/BbQmY1T4qc634rgjZRX9dtHf41MjKcO4F6VcRRXz
	 4Aor7bG4tY1/ZKOUNfuTamIDA6A0gaz8PXQw9nPPaBc053wD+/fNbeHlBq3KFYwHUQOwU
	 ZWDS9ZTAFbu/RzcZ8JuQ8JLYZj+zB7xG5LnVDBA5KOdvniozR5B2CH/J4x/+VOzbVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pF7Exo43Sz3fHpXQSgFNz0DVxhVGMVX/dV+r9F4MJS0=;
	b=Gxnkp0V/iO5z6GgEl0xoeFEOwybVKMNT4Iz7UtWcOxwex9NLGodvI1qW6tNG+BVNmju5
	 vP6un0tPlg69gElPdgYEMHVeTrUKUNXzioM4MM3Al8dzTWnzRQdfndCS0eaK6cpMPuoOw
	 tn9y1ANjfFYilO5Otzr6KL8rF5WzpBwFDp2DQFR3TDLTS6+6WnfR4hEtSmKf35Kacldlh
	 AAra74VOzcCll7gdpcCl4x0GEqenipGILzCRLdBHlqAywNiBvBuDhnCar7vF+WnInncJz
	 jNlwlnSQ34ytiZtgB5jyt42Tv+H76Tu0jJU+tO8JMEciHchnWy8WML3ZGWTmr/2x9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T90IcIiq;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D17606A68B
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D17606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T90IcIiq
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-992f6d8cb51so737951241.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269602; x=1797874402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pF7Exo43Sz3fHpXQSgFNz0DVxhVGMVX/dV+r9F4MJS0=;
        b=T90IcIiqhV0tlg89fJNSF149HjhX3CCkSPj6CzDJk1NIPKox8zlflRhK3xhXUFRrkz
         7/adj1qYws7fa8K3fH6yFY0ZzMV0ZEtJwprHmSAaCRCZ+PrroRUUwBSFx4NVz2YLk64a
         h/HZeIgouIATY7A/nifYTy5co4Rz+54i6Kyzz5U9COT2m7MiWorem1jzjS8WKac1B9bb
         2YuGuSYDwnxVypaGHcrDWSAdnzKY5IHNjktnsFX9VDfBSd+N7C0FaYsWqeMn9GsciCyy
         6Lk6edBeYfPEbGZu4mHcsMzWNGDq7h0HHLX4bPl+0FOGBhhPk3BvjXaDovaFzazJSka6
         a0cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269602; x=1797874402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pF7Exo43Sz3fHpXQSgFNz0DVxhVGMVX/dV+r9F4MJS0=;
        b=XWGKLU5SF/uX3/vOyhyUFP9WZyRlMtrih5eA79oI8xlj8DA+qv5crSfpfJ9AWVNBez
         Hb0f3UYiiWbz/hQVSo21NseqJ0xDdRqaYsJKjdndEEri4aJr5t4wTXYXdLvq64vuimVm
         5bSqhPcvJGgE/u1Ek6he85kS1cHeemevxFphM95eEC4wXx3gNdnKRhHYTvkwBnoZCEpU
         w7zxOU8mXqdrZ8sZugVRFLcFYHym0e/+qxIU04vKaTsCOIJWB/VHYp2jd1sZbsFBdb4g
         afBWv0e6IHPmSjCtISx49hSjTAByKboxfH2gYwwHUPKhi1HHHs+1o1U95IkxBW26IIB1
         VWhw==
X-Gm-Message-State: AB4q+uFQiCfNmSKfUYW/ppQFbXsgUhuBtkZBY3fIHu+OZB7bELGt74AJ
	Kq/IuyWUwd6nZhL9dl0OIyPySiiJujmqs98pH5UbvB/o9WuHOa7Rbe+WV2S6h/cm
X-Gm-Gg: AZFdTZcS2mlGf9mU/XdVYanOEG+T/Yj4POQmryglxrgq4tbMvPpHeTd3CZqPZ4su7TJ
	BFwG6xSM4Fgq22R1ibhCzKLAxZDoW4ziz/bdsid9yZoRX4zcMm/kg+XJpsT2BTJv7TA0wO+V6xd
	38gv9WNkfvPb04KEv4MRpH9xN92K/Cqg96g8VFBetCGIjD5fUl/aa/XOr58BLS3aBQTT5SErjZ7
	VIn3wAfZKTkiNOGTo/GBaaKo5h/DMi9Bxhcx731j2PLIxFc3xJbCLv3umZiayhUb3OSSjOUw2Ql
	k7WYwlk6QRZ2wD5cnbPDYjw1SuKQSen7XyZtNidpOFO1ujERorIbZaSG6XavMvsLZtd+0vemf6Z
	+x41RcoxgzzcYtrqmFy0ZOaqf/r29BaRpWgMMjK3L3kNeNVXbUBxlrZY9u0POn1TxxopBzVKc+4
	xwJ1kd9qsBkJkMgBR0eqC0j0ORJCIFdMF/oCVkfmGNPkzjzCzjkcuWO1pWBVp7bnyJdx/n+o2k6
	h1Ijqz+OFzi6i0w9dSSJmUn5NYq5Oh8Xoqjz3RjuGqxLeDyFbV6g1FMcSozfySS8pDtnYcViRx+
	+o64oojADdrWKcYzDZn5gWUa2NOk3Ghub/cxr5PuBIiuKJ5NIo9AYzHODegb4dimTaSoObE6a7J
	vcyzJYnKqPksMntFiXBpQZVBvaGa+kKhwck6k6SxGoCE1dZ7FyELq4Vc=
X-Received: by 2002:a05:6102:f98:b0:7db:1890:ba67 with SMTP id ada2fe7eead31-7db8df42d4amr3705540137.14.1797269602574;
        Mon, 14 Dec 2026 09:33:22 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.22
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:22 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 21/39] test: functional: add unicast with HID test
Date: Mon, 14 Dec 2026 12:32:36 -0500
Message-ID: <20261214173255.1070867-22-luiz.dentz@gmail.com>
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

This adds test_bap_unicast_hog, checking an established CIS stream
stays active while the initiator scans for, pairs with and receives
reports from a HoG keyboard.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 53 +++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 12fdab619203..f771c75e51d6 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1780,3 +1780,56 @@ def test_bap_unicast_smono_8ii(hosts, smono_preset):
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

