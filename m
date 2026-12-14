Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269596;
	b=v7Bcb04TpgeEcK4xSR1IXAvt47kj178pfDHyMyDHmiif4xMxm0iZbOfAeWmk4rPa4Yn8
	 DQDSSHN9g5bXxBdVIvE5k49TbVpyPATXfOkc0gvIb+DpIIThT4m9H9s2nLvuD6EeCFrmI
	 jKbuiMZnf2kk0o6qEbST63QsODX7XeHr12UjHKYuuQo9fUe5OQBTcO8zjc+8obZj8izXj
	 I+JvMwUR3OEl/ziDvnC2bXyDlybk/8nsVzPyG/m/BJ0srSOyiSjl/gzJqBuBMRsU+jXCJ
	 ouuM6yB+QtEHeT2zSJWx6FjnXPaX0n6OND4SX63rHrwvX2IgJMqRiIAMd5/6g0id5Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
	b=p9KNzxPXx4HoUVz8LJcHAsm+/6E7wvpP1j19m2VYI9Qh4ngWAakyd0ePtA2sX3J5tR19
	 Pfxzib4FHWJSy6E7B+hOP6W7Lpg5Y6/j37u5nVb+OpVVISJ7mYNwpgErRNQMfH85Y+97c
	 glgBQFPeaqYvG/ZR/K3Ysl1KkYT1GLzGpXkI5YPKafYrRV1z9Gzg2+EKRCjfy7QyfbZ1L
	 z5xBvTy0nCLkitRc8f5J3u0tM+LIgZCMzosZCygsQyKm4jmPR+BxUCUnbZWldfEvRqWNe
	 3hTBrhykTPoCqg/PnKmmndjY3USvkcBmpwWYrMG/amkz2u5gplUg4QlxbrJNzjtkj3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z011h6AR;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D181B606A6A2
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D181B606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z011h6AR
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-99071945aa7so1699144241.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269590; x=1797874390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
        b=Z011h6ARsweLxpVSvCHHa7J6Otf4MJYz2BahgT+0EhP7Ays13OVvpXXXwlXX8o2HY/
         up43PSib5A4tJSrjevqt19rL90B/ZnfaxuzZHaxmW+yILUf+cIDii4h7HbBqk6+xdd3r
         +tcN58Iicy74WjfHy5vEif9e5KxV8Wd+ktvigLHCzhOOMFoDWS/l4S56RZXl1PWc+fg4
         Te0Ft2s9Gz75ctN8pEnaW7U3+vVHgQHLno+SXs0Or4snHNqoG/9Q2bs4LVAUEjj8kT/1
         zI5H0IIe3JxUg+yPNOy4iwbMZWCEGTdDKqIDw3gcjbh5EuF9kZX9axQ1xBRg9sfm85v2
         SbDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269590; x=1797874390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
        b=D5VQ94qN+aZ5TA2aRvsKW0N6o5F+9D8OawiuDFtvQHlUh9/q7lXtW3FSjfyFHin+cz
         huxttFYUmFGyrAY+yPkbh678HPKbhcJUCQe2nJKWiEMboV/cJ77znJVHh06sbWLit2I0
         eIIxaqqVdlqZEmxYXwxS1UwBCoo7q+OOjSYVrrezWjri2MJ29WvX1ynVJAN2gx5h/yRy
         XyqzjDFJRP/JeLv0g1+37V0iLuP3+LYZZ20yIlkiN8Gp/8O53fijHYXOZyXS1SVIEba6
         GpBC34n30x+Dbl5kKNJ11Tm6geNauLRNQypRGfHbcezAwwpGS+IfQ/ds0N1oEyrRnY85
         4ecg==
X-Gm-Message-State: AB4q+uGLh/jWkdXjn7S3u1E+wGDGeY8PgVXFMTpkqmFY4op/6HUqjDCi
	9M8Q9ZkPRBoHer6on4tZ4jj0GlgG8phxQzYy2WnqS2SWTP07SdGWmNXzeJuExkyn
X-Gm-Gg: AZFdTZeQr3vxcoIzOTnuwVtAdBx20CO/nRZHuhiStKSvLvk0shEFeoSWT9LE2gwTsg2
	jXMIsr+H6HAEYovlrSUYklSil2tMyFUoT7Yz5QlhrWnAm1Abc4YGx7UQxvg65KKUwbfRIQ0Bw8t
	NOoycreSKOrohUXPjFIu50Hooqvxer997ydqChWgP+40jXfGo4OMENL8k52AhZKRvxbxbPwSst0
	X9nCrYmBpk6q4YBQKZgdXHSyqhZRvjWExF7TuANDGJykBHE6BjLWrThj9G6lAFX+z8FNAAS5hfS
	to2Fuxkb/Wt4zeHrZDWX+matEkYCId+ujS75usGeWN450mLUAohEhL/rlGeWfrpROyO4QA0j7M/
	DYXxENZhYH7+B0L0WXfGwpKdA7UCrcDnxdMuPsV7+RHeI3qBOZPzRn0uKlEsDvO50P6cZ9+cbEf
	yD0uXTj7KgNQrqgesRN+rO61Ax3KwuxU8YI3d5nSLaRHmEg7CiiwKKMTyjAuriMAExyHZqSmRAV
	/yquhmXUgPS7KpuMkM1K9pCEaQG1KyHn4LjKIGN8a5sGanh0LlzJ3R4Ce0b3J6/modgcoODiuC8
	UBdGbz86kBAVQKKo61O+gHzjP2qGFhhZLcX3xX6iuXYvx0srv8YAJF86HYkXXLUbdH2L+W6eAPM
	FG4bIaFxz8i2D0d+7U6hvaOp9dptXA9Q40d8+FSaoAa0dAs1TZrjHw1g=
X-Received: by 2002:a05:6122:628b:b0:5f0:1286:a593 with SMTP id 71dfb90a1353d-5f17eaca5a8mr4543454e0c.16.1797269589904;
        Mon, 14 Dec 2026 09:33:09 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.09
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:09 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 06/39] emulator: Report only devices with Inquiry Scan enabled
Date: Mon, 14 Dec 2026 12:32:21 -0500
Message-ID: <20261214173255.1070867-7-luiz.dentz@gmail.com>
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

inquiry_callback checked the Page Scan bit (0x02) of Scan Enable rather
than the Inquiry Scan bit (0x01), so a device that was connectable but
not discoverable was still reported in inquiry results.

Fixes: d5be1cc111dd ("emulator: Add initial version of new emulator")
Assisted-by: OpenCode:claude-opus-5.5
---
 emulator/btdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index 7c630718013d..58c4eb722fa2 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -1041,7 +1041,7 @@ static bool inquiry_callback(void *user_data)
 		if (!btdev_list[i] || btdev_list[i] == btdev)
 			continue;
 
-		if (!(btdev_list[i]->scan_enable & 0x02))
+		if (!(btdev_list[i]->scan_enable & 0x01))
 			continue;
 
 		if (btdev->inquiry_mode == 0x02 &&
-- 
2.56.1

