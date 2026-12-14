Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269597;
	b=DNNlmU2pfXRqXEPaJJ1GE6+493aFtsUqu/PzZkazT4rUuYVbBPS+k0B6IS8nSHG6tUGE
	 DWOZx/iw041UcBiCIsFqTza104WPI9L+4QkK+RwyVnrRxly+5n3kx/1WAWtQSOPaedDZy
	 P9odGz5xEW6T4bJF40DNfiqAlSxgGAGKCaFi9AhwEpAWMAldh8pPHDpt3wYe2dB7IltyW
	 3N/omwiTPe0BebXrwYQmsfx00BWvxBfOdmtRAIZ9iEEIPYagket719MOPkQuNZFkvCBnF
	 1NUeOPbOl6bKsgmnanGmzNV5OPL8h8cOAjVx2T7d4DXgDXnts6xn0FVe4vYeLSav4Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+9tG44hZtjqTxWBQpUqvMBfd4/vhHSQlUeoGdCRVh3M=;
	b=n2BjDJmb7UWPsGxyWl0ikLG30kGPrvSoOYm/U8UtbYhLADB62ZM9WEbZxQgcmoV5mvpE
	 exODT8RX4bpZEEkPO/s1sOkE6pz9RgXfxm4uXgUGrVT9INk1CkeENVGFd9mVYDWRxTxSM
	 Wdf45mFWl7yZfms74I4IfcyJqr8FaP0um4J+gPWUWemCWibLPu64SZ7DH9q4aICUfYYDS
	 FAQAmTeaD9sajQECugtFQvi5PRGUhyGHGjQxMcbP/MwLo2ZuroxKJKOp+ni1jpBUpLaL3
	 syKpXT7nPGmo2ANTMm3D+/qoY+zPuBOZTpXTpLyMiklM1mabN+jp3MTTjsoTX/Kvo6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LNCVWES/";
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E142D606A69F
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E142D606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNCVWES/
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso968043241.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269596; x=1797874396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+9tG44hZtjqTxWBQpUqvMBfd4/vhHSQlUeoGdCRVh3M=;
        b=LNCVWES/NruMEnm1Kv9zTIOLJi5kW/S3S/5elfY8/Y+KBOKT7pSLyUaPWCn9z5klQq
         qPS2ZkuXCQCi3/tsVQZrPPT30VedYi/EJirUOEcGZ2xVODwP07I540lekZsvIKSaIvcP
         UB3SJZ84xOo/PbvS/0HYqmUZwKDLDHbvtKuoAVBXpVT8hh8poZx+dciOdnlGCVaVr3iM
         mhH17ekA4A1Fd3vPUmTuE9K09hKJ49AX9kcZvpiPmWbsBm8/JNCqy5Bgq+Skhv73ahKz
         fSrpKxy1Ty48G7Q6I4h7+gBpecR55/IaRyMNypfD6eRJ5hsoXmxDVxCfX+I340wJVE57
         yqOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269596; x=1797874396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+9tG44hZtjqTxWBQpUqvMBfd4/vhHSQlUeoGdCRVh3M=;
        b=uj4eQI81QIQZVCwe/2Hn8p5ekSqco0QSFC+iydCDIRsRGUoAbJjwx36ZC180mWmTZu
         L3jhcNqO9AvJS0EQPbZFCKKi2z7hsQW9QVycJSL2XRe4zjEe/4uSQ4BAu5cWFbvrmBrT
         WO3U6qNHvkjK394LTX3MOJMf1dPST7PDHlv/3rdRvw++jtZIWaeXp3MuRrXREJkT2xhK
         2ZISNt1yItM4cgMgGK79g+UEPUU4mYZwp2c+kFk6PU4IUBQOJxPVkjw/2G4micaoFZ0m
         ZaOyTNsAz+yvQutLayiNc9h46DzygCrhJz8BJItR81ZnfHf06hnBPnGqiWVAymgj/RoV
         zkxg==
X-Gm-Message-State: AB4q+uFr93J7k1sng4tNxUHxul5Zrnkk5eRF2ImZe/NMcNVWVCNEzW1D
	upCabr6uHsGskZ8ipBY0RAZpCNdJcYuPeyqVyc6Ylk5BuN0Gw1lJdYB9tc6laEeD
X-Gm-Gg: AZFdTZdDtzyu6u+Z/gpBjs0lRe3hZGpFZYw9GVuVKy8+R9C/RA01Un305MgeoXyCC68
	D2VJUZP1FEXi8Z2wi0II34zgJ6WinyAL1SN5Ro/a6S8GV6ICOToIwimWqvr/+/j6scnhIwEnmq8
	Z3htolRi0FuX3rkAXVnMgmBurnB2QxDgLDG15ztrou9zi2PODucVTWikJQ9fIPgBeGwao39Rpbe
	4WgucuSeqjwfq6ztJbaQaV1WKAcPHAgCZcsemQYm+vk76q+Nf6BuVVvoE0H/pKTsPljdp6cpOzB
	0D82yL18VkN9HWSUaZHpFzkHaDfq/jTSyvpJbFfwhT3cNG2YKhXnLCFpYzQquG1L3KD5V2EGn3e
	vrcw95owecVbBEZToHJADq3BadbzL3vUtpQDP4iXhMxpuBEICVdDap1ItLqRZXOVKspJ0+Epv05
	GGwPnlYELiA70ddnaGyD+6alyxpY1wHvSAXn09q42cTUGxKHRXLaHYiWICKSFwemeMvcSj/sN0n
	P+QRAencM1X76BRb52XXLqLl2uHhHf0fccdASmpibiEDnyIiKy/93UFqLhJ5LzKoIQWMleSGnBz
	wd7jVc0qzs5rU+tBGKJ6mEote326GvaeHsTcGU6EGBgabssHZZyFbjVbcaDrX+2QeNPgluA8YbT
	7StNPDd+rrcFk/av7kP1hbJQ58ebwu1iuUcTxdnVuOsefBxvXOTazX9A=
X-Received: by 2002:a05:6102:512c:b0:7db:bbe5:8ed0 with SMTP id ada2fe7eead31-7dbbbe592bemr13832137.6.1797269595715;
        Mon, 14 Dec 2026 09:33:15 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.15
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:15 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 13/39] emulator: Synchronize to PA once the receiver scans
Date: Mon, 14 Dec 2026 12:32:28 -0500
Message-ID: <20261214173255.1070867-14-luiz.dentz@gmail.com>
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

