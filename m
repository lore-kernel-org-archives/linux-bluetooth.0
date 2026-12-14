Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260786;
	b=pf0E8EtCL/S3d9L44fwy3wu1rxrRqVGmBTKEL6hJ/L8hdRWMocCbl6485eNxjhYQtg4u
	 r/vFtaK93Vcyx4ZnPWLkQ7tRANn1UDtB0M8pvCL1Ac63ZfPmhKv2ScW4fCaOsjlI5yOuk
	 0QLV1pcy1vrAsYz7EoazaxslfMO6WiG38UQuJWQZZ1FcfpSlrP1ZXzwjewfB/6S4MjU/R
	 14/9F/5bo+Gj0rASDKBt6vINPWVfnviJfDnc6DZ6vv4BK1VzxXFdfuVrV52fyPEECwOOL
	 fWlmSu+DySnjH9M897Za6MaWJS9OURA/VOZ1GZ7C477uKb5+lh836Gmp7X8uJ3VQnEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
	b=QqnoYHPyqJSg6orKI4k1+f4mvokbEPcFxGzx3vY8WInWlt1qN3K+TkO0dscG/z/z0ASY
	 CfBHsbdfcFtrVyCtSA3p+vgiDWArjl90fK199KsoDHl8a4UYYmXxntHMWYM+BwLm6Dm/1
	 Si4dLc0+5hexKlx4T07xBcRBvzkfQA2T4ESUzxVcl2CAV7jRLbj56wwdu+4Xco429CpT9
	 FOBEh/q6qHtzM2aLh/cBIEfed4zGvzgeo7ONrE4s+AYQOYLEvnudrlkv5B10Tg1wM+v05
	 TyRRsf7HKwrOIFp6858Q/mKu1N1rTbJ9AcpekagHnD+7TuSFKF+FEwCinnfquCDaS1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UU8JSiqq;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B73606A32D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 15:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B73606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UU8JSiqq
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7db23484485so1028917137.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 07:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260785; x=1797865585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=UU8JSiqqWJ7yKBY2dfE58+ipJx6uJC/HsTvTJ810yODERVhVpBrG9JDAjZkwYGwkqE
         uIaLVWEAWgMLpbPgSpQrVTYeAgYc36wbhEJPOieBdgy9VAO3oLF63GOdIUJEAozsFcLy
         kOofqeamwiafrkGrpf0YqNpvIa/t4Boy5MIBUGz4qHS4H8S79S6GlHS2eNLITzVPnYsg
         V36d8AClF6OYtZEdDcJt9wygfZpt/oPjQIe9nYGECDtpNROAEtSQJBVdyYuxpIZfGqj2
         UYuCklolFNEqGP/yIPR4sJsRKrhbxfdnILxNxURd/aGCqQXWMib6WwgnA4t6sJ8MUztB
         5idA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260785; x=1797865585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=sVDD7++jkUA3jCjMY5psp3g1nGJYRxu1l+YMVH83urAgocFltKf75c832gwFm/yHsA
         OfbiUcns2wflGjhzZuMfVqQqSB+Hv3YcEuvkABgvnOXMJfdNKL2wJWdPxTICTd/D7HiN
         /6dT+L6bobg/mKF0f/S+sDB6/ICaA9964OZRu3tK9n0Td8fS+UlJyj6TPWMwCSWe9Qhu
         4JNfl8fgVYYhPJfhMb2Lq3/FDJXlnGYOrY9XrvHdQSU9RCbg3+ILC7VnAnrsss9AygoH
         tyMcb1OTYKkAZQNH4otrIyPa99DfYU4LQCqlh0BesMdC91hwj6iezIvSJsG+PBdkC/1I
         8LVA==
X-Gm-Message-State: AB4q+uEJiUW2jCDnRhLvCHmBRDhneikQkrinSaoCHKxoTMzsurP3DZAx
	7Y/KnvXkEa3o0pGod9Qfs8jbOgU0y/r7c4NIo3EdrsaKXAm5htULxD43s9Eij9a5
X-Gm-Gg: AZFdTZfQ4tDRl5nKHEY8VK9JXz2G8lyZQ3kHdNn0Q/UFs6IYtJwKedHBjAtaKv60Sxf
	DyO5YnfcYh8PZAWdjgM4ngr4i5AvptfbTMKbdUCm5vasx1zxySngf717oQIm5nZBFguLBl2zFir
	KSq8PP+6bjhlTzZ1r5Ga92KV6biuQqPCHnaj//f5royq1YnNo7/0S5XrvYF1u3bcegM7VILJzpd
	l+HLGX1W5RMziN3Hm/jUjUYdoawfjep0kelB5vBq9NEzMyUm8L1bvd/W12QmJjSGiHB0qLiAo6c
	koDRTkAbOjdpZMcyoHNabB2M5/9SpFrz2fh6MSd+pl04lTn3M9dJ9A3jn8iH4Q+4G3D+pewwp9Z
	zFAf4rXX+Hrz+dPTphZgjGo/ozR3+XxH1+qaLH1gcqcyvAtwbJuUVWu9Y5YafTNcLZ3NEzJFCT6
	cFmc336FQxSOdlXH72i+LmJsTah+q5NYTeOwONCR1nfKV3gI6+D7SrBzuIH0QhrUMK4A4DLapRI
	puiL1ib+RBiZNDwRsDoL28A+s7QE1gx5630As0akmrx05kYPFqkOB141+dw1lLBV1/ZjXMGgs7M
	eGeqGG73hokxJijsbhDrY9VtH+ocxG7F6DzEBTiOTQl+bpjJgvcEUlz20LsS5igO9KNQB1pKufJ
	/A7qEkaalKUGr/fhS6uz/VtR9R/PeE5GcI9iLBZiI7KIlegY/QlV9sPc=
X-Received: by 2002:a05:6102:f98:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7db88d3623bmr3598504137.27.1797260785235;
        Mon, 14 Dec 2026 07:06:25 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db91ad1c20sm1363929137.6.2026.12.14.07.06.24
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:06:24 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v10 1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
Date: Mon, 14 Dec 2026 10:06:16 -0500
Message-ID: <20261214150618.881285-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214150618.881285-1-luiz.dentz@gmail.com>
References: <20261214150618.881285-1-luiz.dentz@gmail.com>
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

discov_off() queues set_discoverable_sync() with no pending command,
which since the commit below fails the mgmt_pending_listed() check and
returns -ECANCELED. HCI_DISCOVERABLE is cleared and New Settings is
emitted, but Write Scan Enable is never sent, so the controller keeps
Inquiry Scan enabled and remains discoverable once the timeout expires.

Queue a dedicated callback which updates the discoverable state without
depending on a pending command.

Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/mgmt.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..51dea11b269f 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -1058,7 +1058,10 @@ static void rpa_expired(struct work_struct *work)
 	hci_cmd_sync_queue(hdev, rpa_expired_sync, NULL, NULL);
 }
 
-static int set_discoverable_sync(struct hci_dev *hdev, void *data);
+static int discov_off_sync(struct hci_dev *hdev, void *data)
+{
+	return hci_update_discoverable_sync(hdev);
+}
 
 static void discov_off(struct work_struct *work)
 {
@@ -1078,7 +1081,7 @@ static void discov_off(struct work_struct *work)
 	hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
 	hdev->discov_timeout = 0;
 
-	hci_cmd_sync_queue(hdev, set_discoverable_sync, NULL, NULL);
+	hci_cmd_sync_queue(hdev, discov_off_sync, NULL, NULL);
 
 	mgmt_new_settings(hdev);
 
-- 
2.56.1

