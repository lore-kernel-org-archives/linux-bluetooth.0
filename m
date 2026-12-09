Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820973;
	b=AmHi77yB+cMujyxglsQPjoQyj6eO+z0TSeyErQ5cBFSTpMPsGT0JTs+vgvceSwoWvR8H
	 OsXqK0/cEp3XpSBliPLnPkgCz47PjlAS9SPuxufG8PWMdbSkHWTWIw4tj5RJTtGYTlXNh
	 IIcZSHYMCCuiMVqKyBrBGGbK+tbxZWYlCS16S1JXVpPlOidJ2IBnEUJuRNOhcv4q31CsV
	 69wru25fkYogGmB8AXuwW/aPkn2twZcUqGS06s0/cs8af7IJ216LMKJXaeLHz8HfHv6iG
	 GIsyCEb1klfh6EiqknveNcD1SahZ5/oniDYZFIwaDgJRzhwOIZx/rfRPcPplmIVYhZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=4DqrYFwpWjXqfN5okv2EiajQux+NvlfuPU1HcZKG1p3Kw6dJtbLFKpx5K9icfdKmC8RI
	 GYUOawwxV9x4NbfujYQfI6tRAMqdalT/1byjgS7VxImh2zsaQa3ZAPTxzhK1tMdknBGFb
	 3IIFfguIfEIoNTtd9dzMXkuA2wXskjNHhCRS8pElr7klyjjhATv+fFnaXuImYlT9leR6f
	 pVyBD7U3kyxEepTCtRbndXTD4McM8oG5KH164aYFQ48WAGfIak/3WXtBZwKZ0xU5UiAg8
	 GdwEO+wzEPpZx1jraSMaCXKpPol2JDEsqohVQJ5rccv0cjFtMDxrrwJXltry6OOguEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gU8ZyhvL;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2A0606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A2A0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gU8ZyhvL
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490b7266f7bso111607f8f.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820972; x=1797425772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=gU8ZyhvLRoxgggcf98dJUwqsnJMJnnTIx19mVx/CSEHMr/2Za0tQpNrDgaFQBMPQ8W
         wO1N6HQlCt2OAlK0zIFj1FRioH/nJzDqfcCrGr//W85x8eQT+hpZSgZglQf4mSf0yz8n
         BVHUjYYCjELuYc4TKpJKvZd8ENdJLh/ze8RhVGoInDAb4PZRmcNrswBnPNXONpgbD+ez
         5FpBMdn3tZF5Wrp1JpOFUFSd45C2RR0T6/JZx8c9YoNOr7xKhx/kKDks0uN8IdYh0xkf
         fJwpKA9qba6LPxUWcalQzcofLMzW5TGzo7O9awBDdnZmXi63bTownZoLytVms8F9D5iJ
         SD7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820972; x=1797425772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=mXIb1f2B4YHfReNA8Wn3XQfJ0diByWbw9RjCzdA6oc3esyNea++28SzBJjkqodTNlY
         FKDYn3iv7zl/TxvpFuBV2ZTi7monrPrF00SclXsi7FVpBacSm64C6vMfYsCMj2folr4+
         fEGuDSePpvyfVWiReIxnt6SZtzjWxKcn5InwPhjjOLHwKj4ekJBxrFSPB3HHkDrHMvuv
         W8KdoR6rWrYC4lE1Xn+/8nInARR/3KVjdO/SJcnhzwvTmwXNhryEeZlGwK0k14MkJRUo
         pyvOaXI0MydqMyoIBqnFOW4dGpDo1NbELWKuhmXo/EnBGDJXjHUedr+4gfhzR9yco6VT
         /kqA==
X-Gm-Message-State: AB4q+uG48K/80SqkojR9s6OrxEp+NX6+wi1aLzqleccSrJOxYynzgXaL
	ksLZG0Q4+QOKZp5tGt2lUkPvNcg6Q6J3CVJl4ZFppMyvRkgxg5/3Lw7X/mN0jsUC
