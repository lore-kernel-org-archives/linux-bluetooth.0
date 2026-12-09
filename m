Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816539;
	b=prIv7MNblk3urjJuRgp2RReOPONrSI/qxXLswMOslKvGADHvwEZmfnuAzxbG7fHcZcg8
	 3JnBZ7GSlIeAsJy6+rGkRPs2J9snujBgA3aIV+ixBJIfgPSsap3nwkRLrsqrKIekwnOPS
	 sBLlE22qqTfkWGhWzy11kCWEkFeWA21p0R9fGcedT1QYUDEEqG0nN+sHciT7auB9vWRK5
	 MIutDtod8stXsX3nU3JEIF1bM2V4G3BSKRUdlGlGbg3Ufnud5oGrGB4lh96+oHlP1OZfe
	 g70PQbqgJrsN1BrtSNFqQdhfy7kRBNXz3Ok4zi5Le5oSei2Hncp7rjgGAQVgTIITrwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
	b=SzhBo5UhAqnAIOtl9W0qzI6/MzVwbS9hADku/YTZ67dg0oIRLFqfHioF11nT3/TchqFj
	 TpLf8fnLX+2JDo4KX6FrPe1wi7GUKaib2neJVtugHCxEFQO3yWX+7xCIydE7UOlgpyJz9
	 xukAvqBkQiB3VNrgWpqQs8rtqjlp/K5FqXEANAUgpf3j/SfP049Pg6apxUPiwQgdWiIWO
	 pLCKjnkhqF1L9/19X25fHWEjXuyKBE3KgLVWP73lYx/R906RbOn0OGBbGPRMIzZnDzZfF
	 M6nZoSzprCq7m+vL/9mpcFeV8EhiH8L7+7TJ8xg/EsJ+WAhgXs5XfLk8rQXFzvEx2hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEs9MSNZ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05279606A336
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05279606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEs9MSNZ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb8ecdcbb8so326055e9.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 03:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816537; x=1797421337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
        b=fEs9MSNZwAUjY943v+sUcftXXwXt51xU/QYNe7KyYS0Gb648yJT4J7gkfZAS/DsaBO
         8+PdqdSuS3OTgNxJc1A6hsa5qCL8QIx2ehqebLjViVJ7V2PRzg+P0lxsjpWNgWgiKfIB
         tmviZdgrvUCr7Qlen09WP0pXB44tZV2+hwpacAfpTd8KR6CtpehiHk/CUl7n0GM0Zd1u
         8aSJtTh0K4D/CPf4bJGLklZpUn/yBqvxWmHVEqCBVrszKIzbsu+RUtnRXAWWNtGYcvtq
         xTFM+n/CyIN4M5bK/9x6QLouFUao9k+ZPRoXhj4gxDFYMfkXxgDlkn9HFg+IqJCR8WAY
         Tokw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816537; x=1797421337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
        b=YCr2xSQlQsMK9WVEBcwmVWMs5R8ZHn2iAN9Z+j9T0PE3Dz8ns8b3muSCk8UDP2Ex7R
         LfhdvcZSejaTm2u7DrZQxzU9HBATH/Hs3sHDam0XW31a2MFBbbLGPfgouyLC+x8XRyPn
         dus73moVoq97I2LflBVzGLYu155m5vxVAAl08hbROB8Tr2SRge4wrpXJl1M/QwWFdpe1
         ER/Ux0JK2Mwy2XkquBPHtDp78UHgYKOYhxzDS1Qjnd8bePPpJnscr1YPxOGWs8n3yvtz
         fLlykCSIRU9CUWl0VRt9vZuqHtgH/EXCEiXOeMjUo8Uh0V52BBVtcv/523Oq+Bx7cHo8
         mhiQ==
X-Gm-Message-State: APuU4Z/d/A7Y9gFDyX4ZmumqeKvQH6c1VcaW7o08E+3JwUUU+g6qu5d/
	+77h+MYukTHKPJ98PpUHY+kXtZvmDbn5jl/KXZyQI9aNsilFe/pJAfGDqwrvi33N
X-Gm-Gg: AZFdTZdH+Zu4wguIYCbW8k/GpfaQ8NRrS0fXPhNgPAPhTMnMiFHIm5cGexoQGTlks2D
	TCp72Yju4AuWSEAIgQLJTUB2PR2XPtdKw05tD9E0IhaJY9mx6OSkXCfo4NTNBxWQ4ddataBNCGg
	g3qCJpG1Dz4yF2yQCLKDkCX2guSToiD2jxa0EA8pGpMPu7XD9DRQqbVULRcpn9HgiSLTunPJ9bd
	63i1cisZLKHNKU1FUUU3o2jnWarugHHrIGBzEh4TohzXq+YWtunOx7fiytah6uz5GxE6tD+oF2J
	f2OtZ1JBzEXYTmSAkrK6q7XGbtSOouq+Vs92HQEXBIhm1HrxMEutpfikGhu5KdgmvuMbZtofYnJ
	WKHthso0B4fy1otJ75fB8QLXtthxPrlKOa7Uc0ltHoEJZ0pNGycJHgriSkBS1mHztxnr5lgvDFn
	/me4QRc/1XCh41DSXZg25pMYzApRxwxJUJQLX0w+t/Bie9k5YjnAxVVluo3PwzkVgw/dKLIRYnf
	Q/7gU/02R1edW0BM+ZhAyI9hdzCdUO8PcKFB5L38ECEOafcNP7ji05h8F9XSeaE8kZvB6N1Ppoq
	6JhE3MhOdNVAzIYomWAd9IzEDtKUdCgf6l3jz4+l/W7zyXm57PYJsEU=
X-Received: by 2002:a05:600c:6a9a:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bc0ef1e240mr30946315e9.2.1796816537314;
        Wed, 09 Dec 2026 03:42:17 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c21:9035:1c71:6374:8d37:f532])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm44566875e9.5.2026.12.09.03.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:42:17 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v7 09/14] emulator/btdev: Keep the advertising set after a timeout
Date: Wed,  9 Dec 2026 12:41:52 +0100
Message-ID: <20261209114157.419428-10-rolandschober1968@gmail.com>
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

