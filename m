Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455288;
	b=5StximumefwBN+Sf9HUduUWmvzWA4o/gABQwNo//dSlog4aJWzxTGMBnx3LttuJMalSV
	 t99SyPYjgpVnGzY9Og0Omv0KGbWSmVoiMMyrTn9TzT2/33GyENC5wkbzC9ovlu5yVHOMr
	 rQhYvfBpvQeFamXqkGWAn4hYwqMDr8Z6S+Imil6bX/yBVIll6DjtQvRNu77GkcFM6wrdM
	 IoSxAhI7PkbmVI4UM4n6sfaBXzWIyDWNiHS6nCaVe1jquO/MmLceTOWC+mQp1kpoEOsL7
	 1U71xuK/lGmIBPaZcs4pSpxRoH6BG7eF/YlYm0y3nIQ7yGkx5fVzBDfI9dv3SL8+SBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9vgKO3aHNZbLieic4knbkvO+l4Y3RTaCTS3j3wNoeXs=;
	b=B87zzLQacctxKk26BnX5EuBvVq3+/dxt8qPbq2SqkOhuMOqkWj2e1K3ncSemq1kRwzW5
	 qzqQJth7YXrj+ZX/B9zNsKzHE4zpbvlqTxO2Zcsia9vQ9Tv6hjTE8xK/VautveSP3z1Ew
	 7GbXOOVPdd58hGtw8u0bbK3egg+pvlic5EyGaFmzOYx+pyIK080qrQSbwIV1SWtMF8lQj
	 EVEl4/2VGVrhW4X9np9SeCMfpifnzXDthoLBc3rAjiOMn9Loe3fwM5HLWeE6BUK5aagsG
	 OZGnS6dcVGJaPIKeX5f526zH6huHDxte15GV0PdbYPLNKAzRb2JnDmFq0vUiKvNSppw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jVIZUnXn;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E762E606A69E
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 21:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E762E606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jVIZUnXn
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-9a183bb5d2aso300592241.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455287; x=1798060087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9vgKO3aHNZbLieic4knbkvO+l4Y3RTaCTS3j3wNoeXs=;
        b=jVIZUnXnKfUrWFCpGkau4KHFwpu2ddRsFeP/1spLD/Ixg+ObG4g+10HdVwP2ECONhr
         y9LuLJhZlsIeVTcOg3TPwUftU1bXaVos2hBJHunA6uuag47q0XTWkIYvBQEXejTcJcS0
         OZkTNVL7tRb2seM40QyUhWGOVQRvPk1JY+1O2h4JKCuX7YoS0zM9PP48mpX4be8xbzGl
         RBqfn6K4O/qsgWfnYawz5xNYMrHVj0QkoWfPKamLgZ1S9iB3g7DI68DR3iljF0F4G89u
         H1AEq9HicfxAGnY/sCnyfwnfHOXe4bFt5rxrC3oj6L5ZtsTSsvtY4TlSRsyTEKaed9md
         rB2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455287; x=1798060087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9vgKO3aHNZbLieic4knbkvO+l4Y3RTaCTS3j3wNoeXs=;
        b=zrynXtSj4vRiLhFrztbT0kQ6foXC0jzzxOLz0syFW5YmkHMkA5/nRsyrtMeTgQ2sDh
         iuBC1y7b43tGLKTDUP2/2/4jL99ZCVNcMSeoBl3oHZBBfjbT4PXSnATcCriI/hPfDSRG
         z0paIXaxm/wHkIhWSKUGJPE9Pdo5LqpKaVV9BCQf8sQQUC7DbgWkaZOMJrSGCao0SBrQ
         3VkY6NE3qpCtMQSyN5CIecbLtr+1mBJWGsgxwulLR7H/2vXyZtnenQMHhF6Nuwut+zta
         Lga8pOuWz6vS/uFEYXB08Cu0KDvKvcB5rWu0BLtbeiWkCcIsKU1eJsJ9QY6iNjx5Opq/
         uxRQ==
X-Gm-Message-State: AB4q+uGU4AbB9+2v3L2uP+WUsQaW+SLzyUHbgcjWWBUoqCjNxu4Tb+nf
	Af+k4XGqUle+MCUoLA8EZ8aFeL9C8IDqRzKPCdo+nVFuPWxUH6uCV5A9zGa1x7jS
X-Gm-Gg: AZFdTZdBfcBbTSQTR2fhECokSJkbcBSUhsraDqYLlGZxSzfIFRrJMeqZLjUv/s5mFQv
	Q9t7fEvGk/ONE5aVNElCC8vbtoEZ3iuyuHSl3CX08hOYT600F73uzxFuGNlvuOP9iwH2J8r8Ppt
	hk/+40h8bVbfw/E+7HBzHea5AJomm1caXaHP1Prcjr2rn1yUlttTorMG36FtFPQ7IUTgz9sbebm
	GHcV199fcifyVBHwY666KENJ9ZrErMIoqnKKZnz4q2EXI50GH1jvx0yXBMerzsAwnSLCiVtbKi9
	GuEtcqMGWZHuLfxgbujazr0oMMvr9IPTuLO3EBsxrSox7H8FPb75uhJbdodBa27o7e/LktcBBEd
	1LVokQj4YH2f3YaHwEEpxDbIsRkNun083Oal687sEaZGEIWbnjDeruFdDkKBR5cD5y0KuRWgnPb
	+SLTblPacpY1BAWKpVcXWhFLltpEwX39MtoOoTSDHDIadl4Q8XOuL9dCof6tjLbWvizMCE6AnAk
	4sRwVRkIlBFBWm+mWOxFyKR+SjM1O9IK+dCCNjMKAT8EijeYPnqXbhbMrQcsvyDwpZ4v6M39ge+
	IHufU5T6brKVYdaiOVAgbfNo8P48wC/NxD6aA/juvgCiIZI5dEx3q1xak3rgxPUXtioGrEEgDnz
	GUXOaVGbczVhTY7bWXHlHYU9KLGSTbod3ANtD1dr6fmeNqZPJ24tkdOU4nHmy0IZMKf2eBgsnml
	IZ
X-Received: by 2002:a67:e709:0:b0:7ae:c2ca:8e1 with SMTP id ada2fe7eead31-7dbd021b4e8mr2047353137.11.1797455286765;
        Wed, 16 Dec 2026 13:08:06 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a17002fd6asm2119325241.1.2026.12.16.13.08.05
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:08:06 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v2 1/3] Bluetooth: hci_sync: Preserve errors enabling legacy advertising
Date: Wed, 16 Dec 2026 16:07:54 -0500
Message-ID: <20261216210756.369575-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216210756.369575-1-luiz.dentz@gmail.com>
References: <20261216210756.369575-1-luiz.dentz@gmail.com>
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

Storing a negative error in a u8 turns -EHOSTDOWN into 144, so callers
cannot tell when suspend interrupted the advertising update. Keep the
signed return value throughout hci_enable_advertising_sync().

Fixes: cba6b758711c ("Bluetooth: hci_sync: Make use of hci_cmd_sync_queue set 2")
Assisted-by: OpenCode:gpt-6.3-astra
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/hci_sync.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..49d2c1091d7b 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2147,7 +2147,7 @@ int hci_enable_advertising_sync(struct hci_dev *hdev)
 	u16 adv_min_interval, adv_max_interval;
 	bool scannable;
 	u32 flags;
-	u8 status;
+	int status;
 
 	if (ext_adv_capable(hdev))
 		return hci_enable_ext_advertising_sync(hdev,
-- 
2.56.1

