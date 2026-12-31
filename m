Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713534;
	b=cnrDN2b8Aqgf/igBW5NfFF3Nab/jcL8/AZ+QsXwtbPJiNaeNh7p1aaLt+vpXrP0hhlpe
	 lz73gmqRIMB04OkZXpNueuvOoR3zxllU4LQ69rr5SgATh+cNIgUduEaHyn25Ugo3de2Oj
	 nUIeDSYgfJ1GiDNceWSfJuAMs22Ayhnd7ERM31+LfAUNZ0DBan1vdp6TfiN6QMyg7LInX
	 jefLzWwSXY/Z/WabK0L3ZhR96dl7tn8sOQ1p5ihp3IwJhO/hDHsMiLASNh42g3KCvDqm9
	 sdKk7NQgRpAL4w+LkM+K6oEXsvQWl2uU2P5iiRpjsn2ukqQvzs2jTZgAws4luSPfLiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JC5sTRVIjIKPDmGnH8T5xGFYjKGhLYjnPrbJTyMdjLg=;
	b=nRxJ7j4mtRC0WN6N9t09TQlxOAxXacWw53kh5gU0rIV2+tfjXN8uX4sBi2ndmpGbNoK9
	 8Cy+71ouuCitaSfI1GHAV73MzfUnrV20lA13nCR3+AuGFwG2S4ALdcoypI7YITGThMm0L
	 qchQu6dvLmvlhuSOn9U5JmrNW2rfHrn8j7XmimW8sw5JIzu+PJ0MgO5yNuSBw20pTaEen
	 DDg+QbR3TgdWtb8l5QxkxvRF4Wrn+2w9aUbWefM0hEXopNUATja9KdRGOk6VWR1R+ci2I
	 uyMTWjNeMI2dn1OvWBgvNo4fhlNFcB/jaHMP2gqcrpquJEYCV6+pPXYx2whj/VWSKfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4NmoeBx;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF9C606A68D
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 10:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF9C606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4NmoeBx
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bf45a5ff7aso1380855e9.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 02:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713532; x=1799318332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JC5sTRVIjIKPDmGnH8T5xGFYjKGhLYjnPrbJTyMdjLg=;
        b=U4NmoeBxzspNBcRe6lIF0hLGMdwwMMc+v5JDMKcYSGzPeJo16fmUBBZMw/gbm3+GeU
         6ozkA5ctc5BMGkuYLI3yJvCtHiHnXJHDaNUCemKsPIzm7OrfmGK91oWz+eDL2dkckWMV
         bNh+FJlMC2ghZfV0S7zgslDi8LYPaDODfXuGK04YWiw3/UBEQH4YQYDUrJnt1EufckWi
         D7/WnR48swa/80tSkQvtwdWTrND49XWYQmaSovoZjVmGRajgycmtgRmkLGaSHHcPB+pX
         Q1Ha0v2ZnuCe2oL7HHV0CDbGSTwjHqY82rN1BUrQM6mVA7E2NFj/wDl8Tt7ICoMqo9wI
         3T6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713532; x=1799318332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JC5sTRVIjIKPDmGnH8T5xGFYjKGhLYjnPrbJTyMdjLg=;
        b=Pr2r1rKD3XfFp+bFlSIi6vskXbdV4b1YbdQkdSWYmrqk3JurepL+7mipjUFWA9X2j9
         QCQ5zBWYv0uZxUF/ysCyfZjFRuV6Gjb8F3w3OvwfIqjqVVwZy0rKfhfhZSCgQciB4MSx
         0Pwzxjj+Qjl/f4rMqf6684sz/HgGLlu7uNCXIj1TGJQg2eQEitebK60n/6oOPLteGxtx
         CXra8Y4igB3O78zJlxoT6n1eHkSr8xAXIYA1tKropreu11u5XU2hRlxCl6oWpEEuNDrr
         pTGxtAkAc+jtUYAsDbj6jZJNi6Ss5hI7Bm/kKvWMlJQUtZzvqnzwShWuPLM0OggYRO8u
         Gxcg==
X-Gm-Message-State: AB4q+uHfWD7wzCThpasI4WurnTlleigy+ZUy/wl4x3/7cKhfhNO6YUX5
	d8OJ8leuTYNL+C8wQjy2WUWXJIzz1FAl/BhlokkwkI4tR+6PpxjWejeSgpXv7zC+
X-Gm-Gg: AZFdTZfELoCNY9BkTX9K1AZfOCHzJfTtHA4Avwq4l3gNvcejEHsOPxIcFx8V9Mjp/Uy
	3L3SQH4hmJwTAoAzc18JVq9E48xejMgrV7TJLdtaCJ5iqgqEcui7EubuvAtmejzU9zqI6pVRa02
	WISd73e/7iNPWNHkSi/a5OSjdTTzfnj/qdWcrDvw5VITXVWTCyQi1fqyfCw1WMsz5YOQpXmhr/J
	sJBoFtJkzcYEmAt0jDigB2Ma0swYkLxgEDdO0v4wdoe/hArtyjOlzj74Pob7UKs0uGkxTMheZV3
	tt+XmlTtgPiIk08DIiTrfF7zaT/AS+hswkMwK1NYOIiyCIP7OQYtI2SnEHWMUU4kpj+2mfquv+Z
	lCp5OL8BoMW6JOK06gArsG3hv2xjHnDxztETDJmMUZKtr/xBK8sNWV9bUO7n00ynFZQCswdSxqS
	DWzoIP1/he2r8G9q/isqWEIt6u8ufk1XMqya0lflESPXtbKH4oSGmHO3SPj9sy65BGNTRxPpYXb
	BP5Hadw0hYJuxqe+DZcjSWU5i2VCacUN10IggeCB8f8PcMPG8SeQGYTQ1uK855EMQUlQjw8xkZt
	7Tn8qgPkD5MlxtZx35XLzcU8zO7vue4bNaNSnyz2jEVu/cEUlOE05izg2WZJ7QVMRwlynuZz66k
	=
X-Received: by 2002:a05:600c:2188:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bdcf80d573mr340365885e9.0.1798713532441;
        Thu, 31 Dec 2026 02:38:52 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b38e:bf00:260d:f00f:b858:8c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm401134555e9.1.2026.12.31.02.38.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:38:52 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v2 03/10] emulator/btdev: Keep the advertising set after a timeout
Date: Thu, 31 Dec 2026 11:38:32 +0100
Message-ID: <20261231103839.1924720-4-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231103839.1924720-1-rolandschober1968@gmail.com>
References: <20261231103839.1924720-1-rolandschober1968@gmail.com>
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
index a19df7d1c..e2f848954 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -5866,7 +5866,8 @@ static bool ext_adv_timeout(void *user_data)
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

