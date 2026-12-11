Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005879;
	b=Ar/4QUfh85URKfaDarFypQ3bIsrm6QL13voi62kzeowdUCZakZGe6FaKIejDJ2ybur80
	 no5t6SZw4oOSKf1cTYERFWTf8vGCx2mVYcMyczbZ5fUiPymG4ovzfs3fLC1t8L4GqAUps
	 e9Mocb+TXdWLw9tIljPwhuRJVaqPSqXC1PVhCFVka+Ego8sK0QiKbSwEPIaB5LihGfMKy
	 7paxHqSiStX41iHPt2GFUcBuHK/vOeSZiGeUhbRdpDv5jZAjqoH8FQN1rn8/il+/N9kjs
	 t93a1rB6e+XxmofJXL2tpgeuQpOlUuuQ9PMw6Oq6o1YUUzcCflL2XLTWdJ+eARyw6Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
	b=LaxqU3kKedq3eECCnyuQun51Z0/a/r+CJKUBNevEilwq37BkWKCUMdDXAqa0BYTCfKOQ
	 UHhFo/LAkPXXIlgtaU6EZnteI3kDkyI1HsLO2mwM5BdSXeQt9BbeMG57X0rbpkbj9hMxX
	 TBLS7w3JVrQHftAWOIMcIyapFke7+TbWiotKuMjpcg2Nk3SZW1ygtN5nzhzUJlVwTYbPl
	 GaOgpHMnuFCtc5L0To/J46dSh0yDwguvAf38tX22SaO62Jvq31ZVGzlRaRmZxg35QoZdi
	 2d19NZv2W+z/A9Vze69cYC/RqaKLqLUd57MUKWnoQUMXK0l7/0bG5BbP/D2HDvtAagw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvOa0+6w;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE56606A335
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECE56606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvOa0+6w
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-745497ac8fcso494844137.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005878; x=1797610678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
        b=AvOa0+6wXEJ9mhb4DRWsGATJYrFAR2pV24d7XMoE5qKJypV75QU4eGtpzBSO4CWIYr
         CsLToDS8ksSRSj0pbI5TjJSnj9xUBVovcGD14aUvXU6X/Y/1zcWYpbW2xDpDPImdfcSN
         7nU/QVQouQwSBcNd7biX5wyw/ppgDG8GOEQ4/zflY9HLc50qIqKHo+K1w73wPrXenn3o
         IFHrW+yB6QvNpOd+k204uRU+n6KsuZPAqDAF7I/66yiFCBz2rlYCPFSoTEZ5aHTWRLsS
         biGCq3m0VnMkgqeqUvULNqkr9JlNb4r9IwVMqKjOI5EjHpFN+P8pbkicPXLCYewBjwx2
         grkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005878; x=1797610678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
        b=AFTbnHJGdEqW+ExAm9VaVzh4gfBnS1hNfwp5ZiWurOI666iXpGKDGDCuVJgg4uhkqZ
         WB4PMqIf9v3Ogc1g1Ez9tetQ454z5MfLwLGFlvmbE2rpqwy58x5+WRM4gujlhxlAK/sZ
         BhVlZvOHaUrHVrV74ZJtLPMxYSI4WLsS20AsaMeHlBiS4ij/N8fByug2KR2RFvIgIlfG
         6OKaP2C4K4VeXPtWiLWNtGAQsl6wXZ9qTcyui7KwBEdpPCISIVb56ASbTg2BBtE7CiND
         4u9rVvrQjdGy52awuy+/hQ+HTAzsUT46/RBtcoulksRQOelDKfx9RUs+jfsm4Fp11QYH
         ooGQ==
X-Gm-Message-State: AB4q+uFyvyqdLJAT2dlDvN5jybmOdHtE7VT1BKgnXJsILuUGYhVATWCJ
	+WSNAcP5lOh3oKpSdB+Y8VtcW2abrJ2tLRRpU464DXGLdwGWTLZfG1uLurFqQ4cm
X-Gm-Gg: AZFdTZchQv6jzrG0sS010NG6Jy1sEWP8q2Lf+Ynu3hLUpqIzWxE/7aGPyGD6Y7vydwU
	jILtMTWkRmyH7VgFifbWNk6GqCBMghypTE2zFL8gHuw1QOsLmj+RJVx8I/R1l2sPp0dylJiQZGg
	puyM0qNVhwPtHb1wzSVfS9eOTE+7+DjlWlMXNYv6TdtQDDSQeZRchOH9SMmC5boUPOUjYlXwUCt
	QRGHs6icx4RmmjrSCtYFFL1meLzDUjBg5AXUaErrqui8v4yVEdzu/QNd0OxD3xXFpoXHzxjbr54
	mkK0zIGMxpVWm+nCgcDVqo81bRG5QtSJT0zOC73CxE6o3ssS/WlRodDjtTzoznCcwkFc0Us0w9Y
	OG3ZWmDygnMQPq4RQ5dzz8ern3vkc9Si1rzwXFuB4a7d3Q4foY2NNByvb/7Iv7FcEXTijKYrJdh
	csQKImJy5yi4yspweWA2uHi5BBjrtU71GV++CMPCK1CXXtjqoFlVWbsFY0BosxFEIhtsvNJKGWP
	nQNiEhZe7AtG7fYvbLOwO8UkuQPBlKB+oLCs98RM/mNPfEpm6GU/DMDQUPrLnUnGRjXeIji42R9
	+RoNbwEaLYDtedvi9lva57hAO6q+T5bnDfueWwg96gbDxcr5/c6WjgDSoZA0jLGBuRK+SOz7EQs
	oQUgtCjbXipBeK/N1KU3zFC+qgDA3Rzv+t1w5l7CLdx69/MhRwD/xdAL/ydnEk9H2x09CNgmk2n
	xJ
X-Received: by 2002:a05:6102:2926:b0:7bd:732e:c615 with SMTP id ada2fe7eead31-7db73327ea7mr2565265137.26.1797005877724;
        Fri, 11 Dec 2026 08:17:57 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.17.57
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:57 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 06/39] emulator: Report only devices with Inquiry Scan enabled
Date: Fri, 11 Dec 2026 11:17:10 -0500
Message-ID: <20261211161743.4125097-7-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

