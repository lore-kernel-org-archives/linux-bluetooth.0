Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816535;
	b=hp+OojxlkmYWQFnXEIdvkn67h/jAauM8GYBWDWORpAuYpjYYy6rp08BjyeGLPMy0ZKiu
	 DnKQJ6t0Bdzzp4iBmdDGoO5BeQP+ly0A0m/8fUux0QW6PU7AgRvsVwImbHumBBzuEBvso
	 ct9lWrMmvMq+s3pnguTG0mv7f6b4T0o8P/n4fRa4mVY6Ke32FRpHhmCwkqbOQvsnlQUCr
	 hdTA9JdKPBUIEW7ZVxogpNHjm7QRMTLE5XWoR09MpBFdSj41p3gHWxgQLwrPzoQ8JfMmk
	 R46GchpQAsAjdAOhC3jqmM94IdVRiW9gaTVFCBIxbLR+V/e4lOR86ogAHl1J0GchEZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
	b=lQRg/GuVNnjjo20/O9s4aigsZ24bDaDsH6ObprdGwkm5sRxDqmHOEAde2xcGkCDkDCZl
	 5Wt1QXYBdBhRAg0OB/Fr+SJ1oMDgDOc7mwgiAUrf2/01p9Fdh+PLjGhNOqXAmEZ1567Wy
	 72lbWp3CQEzhCrB2AH9L37bs6GMUdvOj8RuPRgyuxAlXyMEpsQCm5/EWlETfIees0mdtV
	 YA2qSm2L8v2IYcp5Igyd7Aw2FhK3IAHDd9M1EZ88lRDczh0nCDpILT6Z7Y8crLvbbZ1t4
	 wsU3lh2O+9HKl1Pl3Dqko372S5UKJvEqCoEM/rg8i/77/wAauzKHLZABe8+xFhWHnRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BWH6WqX/";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC860606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC860606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWH6WqX/
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so374555e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 03:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816533; x=1797421333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
        b=BWH6WqX/llKNR99ENBfUoSzBKg9GssHYOYT+vBQ1+95S6UZ1OTJTNk3/IP7+hLmSE3
         yr1gmJfmxR4aBsdHfhRLLNC53Z+EgsZgZ/ewheX58/Py3154GXEcUr7kdc/pTauXVZXF
         QLaTgMsFQ3fsBBDHxSPzikZFu+qNkASI4i8bTiXe9dnMwAgHGJLx6O5SHTryPXk9b8Es
         qXuF+QhZP0+bjkzHr2fEjhW66eDWB/9+LUrRRLQxbDMEmd3nCjbIIaIXx48dFNJXUrjt
         5LjdMZ7naqs2TH5h/C2+LUWeJj7Qn8NB3FpaT9ojY/g1pX1rkM0Kxakrcj39QXmKJ7T2
         Nhrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816533; x=1797421333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
        b=TD1FkJMoB8I3kicuhKAW2al12wxU7/JO46GdOQVzcQjYxoBHEo7I7f/veWdgEfcuvI
         Pg2IuclkO3s87hURwN2tBL4K9IHIIsKasOupNL3hcS2Eq2cXSh35lxmzRIM3fvo8rRWZ
         p0tlQAUKFeAI6FRrXCENwZGwiS91KQQvkT210k7RVsJ4gDyiuzHy8mP9Z1XqC+m6cPIH
         Npa5a79gC7+SyumyvctR/iaf6qJl8RbvBqA8fW04BRzFSCQX7Yauctff8CdTIfEBuduy
         xibMHdRUhTiGCpG+ci2gJbDSUb5T1vZkKkapfYHtdXEnRbGfVh2YCmV8CdBZPzXsVfBO
         veYg==
X-Gm-Message-State: APuU4Z8zO9xu4MLv5ZUcOzye2xvz2R2hJwNjOdgS4KY0FE7iOW4Z506W
	Hep5pRsrRLLZ32HYPMLrfiFb0NAXRGyHhO29AmoBMbTPNyW1IKiDAyjrusnYmaQG
X-Gm-Gg: AZFdTZcv9rYtevUpqEry5pUDkOz+yb/bmEVi4GmvQy/V21D2Qm/2LsDwcH1MYoc4Vkq
	ksUpLTDRT7aCWc+2G95574fAU5E8gROeSHadjbZxgdYidiuo6vQHKywmSFFOE3UejUi0PpqYw7v
	huf8Q5mo/Pb6BF225pAglB3BmL3nMQb+ShjGbGzgRxZWpn40seZK1a3F128t58RYObv8wcCJzYh
	OXo7rKliPi9MN7QdQmTxYnbt7NJiw9F1t8k34e11Mv/PmzziP3KiaTW+5eTNqyGfg9vuULCwVVc
	QFudxgE7/hWyCbUEIgMUrEFBqmh+3Vf1OS6R/n9PaSM3qiKy+gi5mPfv92XLhcCGWpwdc1YX7ky
	u6JhvylPzyiFFvECD7sjvmdvpjTxf6cr4FTZhKf8MiNymIbc15yCzJWgJl7IDOx76IP6Q9hB4XF
	yiuwR9JSBv1TAbbLbVHP1lmC7kdNb/bvq2lB5KipRCRUy1fWK/6OBATDwtuE3HvsoG6niqdFE4X
	WV4LT7KwcT47gvGcKLqSGx0mw4sh1M8Saq4dc0VVD1sGV6rXkkKfrhdivjGMIChpH0yLz58zqpB
	GCmniGjLokfNTFkMTdKUSoWQ+GatoDpPZ3cJhZ9h2UqCET+BYmICnw==
X-Received: by 2002:a05:600c:e556:10b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bc0ef0fb6dmr27234695e9.1.1796816533061;
        Wed, 09 Dec 2026 03:42:13 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c21:9035:1c71:6374:8d37:f532])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm44566875e9.5.2026.12.09.03.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:42:12 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v7 04/14] client/mgmt: Fix length of byte arrays with empty entries
Date: Wed,  9 Dec 2026 12:41:47 +0100
Message-ID: <20261209114157.419428-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209114157.419428-1-rolandschober1968@gmail.com>
References: <20261209114157.419428-1-rolandschober1968@gmail.com>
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

