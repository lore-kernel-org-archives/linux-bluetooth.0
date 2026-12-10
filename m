Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937129;
	b=19IeinusPdZ6rnlayDuFGEITbKyW4phakQb6myWR9dvUPUv9GAmj3O4eZ10zUHvnwaPa
	 IrbjOz5nAjauGffQiSlMrw6lUSo3aY2FVY2wBi+X118y8VBo5MS1aF+28wlpwTaC09cCL
	 ESaOFWOmyJheZ2WieiPNi9M6aDa8Ua/aEel4pESu22e38PfaxHK3Cn48Vwt5X8OqP4xvX
	 If62+rCxOY74OtG2PdiiMMZ39Woq0AllCbHBw7iIpRccUWjXbNFtgTMi6CkqmMKqq49Br
	 lorNP2/ZM2wkYeD1ZCmj+7HFTLJO35QuAJdsssRPLnDWZp4n/X+u6VFFalVJnLOuOQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+9tG44hZtjqTxWBQpUqvMBfd4/vhHSQlUeoGdCRVh3M=;
	b=PDgYOw5XnGA8fYzQRKftg491MZ4GtSDzMMMmQfjdCwhiTBed7lYYZmsXL5xTsvOoxtJe
	 QXvqF6JTxY0ItbfwD6R60o63FEGIfzdu5eMqV7cil6gsveGJI6mz42FPddxw+upT7Y0Iq
	 7gxHNc/ye8ThOf920+yuAl/igfXzfHvnBmis+DjShGSZXhpm/e2JWxT3b15jw+82CHgJO
	 FCvqEn4PDYx1zLDwC5z6+RWbfHin7qSDpZ7XhITkcilDJyWgHCi8MetjRccWuNnfK1k86
	 s+KaUGoLBw/0X68YPqngd70BPsAzfqUgZfK7ZGRgR2fTAxBC6qH7cBIOnqe9A7GeHfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o86g1Zsr;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8365E606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8365E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o86g1Zsr
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f031bfe1c6so126865e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937128; x=1797541928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+9tG44hZtjqTxWBQpUqvMBfd4/vhHSQlUeoGdCRVh3M=;
        b=o86g1ZsrE8fd9JeENGnqhYlgfTzM+S5oOCbSjVJ8i4iV19bqMTHUisevH9gMOJ3TWM
         OeYFUYi6du2XoqQ/ZotI01uQuPdUtlOFw7I8wz5MDx4kK2JeQwbfYCPP+bMbgYUFlHqZ
         ookZQBfrVJS6FayZOyinnGZfSi5KRLk/GXOL2oZS9OKPJLvNE9ZDG9eNM73w/OjwuoXw
         Prx4mjIgpOoOrGK9YJswHi2rXtxCPc4q/Jv1jxfVtikRt3cHBE3Wy9oFzexLIE32xLDq
         xJcbEpZYdc0No/s7e9kWrODKI88OVxDAYC7pPwNnVSv7giXDipY0KywKdP8389/iywpS
         dRIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937128; x=1797541928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+9tG44hZtjqTxWBQpUqvMBfd4/vhHSQlUeoGdCRVh3M=;
        b=mZ6DS/idpvadobzX53UAnnHpep1eLsYvOLsPvC7dvqGewjtlzqIEn6HzvxQc1mOI5v
         Io1xiMQIR2mxS4H9JOwJCMxdLGvW/av9OIsDXK3DkQvGZvYrwTEAO/3aHT0WqnZt5NmX
         cJYEVrMRs62XjX0oL3ps+3ihSqscAPEw67HBm5XqpvlCSWK1nMW5Ncefqv2lDx/WZjDU
         YY9s+eY2ovgKuIu04s+ITNdqBuJAFzeYoqh1kqCTV781EtTHeUXeiE80s9GsP1JzXr+r
         DVt1jqxBbeuCWKSpvOzhM2N/pN/N4JzoMbTI4wB0AqRPgI2m4gLcvoj2Zvxn+/HkS0yV
         4Beg==
X-Gm-Message-State: AB4q+uFDXcpObPy/EYRMjJZBeiNCYhYUR0FKy7mU4+fbxoQZb9zKiJh/
	eKIkcntHKtC3kv2zBfbh60O6HiHcO1kieKfo9x4WI3Mlsg8E0jPEGAZ2oehBGVvv
X-Gm-Gg: AZFdTZfdhHsa1snu9gDTsrwXuiYbVKyJJBHv2kjLKEAiVi73WiJ0QQqfEcesHgLJnpY
	+ylmkPn8z9oN67IF0J/3BKXhmucpEqVIwSbisTlQGG7NQzTCC1YbgEtNjTJgcrcC5rqOq1k478T
	yW3wPTXXUkHJjj78aZ1XW/tAs/PFBUxuxemL6CJzfg6dblIdOgLe0oAHBAh99nn7B85aBS0CLFe
	9Rm1At8gT/UP23u3Iv6Es4x+cJdFUbyWnrdbrxNO1khY2e55RCAbB7H3bSfkjOfrAQXlhk2WpPu
	Y7+HuS/ksLZQDhg49XRiDHYgyDslD5dAHx619E6841987YMQXZM2IT5usshKBxdbSYgVLs/j9EM
	u7JcZn1WBK36ioXaBrcN2GtSKqB0Okp64KF0onjvIgjFmqOWF8W8ybuiZyfPCJQSO9mPJUI3Feg
	qTZUJm7a0NSLPSo9sKJy4Z1nR+tH9+EqVd6j16N1SuYBuL9cdmkXOJmLDglGIoXcxz1IZ94gSCS
	L0Z3gqzPNCTNo/84qg2FcPt5QnPnyjCLkwXORQdnS7afPeacuD0e6ifzZDLZiR5UhZXw3VLNO1g
	Q+NHqWMtGy7k8Mm8nemO3BHi9FtpRG0Ijlo77BdhKAX6P3WTjmiPNfA0Qswccm+nn8sn/RVCbml
	aYrdpBGSgfLUB0z+MQfM5ZgYykt2iZaEh6GexSwtNt2Wm8V143K/VboaxOIrvL0gpNG5HrzwxQ3
	C+
X-Received: by 2002:a05:6122:6081:b0:5f0:31b5:2d9e with SMTP id 71dfb90a1353d-5f06760085bmr737310e0c.12.1796937128508;
        Thu, 10 Dec 2026 13:12:08 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.07
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:08 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 13/39] emulator: Synchronize to PA once the receiver scans
Date: Thu, 10 Dec 2026 16:11:21 -0500
Message-ID: <20261210211148.3821870-14-luiz.dentz@gmail.com>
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

When a broadcaster enabled its periodic advertising while a receiver had
a PA sync pending, the sync was only established if the broadcaster was
scanning, rather than the receiver, so the receiver only synchronized
once it scanned again later, by which time the kernel could have given
up on the pending sync.

Fixes: 306bc0ca7620 ("btdev: Send BT_HCI_EVT_LE_PER_SYNC_ESTABLISHED if remote start pa")
Assisted-by: OpenCode:claude-opus-5.5
---
 emulator/btdev.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index 58c4eb722fa2..ad9f68e21daa 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -6283,7 +6283,8 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
 		if (!remote || remote == dev)
 			continue;
 
-		if (dev->le_scan_enable &&
+		/* The receiver has to be scanning to synchronize */
+		if (dev->le_pa_enable && remote->le_scan_enable &&
 			queue_find(remote->le_per_adv, match_sync_handle,
 			UINT_TO_PTR(INV_HANDLE)))
 			le_pa_sync_estabilished(remote, dev,
-- 
2.56.1

