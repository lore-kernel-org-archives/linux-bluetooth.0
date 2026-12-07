Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652835;
	b=DMJ9Q196BLdJiud3fRxIyje0Hjnwkm9ax9qFC88mcPvcSvDcSkiWvwrvhASQe5cdhUtn
	 +ahYJzGSjn5OSERz+Y1gP25zwaQtQ3LRtbFmFPeVQJ3ZJ5K9VkmQxkETLxWRVJnOfnQvL
	 9rmOynu9juascTCK5YnHoYMG1x7Pu4Y6eY/+zQVEGm+CFvqbvZkpA/qzISvl+3nlWHxt2
	 bGE0ms/qM+MV1R4RBSxfWoSwf6DOfUEI8Ccd8UtCHMYkxVdk8gRA/iapD8ITdGzk24zzO
	 68d35kAaKSySPI7twXglQOSVFFMYlZdgTdoqS0M8UiKzjkbceTeruEkEvjwyNd9ofAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
	b=p8GTxWivfS2VJOotoACRSNpc6ExBzMhFo7nvpzQGTYu/YJZVyiKi+m7aOkUKjom5YnaT
	 QjtbJFNJfJ+a3aLKLvM4PQHAJAi7oeAMwtUUHmpUrSP+H3EN2lqpHQEHtDQmZlF0H6OgS
	 zybXormSYAY6vPB28abUpKLqswozhlT0NXnttUvzNytGn5BYcFQwRJpaOIBX3tw2ol9A7
	 byyKywIWJiiOb22CaplDP5H9i4IwX5cornDGV1L28SLjgZpNadBrbgyKjuvEDm2JJOn0d
	 sx2UqFApZAol9ocFbIPDMDgEM4ymtwMyL2+j5p9AYoQnau2qKy8R9ap6mjV46ei0QIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcpquCaC;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC695606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC695606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcpquCaC
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb67b3a18aso1925165e9.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652833; x=1797257633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
        b=qcpquCaCwmIZl52oAXMU+Br4fLVsuFJCm8/YkfYU8LI5alZfHAZICycZ6cKnU06V97
         0wDWrCMM7aw7+53hfLsHjv1TG4U3IFnNhod/eHhDWAKXOo4JCAqUwo3/g6mgfTCj72TN
         rbsIxUvrMGu1tVyCmt/MxYhRZsC3esAEvTAZ/k+9caAssLp+g8HCxCnbPKODUwheY8ep
         931AlY8xVjqaVGWHg5c+5KMzn0iY2eWlJyHSV5J9KVKTZ3+5Z6fSe3/ExUxFtqoijCQy
         KVHRHn7fU5/O5UeWdZXkyZxlq0PO4KU28O7snedgokoxyiioqJElgrHe8lBHRmUUJbVY
         Bjaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652833; x=1797257633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
        b=iX3sLSZUA8UqM6NDrM+sTrgZOW41UtWwAQIJaLLPUppxKdH0WC/L0RYyWekRyW9kuQ
         AxTnu1LvLTArah4fgeNRH58g08n220cff8vjRsAoTFJTvUh1WFIjpQrd76gFxphJeDVG
         rQgp2ARYKct+knMuKSLWnkGQ2rYh3c7RiNjvFQ4IRNjdtR3d1fkQ11WiWjD7yJAiIgXq
         ECRQSyRkHrpvUMpODlL4g3uzjhrxoyg5fPyMK0PkX1iJQeTX87AAaXO1nY3Q0awpbkJ7
         dGmZSsat9vBWbdWCgj24XoGX4HMDNhmG5EV9jqa+TlCHJvxpGCNb+mIyLr8mzy1FMyeL
         hMMQ==
X-Gm-Message-State: APuU4Z8vlsAD1ggyZIFsruoPJ3m9B+z7iF79sy4ueWE9VQ6wCC0giCF0
	xsMk55B0BABgbBoO2eJazXH53Acl1m3mwJpiHSKVjWEsDUqy4ksTDrC23iC5ghbi
X-Gm-Gg: AZFdTZeq9R3ecyFZURUVVZw5iz3Ma9joS/17ky3m9Q0PKrBYPzJ7ZXIkU/Zv2u1Csre
	tPiD+COjuBaKae7QxTBkpM10SsKfK/bxP3RIU+TATLWTztsrVh0RNXV/NOrJDaLZR56NYYnwYJV
	DfD7fSK7yygfglY+q1BsmVnHcww2qXFkCTtb9iGAXdnz6RftZEvGOa2ENcjNGBF9tg1ibgXAbvJ
	BwD89ia5tbe3Yyljo+ZtcS3luLNN9hJwcJd+L4eOJuRDdHLls8OIV/amCvlPMtKTM952j/wOyky
	DxbtocMe+preL6kPRrkAK7TwhzNBV9ofrB8aGjVSXEJ5gIvg9/wrtMt1s3AdfjNjSYquExEHlDd
	xk2jX180gYWsA/IeV082Y5ryklSwVdHjdQ4tjipWsU3VY/RlfI84c0D96ZhmX+MT63foyIcLUJ6
	wekfE/j8hGJ/hGSdRp4UXE6/8u2tuT/zR1vRHNlJCh9uGO5F450pFJFqGaxV3cVCL5ACN/SiDet
	ZrRi6fHyQqahAeV5PdgontFAxvXEzX9qyANG/ANRUxwvXwTtfutJcURJNyqWKfPM/3/HTFF3NnB
	OvaMZTDXIk6rEth5zxqyOwYh4ZFEO60b+eRyrkKYmcr0c0XCDQ==
X-Received: by 2002:a7b:c7c7:0:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bbf10ade1cmr113087235e9.2.1796652833157;
        Mon, 07 Dec 2026 06:13:53 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm299174495e9.2.2026.12.07.06.13.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:13:52 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v4 09/12] emulator/btdev: Keep the advertising set after a timeout
Date: Mon,  7 Dec 2026 15:13:28 +0100
Message-ID: <20261207141331.389383-10-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207141331.389383-1-rolandschober1968@gmail.com>
References: <20261207141331.389383-1-rolandschober1968@gmail.com>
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

