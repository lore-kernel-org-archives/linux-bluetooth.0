Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735682;
	b=QY4JG2hkjKPhgTWv0IVvAKjcoSVpK5rKGDnWyzUwiErBOn+hhYSSa4y+U7Vr/NVS+yPm
	 AgID5/4ywGtUfcL0M2eyuuK8/qw5o/OXf6K493bsYFTFk+4VjDyieZiohN4bPqUTWoWKz
	 +hXCLDTYiijOmtK/WTT3cJ5QMEIUkLgMrNRTPnpDDXnauzxghkz//3fbcpbbCJatrpVHu
	 5VxiK56V6lto4VoGH+m/TXDQXuRl4mR4kYStcTu1KEj1yZ6yq88yCoS/KXMK2NvT2SqAc
	 21wwev0t1hO1Cfbb4G9xc1rML4FjDeocYqthBLhGXg9rxLf+XZrDBZysHPxL1msXJjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
	b=fA8GIAFK7eydWysohHKX6fTpopiDR4QU2p/3rE5yRaABAmgEADRJcU7UyfzhjPygviCZ
	 pktATdkvjfdvuNcaPG7B886S+AoMA0wv1Rqnd1OXSqPDU3pLPNf00QZZz5MhTolJssCND
	 uCk7HQJQI+RsS7g6kbjQIYW4Tg3mH0qWgSvuuBMJtWoRCWysz8WbyMz25ntsVA0CqLLGF
	 lHudCp6XhCC0N+YrToNHQoQuo3UBeXZ52HdwGarE++T7yXsymojxxMedSDTJRbs9Ze/5Q
	 XeK5lMOogPKj5DCkENVeLvoDLx5bK99CqIRu4ieXxkgjYMXW28XK2LfMtHge4Dq4Ayw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUjp4g12;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A484B606A33F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A484B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUjp4g12
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso3542215e9.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735680; x=1797340480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
        b=DUjp4g12gzQtOekqzyAMbnB32goXpAgxwzjbD0RUdhdQfF+OGWk6NtcxRn4RCylb22
         w8dbKKNKvHSHktNuSB8Hz9u4HKma6wFDsi0A5VrqaiiVynI2DsZ2zATiCTyVztkjlG8H
         /pXF1qANEn3xQKWckJpuUC42/KJL4hVKXjBjJLsMvXGthDRe/xk5UaRJUqmozaw9wIIj
         K/WRqrDuGAZFyd2FDSnkb2t/oTsvcc3ChbjeBYgtJO2Cr3eCbboLNbKq3Xus+W8sSx9O
         4/GY0GBKYuk2shyz3T9CzMEmBBH1n7kWoRq5igv+gyqy0Ab5Qm7vlyY+679QU7JpMC0L
         Mdtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735680; x=1797340480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
        b=miltrQYCGBDraUNxwvwNXEtD2PBwjO1lmQadCcmeLT7reeYWzJG77N5KLObNbZHDbn
         9W9iBqCw2vIQBICbW6tD1VEk0OusKIR1t/kYkaqVEiNC7kwSGzaeIzc50nyj5K0i3TGs
         Ukgc8mLXg2px45IBhADCZDX85Q7Fy0OPn1OIWhnY2XG3I5FFflFcVQrPa97U1Jj1lLDr
         5/AUHGvWnH7DVNhosXTqYosOwEM35pGTxJfB44O4xoVBjUP7y3w/F/WTolZTZwEG9fte
         pc0JQEfwV0kDdJrzwh0U389H3DjQSVaJmdNA8nzVpQeRToR7CxcqH2AGsBgh3RDa4Z4B
         H5/Q==
X-Gm-Message-State: APuU4Z94Wy1DDOmDRB5SGrACD7Z/glGtYlCSGh8iWTpkQzGopDN7iGTb
	+C1zcjzifRGmosyj1r/+8RGBFV72ASMhN3fuqhLAUFswL/oNnnph+NHH6bFTuY9L
X-Gm-Gg: AZFdTZdaDeeDgtcyEs7GcgLopDjbPD4zK9cbA8cWB72vXyZNvFuTyMEsxzRPLx4F/Di
	cxgU18Yb70e+9TfYIL4dRhjwUlfs32TM5GgvgK0zmgqfDl1ox83bDijbYWjpyZcIwAuvroD4o2n
	jGjnon/gOokV0DjuU8nWmEkF0/ye2NwT8cxxXOWda2UvP9EtVrF4WUx1rStsNw6BaNx/g/kmMFd
	zcauHVJ8bgzi0fmw1QhhZlfr0X1sGHNVKPO1pSfNim4upVQKwJ6P4veQsPF6d6dDpQGwTssRDe+
	I2cD3hzNGIsTVV666jNHo0UsI8NsAi+gpTOUVx8/LQZzdcyVwcto8O41ZwXjaBXKG1fpuvyrXXe
	K6OhWjkJ/JJMwykCAF3pPeyllN3p4lLYTXqy+aGo5ukITXO9W2rianT3IbIOhTOVyrac84wDM8z
	GB+QNvZ6V40wibpZyF78aVKQvDyyfMCHRJPDUb2JQv6NUIFaHzDYIDuHqpwM9QZ18uy9VPsLkXY
	l+COZUwJLpCSmzcbDbe2+QqUXPlpU514zOHWAe5hatx4EzP7A8TQr9hWIq6dpRIomKmSMbYfaxk
	OXixjBCCnzSDvs81aauTiUw1H7xlF//K10EiyWZDIpLa/VQZqA==
X-Received: by 2002:a7b:c7c7:0:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bbf10ade1cmr157607385e9.2.1796735679964;
        Tue, 08 Dec 2026 05:14:39 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm89663575e9.2.2026.12.08.05.14.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:14:39 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v5 09/13] emulator/btdev: Keep the advertising set after a timeout
Date: Tue,  8 Dec 2026 14:14:17 +0100
Message-ID: <20261208131421.363040-10-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208131421.363040-1-rolandschober1968@gmail.com>
References: <20261208131421.363040-1-rolandschober1968@gmail.com>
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

When the duration of LE Set Extended Advertising Enable ends, the
emulator sends LE Advertising Set Terminated and frees the advertising
set. A controller only stops advertising: the set stays until the host
removes it, and periodic advertising on the set goes on.

Disable the set instead, as commit 558c44cda02c ("btdev: Fix removing
advertising set if it was terminated") did for a set which is
terminated by a connection.

Assisted-by: Claude:claude-fable-5-2
---
 emulator/btdev.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index 3987972ac..fc5cfb1ba 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -5833,7 +5833,8 @@ static bool ext_adv_timeout(void *user_data)
 	adv->timeout_id = 0;
 	adv_set_terminate(adv->dev, BT_HCI_ERR_ADV_TIMEOUT, adv->handle,
 								0x0000, 0x00);
-	le_ext_adv_free(adv);
+	/* Only the advertising ends, the set stays */
+	ext_adv_disable(adv, NULL);
 
 	return false;
 }
-- 
2.47.3

