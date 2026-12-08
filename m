Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735679;
	b=scPUw0Huh0md69BADasco4Y9+Y//l7bdUWcmfIJ/DT14VA77s/M0xoLwDZFJiT7oJGJJ
	 GYeKCSorWhUhIfqjxCQBXZBp/IECn2SzZgNK8yb2cWz9RwYQylz3h3gM8tTypA6T8rINX
	 jKPiJgviMb0Uoxeblb6kKhgIeURi6ESgZOC5VV90ymfoJ39a8NZjtgJzeS5E/dT1U1UXb
	 ejFaBHRuM0axJQjLzmha/v5YixbgRtAlvzdaSUiW4byua+o7FURh+/TV648KxTrTjJzrK
	 g95EUReFKlkfGdQkyDGXRSw+YjFcCcTPTD0hX9F3xg6A/AJY75/aBsSdePKhRx/Cf4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
	b=TnThrLlMf41h+an7UTc8lJc290PvGOB4Ithy3qid8tmUXRF6mEc7ldNHYaTvlHs3p7kC
	 ciRz9pS1z9AFnKCtEGkMth8vxVXfvBT2muv6sTffYfV1/BgzWLwAX5KE1+XfY/JbKUAiW
	 PGPTN090saAN29AkAt9IW3jUVJcaxYa/IP4I9xbuK37c6YUjCR1jMYe2lrI1KpG5nKH3o
	 BCjhha572ki4zfMsyIPOWV83iPItVP0oabskjGaOVE8J7lurdHmaR3MaPqjq4451L4jfC
	 jjOww/pnx/+f3gthjPUniGbgZfVx4GmmRFEN+aiiaebOBhZ48EResSvdreVjlIxL4sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0uvAF16;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D9A606A338
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D9A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0uvAF16
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso11471845e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735677; x=1797340477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
        b=O0uvAF16OMV4tGARBNfFeMIx4u7X++7yPJxVUubzyXltPi3xeu+txgfk541q+ipgEc
         Hepm58vCSunzKZoZQDf/1t0V1s5xASfE/FG395Anhu9YRiEO8q8+Fp/d4TpaN/BvI1g2
         MAR6KcMnzcuOJTSbFiI4a5wIA3fVZUMq9ReBF5ZNhuCZ86ETRxGH6oNNvDNnW7NtyGtq
         s+joKdpksjGUmEzdSDLiz3cspZ+ZFYbjmGEwpmopY+Tz07EiggrFPcAAEOrcpz0ALmHc
         baXV2O4rOsuOZM23rxA3ewi4nGxjebwuFo1fUUbErDybt+ZlRHo/RyxxYZvowH0gGUb/
         XjZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735677; x=1797340477;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
        b=kdcjMOxA4JVlgTXRO8qqZEYwARE6MVID6MS70E4E+BHL+L2wuufZeQk0xUOCOgp6Uh
         xcHIQ8BaIc5xuuP5hGMw5jjYXI6bvlLqbLdXrhHdZDs54cpKbMGQ2/upGEYXWC4eREYu
         a5CQ+SjYs0iHwNHmPWNRwkWrFKhLxK9UYG7syQitOrXt0WGZNwCRKhyju142AIrwTxTC
         b8fvZKDnXjwVVwNAMrrA4W7PRVqMGgmiMqFvnYDfXrjtVPP7R1rRyFsXEtJRrp8dhkKJ
         A4U4bDQ6jbvkcGhHxeWEXJlXaMXz5ldIHjYY84pD+j/I70XSTnTu2VPYp8qhjwmQjr+s
         3wjQ==
X-Gm-Message-State: APuU4Z+vlLAYtFYWt3RBZC6eckSjkuB7y+Ho5qCd1ckA5EMzGIxkVCOx
	OTlnGKVz7FoYbuxGjDkW2w/CmgIlomXAanwkL49f2DxvBf/Oa/oIVDnLi0326nFH
X-Gm-Gg: AZFdTZcKAOE9b7AmnIKQzQZhJ901eMsbaxcz1mTvAMgq5pEb7kYGihZgE4j0k7DQhFX
	PjsDSxtcBVv88TJBu/yW7HBIKO7PWTDlLeS09AMmgvoi8Bv+WgWkYoGvTKi5XiuE5AJBYYBlgm2
	6funkWOFPIWAuWi1t6D3KBcDHAOGmTvf7W8p+HMNj508Z8P3MD5XVEHdxxj9ujUCrmQgcJMqJkK
	5qqX8tc8b32Y/H4ieFbkjZdci0KKMqpkzVbetq+ck7daFdKlvearYFOZrh/k7OxgApuwydBtLsi
	mb0hLoB19zhaHQRbBPpP/ExE738jOFPYoAJnguDrDnU+EwHFKLPUr0Ve1QJmEAs6s/SUm+jFhDW
	BKrySBKu4VaxMa0KZfBY3mAn2eoS5ns/TGCsbGTKz9+au9z8153rMcMa43yYMXZIZtwtM50CbRp
	Bj+N/h0Lu9CfZeTc/SwbOrmp0sFwk5qGHBTK+/Ox+lsnXUbMNA3m6crhMAm87j8CLiq0sUN5Dbt
	MBoceA0xxc5Un3y7YVKbS7BRyQQsvylh5Dd4+ycE3xMnzW4kxSOuYZyyQfnxj7Uko5IG7lc23Hy
	2yrxCmuU6o9Y8DqAAXZenyX7JZrVGhSSK+TjbH+VK2D0s1yJgA==
X-Received: by 2002:a7b:ca42:0:b0:4bb:7ad9:2f22 with SMTP id 5b1f17b1804b1-4bbf101df2dmr135544725e9.0.1796735677475;
        Tue, 08 Dec 2026 05:14:37 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm89663575e9.2.2026.12.08.05.14.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:14:37 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v5 05/13] client/mgmt: Refuse negative values in byte arrays
Date: Tue,  8 Dec 2026 14:14:13 +0100
Message-ID: <20261208131421.363040-6-rolandschober1968@gmail.com>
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

str2bytearray() checks the upper limit of an octet only, so a negative
value is stored as its low eight bits: hci-cmd sends 0xff for -1 and
0x00 for -256, without an error.

Refuse values below 0 like those above 255.

Fixes: 95e89cd2e4f8 ("client/mgmt: Add hci-cmd command")
Assisted-by: Claude:claude-fable-5-2
---
 client/mgmt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/client/mgmt.c b/client/mgmt.c
index bdf1bbfec..fa5abec9e 100644
--- a/client/mgmt.c
+++ b/client/mgmt.c
@@ -2413,7 +2413,8 @@ static uint8_t *str2bytearray(char *arg, uint8_t *val, long *val_len)
 		}
 
 		v = strtol(entry, &endptr, 0);
-		if (!endptr || *endptr != '\0' || v > UINT8_MAX) {
+		if (!endptr || *endptr != '\0' || v < 0 ||
+							v > UINT8_MAX) {
 			bt_shell_printf("Invalid value at index %ld\n", i);
 			return NULL;
 		}
-- 
2.47.3

