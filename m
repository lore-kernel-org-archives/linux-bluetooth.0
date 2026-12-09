Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807108;
	b=aCEef8wGDiB6zMweVN9Vx/gMdi28FTU4J6yQWCXlXbxEN0ehtKWfNr7Tyxt82oY2k0gL
	 /yPLxZ7CK/8AV6AshV8d/Flx0DDwWtULgX3vnoIN8X7MrrWZgFtMEcfQhiaHAUrXzZObb
	 DGjqetfC02QejlD+d4Rn005pqIOGnAJbEarVydgu3r+vHOhqUUVghDxD9/suKS2WkaL4s
	 44tkuCoiau3jNxOU8LSwhLi2oxtggIA/jkxZE4b4Xd8O7AfMYz9ctbkr8kkA4GSkUXwqq
	 ai2vzU9QwuYBAtS2x/gd0cYxycSrNmOUhWEGG9goztr5jdp1L3SoyJ7xbnE/f3jYElw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
	b=1AYO45mfEKNwDl6JUaCUD03QQBSKlOZAsPkgcg04NLAr5z9xvcvKqWE0qiTa0R/7LMBS
	 MHKdau7UzJXDAhZz/OiUfiAgHvLnI/SWRP+DKjFQ1oYE+fHCpGuApbDz1muQRb6Lk32vt
	 ZyVv1C/xXNRT4dqnhEAbAVwZRKjrYQpkgoxqwO0GrWh5UF1ZbVguanrS69DuFLKCnRKm8
	 pABgTDvNvKzi/sXpfb/eKHlLwCUaYbK5rALhFqvPaackroP4VDdr2EMU1thGE6+/LMfu5
	 gZlJSHesEQ+JeI05ecOvTjlP/GnAJ6TwihiiM4HR5oPgSwYfOPBzMmnA0vRZMN2vsdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9Njj4FE;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBC5606A330
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FBC5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9Njj4FE
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so900845e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807107; x=1797411907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
        b=R9Njj4FEDUy5WEGvXf2u0IC6I3iI5f+97RpjKFXwrDINtV3rlamOm+GDRq2FbBzpfP
         mfU3yuIq+r0sHkGXNF86b7x++edpcGUL+JzBgtP7rW0EZRI93RiuQXtBcRtMWy1twaf/
         5zUGh80Z+I6VcsR9tjAUZQ+IErJaD+QFn1uSo7NF1K2BsRrfMBQgJ6RN5m4VGQ4LSUqe
         0FTjfVuKmsByw9HIEs+8rrPiK/Z0wBS0r2SfGcPMGqhCadltlW65THXmIPdfEj30/ozO
         Y7Ykk+tl3b7GTgAaHN8JkJ7loCII+THwl0mPuEQJ9v97eCQWL2AMSxKT957tNcXne/QJ
         YXAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807107; x=1797411907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
        b=KpZVWeiEHrJYUSKnVBzix2X1oyY4/w14r22xk7C26zxONHHj1RtArs45hvwoykZmzc
         Y7E26F5WzQiSnrBJppN64hrCCcnYGo1SliUWqf7Z3SrX23fjjrtVVvcL3krUivnyCkyL
         gwSCUvKSlQEfBS0rW6n8XIvXZXCYef2eo6AhTmSjAjS0clQiLAQJcEZggNdUsg/71Z9C
         jjofhDUqH3xk6AEwrtb3Rp52JDG76kLBt1eIym+GXaURPt3NXJDYIeXzk8ytPYbuDBgh
         opM4Z3+KyxRty/KVRCc6oXJQElT9N8DNlekxS6xc0A10hT2uncwCpm8dK0Q3Wm/fb91z
         AyQg==
X-Gm-Message-State: AB4q+uHficQpwvzrG1lbgWxg5fGMsbhXTU1JtXklTzRrVHkEQdOmg1Hz
	6j4Uo2dJWSK2jipaZ5ZXckejs+vdHp6BloaMyJwXyMgap/d6lJFA5HIvwqsJPbVEfAo=
X-Gm-Gg: AZFdTZeajtP9K0TfsOATAGEkhkyLapaVZWLFvyR+Hk/gB6Bfp4JjRlB3FB/2AmKB6RX
	5te461Z7F1rpl9O/bK7iZPDLqbWH/Z17TV9bAq1vYd7x3H/esBWabY8//zIjE17PeZkHETkpfF9
	7c/HYINnOr09/kdv8abkt4Nfu17O/YeQyIpZSyyRpJEVLVn3+gmO1/LBP95wdLtIZLzyg0HCNVg
	mJZmgITAquRhpxrldM9jwrgRKF//D7UAJklQVfE1u3f82zyfbCmfaLcyywD3Q5KscmSQYNpLjal
	puDOSrebyMb9Fuqvkcg8jBK4BcQEZjdycDZOT6yXWtjvs0u2WQTj7EQJxQo3OQRBViXDnOJShSH
	boJnrXRCST3ftSiRn+91uhF3TMQEXm3TfpbLPfGGjxKrn6zW7rc0qmKLwWVkbuV4T9eWHl5gqf1
	OeoJnHQqp9KSe0dO6PEKmhgNd7aJhck5V4ZGR/tmZcvkMQEgU7aPWvoX8/scB/FQr0Pk2MwYCcH
	Eq+1McpNIfHDNleep2qr7fyRhC+QGo9NBAZDYlRVTvqvsblOSiFRYxsCk4OE1/Ec2nFhmqLfgZg
	BtDCAx/HRTI61dhSYHf/DMXbFYcw68iwpGBpQkxd8RpqFEtQr6RdvGTsJg==
X-Received: by 2002:a05:6000:1863:b0:48a:f5c5:d077 with SMTP id ffacd0b85a97d-4e0f4849800mr1342959f8f.2.1796807106358;
        Wed, 09 Dec 2026 01:05:06 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm4719519f8f.28.2026.12.09.01.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:05:05 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v6 09/14] emulator/btdev: Keep the advertising set after a timeout
Date: Wed,  9 Dec 2026 10:04:44 +0100
Message-ID: <20261209090449.175073-10-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209090449.175073-1-rolandschober1968@gmail.com>
References: <20261209090449.175073-1-rolandschober1968@gmail.com>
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

