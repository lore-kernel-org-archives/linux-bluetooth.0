Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821016;
	b=3EhCjQZa0aDaRy13l5Oh5st2uKbbx+97hqWF243iVSnmsMViTWJqa1pDpwYfh+Zg6/IS
	 MFPPmWKk/fcWMkll8eBGbTApnlPghzaFH4GylT+p0LUzxBy8V1FPgn2HsrxDmB1Qxbk9I
	 vwS3QlwnE0seZ4HftTZN7jZZwTA40DLj5Bn1sXp3WhNTP2Fh6gE1tSqw+vS7Rk44mityd
	 i+HMp85HdcuklmslWKnDnjgTzgR5aMomz3qrZGMYNAIpOjOvtWOINtYg2W+hkc8Ow/XS4
	 i0h4eLDWZQvvYdxFrN0dKxQWx0hA64qT/7R0vl9MrhobS6oO7Sd22XBtWKs0y3JtvOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BTAH/svH482BhB5HbWWWMZcCgC2S0uikBEf4WR5EQVE=;
	b=Ykc396L7h370HYnN0LdIDMGUjyX9EZdkb+JRzvi7iCNcDWd/gStzrN5ky+uXrvrCKGwh
	 97qOOn/8kwo5NDjJ1e7k6PhWkwWxPBioA1Xgk1//M5ApPFUOpC8t9wvIB7L6jH34+9Yi1
	 87502TturSjUdKQ/QGdnQJqlAa5H9I9ZN/0hAAwVDmj5j/L489QYfQ0w6tEGhbZ0GKtcY
	 KDp0XaLcKInptMh0yHper/ZRsU1LOh0Hdwlc4FKPJuRWWRiXvnoDD5plW06+FxRDHCOX/
	 O0ZqH3NmY4OxKTl9lSg8PdNrHfW7Zz8fqR/9Rq/lnbKkw+1vi1EGIDhR8xIYKJKYhmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sTSeiPR+;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66476606A335
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66476606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sTSeiPR+
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso918395e9.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821015; x=1797425815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BTAH/svH482BhB5HbWWWMZcCgC2S0uikBEf4WR5EQVE=;
        b=sTSeiPR+R64Ue5/k6dmXA2RMjq3wGhUUBpkmUnxLWLBVamZm6iJVO7f6dHZ/1v49cK
         lu6TnllV6r7Pnij4W7q94s8DOOev4AwNQ5aBO1ipIxhX6/UXfO4mIe1Q+8HyDl5R6/au
         HC29k1PIbDYJ+3ngrsLzlIn6VJctDsckhnHUwG1qTYb7T70SXFxqwp7A+DvuGGjJCRW5
         oTzSeboEg5Ydf3hSl9X+Sd4s/5xXI6W/i+svDA9/yIfyHu4Z/7UlxTU3rmkHSruL7a2s
         IOdAByHMYm3iIl8cZc5H6ezRgZ4Py43fAaVUUT6YlTeRpcbpnmFSXttyJZFibf8PE+5I
         OiJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821015; x=1797425815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BTAH/svH482BhB5HbWWWMZcCgC2S0uikBEf4WR5EQVE=;
        b=wiZR8kW0mIqb38sfX/Xzv9d7WM/3Dw0JhoN/VYGbmW3y9FVWQHxOEoHJBQJ6dS3/Wq
         W0lflnaK+dtgyQ1L/+PiwbnkgieAAN3kx7b3X2eKcd4FdTM6tTPTP+VvTvkNH7CDYc0C
         FQG19lQxhe2Tg9sFZdXdmR0ZT6VswJ6ca8t6o7foBjGrcBWlvcL7jpniDHLtSmXAtP0a
         6wP0taILxnaSHsCLt09BWpN4nG8EQfNkpqqrgNx1zTmyd5hWPJMwWfZe+vWebk76ttVo
         J3Bro54q2FP0Fi7UZ0ostTJFBdbHm8XTwEuCuBZwIbt0U22iGTvHwntVFAowtZhvO9nz
         I1Jg==
X-Gm-Message-State: APuU4Z/WxTEqXlxAdCWMuGbXaVJ1zMbIgdeg6IcmV4+nE0WPgp20ykq9
	+pjZOkDDWJZvsP5C38wNODLAwig7F/gECJql6YiKO7rO+J1evV2Qo0epW/8t7p+vda8e+g==
X-Gm-Gg: AZFdTZfExWcsvvB9pth5YilJqfUa39/b+4rm790SY9vQzquhOqV0gdUIcMqx3vVJ/g2
	j0T3pK9wbBJnykxabmquWfZFeW+ls2u2lWynAO74aaHCx3PZqz1Mvi5Iw8qA/A7xLFwK1GUBBKA
	hY8hP5gb5wbxqSBpb2deQqb+XS9daYHmik5/5yRVLWxsiI08TKGh0ltkSejKdoSBMcI27oXaMRk
	W0k0q2Cnzu8hJw6kzlqu0xBC8XoRggMzT3qlTkV4+Sw9OfpV80KJNZWMIuG3sIh8G7u2yrBDxgW
	zQmL9b/RezlfDviYo3mmynY4CMl6QzriMcBB2jjO8R5gFJnJ0ky4N0RYJbiAPAhDR9Yjxap33ig
	YeElzq13+7Yb/LpxMLMMs3J/ztXWgCSZF7InZqGAEXZNjM2du0VxT+hQf4DiH89cMqpI2v0+Lw3
	jzsmGbUkXWjf27M8OBH76q8ywtNsblkPwXl2kDIEup6p6ZnhmDtGLKybjyrRUkChDq3e6PK9DmB
	hVqd4zexQ/5x6n3zBhdfddYwcur7H5OedW9tnJ4BtL2UwxqCWrAKgva5lyttE2lF8Ubrzu3pNaR
	Cq5lm0Dr1yIdQaCGTLqNkxdt98qzCGvFzBo8bzdSTJrsnqmqrj6F2A==
X-Received: by 2002:a05:600c:6c87:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bc11f003dfmr16739795e9.2.1796821014713;
        Wed, 09 Dec 2026 04:56:54 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6575952f8f.54.2026.12.09.04.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:54 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v8 12/14] emulator/btdev: Keep the set of a train non-legacy
Date: Wed,  9 Dec 2026 13:56:29 +0100
Message-ID: <20261209125631.602766-13-rolandschober1968@gmail.com>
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

LE Set Extended Advertising Parameters is answered with Invalid HCI
Command Parameters if it would make a set with periodic advertising
enabled connectable, scannable, legacy or anonymous, as the
specification says (Core Vol 4 Part E 7.8.53).

Assisted-by: Claude:claude-fable-5-2
---
 emulator/btdev.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index 31fee28b0..4e8d7a907 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -5641,6 +5641,17 @@ static int cmd_set_ext_adv_params(struct btdev *dev, const void *data,
 		return 0;
 	}
 
+	/* A set with periodic advertising enabled stays what periodic
+	 * advertising needs: not connectable, scannable, legacy or anonymous
+	 */
+	if (dev->le_pa_enable && dev->le_pa_handle == cmd->handle &&
+				(le16_to_cpu(cmd->evt_properties) & 0x0033)) {
+		rsp.status = BT_HCI_ERR_INVALID_PARAMETERS;
+		cmd_complete(dev, BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS, &rsp,
+							sizeof(rsp));
+		return 0;
+	}
+
 	ext_adv->type = le16_to_cpu(cmd->evt_properties);
 
 	/* In case of high duty cycle directed connectable advertising
-- 
2.47.3

