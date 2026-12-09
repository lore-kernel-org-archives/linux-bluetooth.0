Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821010;
	b=0qP33buocWGBfNzjo9uMz/1P3ig+tA8AlZ1lAaexoHxxnYG+3hbnftHyQS7P7kHosJ6d
	 rDlKuP0BrJAw1PwE2edk3HlVn37JPrIHSuUoF1xrghcrvk6Z3ayLXtWuNRikr9rNebeiv
	 Ws5wT6/7Z6fB3zzKZJJFSgZjV3u0497+j5068y0tu0LZbjz4Qf44KwfY9VEQ9UV+ng0/Q
	 reF04MQehGrfUfdd3WDwVT10gqSeYHHPDDl+2A6WasoBG/y8LX+3PKhsX09WvOBKaVrt0
	 iGOJgiH0zyOfvnBTtCDe0Q7PTh9mPFanu1/9KRHOxZxJOS5AJBMj4XyIlCK8vgB+LiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
	b=Hgcz4F3PT+BBB/o2YzNSk3SLwYDk0/W5Q33droCn0XanBm/gt7vVc/LgHt6J2WPWnkyS
	 6AgA2FC4/94D29tfrGcr5oypx/e9wUr64pTykrI0THElpzlE14Hs3ZTRp3Xs91HJEIQFt
	 JMQ34yn8VofAG9r9QLubAmcAOcPAAEop7VwY+dHogD5sm1rZJBP10ckc0cENGWD0kJnIT
	 YNz/9yC7Iuj7EQPALZ8HZ1PS/gV+O+0/3FQW0nlc/r23nLaUTX7381LwsfadIMo36sPxY
	 KNnedkudWagar0SANDh61RkRjp47/qsWc2vpdQdMuH35xWf9WbqlONmuroggCUC2cEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCPRpCGn;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED03606A68E
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED03606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCPRpCGn
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49083b985d2so40239f8f.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821008; x=1797425808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
        b=UCPRpCGnczCNRha7bNSaA2uHPy2iYqgOWPTOWQX8tewHsG7Te0UBuH5LWBuU7dPZ6B
         h1asoDgbSRuHUv1IjdwVfCEKsVBuXGhOE5LAlsx30IKmQLvyh5PtYLfsxAMd75bjdFOU
         0RkgpH27bQBB67P4AEnpBWZ7ieWEvnmD29SdCRguykFibVj8klqM/FFOrDFui6fU4lEY
         hEeYKjlp89EtThh1jjsP6B6MyuUspKO8C9Ov4nY7qOuvTFoPAenWTQy3u/HENFL/pu7a
         FzlAagW3e7RVXaofx4gVXUj8HoWIFewvPtj0SsbPXnbJb41xd95z9SDOd8Fe2pFtWFzR
         D3ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821008; x=1797425808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
        b=DyvO6arpKU/Cz8d9KzpuSLycIZ4gZrPyDgIvFh9DK/Lyk5QNn9g3BoG6bT4go9Rqcb
         dhDu7G16TmJjM+ronooImBdS7VVurExv2Xvy4oorOlfFifGxJhKE9MQGYeRBI40DUpgW
         OdLc7mTZqyxP8BOfA6Re84MrA/AAknZ6W2brhVFeQER8/LH+/+g7VG57TT42EtGYe6aq
         JOrcLTVf8BpPU0Mwy2MSPXuqrSISlbxmdELizQdylfWiGKd+KKocs9BdABrU7SEqPK8U
         Lub2Ob5iHUYHRtvHbyqd7OWiNPvMVuS7OvIrsnBV0f+hs5CSUKtfOjHJh+dzqECPrLOL
         LqMQ==
X-Gm-Message-State: AB4q+uF37s56XIWngZ+Z3A40AxwefAtqGsQUCk+8lMVyIU5+f7F3GE4f
	zSqnj0Op0zKSykrT64GZfHyRHCTE0/MLK3IhDadPPHW1P2DmeqFIRfF96MB65N+0SXsdDw==
X-Gm-Gg: AZFdTZerTh1INN6DtSK59CibEKdEba6TZLLV1sHUmA3SXOpyMWEWYMtIak4tEass2gh
	LImlT5NMf2rRLK/spBCHx+koJU8ORilHl1v3FFo69cIlnAWxTpz8QACA2iYDM08Y5qhTaRSGWC6
	gVc5I1V9BklBmP5Z9nCtT7aaVMCKASufZ/4W3xb3mMMeMhYBYvThnftovArD5Gdi+J8wrccBxXR
	4WHyEuXo+fl2yjnICcr2GGFqG81zbQQ9SMlK7SVBkS1FWRZxpSP9mjJ+eF0GgOlB+YfUKKZVkTw
	eMZEEYhx3gZdTZgUAi3l84v9jd59GuvVwJBCeilbl3/janXO8AzYzmlVXDcyxP+1ME4NmBpm2ov
	yExq7d3VG6rAwg+MaGHTfWvarYwrMTwkEnQ9TvRCOS/e21Xp4Nj0p6JtrSNwDjNrMCD/x+I7IgQ
	tWkOo9PnMxXME5xTJboCcBNbd6d9ur9AOQ4sF6OWaKt/OUmhPDbe29o72cKZGXYL9pcSHazGoKM
	t6P8v/+Ri9T7dimYsUcvppIe1a0UtpyjpPxJ3MQk3aT/n0oanGPODxgw/VQwXVy/X852wBZ2kUO
	JedW1GI4TR1rgZ+UxQbJLqhOyywSW1atjz8b0IU6FcC1+IlVfyBq
X-Received: by 2002:a05:6000:24c3:b0:4aa:8fc3:28fc with SMTP id ffacd0b85a97d-4e0f437308dmr2368873f8f.1.1796821008176;
        Wed, 09 Dec 2026 04:56:48 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6575952f8f.54.2026.12.09.04.56.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:47 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v8 04/14] client/mgmt: Fix length of byte arrays with empty entries
Date: Wed,  9 Dec 2026 13:56:21 +0100
Message-ID: <20261209125631.602766-5-rolandschober1968@gmail.com>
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

str2bytearray() counts the empty entries which two separators in a row
or one at the end of the argument leave, although it stores nothing for
them. The length it returns is then larger than the number of octets
given, and with enough empty entries larger than the buffer: hci-cmd
sends octets it was not given, and octets beyond its packet.

Count the octets which are stored.

Fixes: 95e89cd2e4f8 ("client/mgmt: Add hci-cmd command")
Assisted-by: Claude:claude-fable-5-2
---
 client/mgmt.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/client/mgmt.c b/client/mgmt.c
index a7069e5bb..bdf1bbfec 100644
--- a/client/mgmt.c
+++ b/client/mgmt.c
@@ -2398,9 +2398,9 @@ static void cmd_set_flags(int argc, char **argv)
 static uint8_t *str2bytearray(char *arg, uint8_t *val, long *val_len)
 {
 	char *entry;
-	long i;
+	long i = 0;
 
-	for (i = 0; (entry = strsep(&arg, " \t")) != NULL; i++) {
+	while ((entry = strsep(&arg, " \t")) != NULL) {
 		long v;
 		char *endptr = NULL;
 
@@ -2418,7 +2418,7 @@ static uint8_t *str2bytearray(char *arg, uint8_t *val, long *val_len)
 			return NULL;
 		}
 
-		val[i] = v;
+		val[i++] = v;
 	}
 
 	*val_len = i;
-- 
2.47.3