X-Gm-Gg: AZFdTZeoF0zm3HAlGZlsOX+ta/DWIHktkzB1rLmeHsLZcBvzvxVZtgRI/TxFFzOwqXc
	o9hz4RVtY+g0wvr2u/tZD/ZE6eSbiC0zWPf98xJZ09Sf3h5ioMevsf+kjBL8iJxBOMovvE9rBg6
	AUtJhog0NpiK8CsMWWoODCqmxqWaznSAhaNrlWPxlwH/cSqEZ+Txo9j5wIdiX9QhhLDBdrgrGcK
	YXdA1E5mH0PSqZ3KvRZvy+D61mjpHhhHHXkCgXHRkrQCsGsPdhNJn50farDFrF15MA+W4huQmUi
	7udUa3EBrZpIkiFqbK3e8AkX/MF+VanLfCALrfPppRNLWxds51v11K+TFCbPgVbYDFKlcmLc/Ji
	DOVeamAfIduM7oGZjPUtntLUmaw7D7EoDbPgnpxfdRm9vbOvV3Xhu148VF5wa3X/upe1+jJOgRT
	TAHlkX5RIWfvMTjvsgCG43wbuVj1rx/EtAAY9OwvlpRu+6tPRJsKyvRCbq/hzY2SvGoPTq9o9pu
	EM0vaqlVSRmjn/WbE1FGbJbFNVAq2JbengJMcRIF+BWDJl7dAjs+GADI0ZQF4xuO90B2dxj6BVu
	IcIbhHq8BB2hodsUrLwgrcd2o2Ut+gtJUzY3NwRgKDLieMK8Tzu9
X-Received: by 2002:a05:6000:605:b0:48e:5d5e:c27b with SMTP id ffacd0b85a97d-4e04e0acb95mr5173935f8f.6.1796820971823;
        Wed, 09 Dec 2026 04:56:11 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm6237805f8f.4.2026.12.09.04.56.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:11 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v7 3/6] Bluetooth: MGMT: End an advertising command for its instance only
Date: Wed,  9 Dec 2026 13:55:54 +0100
Message-ID: <20261209125557.602048-4-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209125557.602048-1-rolandschober1968@gmail.com>
References: <20261209125557.602048-1-rolandschober1968@gmail.com>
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

add_adv_complete() ends Add Advertising and Add Extended Advertising
Data. It walks all advertising instances: on success it clears the
pending mark of each of them, and on failure it removes every pending
instance and sends Advertising Removed for it.

An instance is pending from Add Extended Advertising Parameters until
its Add Extended Advertising Data. A command for another instance
which completes in between takes the mark from it, or removes it
although none of its own commands failed, with an Advertising Removed
for an instance whose Advertising Added was never sent.

The commands run one by one in the cmd_sync queue and each has its own
completion, so handle the instance of the command only.

The periodic advertising commands which follow rely on the mark: a
periodic instance is not advertised before its data is set, and takes
its parameters only until then.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/mgmt.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..107d0b1c3dd2 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -9230,32 +9230,31 @@ static bool adv_overridden_by_global(struct hci_dev *hdev,
 static void add_adv_complete(struct hci_dev *hdev, struct sock *sk, u8 instance,
 			     int err)
 {
-	struct adv_info *adv, *n;
+	struct adv_info *adv;
 
 	bt_dev_dbg(hdev, "err %d", err);
 
 	hci_dev_lock(hdev);
 
-	list_for_each_entry_safe(adv, n, &hdev->adv_instances, list) {
-		u8 instance;
-
-		if (!adv->pending)
-			continue;
-
-		if (!err) {
-			adv->pending = false;
-			continue;
-		}
+	/* Only the instance of the command: another one may be pending
+	 * between Add Extended Advertising Parameters and its data.
+	 */
+	adv = hci_find_adv_instance(hdev, instance);
+	if (!adv || !adv->pending)
+		goto unlock;
 
-		instance = adv->instance;
+	if (!err) {
+		adv->pending = false;
+		goto unlock;
+	}
 
-		if (hdev->cur_adv_instance == instance)
-			cancel_adv_timeout(hdev);
+	if (hdev->cur_adv_instance == instance)
+		cancel_adv_timeout(hdev);
 
-		hci_remove_adv_instance(hdev, instance);
-		mgmt_advertising_removed(sk, hdev, instance);
-	}
+	hci_remove_adv_instance(hdev, instance);
+	mgmt_advertising_removed(sk, hdev, instance);
 
+unlock:
 	hci_dev_unlock(hdev);
 }
 
-- 
2.47.3

