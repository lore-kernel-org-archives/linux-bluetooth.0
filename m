Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924089;
	b=PrygdXCfQNzTaMAWQYbcjICBSejPYUv8KUcPO42CMidn9AuTMIvQe7aHqYZhwvIB0NiJ
	 JkyhZRcaV33U42K5ivJG3/BSjc35fBzJqfjJbCV5i9FjCHr9ddWtu2qI3iODOqQeDJbOb
	 1w9kJN2WII1fpCl+6qrlAOsyi7zCKpE18P+sRVetrtvrFtC/gs0wgG+t8PjsGdapneBDa
	 2z8PFVkPCFdfmINPenPIm4cI487du6DLqKvVuS7R5Uon5dnjzN8ncf4xEgOpkeuIFpNB5
	 imIV//Ig4labwVvEN2gJlSniE66S0hHMMCV9gRWvWVvt12F8aI50Pl0Nce5muEoLK0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
	b=Gnu5NcM8bt1bf6IyQWMzb6xgbmdKK7UjwwgONGcIYbw5Per7IGPf5cNmrPzw3hLsfgrF
	 fHmS6yGCFASx3mqi4yEbEvPYuht/otiIXorisFCC7V1E1bjTZXC3n3aIg3wuqxdcJ56yV
	 7d5oUUZ57/bOWVe4T9ghOHL5NqcpgDEHgeceQa3qS6hhwt12XLm8Y0x2JfbUlCJyYlGSd
	 /E7s4/qcmBU3bSNwtbFLMIeLzlTIiMX9mgLEtMfZHUE42RRApBNrh4j+88J0mY/NYLLsX
	 rRGSo9XLQSX835mKhhpKjqnwXjGas7yuTzwPAK6pydsPSrfq+liU87IiIIusgUvHkmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhKcIrUU;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC17606A32F
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 17:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC17606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhKcIrUU
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7d2d18f1bf5so67712137.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:34:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796924088; x=1797528888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=rhKcIrUUBX95d0VDWSxfuf5QNxIZcwg3plP4uIgb0TP7rQ3Eqvdwyv8KHEXsdjA8Q5
         VcDp5IkmumFI9KUV26EkKSea3hyZDDwBuSWpRQ/HxeDYLfMTxI3DUei/S6wQWKAzAu73
         ykoOFT8zw19TsS3COdROTElOUmysDqJdb3CN/PLtMXb1Xhyr2ps3l2aUVWisnouase4D
         XQMusquLk+0/T1ReePMcUD23f0iQ5woipci5Lwnk66Yk6TQwyr6Y9mNTN10pc5LEknwU
         1iXRlM+fJPtwFYo9c08kbHtji1Sy5yqNAFGdSQs9XNogAy5RNkYFB3wu9cfrdvAm26XH
         wLPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924088; x=1797528888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=YM5o6Prkh6FDoLrQqU+jI0pmIuNvXtm8TijT9qw37OLHectoQ/uvDmvatAhiKONwTO
         zBe6/PA2NaBwxdq7wbwEGcIywePlrdH7Jy12Ns4pTDqCDjqxgiLj3ZKPH6pXTFJ/fVEk
         Wv/g1/gPXbKs4hvG1LqcovjnWQAW0zlC+HozjfTLCDDMUIuciaefjRQsij7Zl6ponr1o
         VWm7JOAJ+P0Ccy4OTgEvTyL++u7kaFkkFwlgY3PCoUdfkDsz4AaubdvmSle6xmtAWpcw
         ZNpjmyOMy1E7n4ebh9w8/dHJ1UxkruNr0QU7bzi0kP9Flg2MIOZI2s7q+pdDBahRlozY
         joXQ==
X-Gm-Message-State: AB4q+uFv/4/9NNEAJ/on9AEXXQqb2GN/AoJiub1Tid0THYxZ8UUvwUqo
	aGXzgaGmLyMZD1QS/uDTNFlOTPwKdHj6g2dH8MiWNlsXhUel9g5LGCvQoWDawOZl
X-Gm-Gg: AZFdTZeJTAdWG6upe2eqRGUZs7dOYqgHgjDB2wn/K9di8ZDb7+Eb3bZOJjbLNjg9Nuh
	GAcEyJqrjWyVFVMj5PV2MzeyIW2v+Bote7stVPqfieI8O024f9SGXWnVc8rl9ROUszMLliMv04m
	8AEHt8MLLgAZOae1nmDgcYy8i1hz0kM4+zFH5iBkQ0QM0rEGC9rEjgYgJSJivnyGBubn2Tm2Pq9
	ughWhpeExzJnFH4Fuc/5cSsHOQCBKawC75gydtkY33H4EEIMHIEMvzQw9lWINNTI93k7d7uu1Qw
	WlfNAeFgZhMTTu1qfKgw94cu0tIbpggGR4zi4du/BZniYPWHtyz9kCOmVZyVLbqxuEH/a8rYOtH
	VbUsmooaDA/zGXrhwIujv9totGEfnrNqO1sSWAYbqngTUeQQXvgs9g5aO/G4S2s0t+by7iu9Kxm
	kPaWH4dnALaLJGxZ3J4PJ1QxIAUR2eFNH72sWco3tTwrW8ggncyUywDvC7d+AcUiyUvoM6wlUIY
	whJACH9G6e/sD74CXYy3KDLx6JHznsjTph+fGs5FFqAFcx4xv/+1Vc5C9NlwP9RJbKWz6DqTvME
	Da7I/UygzGXS4aXdCWs6H7mVRUyzPQvpH3XXtYL2Pj4TMUbFd2L4GcbmIA2acuhKsWYspkMC6Zh
	FExuhT8xLWK3eSJMEkNw27dSIHp39ToXZhOBURO1/ya5dDp5aC+jcOhMs3jnnPHKY6v/YnZF2DG
	GF
X-Received: by 2002:a05:6102:a51:b0:7db:1584:498d with SMTP id ada2fe7eead31-7db48fc48f9mr4708662137.30.1796924088282;
        Thu, 10 Dec 2026 09:34:48 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4856abd7sm2381529137.10.2026.12.10.09.34.47
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:34:48 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v4 1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
Date: Thu, 10 Dec 2026 12:34:35 -0500
Message-ID: <20261210173437.3632179-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210173437.3632179-1-luiz.dentz@gmail.com>
References: <20261210173437.3632179-1-luiz.dentz@gmail.com>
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

