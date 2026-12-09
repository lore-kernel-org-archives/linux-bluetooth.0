Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821011;
	b=PEYDfDNusl9DhmwjsNwlM3zLqS+YsScLwLvPisIAEPgCtk7zGk+S6Fh6AucuE5W/pCJP
	 /2lxsJEVFm/499y0uusbBJtUkgFaNIvq0rwG2OdSnohFz+vqrPmVWsikt03CNmDCsh44g
	 0ZdJnAdGjyOAujit9CjVzkkvCxDUP0Oi9r9p2sPNT7+8aRiVjxDW02juvtniY5Xgp2Z9m
	 Tclztj97BwvwMNV+aWN6geiRYeQtQ4Io1CoIWf4SqUMlVivPpfXNM2tKakoUEU+mak4kz
	 mw2cizOKs9pWnh7x+uB3OsUc60Z4Ma+Dxto5DYHDuIbGWwUnO1oXjHFlxbYx+VVMXiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
	b=2qaJ1p8LYVd0ajAR2w5OL/E6AVdNziW2+36J75aVaEMUjhc8gMZJ0qWKcEg7Q9kmAOQI
	 GurS2I+dxM7V/PGr1AXieVfhgiSS6ZKFGIGmtna5A0fIFy2rwTmqp60Q4LV3V1nL/qtAd
	 rC2J1JJRxQ1RHmQ35rtZ811j/VnUXqRJhemaUkVrkU4y9ygTMLcO6/vaYEvboQY0jgdUP
	 pWP/nUAnUUqjy2NP1TIdo2H6PIBXA8boaW4vaXhVTNNM0xwWEbODl7SlscsIaRSsinC4S
	 iu99B0KrakO9OjNEj90yKpkkb3KW8q2GVSQrYmdA+1cYYH2GI829ZTDZbabGAumC07w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iSpJ0/nB";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C732F606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C732F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSpJ0/nB
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48df160bb9cso51507f8f.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821009; x=1797425809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
        b=iSpJ0/nBV5SywJducDFMSR9PQg+qRKyQhB9Dxzkt6ltokmpbbdhExORz+rpE0R3DFv
         rbrBDYQv8JR5MQwsidg0Yg83zeQXAHFq/oRg0q2tfEtekHklvbW0ZTuBWv6er1HcdTSb
         jqp+/28Y4STPwnM5CtQKwaLRasBoV9lxC3UR98bkZrWHFjEebtrJsWYS6AHKGYSa1G8r
         NKBqOSZbWRNSQja+TCpNC+6mPHVg2bDlMv9kEIUczm3AJzV/wbSKjrfyJln0C6KG1yVG
         TGKBL0n4jvko7IuobNaHucwtkgRWw49z3VXLilRbiNTUIkUDpifFxB/wyNHLjC261gE4
         vOCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821009; x=1797425809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
        b=hhf1+DBXyxlvbeSYUqQMpOeY35mQKJFwZ2Wa38HplDV4Fv+F+ebGBJouMH4FYYh2uD
         HbUAnbI924hSWOSsDhB6Acmv6QUsoNouGzrlzSs195hlBeOBV7VMUHistYbhjcFuhgRZ
         gF+NhW5XoaZu3sygvs8uIDo6qfVvqFkMjXREHxeYDbHNB2BLoz2JNI3q+FiF7dEaE24A
         9qlRxBacd7rwm36ysUfmdXZUZlCkwvGpqO0Hx0P4JxLRe/1K0oNf4OTI5YHuAJuojUkR
         giz3CPzJR/rYj2vBrpHFEGCqg+ABRcQzkEKcEpfxfmojqGx4il7CVjGpEvqp9Q2IM6Do
         a6bg==
X-Gm-Message-State: AB4q+uGwBsiV0jz8snoQS/Jf1uCAxZEBRa7eaGvHmFIjJQCm21tbDMeD
	SjzVs0Z/3/cPA6pAdPK7stEDsBkJ0wSwW+ZX4I/xHpe/sXPuGnFyM7GbwxsVg5vJKvkFHw==
X-Gm-Gg: AZFdTZdovt3x0xF6VAZZLZtGrYVV7BnQL8FZjG7Za7XenSurvBisqnfLcOugNdusaM0
	ZJVix7+QXh2baXeRvZFjMzaRaA3WLP/+w6pxpo+JEneinPati1hgw37FhQYXIeGlg/0uZ0+Xf+G
	xP+p2gcWO/dQNeO2mZKZk3EwWZVTrfjJCClXyC1lMWbSXnqiVYTPagspYVIgvWq21BKl45FIgmy
	NJzukukXof+VnZ0yykoW0zuacTMZmo8i/qX5w+kpz39NCQanx8L7bQtnSg1Qxmn93D+DeAezGNf
	ij9mAhoBFUMfdEtrxpmhCKcDYYKGKjVg/8FxCQiShNtblcO6F4Dac/dO0PVWLOrp8fiInLpxEJu
	0hMmI4wAGTYsXPwhGLNOvVyyulZY2Vkf9dB/PXt43QRaW91T4xpwTwphWsV9t2/kCXKR0SnW9Jq
	Rsh4AmBnXZsblGdZDzMDYGUoUT1mKZLvWyTUEgvyR5Ii9kKFupZPodV1tZJ0JtVHDxXRJxF22hT
	o7axxaMxHTEkIRiOwNP+b/cLqGAJ0+ksKpcCOqjL+PACgopcjHh2hSK117pJCcOYP32YGLx+XXL
	03hlnDwFb24D+72qxgX/5qSLhF9BsS0x/VL1LTKVnOHr4J8G1YfzuTEJ1AgMXin44D6fgSYkMw=
	=
X-Received: by 2002:a05:6000:386:b0:48c:698b:502c with SMTP id ffacd0b85a97d-4e0f446afedmr2101217f8f.1.1796821009141;
        Wed, 09 Dec 2026 04:56:49 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6575952f8f.54.2026.12.09.04.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:48 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v8 05/14] client/mgmt: Refuse negative values in byte arrays
Date: Wed,  9 Dec 2026 13:56:22 +0100
Message-ID: <20261209125631.602766-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209125631.602766-1-rolandschober1968@gmail.com>
References: <20261209125631.602766-1-rolandschober1968@gmail.com>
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

