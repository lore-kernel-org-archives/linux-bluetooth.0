Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921428;
	b=inXj/EVdK/NF37S/Pg0W0KpAvCDKqrze7BWZ+b5PsoJSiDXXKjLDrgQ16FgYtqkAMqZG
	 3rvKjlii84rsbqA2ZQ9Qjm3GI+R1GtXQFP1HBqgv8TebOb13oec5M6O31YuhnPGM6auUC
	 iX7MLeZcAwmHZQ2CBQNmFLXjfmr9Fbc/2jRIVaVJq4fYWplJj53+sIfGkdVoYflRgDcOk
	 dVDjYIpu1aACK6ZNvYlEjKYO3BVHBq7NBH2EIHL4BCHT2/q5sAV2efZve2wpl+BT/MzYx
	 QdKQVvYlmCMQXmlZKZAhDDwDgkfAIgYF+wOQH1l3+hcXEw0j041jdB9wslekzk1BhdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+9tG44hZtjqTxWBQpUqvMBfd4/vhHSQlUeoGdCRVh3M=;
	b=JGr6tdSeq4LxqKybNa9K4KZsPvcTFgGCnlEZLjA4xlcoaxWNdYD/q0f2SplPFOWS9AWi
	 dSN40LfLt1MHN9uVv7FR76jPt7TjLt2kmPqM/VXETo9Dr4tHfnjTCuUT31xRjaG9ovL4R
	 6DYuKzEGJ3dNbvEk39LP71LdxJmQAS7/YoMtyEQoeEjS4NrF2m+cVQFw7NuD11Mtswa+b
	 UWdrCva/+0gOfNdEjS45NcZkc2VI4JHXaqsWE1zPw2Z30zVommq3AgYMy9l/yy3LKgUfA
	 cv2RzGJ+EDJ9QdWO3vsNpvV16q4y84r9hrCI7mUqO8ZU7Cp6a8YmBNOEMNp/SYez8cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0jKoIT5;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964D2606A331
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 964D2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0jKoIT5
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7db2037c561so51838137.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921427; x=1797526227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+9tG44hZtjqTxWBQpUqvMBfd4/vhHSQlUeoGdCRVh3M=;
        b=y0jKoIT5zf7RziL+YXMEdOVzuiabKHQCkGf8etP6F1b1IlPG2b+Bi4ql8eaM2pEJzW
         rWnNWYgWXUXoRV6T5cx01M6DZrMPBG9r/BfK5iVdxMpDzJ4anhkWNl0J4xGTZe30aD/N
         90qQF/YOVP+HRPNwaxSo+A5ri1MTXW8G2sqSkKs/2NLde97sfEYPzyo4HmtMtYgTeaWp
         YWDpWiFp00NW74YJezU3BZOFEHwTjc/VyjcuroEb/N2FuR4ciUOCDo4ddxdSm8ngnLdI
         GqbOJKw/xqWcmXRJ3utLEhVUy9fT8YTiSDACZEKU+4DSJEcSW825fjXm4tuxHtHkViui
         ZFWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921427; x=1797526227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+9tG44hZtjqTxWBQpUqvMBfd4/vhHSQlUeoGdCRVh3M=;
        b=1LMmH9dOmOxczLFvDdhpVxYYFvZOyc3rtKLP5UzzUtF/4frwt7SE8/FOan12CcCiad
         mVP73FUhgsPIUciQlQZ2LDysK1Ks01AbNAsv3/+Sd+Q+N2JVzf815ASUgYDXKkC7IZ2q
         af7JcQ9OBX1/J9OwKb8MffPb40BGletduYE34t5e43m/4vN7dCaGPCAf9tAOc/HyR2+s
         lmzFiWzqaUtHPjxsTZEXzVavQ7IfVFO5YvOvY9qSQrjXjdxwvwf6aaxUENKufAEcHGp+
         rSt3wXC/jKLRfRqrZIcAK6BD1iQBBChZJ3Ybmjyyvik23GTFlUfhLLdzF+vDJTJNaq8O
         86uA==
X-Gm-Message-State: AB4q+uFc2nm+a/6+Roz6SD+KVA3zsrnpurl6vGHx8iWsXBmMzlR2z7Iz
	JOTmMDTZvv3K25aTkP/NThIdD7NVSkOa/5h7t2WjGeZo9B96v4wHlLiKMPTvvCzq
X-Gm-Gg: AZFdTZdCk022fPpdCR94O9q7K7+KSBZlDHHJufXLJfczupHKF0LreUfjEzHdnUDntWz
	RGmAapY84OjKETIZtW8cnLsTUDeS4zIUzzCce1p72YGzSLEBrtTGiW0fXl1fsADl7EwAYcriIpZ
	elhug25Cr4PT9c+U78ljJHqt+gBQYObGpaoncYo7U8frEGVZ9tx9v7W3wjmyiucTUPwe1Q+XVer
	p5Sjwmh0W4JvIPupWOO2MDYpLtWNU55Q5LtPPp6i0F+aPWqTZ437U8ODAMbwMvtlgCkWYwSCO8U
	cDKX5HPE6Giuk8jfv11vSwdARlIYiq0lEsirI2/L2pwySsYPcxVCgm1i4nl8W07j0fFkCjltGIT
	ITmX1/9c7BOdOn/AxVfKnFazaR89ZO8tE0ss86qbj9mroc02xZTOm5syWQHiHVUxDKx52RRmi8k
	NWs64c5+BvfW5g/11913WbSBMl7heDeJNyMBTMQaxUwiXwsbM3tOxtSWUfDP1sdnZJ/Gmwa3Sga
	rPrbpgEK53aUonHhiwPbjGsundHuPyW6+7A3c4/oG86FlTGWBzhVOLnmODIt9+68KszGAUOVupN
	Sd1k9ZYHmYXG7eEMuEW8KJz/lUgM7YwCS2JRFXoCnsynk7k8yJR8Vgec1anWrSDBWWlBdbJAnFH
	Z42r8zoM1Cd0wMtsF9XceVTe/dWtb/mwN1fckwSOi/fL5c7jGSt7WBwg=
X-Received: by 2002:a05:6102:6d0:b0:7bc:1de3:39b0 with SMTP id ada2fe7eead31-7db4901a781mr4404986137.32.1796921426570;
        Thu, 10 Dec 2026 08:50:26 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.25
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:26 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 13/39] emulator: Synchronize to PA once the receiver scans
Date: Thu, 10 Dec 2026 11:49:37 -0500
Message-ID: <20261210165003.3579200-14-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

