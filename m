Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154803;
	b=sjO9o6z4C+TfV0wTr3aIKdaT23iR9AXipUBEmkJmwlRqbAb3TC/jGLYXBjVmjLALNQD8
	 X4o65XoMGgGDeRthOadYYNSoZLpBgKPbF3pkXk2/iU9wAmkTnTpsdAOfsvN3BIHt1o8Ru
	 NJbL6/LmLKQyU2CdrGoXMQlqVk7x7rDoCOw0zIQhtug7wBwGdOXbnuZ0QPhBxKO67nvdp
	 3Dr4yQ6XauHz9wHCC8agmj/g/U3BvqS4bRGhaxCB10BdGOO2ukT3JzT3UlsQW5KMQNVYJ
	 pFzp6l2VbsohGlKBMq7ZX3cL8gLZkDsYKT9EYtnnyNU78hx/yDZlVhnikNQpR+Ft/Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0mAJQG8ulHT90AuRb4hTHoYK+0v5iUp9TI0hCYb+ozQ=;
	b=RRWj+kof20ELDMHOB5Ag80JusCF13q5Nt1D+3Yqq2oi+GfJbkjZwOJapWkbDlBLZtS2Q
	 BVnstPsgbGNvMNbhU1s7aAkqETy6RDz5KGNqDEwIfTzOjsDPWHX/L4JnrXhrDSoaM5UQX
	 SekNcDHuqXSjA8GwWKyrZ3xGbmrLlQ8h06c8OkxUluDZW7SPqU+NXqPK367qAPGfljE4w
	 UvDvHIll1tX7MwSR+jjbjDHf3HAfF3lCMYKpmRIY1WoTHiK/gn0zjseZvkYEUKOxELZhU
	 nTl5fJdSw5QLKZjYCjoR8djukFHl1AOdGbBdSnwBdiAORfVGlGq3C9EPsgF/zPJd1ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=09oj0p8c;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B733D606A325
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B733D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=09oj0p8c
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so155129195e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154801; x=1796759601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0mAJQG8ulHT90AuRb4hTHoYK+0v5iUp9TI0hCYb+ozQ=;
        b=09oj0p8caj1xKFesJ+HPYol8ohEQ0PjJROX55+Qm53wnzLHLxHdo39g8PhejAB2dhj
         uY0Ib6jSY+o4q2F21jKozCEkH/0L/tPOWv5+h8Lsir66GFFG9zzDWRFA+A716I4iwdO2
         hczfwwba/6HEnhLa8xIvbF8wgEZjhzHbL5gbE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154801; x=1796759601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0mAJQG8ulHT90AuRb4hTHoYK+0v5iUp9TI0hCYb+ozQ=;
        b=skhrBhnWwKGIwlaA/d5VCwkUM5dY1+dKD9OZcFcaj/l5QXINJF4x2nwbtthU3TLqGb
         nQ9cfZBZDY5uHKtAhKQqsdZc8+mQH6jnB6cSlt96WutlxEvi19JT0fJKFpeEYGTJYPFm
         dDCr/eHrFrdIXJlPJwR6bIxEbCwUfH8BZ1mEm9pvzHvxR8UtpkBVJjjrNSaSAIdXll5O
         KcrW7IBRS4ewsiBjFEz9s29r6DBLBTRp5KSZc6Pud10rPmY91w/2NVNw+B88hxYyu8gn
         Vv7hwkQ+hfRSMQWRO3DlG96J+7jufPLrPvGpzViIC2rmQnIu8GsvxHZ/wjweDMvyoMUC
         rHHw==
X-Gm-Message-State: APuU4Z/zItv/Az2oDPkhRh+o3jeE+f8JYp94y3qIoeL0CzsbQkc6CIEL
	MJXdNHwDADnJNC+EQVZI2uk4ToU+dDKlZt3Gu4k77QfuWT9HS40WZGUw8+HsYRAjjsB9CjUBGSi
	MF/Cj
X-Gm-Gg: AZFdTZeJ0Q/Km4Kwf+dist3oS0cnqkkma0Qmmfq6kc8vYyYie4EY8N7x/3iClCuCppk
	YK3TvdnVJ4xb6v2Mr52isg2Sci5kGTK/GCuIpc1ddDCm+fQaAe834QYP5jTOQaiD//zHuGPts/V
	2O3Y2IMZ7yUw5YUBifCO+sm7PO4HszaMDw1ag5uU36k9d2dI96ajPBNfx0U3Kc9C4eEOCthY1rO
	9803sIVl7CWuDXj00XxxqOBGyRa+yRuMkuE3RdTsu974/8SuWmR6NPf8nDU0MGIBUE8pL9QZFNz
	TjCwLnIRyBFNX4X2KfnguMI0VNm9Rg98ZcDdCM3zhgxEattXX5zr8M6VOF5rIkfkMUp2waaVPnt
	Tfespql2rLHToxW8Idy2XqSQUqMcntt7/sKS2Lsx04UMwuPKdhDwiGrqj2Mja2r7XB3R3erKAOD
	E1raCp0oSjdw77fZ+HvdV1xH3gDc5kEUKOGGUSb1xELI8KM1IjcpFbLq4g6cnOJjxL/glEuEw/9
	TlLFl14kBcyenWI63ZFxqmX99hkteX6fSjWqbn0nLw+PqHDbHLdNabEOJ66g46f9qlPg4oEurIU
	GRxW8t2FAFhpTQmKsuqwH9qo8b/JfEw71NZZndMsih6jUNYHlnlSwWjxjNWNoAk2GA==
X-Received: by 2002:a05:600c:3223:b0:4bb:60b3:7ea9 with SMTP id 5b1f17b1804b1-4bb8609c755mr548154765e9.0.1796154801246;
        Tue, 01 Dec 2026 11:53:21 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm71343451f8f.49.2026.12.01.11.53.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:53:20 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 5/9] gatt-client: Don't connect EATT on an ATT bearer over BR/EDR
Date: Tue,  1 Dec 2026 20:53:09 +0100
Message-ID: <20261201195313.3564498-6-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
References: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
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

With Channels set above 1, btd_gatt_client_eatt_connect() connects the
EATT channels to the device's LE address also when ATT runs over BR/EDR:

  EATT bt_io_connect(<addr>): connect to <addr>: Invalid argument (22)

Only connect EATT channels next to an ATT bearer over LE.

Fixes: 45219190617b ("gatt: Enable EATT bearer support")
Assisted-by: Claude:claude-opus-5-5
---
 src/gatt-client.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/src/gatt-client.c b/src/gatt-client.c
index 2d58ee2e5..449f85fc4 100644
--- a/src/gatt-client.c
+++ b/src/gatt-client.c
@@ -2361,6 +2361,10 @@ void btd_gatt_client_eatt_connect(struct btd_gatt_client *client)
 	if (bt_att_get_channels(att) == btd_opts.gatt_channels)
 		return;
 
+	/* EATT channels are connected over LE only */
+	if (bt_att_get_link_type(att) == BT_ATT_BREDR)
+		return;
+
 	ba2str(device_get_address(dev), addr);
 
 	for (i = bt_att_get_channels(att); i < btd_opts.gatt_channels; i++) {
-- 
2.43.0

